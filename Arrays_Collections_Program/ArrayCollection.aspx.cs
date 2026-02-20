using System;
using System.Collections;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Arrays_Collections_Program
{
    public partial class ArrayCollection : Page
    {
        public static int[] numbers = new int[5];

        public static ArrayList listItems = new ArrayList();

        public static Dictionary<string, string> data = new Dictionary<string, string>();

        public void SaveArray_Click(object sender, EventArgs e)
        {
            TextBox[] inputs = { txtNum1, txtNum2, txtNum3, txtNum4, txtNum5 };

            for (int i = 0; i < inputs.Length; i++)
            {
                int num;
                if (int.TryParse(inputs[i].Text, out num))
                {
                    numbers[i] = num;
                }
            }

            lblArrayMsg.Text = "Numbers saved: " + string.Join(", ", numbers);
        }

        public void CheckArray_Click(object sender, EventArgs e)
        {
            int index;

            if (!int.TryParse(txtArrayIndex.Text, out index))
            {
                lblArrayMsg.Text = "Enter valid index.";
                return;
            }

            if (index < 0 || index >= numbers.Length)
            {
                lblArrayMsg.Text = "Index must be between 0 and 4.";
                return;
            }

            lblArrayMsg.Text = "Value at index " + index + " is: " + numbers[index];
        }

        public void SaveList_Click(object sender, EventArgs e)
        {
            listItems.Clear();

            TextBox[] inputs = { txtList1, txtList2, txtList3, txtList4, txtList5 };

            foreach (TextBox box in inputs)
            {
                if (!string.IsNullOrWhiteSpace(box.Text))
                {
                    listItems.Add(box.Text.Trim());
                }
            }

            lblListMsg.Text = "ArrayList values: " + string.Join(", ", listItems.ToArray());
        }

        public void SaveDictionary_Click(object sender, EventArgs e)
        {
            data.Clear();

            AddPair(txtKey1, txtVal1);
            AddPair(txtKey2, txtVal2);
            AddPair(txtKey3, txtVal3);
            AddPair(txtKey4, txtVal4);
            AddPair(txtKey5, txtVal5);

            lblDicMsg.Text = "Dictionary saved with " + data.Count + " items.";
        }

        public void AddPair(TextBox keyBox, TextBox valueBox)
        {
            string key = keyBox.Text.Trim();
            string value = valueBox.Text.Trim();

            if (!string.IsNullOrEmpty(key) && !data.ContainsKey(key))
            {
                data.Add(key, value);
            }
        }

        public void FindKey_Click(object sender, EventArgs e)
        {
            string key = txtSearchKey.Text.Trim();

            if (data.ContainsKey(key))
            {
                lblDicMsg.Text = "Value: " + data[key];
            }
            else
            {
                lblDicMsg.Text = "Key not found.";
            }
        }
    }
}