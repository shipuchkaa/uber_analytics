import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv('pay_m.csv', header=None, names=['method', 'amount'])

methods = df['method']
amount = df['amount']

plt.figure(figsize = (7, 6))
colors = ['#5b8e7d', '#8cb369', '#f4e285', '#f4a259', '#bc4b51']

plt.bar(methods, amount, color = colors)

plt.title('Distribution of payment methods in Uber', fontsize = 14, fontweight = 'bold')
plt.tight_layout()
plt.show()