"""Exact witness: 4 three-flats + 15 planes in AG(5,3), size 19.
All coordinates are ordered (t,x,y,u,v); Python standard library only.
"""
from itertools import product, combinations

q=3
P=list(product(range(q), repeat=5))

def add(a,b): return tuple((x+y)%3 for x,y in zip(a,b))
def sub(a,b): return tuple((x-y)%3 for x,y in zip(a,b))
def mul(k,a): return tuple(k*x%3 for x in a)

def blocks():
    B=[]
    for h in (1,2): B.append(frozenset(p for p in P if p[1]==0 and p[2]==h))
    for h in (1,2): B.append(frozenset(p for p in P if p[0]==2 and p[1]==h))
    for t in (0,1):
        k=4-t # v when t=0, u when t=1
        for m in range(3):
            B.append(frozenset(p for p in P if p[0]==t and p[2]==m*p[1]%3 and p[k]==m*(2*p[1]+1)%3))
        for h in (1,2): B.append(frozenset(p for p in P if p[0]==t and p[1]==1 and p[k]==h))
        for h in (1,2): B.append(frozenset(p for p in P if p[0]==t and p[1]==2 and p[k]==(p[2]+h)%3))
    B.append(frozenset(p for p in P if p[0]==2 and p[1]==0 and p[2]==0))
    return B

def hull(points):
    p=next(iter(points))
    V={ (0,)*5 }
    for x in points:
        v=sub(x,p)
        if v not in V:
            V={add(w,mul(k,v)) for w in V for k in range(3)}
            if len(V)==243: return frozenset(P)
    return frozenset(add(p,v) for v in V)

def closed_hull(points,B):
    H=hull(points)
    steps=0
    while len(H)<243:
        K=hull(set().union(*(b for b in B if b&H)))
        if K==H: return H,steps
        H=K; steps+=1
    return H,steps

def check():
    B=blocks()
    assert len(B)==19 and [len(b) for b in B]==[27]*4+[9]*15
    assert sum(map(len,B))==243 and len(set().union(*B))==243
    assert all(hull(b)==b for b in B)
    D=[{sub(x,next(iter(b))) for x in b} for b in B]
    assert set.intersection(*D)=={(0,)*5}
    maxima=0; hist={}
    for a,b in combinations(B,2):
        H,s=closed_hull(a|b,B)
        assert len(H)==243
        maxima=max(maxima,s); hist[s]=hist.get(s,0)+1
    print('PASS 243 points; 4 three-flats, 15 planes; tight; 171 pair closures full')
    print('closure extra-round counts',hist,'max',maxima)

if __name__=='__main__': check()
