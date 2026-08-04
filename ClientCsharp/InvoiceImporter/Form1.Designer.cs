using InvoiceImporter.Models;
using InvoiceImporter.Services;
namespace InvoiceImporter
{
    partial class Form1
    {
        /// <summary>
        ///  Required designer variable.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        ///  Clean up any resources being used.
        /// </summary>
        /// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Windows Form Designer generated code

        /// <summary>
        ///  Required method for Designer support - do not modify
        ///  the contents of this method with the code editor.
        /// </summary>
        private void InitializeComponent()
        {
            label1 = new Label();
            btnBrowse = new Button();
            txtFile = new TextBox();
            txtResult = new RichTextBox();
            label2 = new Label();
            btnImport = new Button();
            lblStatus = new Label();
            progressBar1 = new ProgressBar();
            label3 = new Label();
            SuspendLayout();
            // 
            // label1
            // 
            label1.AutoSize = true;
            label1.Location = new Point(142, 56);
            label1.Name = "label1";
            label1.Size = new Size(52, 15);
            label1.TabIndex = 0;
            label1.Text = "Facture :";
            label1.Click += label1_Click;
            // 
            // btnBrowse
            // 
            btnBrowse.Location = new Point(230, 82);
            btnBrowse.Name = "btnBrowse";
            btnBrowse.Size = new Size(75, 23);
            btnBrowse.TabIndex = 1;
            btnBrowse.Text = "Parcourir";
            btnBrowse.UseVisualStyleBackColor = true;
            btnBrowse.Click += btnBrowse_Click;
            // 
            // txtFile
            // 
            txtFile.Location = new Point(220, 53);
            txtFile.Name = "txtFile";
            txtFile.Size = new Size(195, 23);
            txtFile.TabIndex = 7;
            // 
            // txtResult
            // 
            txtResult.Location = new Point(142, 245);
            txtResult.Name = "txtResult";
            txtResult.Size = new Size(273, 183);
            txtResult.TabIndex = 8;
            txtResult.Text = "";
            // 
            // label2
            // 
            label2.AutoSize = true;
            label2.Location = new Point(139, 213);
            label2.Name = "label2";
            label2.Size = new Size(55, 15);
            label2.TabIndex = 9;
            label2.Text = "Resultat :";
            // 
            // btnImport
            // 
            btnImport.Location = new Point(329, 82);
            btnImport.Name = "btnImport";
            btnImport.Size = new Size(75, 23);
            btnImport.TabIndex = 10;
            btnImport.Text = "Importer";
            btnImport.UseVisualStyleBackColor = true;
            btnImport.Click += btnImport_Click;
            // 
            // lblStatus
            // 
            lblStatus.AutoSize = true;
            lblStatus.Location = new Point(142, 123);
            lblStatus.Name = "lblStatus";
            lblStatus.Size = new Size(28, 15);
            lblStatus.TabIndex = 11;
            lblStatus.Text = "Prêt";
            lblStatus.Click += lblStatus_Click;
            // 
            // progressBar1
            // 
            progressBar1.Location = new Point(139, 151);
            progressBar1.Name = "progressBar1";
            progressBar1.Size = new Size(289, 23);
            progressBar1.Style = ProgressBarStyle.Marquee;
            progressBar1.TabIndex = 12;
            progressBar1.Visible = false;
            progressBar1.Click += progressBar1_Click;
            // 
            // label3
            // 
            label3.AutoSize = true;
            label3.Location = new Point(706, 426);
            label3.Name = "label3";
            label3.Size = new Size(98, 15);
            label3.TabIndex = 13;
            label3.Text = "Version 1.0 - POC";
            label3.Click += label3_Click;
            // 
            // Form1
            // 
            AllowDrop = true;
            AutoScaleDimensions = new SizeF(7F, 15F);
            AutoScaleMode = AutoScaleMode.Font;
            ClientSize = new Size(924, 450);
            Controls.Add(label3);
            Controls.Add(progressBar1);
            Controls.Add(lblStatus);
            Controls.Add(btnImport);
            Controls.Add(label2);
            Controls.Add(txtResult);
            Controls.Add(txtFile);
            Controls.Add(btnBrowse);
            Controls.Add(label1);
            Name = "Form1";
            Text = "Assistant IA - Import automatique de factures fournisseurs";
            Load += Form1_Load;
            ResumeLayout(false);
            PerformLayout();
        }

        #endregion

        private Label label1;
        private Button btnBrowse;
        private TextBox txtFile;
        private RichTextBox txtResult;
        private Label label2;
        private Button btnImport;
        private Label lblStatus;
        private ProgressBar progressBar1;
        private Label label3;
    }
}
