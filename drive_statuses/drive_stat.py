import pandas as pd
import matplotlib.pyplot as plt
df = pd.read_csv('stat_percent.csv', header=None, names=['status', 'percentage'])

df['status'] = df['status'].str.replace(' ', '\n')
stat = df['status']
percentages = df['percentage']

plt.figure(figsize = (7, 6))
colors = ['#005f73', '#2A9D8F', '#E9C46A', '#F4A261', '#E76F51']

plt.pie(
    percentages,
    labels = stat,
    autopct ='%1.f%%',
    startangle = 68,
    colors = colors
)

plt.title('Distribution of drive statuses in Uber', fontsize = 14, fontweight = 'bold')
plt.tight_layout()
plt.show()