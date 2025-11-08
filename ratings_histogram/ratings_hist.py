import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv("cust_ratings.csv", header=None, names=["rating", "n_customers"])

plt.figure(figsize=(10, 5))

plt.bar(df["rating"], df["n_customers"], width=0.08, color='#005f73')

plt.xlabel("Rating")
plt.ylabel("Number of users")
plt.title("Distribution of customer ratings", fontweight = 'bold')
plt.grid(axis="y", alpha=0.3)
plt.tight_layout()
plt.show()
