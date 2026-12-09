#!/usr/bin/env python3
"""Exact integer verifier for clique-attachment exclusions (Issue #587)."""
from itertools import combinations, combinations_with_replacement
from math import comb
from functools import lru_cache

# Z[x]/(x^4+3*x^2+1), y=1+x, 5/y=4-4*x+x*x-x*x*x.
def X(v):
    a,b,c,d=v
    return (-d,a,b-3*d,c)

def add(v,w):
    return tuple(a+b for a,b in zip(v,w))

def mul(v,w):
    out=(0,0,0,0)
    for c in w:
        out=add(out,tuple(c*a for a in v))
        v=X(v)
    return out

def dot(v,w):
    return sum(a*b for a,b in zip(v,w))

@lru_cache(None)
def clique_shapes(p):
    """All connected labeled p-vertex graphs; return their nonsingleton cliques."""
    edges=list(combinations(range(p),2))
    out=[]
    for mask in range(1<<len(edges)):
        E={e for j,e in enumerate(edges) if mask>>j&1}
        S={0}
        while True:
            T=S|{v for u,v in E if u in S}|{u for u,v in E if v in S}
            if T==S:break
            S=T
        if len(S)!=p:continue
        out.append(tuple(C for j in range(2,p+1) for C in combinations(range(p),j)
                         if all(e in E for e in combinations(C,2))))
    return tuple(out)

def relaxed(R,k,m,L):
    """For every atom of size p<=k and r<=R, show m*L(atom)+p*L(1)>0."""
    B=[(1,0,0,0)]
    for d in range(R):B.append(mul(B[-1],(4,-4,1,-1)))
    F={}
    for j in range(1,k+1):
        for d in range(1,R+1):
            v=B[d]
            for _ in range(j):v=X(v)
            F[j,d]=dot(L,v)*5**(R-d)
    # minima for each clique deficit interval, scaled by the same 5**R.
    I={(j,a,b):min(F[j,d] for d in range(a,b+1))
       for j in range(2,k+1) for a in range(j,R+1) for b in range(a,R+1)}
    minimum=None;cases=0
    for p in range(1,k+1):
        for ds in combinations_with_replacement(range(1,R+1),p):
            base=sum(F[1,d] for d in ds)
            A={}
            for j in range(2,p+1):
                for C in combinations(range(p),j):
                    lo=max(j,max(ds[i] for i in C));hi=min(R,sum(ds[i] for i in C))
                    if lo<=hi:A[C]=I[j,lo,hi]
            for cs in clique_shapes(p):
                if any(C not in A for C in cs):continue # impossible interval
                slack=m*(base+sum(A[C] for C in cs))+p*L[0]*5**R
                minimum=slack if minimum is None else min(minimum,slack)
                cases+=1
    assert minimum is not None and minimum>0,(R,k,m,L,minimum)
    return cases,minimum

# L0=10**6. The remaining entries are fixed rational numerators, not solver outputs at replay.
K4={4:(-229391,-2516129,0),5:(196970,0,0),6:(-82763,-724014,0),
    7:(-276828,-1226300,0),8:(-507003,-1887955,36415),
    9:(-162537,-1939859,381426),10:(-235190,-2045815,300478),
    11:(-238919,-2070388,326569),12:(-257811,-2115835,333804),
    13:(-198866,-2039619,414887)}
K3={4:(-357542,-2804469,0),5:(44944,0,0),6:(-94530,-400425,0),
    7:(-319055,-1045030,0),8:(-236519,-2224061,0),
    9:(-1184994,-2689092,2271250),10:(-743411,-2216473,1778488),
    11:(-1082652,-2468742,2456970)}

def exact_atoms(r):
    """All one-, two-, three-vertex atoms in the unnormalized integral basis."""
    Y=[(1,0,0,0)]
    for i in range(r):Y.append(add(Y[-1],X(Y[-1])))
    U=list(map(X,Y)); V=list(map(X,U)); W=list(map(X,V))
    out={(1,U[a]) for a in range(r)}
    for a in range(r):
        for b in range(a,r):
            for c in range(max(0,a+b-r),min(a,r-2)+1):
                out.add((2,add(add(U[a],U[b]),V[c])))
    # eight Venn regions of three neighbor sets padded to a clique of size r
    for cuts in combinations(range(r+7),7):
        w=[b-a-1 for a,b in zip((-1,)+cuts,cuts+(r+7,))]
        a=w[1]+w[3]+w[5]+w[7]; b=w[2]+w[3]+w[6]+w[7]; c=w[4]+w[5]+w[6]+w[7]
        ab=w[3]+w[7]; ac=w[5]+w[7]; bc=w[6]+w[7]; abc=w[7]
        if max(a,b,c)>=r or max(ab,bc)>r-2:continue
        z=add(add(add(U[a],U[b]),U[c]),add(V[ab],V[bc]))
        out.add((3,z)) # path 0--1--2
        if ac<=r-2 and abc<=r-3:
            out.add((3,add(z,add(V[ac],W[abc])))) # triangle
    return Y[r],out

def sharp_slack(r,m,w,T,Y0,minpos):
    Y,atoms=exact_atoms(r)
    assert dot(w,Y)==Y0
    S=[dot(w,v)+T*c for c,v in atoms]
    assert min(S)==0 and min(s for s in S if s>0)==minpos
    budget=m*T-Y0
    # For <=m vertices, a solution requires a nonnegative sum of slacks; when
    # budget<T, all smaller costs give negative budget. At cost m, a positive
    # budget smaller than every positive slack is impossible.
    assert 0<budget<min(T,minpos)
    return len(atoms),budget

def main():
    total=0
    for r,L in K4.items():
        z=relaxed(r,4,27-r,(10**6,)+L);total+=z[0];print('K4',r,*z)
    z=relaxed(27,4,13,(10**6,-199538,-2042691,417447));total+=z[0];print('K4 r>=14',*z)
    for r,L in K3.items():
        z=relaxed(r,3,41-r,(10**6,)+L);total+=z[0];print('K3',r,*z)
    z=relaxed(41,3,27,(10**6,-707246,-2249992,1706159));total+=z[0];print('K3 r>=14',*z)
    print('K3 r=12',*sharp_slack(12,29,(2393154,-308223,-959523,237054),2870720,83144730,152700))
    print('K3 r=13',*sharp_slack(13,28,(9553878,2375190,-3879603,-906114),14984785,419279640,528750))
    print('PASS relaxed cases',total)
if __name__=='__main__':main()
