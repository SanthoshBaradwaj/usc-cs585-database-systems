
Query 3
{loc: { $geoWithin: { $box:  [ [ -118.4112538, 34.0177621], [ -118.2763635, 34.0403605] ] } }}

Query 5:
{geometry:{$geoWithin: {$geometry: {
   type: "Polygon",
   coordinates: [[ [-103.97104269942275, 36.7817109582052],[-118.15471770065676, 36.72559195291623],[-110.72504923859016,44.088146322936595],[-103.97104269942275, 36.7817109582052] ]]
}}}}

To connect to mongodb from Local
mongosh "mongodb://cluster0-shard-00-00.rcrdy.mongodb.net:27017,cluster0-shard-00-01.rcrdy.mongodb.net:27017,cluster0-shard-00-02.rcrdy.mongodb.net:27017/HW4DB?replicaSet=atlas-zdz0xu-shard-0" --ssl --authenticationDatabase admin --username Root --password <sandy>

Question 1
    Coordinates with popularity greater than 50 - Q1_1.png and Q1_2.png

Question 2
    Geospatial Scatter Chart of 13 coordinates.png - Q2.png

Question 3
    Scatter Plot of northern half - Q3.png

Question 4
    Scatter Plot of Spiro - Q4.png

Question 5
    Scatter Plot of Us national parks as a triangular model - Q5.png

Question 6
    Scatter Plot of 13 coordinates with popularity - Q6.png

Also attached json file of Datasources and SpiroPoints.txt