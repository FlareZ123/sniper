"""Explicit 34-block partition of AG(5,4): 10 three-flats, 24 planes.
F4 = F2[a]/(a^2+a+1), encodings 0,1,a=2,a+1=3.
Coordinates (t,x,y,u,v) encoded in base 4, t least significant.
"""
from itertools import combinations
Q=4; N=4**5
M=((0,0,0,0),(0,1,2,3),(0,2,3,1),(0,3,1,2))
def digits(p): return tuple((p>>(2*i))&3 for i in range(5))
def encode(xs): return sum(x<<(2*i) for i,x in enumerate(xs))
def sm(a,p): return encode(M[a][x] for x in digits(p))
SM=[[sm(a,p) for p in range(N)] for a in range(4)]
P=[digits(p) for p in range(N)]

def blocks():
    B=[]
    def push(pred): B.append(frozenset(p for p,coords in enumerate(P) if pred(*coords)))
    push(lambda t,x,y,u,v: x==2 and y==2)
    push(lambda t,x,y,u,v: x==3 and y==2^t)
    push(lambda t,x,y,u,v: x==2^t and y==3^t)
    push(lambda t,x,y,u,v: x==3^t and y==3)
    for z,b in ((2,1),(3,3)):
        for c in range(4):
            if c!=b: push(lambda t,x,y,u,v,z=z,c=c:t==z and y==M[z][x]^c)
    for z in (0,1):
        for c in (0,1):
            for h in (0,1): push(lambda t,x,y,u,v,z=z,c=c,h=h:t==z and y==c and (v if z==0 else u)==x^h)
        for c in (0,1):
            for h in (0,1): push(lambda t,x,y,u,v,z=z,c=c,h=h:t==z and x==c and (v if z==0 else u)==y^2^h)
        for c in (2,3):
            for h in (0,1): push(lambda t,x,y,u,v,z=z,c=c,h=h:t==z and x^y==c and (v if z==0 else u)==x^2^h)
    return B

def hull(A):
    p=next(iter(A)); W={0}
    for a in A:
        v=a^p
        if v not in W:
            W={w^SM[c][v] for w in W for c in range(4)}
            if len(W)==N:return frozenset(range(N))
    return frozenset(w^p for w in W)

def check():
    B=blocks();assert len(B)==34 and [len(b) for b in B]==[64]*10+[16]*24
    assert sum(map(len,B))==N and len(set().union(*B))==N
    assert all(hull(b)==b for b in B)
    assert set.intersection(*[{p^next(iter(b)) for p in b} for b in B])=={0}
    owner={p:i for i,b in enumerate(B) for p in b}
    hist={}
    for a,b in combinations(B,2):
        H=hull(a|b);steps=0
        while len(H)<N:
            K=hull(set().union(*(B[i] for i in {owner[p] for p in H})))
            assert K!=H, 'proper closed flat'
            H=K;steps+=1
        hist[steps]=hist.get(steps,0)+1
    print('PASS 1024 points; 10 three-flats + 24 planes; affine, disjoint, tight, 561 pair closures full')
    print('closure extra-round counts',hist)

if __name__=='__main__':check()
