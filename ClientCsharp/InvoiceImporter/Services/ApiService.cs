using InvoiceImporter.Models;
using System.Net.Http;
using System.Net.Http.Json;

namespace InvoiceImporter.Services
{
    public class ApiService
    {
        private readonly HttpClient client;

        public ApiService()
        {
            client = new HttpClient();

            client.BaseAddress =
                new Uri("http://127.0.0.1:8000/");
            client.Timeout = TimeSpan.FromMinutes(20);
        }

        public async Task<ImportResult?> ImportInvoice(string filePath)
        {
            using var form = new MultipartFormDataContent();

            using var file =
                File.OpenRead(filePath);

            form.Add(
                new StreamContent(file),
                "file",
                Path.GetFileName(filePath)
            );

            var response =
                await client.PostAsync("import", form);

            response.EnsureSuccessStatusCode();

            return await response.Content
                .ReadFromJsonAsync<ImportResult>();
        }
    }
}