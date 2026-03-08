import requests

city=input("enter city name: ")
geo_url=f"https://geocoding-api.open-meteo.com/v1/search?name={city}&count=1"

result=requests.get(geo_url).json()
print(result)
if "results" not in result:
    print("no data found")

lat=result["results"][0]["latitute"]
lon=result["results"][0]["longtitude"]



weather_url = (
            f"https://api.open-meteo.com/v1/forecast?"
            f"latitude={lat}&longitude={lon}&current_weather=true"
        )

weather=requests.get(weather_url).json()

temprature=weather["current_weather"]["temprature"]

unit=weather["current_weather_units"]["temperature"]
