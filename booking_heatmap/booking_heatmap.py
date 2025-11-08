import pandas as pd
import matplotlib.pyplot as plt
import numpy as np


df = pd.read_csv('orders_hm.csv', header=None, names=['day', 'hour', 'rides'])

pivot = df.pivot(index='day', columns='hour', values='rides')

day_labels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
pivot.index = [day_labels[i - 1] for i in pivot.index]

plt.figure(figsize = (12, 6))

im = plt.imshow(pivot, aspect = 'auto', cmap = 'YlOrRd', origin = 'upper')

for i in range(pivot.shape[0]):
    for j in range(pivot.shape[1]):
        value = pivot.iloc[i, j]
        plt.text(j, i, int(value), ha = 'center', va = 'center', color = 'black', fontsize = 8)


plt.title('Uber order activity by day of the week and time of day', fontsize = 14, fontweight = 'bold')
plt.xlabel('Hour of the day')
plt.ylabel('Day of the week')

plt.xticks(np.arange(0, 24), labels = [str(h) for h in range(24)], rotation = 45)
plt.yticks(np.arange(len(pivot.index)), labels = pivot.index)

cbar = plt.colorbar(im)
cbar.set_label('Number of completed drives', rotation = 270, labelpad = 15)

plt.tight_layout()
plt.show()
