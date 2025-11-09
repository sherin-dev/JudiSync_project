using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Text;
using System.Threading.Tasks;
using System.Net.Http;
using Newtonsoft.Json;



/// <summary>
/// Summary description for OllamaService
/// </summary>
public class OllamaService
{
    private readonly HttpClient _client;
    private readonly string _ollamaUrl = "http://localhost:11500/api/generate"; // Ollama API endpoint
    public OllamaService()
	{
        _client = new HttpClient();
    }
    public async Task<string> GetChatResponse(string userMessage)
    {
        var requestBody = new
        {
            model = "mistral", // Change to "llama2" or another downloaded model if needed
            prompt = userMessage,
            stream = false
        };

        // Serialize using Newtonsoft.Json
        var jsonRequest = JsonConvert.SerializeObject(requestBody);
        var content = new StringContent(jsonRequest, Encoding.UTF8, "application/json");

        HttpResponseMessage response = await _client.PostAsync(_ollamaUrl, content);
        string jsonResponse = await response.Content.ReadAsStringAsync();

        // Deserialize JSON response using Newtonsoft.Json
        var jsonObject = JsonConvert.DeserializeObject<dynamic>(jsonResponse);
        return jsonObject.response;
    }
}