window.onload = function () {
    var hiddenField = document.getElementById("hfTxtQuery");

    if (!hiddenField) {
        console.error("Error: Hidden field not found!");
        return;
    }

    var txtQueryId = hiddenField.value; // Get the ClientID safely
    var btnSend = document.getElementById("btnSend");

    if (btnSend) {
        btnSend.addEventListener("click", function () {
            sendMessage(txtQueryId);
        });
    }
};

function sendMessage(txtQueryId) {
    var queryBox = document.getElementById(txtQueryId);
    if (!queryBox) {
        console.error("Error: Textbox not found!");
        return;
    }

    var query = queryBox.value.trim();
    if (query === "") return;

    $.ajax({
        type: "POST",
        url: "Default3.aspx/GetResponse",
        data: JSON.stringify({ query: query }),
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (response) {
            var chatBox = document.getElementById("chatBox");
            chatBox.innerHTML += '<div class="user-message">' + query + '</div>';
            chatBox.innerHTML += '<div class="bot-message">' + response.d + '</div>';
            queryBox.value = ""; // Clear input field
            chatBox.scrollTop = chatBox.scrollHeight; // Auto-scroll
        },
        error: function (xhr, status, error) {
            console.error("AJAX Error:", xhr.responseText);
            alert("Error: " + xhr.responseText);
        }
    });
}