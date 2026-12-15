"""Independent exact bridge between the two seven-vertex proofs.
Checks literal shellings, Alexander duality, isomorphism maps and
characteristic polynomials of ordinary signed Hodge matrices.
This verifies the witness, not the finite census completeness.
"""
from itertools import combinations, permutations
from collections import Counter
from functools import reduce
from math import prod

A65 = '0135 1235 0345 0246 1246 0346 1256 2356 1456 3456'
B65 = '1234 0135 1345 0246 2346 0156 0256 2356 1456 3456'
A148 = '0123 0235 0245 0356 0456 1234 1246 1345 1456 2345'
B148 = '0125 0134 0145 0245 0346 1256 1345 2345 2346 2356'


def parse(s): return tuple(tuple(map(int,t)) for t in s.split())
def faceclosure(fs): return {f for t in fs for k in range(len(t)+1) for f in combinations(t,k)}
def faces(fs,k): return sorted({f for t in fs for f in combinations(t,k)})
def image(fs,p): return {tuple(sorted(p[v] for v in t)) for t in fs}
def isomorphism(a,b):
    return next((p for p in permutations(range(7)) if image(a,p)==set(b)),None)


def alex_dual(fs):
    universe=set(range(7)); cl=faceclosure(fs)
    dual={tuple(sorted(universe-set(t))) for k in range(8)
          for t in combinations(range(7),k) if t not in cl}
    facets=tuple(sorted(t for t in dual if not any(set(t)<set(u) for u in dual)))
    return dual, facets


def shelling(fs,order):
    assert sorted(order)==list(range(len(fs)))
    prior=[]; nums=[]
    for i in order:
        t=fs[i]
        if prior:
            shared=faceclosure([t]) & faceclosure(prior)
            tris=tuple(f for f in shared if len(f)==3)
            assert 1<=len(tris)<=3
            assert all(sum(set(f)<=set(u) for u in prior)==1 for f in tris)
            assert faceclosure(tris)==shared
            nums.append(len(tris))
        prior.append(t)
    return nums


def mm(A,B):
    bt=list(zip(*B)); return [[sum(a*b for a,b in zip(row,col)) for col in bt] for row in A]
def gram(D): return mm(list(zip(*D)),D)
def trans(A): return list(zip(*A))
def add(A,B): return [[x+y for x,y in zip(a,b)] for a,b in zip(A,B)]
def zero(n): return [[0]*n for _ in range(n)]
def eye(n): return [[int(i==j) for j in range(n)] for i in range(n)]


def charpoly(A):
    """Integer Faddeev-LeVerrier recurrence, coefficients descending."""
    n=len(A); B=eye(n); c=[1]
    for k in range(1,n+1):
        AB=mm(A,B); ck,r=divmod(-sum(AB[i][i] for i in range(n)),k)
        assert r==0
        c.append(ck)
        for i in range(n): AB[i][i]+=ck
        B=AB
    assert not any(map(any,B))
    return tuple(c)


def hodge(fs):
    ff=[faces(fs,k) for k in range(1,5)]
    d=[None]
    for k in range(1,4):
        idx={f:i for i,f in enumerate(ff[k-1])}
        D=[[0]*len(ff[k]) for _ in ff[k-1]]
        for j,t in enumerate(ff[k]):
            for i in range(k+1): D[idx[t[:i]+t[i+1:]]][j]=(-1)**i
        d.append(D)
    assert not any(map(any,mm(d[1],d[2])))
    assert not any(map(any,mm(d[2],d[3])))
    L=[]
    for k,f in enumerate(ff):
        down=gram(d[k]) if k else zero(len(f))
        up=mm(d[k+1],trans(d[k+1])) if k<3 else zero(len(f))
        L.append(add(down,up))
    return tuple(charpoly(x) for x in L)


def pmul(p,q):
    out=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): out[i+j]+=a*b
    return tuple(out)


def main():
    a,b,c,d=map(parse,(A65,B65,A148,B148))
    for fs,o in [(a,(0,1,2,5,9,7,6,8,4,3)),(b,(0,2,1,4,9,7,8,5,6,3)),
                 (c,(0,1,2,3,4,9,5,7,8,6)),(d,(0,2,1,3,4,6,7,8,9,5))]:
        print('shelling intersection sizes',shelling(fs,o))
        assert tuple(len(faces(fs,k)) for k in range(1,5))==(7,21,25,10)
    maps=[(i,j,isomorphism(s,t)) for i,s in enumerate((a,b)) for j,t in enumerate((c,d))]
    print('A65/B65 to A148/B148 isomorphisms:',maps)
    assert sum(p is not None for _,_,p in maps)==2
    assert isomorphism(a,b) is None
    da,dfa=alex_dual(a)
    assert all(len(t)==4 for t in dfa)
    assert faceclosure(dfa)==da
    p=isomorphism(dfa,b); assert p is not None
    print('Alexander dual of A65 to B65:',p)
    h=[hodge(fs) for fs in (a,b,c,d)]
    for i,j,p in maps:
        if p is not None: assert h[i]==h[j+2]
    assert h[0][0]==h[1][0] and h[0][2]==h[1][2]
    assert h[0][3]!=h[1][3]
    assert reduce(pmul,h[0],(1,))==reduce(pmul,h[1],(1,))
    P=reduce(pmul,[(1,-5),(1,-12,45,-53),(1,-23,209,-948,2223,-2488,992)],(1,))
    Q=reduce(pmul,[(1,-4),(1,-13,52,-62),(1,-23,210,-964,2308,-2650,1060)],(1,))
    assert h[2][3]==Q and h[3][3]==P
    print('top charpolys A148,B148:',Q,P)
    print('PASS literal witness bridge and all characteristic polynomials')

if __name__=='__main__': main()
