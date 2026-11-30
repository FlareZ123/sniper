from fractions import Fraction
from math import prod

# multiplicity, vertex count, attachment root, edge list
GADGETS = [
 (10,1,0,[]),
 (1,6,5,[(0,4),(0,5),(1,3),(1,4),(2,3),(2,4)]),
 (1,7,4,[(0,1),(0,2),(0,4),(0,5),(0,6),(1,2),(2,3),(2,5),(3,4)]),
 (1,7,2,[(0,3),(0,4),(1,2),(1,4),(1,6),(2,3),(3,4),(3,5),(4,5),(5,6)]),
 (1,7,0,[(0,3),(0,6),(1,2),(1,5),(2,4),(2,6),(3,4),(3,5),(4,5),(4,6),(5,6)]),
 (2,7,2,[(0,3),(0,6),(1,2),(1,5),(2,4),(2,6),(3,4),(3,5),(4,5),(4,6),(5,6)]),
 (2,7,2,[(0,1),(0,3),(0,4),(0,6),(1,3),(1,4),(1,5),(2,3),(2,4),(2,5),(5,6)]),
 (1,7,0,[(0,1),(0,3),(0,5),(1,2),(1,4),(1,6),(2,3),(2,4),(3,4),(3,5),(4,5),(5,6)]),
 (1,7,0,[(0,4),(0,5),(0,6),(1,2),(1,3),(1,6),(2,4),(2,5),(2,6),(3,4),(3,5),(3,6),(4,5)]),
]
def neighbors(n,edges):
    nb=[1<<i for i in range(n)]
    assert len({tuple(sorted(e)) for e in edges})==len(edges)
    for i,j in edges:
        assert 0<=i<n and 0<=j<n and i!=j
        nb[i]|=1<<j
        nb[j]|=1<<i
    reach=1
    while True:
        new=reach
        for i in range(n):
            if reach>>i&1: new|=nb[i]
        if new==reach: break
        reach=new
    assert reach==(1<<n)-1
    return nb

def states(n,r,edges,x):
    nb=neighbors(n,edges)
    full=(1<<n)-1
    A=B=C=0
    for s in range(1<<n):
        dom=0
        for i in range(n):
            if s>>i&1: dom|=nb[i]
        w=x**s.bit_count()
        if dom==full:
            if s>>r&1: A+=w
            else: B+=w
        elif dom==full^(1<<r): C+=w
    return A,B,C

def build():
    edges=[]
    offset=1
    for mult,n,r,e in GADGETS:
        for _ in range(mult):
            edges.extend((offset+i,offset+j) for i,j in e)
            edges.append((0,offset+r))
            offset+=n
    return offset,edges

x=-6
ds=[]; ts=[]; bs=[]
for mult,n,r,e in GADGETS:
    a,b,c=states(n,r,e,x)
    ds += [a+b]*mult
    ts += [a+b+c]*mult
    bs += [b]*mult
    print(mult,n,r,(a,b,c),Fraction(a+b,a+b+c))
ratio=Fraction(prod(ds),prod(ts))
n,edges=build()
neighbors(n,edges)
value=x*prod(ts)+prod(ds)-prod(bs)
print('vertices',n,'edges',len(edges),'ratio',ratio,'D(G,-6)',value)
assert n==80 and len(edges)==125 and ratio==6 and value==0
