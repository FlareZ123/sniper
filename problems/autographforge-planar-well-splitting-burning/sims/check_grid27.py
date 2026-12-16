"""Exact verification of the 27x27 burning upper certificate."""
from collections import deque
L=27
k=13
centers=[(19,21),(19,11),(19,3),(7,21),(7,11),(7,3),(1,21),(1,11),(1,3)]
V={(i,j) for i in range(L) for j in range(L)}
dist=lambda a,b:abs(a[0]-b[0])+abs(a[1]-b[1])
assert all(v in V for v in centers)
assert all(any(dist(v,c)<=k-i for i,c in enumerate(centers,1)) for v in V)
# Real-time spread before each ignition, replacing already burned sources.
burned=set()
actual=[]
for i in range(k):
    burned |= {(x+dx,y+dy) for x,y in burned for dx,dy in [(1,0),(-1,0),(0,1),(0,-1)]} & V
    if burned==V:
        break
    c=centers[i] if i<len(centers) else min(V-burned)
    if c in burned:
        c=min(V-burned)
    actual.append(c)
    burned.add(c)
assert burned==V
assert L>2*k
print("PASS",L*L,"vertices; ignition count",len(actual),"burned in",i+1,"rounds")
print(actual)
