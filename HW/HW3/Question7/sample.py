import math
import simplekml

def drawSpirograph(cx, cy, R, r, a):
    coords = [{"a":34.020601896654625, "b":-118.28532878531526}]
    i=0
    while(i<=math.pi*16):
        x = cx + ((R+r)*math.cos((r/R)*i) - a*math.cos((1+(r/R))*i))*0.001
        y = cy + ((R+r)*math.sin((r/R)*i) - a*math.sin((1+(r/R))*i))*0.001
        coords.append({"a":x, "b":y})
        i+=0.01
    print("------------------------ OUTPUT --------------------------")
    print("Length of Coordinates: ", len(coords))

    kml = simplekml.Kml()
    for j in coords:
        kml.newpoint(coords=[(j["b"], j["a"])])
    kml.save("D:\Semester1_USC\CS585-Database\HW\HW3\Hw2FinalSoln7.kml")
    
drawSpirograph(34.020601896654625, -118.28532878531526, 8, 1, 4)