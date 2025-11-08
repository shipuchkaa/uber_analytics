import pandas as pd
import matplotlib.pyplot as plt
import re

def wrap(text):
    return re.sub(r'(\b\w{5,})\s(?=\w{5,}\b)', r'\1\n', text)

df = pd.read_csv('reason_cust.csv', header=None, names=['reason', 'percentage'])
df1 = pd.read_csv('reason_driver.csv', header=None, names=['reason', 'percentage'])

df['reason'] = df['reason'].apply(wrap)
reason_c = df['reason']
percentages_c = df['percentage']

df1['reason'] = df1['reason'].apply(wrap)
reason_d = df1['reason']
percentages_d = df1['percentage']


fig, ax = plt.subplots(1, 2, figsize = (13, 7), constrained_layout=True)
#plt.figure(figsize = (10, 6))
colors = ['#8cb369', '#f4e285', '#f4a259', '#5b8e7d', '#bc4b51']
#colors = plt.cm.tab10.colors

ax[0].pie(
    percentages_c,
    labels = reason_c,
    autopct ='%1.f%%',
    startangle = 90,
    colors = colors
)
ax[0].set_title('Customer cancellation reason', fontsize = 14, fontweight = 'bold')


ax[1].pie(
    percentages_d,
    labels = reason_d,
    autopct ='%1.f%%',
    startangle = 90,
    colors = colors
)

ax[1].set_title('Driver cancellation reason', fontsize = 14, fontweight = 'bold')
plt.show()