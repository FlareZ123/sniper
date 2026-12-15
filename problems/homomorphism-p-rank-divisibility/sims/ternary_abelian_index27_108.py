#!/usr/bin/env python3
"""Exact F3 checks of the canonical quotient computations, not a group proof."""
from itertools import product, combinations

def add(a,b): return tuple((x+y)%3 for x,y in zip(a,b))
def sc(k,a): return tuple(k*x%3 for x in a)
def sub(a,b): return add(a,sc(-1,b))
def unit(n,i): return tuple(int(i==j) for j in range(n))
def rank(vs,n):
    a=[list(v) for v in vs]; k=0
    for j in range(n):
        p=next((i for i in range(k,len(a)) if a[i][j]),None)
        if p is None: continue
        a[k],a[p]=a[p],a[k]
        a[k]=[x*pow(a[k][j],-1,3)%3 for x in a[k]]
        for i in range(len(a)):
            if i!=k and a[i][j]:
                z=a[i][j]; a[i]=[(x-z*y)%3 for x,y in zip(a[i],a[k])]
        k+=1
    return k
def span(vs,w):
    return rank(vs,len(w))==rank(vs+[w],len(w))
def wedge(a,b):
    return tuple((a[i]*b[j]-a[j]*b[i])%3 for i,j in combinations(range(len(a)),2))
def lin(cols,x):
    return tuple(sum(c[j]*z for c,z in zip(cols,x))%3 for j in range(len(cols[0])))
def qw(T,V):
    n=len(T); E=[unit(n,i) for i in range(n)]
    pairs=list(combinations(range(n),2)); B=[wedge(T[i],T[j]) for i,j in pairs]
    S=[wedge(a,b) for vv in V for a,b in combinations(vv,2)]
    J=[sub(x,unit(len(B),i)) for i,x in enumerate(B)]
    return E,S,J
def check():
    count=0
    # r=3: any trivial target kills the fixed-vector brackets.
    E=[unit(3,i) for i in range(3)]
    _,S,J=qw(E[1:]+E[:1],[[],[],[]])
    s=(1,1,1)
    for e in E:
        assert span(S+J,wedge(s,e)); count+=1
    # r=4, type (2,2). v0,v1,v2 in each plane.
    E=[unit(4,i) for i in range(4)]
    X=[E[0],E[1],sc(-1,add(E[0],E[1]))]
    Y=[E[2],E[3],sc(-1,add(E[2],E[3]))]
    _,S,J=qw([X[1],X[2],Y[1],Y[2]],[[X[i],Y[i]] for i in range(3)])
    assert rank(S,6)==3
    for z in J:
        assert span(S,z); count+=1
    # r=5: sum-zero X + cyclic Y.
    E=[unit(5,i) for i in range(5)]
    X=[E[0],E[1],sc(-1,add(E[0],E[1]))]; Y=E[2:]
    _,S,J=qw([X[1],X[2],Y[1],Y[2],Y[0]],
             [[X[i]]+[Y[j] for j in range(3) if j!=i] for i in range(3)])
    assert rank(S,10)==9
    for e in E:
        for y in Y:
            assert span(S,wedge(e,y)); count+=1
    for z in J:
        assert span(S,z); count+=1
    # r=6: full module.
    E=[unit(6,i) for i in range(6)]
    V=[[e for i,e in enumerate(E) if i//2!=j] for j in range(3)]
    _,S,J=qw(E[2:]+E[:2],V)
    assert rank(S,15)==15; count+=1
    # r=4, type (3,1), all three mixing parameters.
    E=[unit(4,i) for i in range(4)]; w=E[3]; s=(1,1,1,0)
    d=[wedge(E[i],w) for i in range(3)]
    for b in range(3):
        _,S,J=qw([E[1],E[2],E[0],w],
                 [[E[(j+1)%3],sub(E[(j+2)%3],sc(b,w))] for j in range(3)])
        assert rank(S,6)==3 and rank(S+d,6)==6
        # The target is a cyclic module of dimension at most two, kills J^2d0.
        rel=add(add(d[0],d[1]),d[2])
        for i in range(3):
            z=wedge(s,E[i])
            assert span(S,sub(z,sc(b,sub(d[(i-1)%3],d[i]))))
            assert span(S+[rel],lin(J,z)); count+=2
        assert span(S,sub(wedge(s,w),rel))
        assert span(S+[rel],wedge(s,w)); count+=2
    # Jacobi + norm determinant and exact nondegeneracy condition.
    n=0
    for b,c,r0,r1,r2 in product(range(3),repeat=5):
        if (r0+r1+r2)%3 or (b*c+r2-r1)%3: continue
        det=(r1*(r1-b*c)-r0*(r2-b*c))%3
        assert det==-(r1-r2)**2%3
        assert bool(det)==bool(b*c%3)
        n+=1
    print(f"PASS: {count} canonical wedge checks, {n} Jacobi/norm determinant cases")
if __name__=="__main__": check()
