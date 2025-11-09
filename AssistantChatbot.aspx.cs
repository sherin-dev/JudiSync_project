using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AssistantChatbot : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            Session["ChatHistory"] = new List<ChatMessage>();
            BindChat();
        }
    }

    protected void btnSend_Click(object sender, EventArgs e)
    {
        string query = txtQuery.Text.Trim();
        if (!string.IsNullOrEmpty(query))
        {
            // Retrieve chat history
            var chatHistory = (List<ChatMessage>)Session["ChatHistory"];

            // Add user query
            chatHistory.Add(new ChatMessage { Role = "User", Message = query });

            // Get response from AI or database
            string response = GetChatResponse(query);

            // Add bot response
            chatHistory.Add(new ChatMessage { Role = "Bot", Message = response });

            // Save updated chat history
            Session["ChatHistory"] = chatHistory;

            // Update UI
            txtQuery.Text = "";
            BindChat();
        }
    }
    private void BindChat()
    {
        rptChat.DataSource = (List<ChatMessage>)Session["ChatHistory"];
        rptChat.DataBind();
    }

    private string GetChatResponse(string query)
    {
        string result = new LegalJudgmentScraper().GetJudgmentData(query).Result;

        // Ensure result is not null or empty
        if (string.IsNullOrEmpty(result))
        {
            return "No relevant legal judgments found for: " + query;
        }

        return FormatLegalText(result);
    }
    private string FormatLegalText(string input)
    {
        if (string.IsNullOrWhiteSpace(input))
            return "No legal information available.";

        // Step 1: Remove multiple blank lines and extra spaces
        string formatted = Regex.Replace(input, @"\n\s*\n", "\n").Trim();
        formatted = Regex.Replace(formatted, @"\s{2,}", " ");

        // Step 2: Format common legal terms dynamically
        formatted = Regex.Replace(formatted, @"\b(Section\s\d+)\b", "\n🔹 $1"); // Highlight Sections
        formatted = Regex.Replace(formatted, @"\b(The Income Tax Act, \d{4})\b", "📜 $1"); // Highlight Acts
        formatted = Regex.Replace(formatted, @"\b(Issue of notice)\b", "\n⚖ $1:"); // Highlight Notices

        // Step 3: Format citations dynamically (detects numbers with "Cited by")
        formatted = Regex.Replace(formatted, @"(Cited by\s\d+)", "📌 $1");

        return formatted;
    }
}
public class ChatMessage
{
    public string Role { get; set; }
    public string Message { get; set; }
}