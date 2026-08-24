import pandas as pd
import numpy as np
from sklearn.ensemble import RandomForestRegressor
import json


def train_demand_forecasting_model():
    print("Initializing Retail Sales & Inventory Dataset...")

    # Simulated historical sales dataset extracted from Azure Data Lake
    np.random.seed(42)
    dates = pd.date_range(start="2025-01-01", periods=365, freq="D")
    data = pd.DataFrame({
        'day_of_week': dates.dayofweek,
        'month': dates.month,
        'previous_day_sales': np.random.poisson(lam=120, size=365),
        'inventory_level': np.random.randint(500, 2000, size=365)
    })

    # Target variable: current sales demand
    data['sales_demand'] = (
        data['previous_day_sales'] * 0.8 +
        data['inventory_level'] * 0.05 +
        np.random.normal(0, 10, size=365)
    ).astype(int)

    X = data[['day_of_week', 'month', 'previous_day_sales', 'inventory_level']]
    y = data['sales_demand']

    print("Training Machine Learning Regressor Model...")
    model = RandomForestRegressor(n_estimators=100, random_state=42)
    model.fit(X, y)

    # Predict future demand
    sample_future_day = [[2, 8, 125, 1400]]  # Example: Tuesday in August
    predicted_demand = model.predict(sample_future_day)

    result = {
        "status": "Success",
        "model": "RandomForestRegressor",
        "predicted_units_required": int(predicted_demand[0]),
        "recommendation": "Restock 15% inventory for regional warehouse."
    }

    print("Prediction Output:", json.dumps(result, indent=2))
    return result


if __name__ == "__main__":
    train_demand_forecasting_model()
