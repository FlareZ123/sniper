#!/usr/bin/env python3
"""Exact rational certificate for every nonsaturating six-rank top class.
Run next to top5_exact_agent36.py. No LP libraries; witness search on finite grids.
"""
from fractions import Fraction as F
from itertools import combinations, permutations
from collections import Counter
from functools import lru_cache
import top5_exact_agent36 as base

# Each exceptional necessary row is certified by a nonnegative integer
# combination of the lexicographically sorted symbolic top inequalities.
FARKAS = {
    ('446666466666666666666','123456 123466 333666'):
        [((-2,0,0,1,-1,-2,0),[(3,2),(6,1),(18,1),(42,1),(47,1)])],
    ('446666466666666666666','123456 333666'):
        [((-2,0,1,-3,0),[(3,2),(5,1),(14,1),(22,1),(43,1)])],
    ('555666556665666666666','123456 133456 444466'):
        [((-2,0,0,1,-2,-2,0),[(4,2),(11,2),(13,1),(47,1),(51,1)])],
    ('555666556665666666666','123456 223456 444466'):
        [((-2,0,0,1,-2,-2,0),[(5,2),(10,2),(13,1),(47,1),(51,1)])],
    ('555666556665666666666','123456 444466'):
        [((-2,0,1,-4,0),[(4,2),(9,2),(11,1),(23,1),(47,1)])],
    ('556666566666666666666','123456 123556 333666'):
        [((-2,0,0,1,-1,-2,0),[(3,2),(6,1),(16,1),(29,1),(50,1)])],
    ('556666566666666666666','123456 333666'):
        [((-2,0,1,-3,0),[(3,2),(5,1),(12,1),(22,1),(43,1)])],
    ('556666566666666666666','123456 334466 344466 444466'):
        [((-4,0,1,2,0,0,0,-2,0),[(3,2),(7,1),(30,1),(46,2),(62,1)]),
         ((-2,0,1,0,0,-2,0,0,0),[(5,2),(7,1),(53,1),(60,1)])],
    ('556666566666666666666','123456 344466 444466'):
        [((-4,0,3,0,0,-2,0),[(3,2),(6,1),(38,2),(45,1),(51,1)]),
         ((-2,0,1,0,-2,0,0),[(4,2),(6,1),(45,1),(51,1)])],
}

lin=base.lin; unit=base.unit; dot=base.dot; mul=base.mul; fmt=base.fmt

def rank(A):
    if not A:return 0
    A=[list(map(F,r)) for r in A]; d=len(A[0]); n=len(A); r=0
    for j in range(d):
        p=next((i for i in range(r,n) if A[i][j]),None)
        if p is None:continue
        A[r],A[p]=A[p],A[r];v=A[r][j];A[r]=[x/v for x in A[r]]
        for i in range(r+1,n):
            if A[i][j]:v=A[i][j];A[i]=[x-v*y for x,y in zip(A[i],A[r])]
        r+=1
        if r==n:return r
    return r

def endpoint_basis(h):
    N=2*h+3; E=[unit(N,i) for i in range(N)]
    return E[0],E[1:h+2],E[h+2:]

def affine_rows(C,d):
    h=len(C)-1;c,L,U=endpoint_basis(h)
    rows=[lin((1,L[t+1]),(-1,U[t]),(-d,c)) for t in range(h)]
    for i in range(h+1):
        for j in range(i,h+1):
            k=C.index(mul(C[i],C[j]))
            if k<h:rows.append(lin((1,L[k+1]),(-1,U[i]),(-1,U[j]),(1-d,c)))
    return rows

def transform(R,d):
    # y' = d*y-(d-1); replace all endpoints, including artificial zero=1.
    return (d*R[0]+(d-1)*sum(R[1:]),)+tuple(R[1:])

@lru_cache(None)
def vertices(C,extra=()):
    # Coordinates (c,w_0,...,w_h,g_0,...,g_(h-1)), all nonnegative,
    # with U_h=(h+1)c+sum(w)+sum(g)=1. Start from this simplex.
    h=len(C)-1; d=2*h+2; E=[unit(d,i) for i in range(d)]
    c=E[0];L=[c];U=[]
    for t in range(h+1):
        U.append(lin((1,L[t]),(1,E[1+t])))
        if t<h:L.append(lin((1,U[t]),(1,c),(1,E[h+2+t])))
    N=U[-1]; R=[]
    for i in range(h+1):
        for j in range(i,h+1):
            k=C.index(mul(C[i],C[j]))
            R.append(lin((1,L[i]),(1,L[j]),(-1,L[k]),(-1,c)))
            if k<h:R.append(lin((1,L[k+1]),(-1,U[i]),(-1,U[j])))
    for z in extra:
        assert len(z)==2*h+3
        R.append(lin(*zip(z,[c]+L+U)))
    R=sorted(set(r for r in R if any(r)))
    W={tuple(F(v,N[i]) for v in E[i]) for i in range(d)}; seen=list(E)
    # Intersect with one half-space at a time. New vertices arise only on
    # old edges; two vertices form an edge iff common tight normals plus N
    # have rank d-1. This remains true on lower-dimensional faces.
    for r in R:
        H={v:dot(r,v) for v in W}
        pos=[v for v in W if H[v]>0]; neg=[v for v in W if H[v]<0]
        new={v for v in W if H[v]>=0}
        for u in pos:
            for v in neg:
                common=[a for a in seen if dot(a,u)==0 and dot(a,v)==0]
                if len(common)<d-2 or rank([N]+common)<d-1:continue
                z=tuple((H[u]*b-H[v]*a)/(H[u]-H[v]) for a,b in zip(u,v))
                new.add(z)
        W=new;seen.append(r)
        if not W:break
    assert W
    return tuple(sorted((dot(c,v),tuple(dot(l,v) for l in L),tuple(dot(u,v) for u in U)) for v in W))

def cycles(C):
    h=len(C)-1;m=len(C[0]);c,L,U=endpoint_basis(h);W={}
    for i in range(m):
        for j in range(i+1,m):
            t=next((k for k in range(1,h+1) if C[k][i]>=j),h+1)
            W[j,i]=lin((-1,U[t-1]))
            if t<=h:W[i,j]=lin((1,L[t]),(-1,c))
    ans=set()
    for n in range(2,m+1):
        for S in combinations(range(m),n):
            for T in permutations(S[1:]):
                p=(S[0],)+T; edges=list(zip(p,p[1:]+p[:1]))
                if all(e in W for e in edges):ans.add(lin(*[(1,W[e]) for e in edges]))
    return sorted(ans)

def rowval(R,v):
    c,L,U=v;return dot(R,(c,)+L+U)

def gap_extras(C):
    V=vertices(C);bad=[r for r in cycles(C) if any(rowval(r,v)<0 for v in V)]
    used=[]
    for R in bad:
        if any(rowval(R,v)<0 for v in V):used.append(R);V=vertices(C,tuple(used))
    for i in range(len(used)-1,-1,-1):
        R=used[i];T=used[:i]+used[i+1:];V=vertices(C,tuple(T))
        if all(rowval(R,v)>=0 for v in V):used=T
    return used

def symbolic_rows(a,C):
    m=len(a);h=len(C)-1;c,L,U=endpoint_basis(h);X=[unit(m,i) for i in range(m)]
    Z=(0,)*len(c);rows=[(X[0],lin((2,U[-1])))]
    for i in range(m-1):rows.append((lin((1,X[i+1]),(-1,X[i])),c))
    for i in range(m):
        for j in range(i,m):
            k=a[i][j];rows.append((lin((1,X[i]),(1,X[j]),(-1,X[k])),c))
            if k<m-1:rows.append((lin((1,X[k+1]),(-1,X[i]),(-1,X[j])),Z))
    for t,f in enumerate(C):
        for i,k in enumerate(f):
            rows.append((lin((1,X[i]),(-1,X[k])),lin((1,c),(-1,L[t]))))
            if k<m-1:rows.append((lin((1,X[k+1]),(-1,X[i])),U[t]))
    return sorted(set(rows))

def certified_extras(a,C,key):
    R=symbolic_rows(a,C);E=[]
    for r,cert in FARKAS[key]:
        assert all(w>0 and 0<=i<len(R) for i,w in cert)
        assert all(sum(w*R[i][0][j] for i,w in cert)==0 for j in range(len(a)))
        assert tuple(-sum(w*R[i][1][j] for i,w in cert) for j in range(len(r)))==r
        E.append(r)
    return E

def budget(E):
    B=F(1)
    for r in E:
        h=(len(r)-3)//2
        # Any artificial endpoint is either L0=c or U0=c. Ensure scaling
        # preserves these rows after substituting its constant value 1.
        assert r[0]<=0 and r[1]<=0 and r[h+2]<=0
        a=list(r);a[0]+=a[1];a[1]=0
        k=max(sum(max(0,x) for x in a),sum(max(0,-x) for x in a))
        B*=max(F(1),F(k,2))
    return B

def try_case(a,C,d,E):
    B=budget(E); cap=F(32,d)/B
    V=vertices(C,tuple(affine_rows(C,d)+[transform(r,d) for r in E]));top=F(0)
    for c,L,U in V:
        R=base.top_rows(a,C,c,L,U,cap)
        z=base.grid_witness(R,cap)
        if z is None:return None
        assert all(dot(row,z)>=b for row,b in R)
        top=max(top,d*B*z[-1])
    return len(V),top

def main():
    base.M=6;base.I=tuple(range(6));base.S=(5,)*6
    nt=nc=nv=0;stats=Counter();seen=set();max_top=F(0)
    for s,a in base.monoids():
        if a[0][0]==5:continue
        nt+=1
        for C in base.chains(a):
            nc+=1;key=(s,' '.join(map(fmt,C)))
            for d in (1,2,3):
                out=try_case(a,C,d,[])
                if out is not None:stats['ordinary'+str(d)]+=1;break
            else:
                if key in FARKAS:
                    E=certified_extras(a,C,key);seen.add(key);kind='Farkas'
                else:
                    E=gap_extras(C);kind='gap'
                    assert E
                for d in (1,2,3,4):
                    out=try_case(a,C,d,E)
                    if out is not None:stats[kind+str(d)]+=1;break
                assert out is not None,(s,key,E)
            nv+=out[0];max_top=max(max_top,out[1])
    assert nt==94 and nc==755 and seen==set(FARKAS)
    print('PASS nonsaturating tables',nt,'action chains',nc,'exact endpoint witnesses',nv,
          'strategy counts',dict(sorted(stats.items())),'max scaled top',max_top)

if __name__=='__main__':main()
