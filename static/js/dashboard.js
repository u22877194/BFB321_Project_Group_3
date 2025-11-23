// Dashboard Statistics Update
function updateDashboardStats() {
    fetch('/api/stats')
        .then(response => response.json())
        .then(data => {
            document.getElementById('totalProducts').textContent = data.total_products;
            document.getElementById('lowStock').textContent = data.low_stock;
            document.getElementById('totalSales').textContent = data.total_sales;
            document.getElementById('totalValue').textContent = 'R ' + data.total_value.toFixed(2);
        })
        .catch(error => console.error('Error fetching stats:', error));
}

// Load stats when page loads
document.addEventListener('DOMContentLoaded', function() {
    updateDashboardStats();
    
    // Refresh stats every 30 seconds
    setInterval(updateDashboardStats, 30000);
});