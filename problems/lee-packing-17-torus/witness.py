from itertools import combinations
S=[(0,0),(0,10),(1,6),(2,14),(3,2),(4,8),(6,0),(6,12),(7,4),(8,9),(10,6),(10,14),(11,2),(12,10),(13,16),(14,7),(15,3),(15,13)]
def d(a,b):
 return sum(min(abs(x-y),17-abs(x-y)) for x,y in zip(a,b))
assert len(set(S))==18 and all(0<=x<17 and 0<=y<17 for x,y in S)
assert min(d(a,b) for a,b in combinations(S,2))==5
print("18 points, minimum distance 5")
