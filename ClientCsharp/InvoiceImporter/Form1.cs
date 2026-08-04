using InvoiceImporter.Models;
using InvoiceImporter.Services;

namespace InvoiceImporter
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();
        }

        private void Form1_Load(object sender, EventArgs e)
        {

        }

        private void label1_Click(object sender, EventArgs e)
        {

        }

        private void btnBrowse_Click(object sender, EventArgs e)
        {
            OpenFileDialog dialog = new OpenFileDialog();

            dialog.Filter = "PDF (*.pdf)|*.pdf|Images (*.png;*.jpg;*.jpeg)|*.png;*.jpg;*.jpeg";

            if (dialog.ShowDialog() == DialogResult.OK)
            {
                txtFile.Text = dialog.FileName;
            }
        }

        private async void btnImport_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtFile.Text))
            {
                MessageBox.Show("Veuillez sélectionner une facture.");
                return;
            }

            // Début de l'import
            progressBar1.Visible = true;
            lblStatus.Text = "🤖 Analyse de la facture...";
            txtResult.Clear();

            btnImport.Enabled = false;
            btnBrowse.Enabled = false;

            try
            {
                ApiService api = new ApiService();

                ImportResult? result =
                    await api.ImportInvoice(txtFile.Text);

                progressBar1.Visible = false;

                if (result != null && result.Success)
                {
                    lblStatus.Text = "✅ Import terminé";

                    txtResult.Text =
        $@"====================================

      IMPORT TERMINÉ

====================================

📄 Facture ID : {result.InvoiceId}

🏢 Fournisseur :
{result.Supplier}

📦 Produits importés :
{result.ProductsImported}

====================================";
                }
                else
                {
                    lblStatus.Text = "❌ Import échoué";

                    txtResult.Text = "Le serveur n'a pas pu importer la facture.";
                }
            }
            catch (Exception ex)
            {
                progressBar1.Visible = false;

                lblStatus.Text = "❌ Erreur";

                txtResult.Text =
        $@"Une erreur est survenue.

-------------------------

{ex.Message}";
            }
            finally
            {
                btnImport.Enabled = true;
                btnBrowse.Enabled = true;
            }
        }

        private void progressBar1_Click(object sender, EventArgs e)
        {

        }

        private void lblStatus_Click(object sender, EventArgs e)
        {

        }

        private void label3_Click(object sender, EventArgs e)
        {

        }
    }
}
