using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace InvoiceImporter.Models
{
    public class ImportResult
    {
        [JsonPropertyName("success")]
        public bool Success { get; set; }

        [JsonPropertyName("invoice_id")]
        public int InvoiceId { get; set; }

        [JsonPropertyName("supplier")]
        public string Supplier { get; set; }

        [JsonPropertyName("products_imported")]
        public int ProductsImported { get; set; }

        [JsonPropertyName("products_missing")]
        public List<string> ProductsMissing { get; set; } = new();
    }
}