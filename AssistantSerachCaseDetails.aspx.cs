using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AssistantSerachCaseDetails : System.Web.UI.Page
{
    public static int c = 1;
    bool dataFound = false;
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        c = 1;
       
        ListBox6.Items.Clear();        
        ListBox3.Items.Clear();
        ListBox5.Items.Clear();
        ListBox2.Items.Clear();
        string filePath = Server.MapPath("~/cdata/fir.csv");
         // Specify the path to your CSV file
        string searchTerm = TextBox1.Text; // The sentence or term you're searching for
        double similarityThreshold = 40.0;
        double similarityThreshold1 = 30.0;
        int columnToSearch = 3;
        // Call the search function
        SearchInCsv(filePath, searchTerm, similarityThreshold, columnToSearch, similarityThreshold1);
    }
    public void SearchInCsv(string filePath, string searchTerm, double similarityThreshold, int columnToSearch, double similarityThreshold1)
    {
        if (File.Exists(filePath))
        {
            try
            {
                using (StreamReader sr = new StreamReader(filePath))
                {
                    string line;
                    int lineNumber = 1;

                    // Read the CSV file line by line
                    while ((line = sr.ReadLine()) != null)
                    {
                        // Split the line into fields (columns) based on the delimiter (comma in this case)
                        string[] fields = line.Split(',');

                        // Check if the desired column index is valid
                        if (columnToSearch - 1 < fields.Length)
                        {
                            string fieldValue = fields[columnToSearch - 1]; // Get the value from the specified column

                            // Calculate similarity
                            double similarity = CalculateSimilarity(fieldValue, searchTerm);

                            // Check if the similarity percentage meets the threshold
                            if (similarity >= similarityThreshold)
                            {
                                string listItem = c + " - " + fields[3];  // "Column1 - Column2"
                                                                          // listBox1.Items.Add(listItem);  // Add to Li
                                                                          // MessageBox.Show($"Found a {similarity}% similarity to '{searchTerm}' in Line {lineNumber}, Column {columnToSearch}: {fieldValue}");
                                ListBox4.Items.Add(listItem);
                                ListBox3.Items.Add("Case: " + c + " - " + fields[6]);
                                Label12.Text+="<b><font face='Arial' size='12'>Case: " + c + "</font></b><br />";
                                Label12.Text+= fields[1] + "<br /><br /><br />";
                                // listBox5.Items.Add((c + " - " + fields[0]));
                                ListBox6.Items.Add((fields[0]));
                                ListBox2.Items.Add("Case: " + c + " - " + fields[5]);
                                ListBox5.Items.Add("Case: " + c + " - " + similarity);
                                c++;
                                dataFound = true;
                            }
                            else if (similarity >= similarityThreshold1 && similarity <= similarityThreshold)
                            {
                                string fieldValue1 = fields[columnToSearch - 2];
                                double similarity1 = CalculateSimilarity(fieldValue1, searchTerm);
                                string listItem = c + " - " + fields[3];  // "Column1 - Column2"
                                                                          // listBox1.Items.Add(listItem);  // Add to Li
                                                                          // MessageBox.Show($"Found a {similarity}% similarity to '{searchTerm}' in Line {lineNumber}, Column {columnToSearch}: {fieldValue}");
                                ListBox4.Items.Add(listItem);
                                ListBox3.Items.Add("Case: " + c + " - " + fields[6]);
                                Label12.Text+= "<b><font face='Arial' size='12'>Case: " + c + "</font></b><br />";
                                Label12.Text+= fields[1] + "<br /><br /><br />";
                                // listBox5.Items.Add((c + " - " + fields[0]));
                                ListBox6.Items.Add((fields[0]));
                                ListBox2.Items.Add("Case: " + c + " - " + fields[5]);
                                ListBox5.Items.Add("Case: " + c + " - " + similarity);
                                c++;
                                dataFound = true;
                            }
                            else
                            {
                                //richTextBox1.Text = "Data Not available Need more training";
                            }
                        }

                        lineNumber++;
                    }
                    if (!dataFound)
                    {
                        Label12.Text= "Data Not available Need more training";
                       
                    }
                }

            }
            catch (Exception ex)
            {
                Label11.Text = "An error occurred: " + ex.Message;
               
            }
        }
        else
        {
            Label11.Text = "File does not exist.";
           
        }

    }
    static double CalculateSimilarity(string str1, string str2)
    {
        int len1 = str1.Length;
        int len2 = str2.Length;

        // Create a matrix to store distances
        int[,] distance = new int[len1 + 1, len2 + 1];

        // Initialize the matrix
        for (int i = 0; i <= len1; i++)
        {
            for (int j = 0; j <= len2; j++)
            {
                if (i == 0)
                {
                    distance[i, j] = j;
                }
                else if (j == 0)
                {
                    distance[i, j] = i;
                }
                else
                {
                    int cost = (str1[i - 1] == str2[j - 1]) ? 0 : 1;
                    distance[i, j] = Math.Min(Math.Min(distance[i - 1, j] + 1, distance[i, j - 1] + 1), distance[i - 1, j - 1] + cost);
                }
            }
        }

        // The Levenshtein distance between the two strings
        int levenshteinDistance = distance[len1, len2];

        // Calculate similarity percentage based on Levenshtein distance
        int maxLength = Math.Max(len1, len2);
        double similarity = ((double)(maxLength - levenshteinDistance) / maxLength) * 100;

        return similarity;
    }

    protected void Button2_Click(object sender, EventArgs e)
    {
        
    }

    protected void ListBox6_SelectedIndexChanged(object sender, EventArgs e)
    {
        ListItem selectedItem = ListBox6.SelectedItem;

        if (selectedItem != null)
        {
            // Redirect to the selected URL
            Response.Redirect(selectedItem.Value);
        }
    }
}