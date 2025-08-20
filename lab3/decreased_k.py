import pandas as pd
import matplotlib.pyplot as plt
from sklearn.cluster import KMeans
from sklearn.preprocessing import StandardScaler
import seaborn as sns

# Load the .txt file with the correct delimiter

df = pd.read_csv(r"C:/Users/LENOVO/Desktop/BIS/lab3/data.csv")

# Strip any whitespace from column names

df.columns = df.columns.str.strip()

# Select only Sales and Profit for clustering

data = df[['Sales', 'Profit']]

# Normalize the data

scaler = StandardScaler()
scaled_data = scaler.fit_transform(data)

# Apply K-Means
# You can change the number of clusters

k = 2  
kmeans = KMeans(n_clusters=k, random_state=42)
df['Cluster'] = kmeans.fit_predict(scaled_data)

# Plotting with different shapes instead of colors
plt.figure(figsize=(10, 6))
sns.set(style="whitegrid")

# Define a list of markers to use for each cluster
markers = ['o', 's', 'D', '^', 'v', 'p']  # Circle, Square, Diamond, Triangle Up, Triangle Down, Pentagon

for cluster in range(k):
    clustered = df[df['Cluster'] == cluster]
    plt.scatter(clustered['Sales'], clustered['Profit'],
                label=f'Cluster {cluster}', marker=markers[cluster % len(markers)], s=100)

# Plot centroids
centroids = scaler.inverse_transform(kmeans.cluster_centers_)
plt.scatter(centroids[:, 0], centroids[:, 1], marker='X', s=200, c='black', label='Centroids')

# Add labels and title
plt.xlabel('Sales')
plt.ylabel('Profit')
plt.title('Customer Segmentation using K-Means Clustering')
plt.legend()
plt.tight_layout()
plt.show()

# Output cluster counts and centers
print("\nCluster Counts:")
print(df['Cluster'].value_counts())

print("\nCluster Centers (Unscaled):")
for i, center in enumerate(centroids):
    print(f"Cluster {i}: Sales = {center[0]:.2f}, Profit = {center[1]:.2f}")