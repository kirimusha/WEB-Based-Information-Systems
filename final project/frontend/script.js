var api = "../backend/";
var selected;
var searchRequest;

function showError(xhr) {
    var message = "Server error";
    if (xhr.responseJSON) message = xhr.responseJSON.error;
    $("#error").text(message);
}

// Categories and papers
$.get(api + "getCategories.php", function (categories) {
    $.each(categories, function (i, category) {
        $("<option>").val(category.id).text(category.name)
            .appendTo("#category, [name=category_id]");
    });
}).fail(showError);

function loadPapers() {
    $.get(api + "getPapers.php", function (papers) {
        var previous = $("#paper").val();
        $("#papers").empty();
        $("#paper option:not(:first-child), [name=paper_id] option:not(:first-child)").remove();

        $.each(papers, function (i, paper) {
            $("<option>").val(paper.id).text(paper.title).appendTo("#paper, [name=paper_id]");
            var text = paper.title + " — " + paper.authors;
            if (paper.year) text += " (" + paper.year + ")";
            if (paper.doi) text += " DOI: " + paper.doi;
            $("#papers").append($("<li>").text(text));
        });
        $("#paper").val(previous);
    }).fail(showError);
}

// Dictionary
function showTerm(term) {
    selected = term;
    $("#word").text(term.term + " — " + term.translation);
    $("#definition").text(term.definition);
    $("#examples").empty();

    $.each(term.occurrences, function (i, item) {
        var source = item.title;
        if (item.page) source += ", p. " + item.page;
        $("#examples").append($("<p>").text(item.context + " (" + source + ")"));
    });

    $("#termForm, #sources").hide();
    $("#details").show();
}

function loadTerms(id) {
    if (searchRequest) searchRequest.abort();
    var data = {
        search: $("#search").val(),
        category: $("#category").val(),
        paper: $("#paper").val()
    };

    searchRequest = $.get(api + "getTerms.php", data, function (terms) {
        $("#list").empty();
        $("#count").text(terms.length);
        $("#details").hide();
        if (!id && terms.length) id = terms[0].id;

        $.each(terms, function (i, term) {
            var row = $("<tr>");
            var link = $("<a>").attr("href", "#details").text(term.term);

            link.click(function () {
                $("#list tr").removeClass("selected");
                row.addClass("selected");
                showTerm(term);
            });

            row.append($("<td>").append(link));
            row.append($("<td>").text(term.translation));
            row.append($("<td>").text(term.category));
            $("#list").append(row);

            if (term.id == id) {
                row.addClass("selected");
                showTerm(term);
            }
        });
    }).fail(function (xhr, status) {
        if (status !== "abort") showError(xhr);
    });
}

// Search and filters
$("#search").on("input", function () { loadTerms(); });
$("#filterBtn").click(function () { $("#filters").toggle(); });
$("#apply").click(function () { loadTerms(); });

function resetFilters() {
    $("#search, #category, #paper").val("");
}

$("#resetFilters").click(function () {
    resetFilters();
    loadTerms();
});

// Forms
$("#papersBtn").click(function () {
    $("#termForm, #details").hide();
    $("#sources").toggle();
});

$("#newPaper").click(function () { $("#paperForm").show(); });

$("#addBtn").click(function () {
    $("#sources, #details").hide();
    $("#termForm")[0].reset();
    $("[name=id]").val("");
    $("#heading").text("Add term");
    $("#termForm, #reference").show();
});

$("#edit").click(function () {
    $("#termForm")[0].reset();
    $("#heading").text("Edit term");
    $("[name=id]").val(selected.id);
    $("[name=term]").val(selected.term);
    $("[name=translation]").val(selected.translation);
    $("[name=definition]").val(selected.definition);
    $("[name=category_id] option").each(function () {
        this.selected = this.text === selected.category;
    });
    $("#reference, #details").hide();
    $("#termForm").show();
});

$(".cancel").click(function () {
    $("form").hide();
    $("#error").empty();
});

$("#termForm").submit(function (event) {
    event.preventDefault();
    var file = "addTerm.php";
    if ($("[name=id]").val()) file = "updateTerm.php";

    $.post(api + file, $(this).serialize(), function (result) {
        $("#termForm").hide();
        $("#error").empty();
        resetFilters();
        loadTerms(result.id);
    }).fail(showError);
});

$("#paperForm").submit(function (event) {
    event.preventDefault();
    $.post(api + "addPaper.php", $(this).serialize(), function () {
        $("#paperForm")[0].reset();
        $("#paperForm").hide();
        $("#error").empty();
        loadPapers();
    }).fail(showError);
});

$("#remove").click(function () {
    if (confirm("Delete " + selected.term + " and its quotations?")) {
        $.post(api + "deleteTerm.php", {id: selected.id}, function () {
            loadTerms();
        }).fail(showError);
    }
});

loadPapers();
loadTerms();
