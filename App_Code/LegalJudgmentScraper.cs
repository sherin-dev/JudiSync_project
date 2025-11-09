using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Http;
using HtmlAgilityPack;
using System.Threading.Tasks;
using System.Web;
using System.Net;

/// <summary>
/// Summary description for LegalJudgmentScraper
/// </summary>
public class LegalJudgmentScraper
{
    private readonly HttpClient _client;
    public LegalJudgmentScraper()
    {
        _client = new HttpClient();
    }
    public async Task<string> GetJudgmentData(string query)
    {
        var url = "https://indiankanoon.org/search/?formInput=" + Uri.EscapeDataString(query); // IndiaKanoon search URL

        // Send GET request to IndiaKanoon search
        HttpResponseMessage response = await _client.GetAsync(url);
        if (!response.IsSuccessStatusCode)
        {
            return "Error: Unable to fetch data.";
        }

        var htmlResponse = await response.Content.ReadAsStringAsync();

        // Parse the HTML response
        var htmlDocument = new HtmlDocument();
        htmlDocument.LoadHtml(htmlResponse);

        // Extract results from the HTML (Modify the XPath according to the page structure)
        var resultNode = htmlDocument.DocumentNode.SelectSingleNode("//div[@class='result']");
        await Task.Delay(1000);
        if (resultNode != null)
        {
            return resultNode.InnerText;  // Return the first search result
        }

        return "No results found.";
    }
    public async Task<string> GetJudgmentData1(string query)
    {
        //var url = "https://www.indiacode.nic.in/";  // Base URL for India Code
        //var searchUrl = $"{url}/search/?query={Uri.EscapeDataString(query)}";  // Construct search URL

        var url = "https://www.indiacode.nic.in/search/?query=" + Uri.EscapeDataString(query);


        // Send HTTP GET request to fetch the page
        HttpResponseMessage response = await _client.GetAsync(url);
        if (!response.IsSuccessStatusCode)
        {
            return "Error: Unable to fetch data.";
        }

        var htmlResponse = await response.Content.ReadAsStringAsync();

        // Use HtmlAgilityPack to parse the HTML content
        var htmlDocument = new HtmlDocument();
        htmlDocument.LoadHtml(htmlResponse);

        // Extract relevant data (Modify the XPath according to the HTML structure)
        var resultNode = htmlDocument.DocumentNode.SelectSingleNode("//div[@class='result']");

        if (resultNode != null)
        {
            return "Legal case results for '{query}'"+resultNode.InnerText;  // Return the result as text (can be further formatted)
        }

        return "No results found.";
    }
    public async Task<string> GetLegislationDataAsync(string query)
    {
        // Ensure that the query is not null or empty
        if (string.IsNullOrEmpty(query))
        {
            return "Error: Query cannot be empty.";
        }

        // Manually escape the query string for compatibility with older frameworks
        string escapedQuery = Uri.EscapeDataString(query);

        // Construct the URL using string concatenation for better compatibility
        string url = "https://www.indiacode.nic.in/search/?query=" + escapedQuery;

        try
        {
            // Force TLS 1.2 for secure communication
            ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;

            // Set a longer timeout (e.g., 30 seconds)
            _client.Timeout = TimeSpan.FromSeconds(30);

            // Send HTTP GET request to fetch the page
            HttpResponseMessage response = await _client.GetAsync(url);
            if (!response.IsSuccessStatusCode)
            {
                return "Error: Unable to fetch data. Status Code:"+ response.StatusCode;
            }

            var htmlResponse = await response.Content.ReadAsStringAsync();
            return htmlResponse; // Return the full HTML content (or parse as needed)
        }
        catch (HttpRequestException httpEx)
        {
            // Catch specific HTTP-related exceptions and log
            return "HTTP Error:"+ httpEx.Message;
        }
        catch (Exception ex)
        {
            // General exception handler
            return "Error:"+ ex.Message;
        }
    }
}

