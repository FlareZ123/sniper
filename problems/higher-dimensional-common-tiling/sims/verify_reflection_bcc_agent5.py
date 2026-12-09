#!/usr/bin/env python3
"""Independent exact controls for Agent5 reflection caps and parity-sheet theorem."""
import itertools

def add(p,q): return tuple(a+b for a,b in zip(p,q))
def sub(p,q): return tuple(a-b for a,b in zip(p,q))

def tiles(S,d):
    S=set(S)
    for p in sorted(S,key=lambda p:sum(a*b for a,b in zip(p,d))):
        if p not in S: continue
        q=add(p,d)
        if q not in S: return False
        S.remove(p); S.remove(q)
    return not S

def ds(b,c): return ((1,0,0),(0,1,0),(0,0,1),(1,b,0),(0,c,1))
def check(S,b,c):
    assert S and all(tiles(S,d) for d in ds(b,c))

def quarter():
    D={(0,0):[0,1],(0,1):[0,1,4,5],(1,0):[0,1,2,3],(1,1):list(range(8))}
    A={(x,y,z) for (x,z),ys in D.items() for y in ys}
    assert len(A)==18
    S=A|{(2-x,y+2*(1-x),z) for x,y,z in A}
    S|={(x,y+4*(1-z),2-z) for x,y,z in S}
    assert len(S)==32
    check(S,2,4)
    print("quarter: 18 -> 32 PASS")

def cap():
    D={
        (0,0):[0,1],(0,1):list(range(4)),(0,2):[2,3],
        (1,0):[0,1,4,5,8,9],(1,1):list(range(12)),(1,2):[2,3,6,7,10,11],
        (2,0):[-12,-11,4,5,8,9,12,13],
        (2,1):list(range(-12,-8))+list(range(4,16)),
        (2,2):[-10,-9,6,7,10,11,14,15],
        (3,0):[-12,-11,-8,-7,8,9,12,13],
        (3,1):list(range(-12,-4))+list(range(8,16)),
        (3,2):[-10,-9,-6,-5,10,11,14,15],
    }
    C={(x,y,z) for (z,x),ys in D.items() for y in ys}
    A={(x,y) for x,y,z in C if z==3}
    assert len(C)==96 and len(A)==32 and {(2-x,3-y) for x,y in A}==A
    for m in range(6):
        S={(x,y,z) for x,y,z in C if z<3}
        S|={(x,y,z) for x,y in A for z in range(3,5+2*m)}
        S|={(2-x,3-y,7+2*m-z) for x,y,z in C if z<3}
        assert len(S)==192+64*m
        check(S,2,4)
    print("constant transverse tail: 192+64*m, m=0..5 PASS")

V=tuple((1,s,t) for s,t in itertools.product((-1,1),repeat=2))
D=[tuple((v-1)//2 for v in x) for x in V]
def opp(d): return tuple(-1-x for x in d)
def candidates(A):
    return set.intersection(*[{add(a,d) for a in A}|{add(a,opp(d)) for a in A} for d in D])
def runs(A):
    for v,d in zip(V,D):
        for p in A:
            if sub(p,v) in A: continue
            L=[add(p,opp(d))]
            while p in A:
                L.append(add(p,d)); p=add(p,v)
            yield L

def sheet(S):
    A=set();B=set()
    for x,y,z in S:
        p=(x+z,x-z,2*y-x-z);s=p[0]%2
        assert all(t%2==s for t in p)
        (B if s else A).add(tuple((t-s)//2 for t in p))
    return A,B

def bcc():
    rows=((12,30,27,15,6,0,0,0),(12,30,63,63,30,12,0,0),
          (0,24,60,54,30,12,0,0),(0,24,24,102,102,24,24,0),
          (0,0,48,120,108,60,24,0),(0,0,48,120,252,252,120,48),
          (0,0,0,96,240,216,120,48))
    S={(i-k,j-k,j) for i,row in enumerate(rows) for j,m in enumerate(row)
       for k in range(8) if m>>k&1}
    assert len(S)==128 and all(tiles(S,d) for d in ds(1,1) if d!=(0,1,0))
    A,B=sheet(S);y=(0,0,1)
    assert len(A)==len(B)==64 and tiles(A,y) and not tiles(B,y)
    C=candidates(A);R=list(runs(A))
    assert len(C)==76 and len(R)==176
    assert B<=C and all(sum(p in B for p in L)==len(L)-1 for L in R)
    C={p for p in C if add(p,y) in C or sub(p,y) in C}
    assert len(C)==68
    assert sum(sum(p not in C for p in L)>1 for L in R)==32
    assert sum(max(0,sum(p not in C for p in L)-1) for L in R)==32
    sets=[{i for i in range(4) if m>>i&1} for m in range(1,16)]
    n=0
    for a,b,c in itertools.product(sets,repeat=3):
        A=set(itertools.product(a,b,c));C=candidates(A)
        assert any(sum(p not in C for p in L)>=2 for L in runs(A))
        n+=1
    assert n==3375
    print("fixed sheet: 32 forbidden run constraints; 3375 Cartesian products PASS")

if __name__=="__main__":
    quarter();cap();bcc()
