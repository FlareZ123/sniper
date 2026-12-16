#!/usr/bin/env python3
"""Exact finite diagnostics for the 162-vertex all-fields DRS witness."""
from itertools import combinations

def bs_complex(n=3):
    B=[('b',j) for j in range(n)]
    T=[('t',i) for i in range(2*n)]
    U=[('u',i) for i in range(2*n)]
    F=set()
    def f(*a): F.add(tuple(sorted(a)))
    for i in range(2*n):
        j=i%n; k=(i+1)%(2*n)
        f(T[i],T[k],B[j]); f(T[k],B[j],B[(j+1)%n])
        f(T[i],T[k],U[i]); f(T[k],U[i],U[k])
    for j in range(n):
        i=2*j; k=(i+2)%(2*n)
        f(U[i],U[i+1],B[j]); f(U[i+1],U[k],B[j])
        f(U[k],B[j],B[(j+1)%n])
    E={tuple(sorted(e)) for t in F for e in combinations(t,2)}
    return sorted(B+T+U),E,F

def subdiv(K):
    V,E,F=K
    VV=[('v',v) for v in V]+[('m',e) for e in sorted(E)]
    FF=[]
    for f in sorted(F):
        v,w,z=f
        b=[('m',tuple(sorted((z,v)))),('v',v),
           ('m',tuple(sorted((v,w)))),('v',w),
           ('m',tuple(sorted((w,z)))),('v',z)]
        a=[('a',(f,i)) for i in range(3)]
        VV+=a
        FF.append(tuple(sorted(a)))
        for i in range(3):
            FF += [tuple(sorted(t)) for t in [
                (b[2*i],b[2*i+1],a[i]),
                (b[2*i+1],b[(2*i+2)%6],a[i]),
                (b[(2*i+2)%6],a[i],a[(i+1)%3])]]
    H={x:set() for x in VV}
    for t in FF:
        for x,y in combinations(t,2): H[x].add(y); H[y].add(x)
    for v,w in E:
        m=('m',(v,w))
        H[('v',v)].add(m); H[m].add(('v',v))
        H[('v',w)].add(m); H[m].add(('v',w))
    return H,set(FF)

def unit_pivots(E,F):
    """Integer row additions using +/-1 pivots: full rank over any field."""
    E=sorted(E); F=sorted(F)
    ix={e:i for i,e in enumerate(E)}
    M=[{} for _ in E]
    for j,(x,y,z) in enumerate(F):
        for e,c in [((y,z),1),((x,z),-1),((x,y),1)]:
            M[ix[e]][j]=c
    row_used=set(); col_used=set(); piv=0
    while True:
        t=next(((r,c) for r,row in enumerate(M) if r not in row_used
                for c,a in row.items() if c not in col_used and abs(a)==1),None)
        if t is None: break
        r,c=t; d=M[r][c]
        row_used.add(r); col_used.add(c); piv+=1
        for s,row in enumerate(M):
            if s in row_used or c not in row: continue
            k=row[c]*d
            for j,a in M[r].items():
                if j in col_used and j!=c: continue
                q=row.get(j,0)-k*a
                if q: row[j]=q
                else: row.pop(j,None)
        assert all(c not in row for s,row in enumerate(M) if s not in row_used)
    return piv,len(F)

K=bs_complex()
V0,E0,F0=K
assert (len(V0),len(E0),len(F0))==(15,48,33)
H,F=subdiv(K)
V=sorted(H)
E={(x,y) for x,y in combinations(V,2) if y in H[x]}
assert (len(V),len(E),len(F))==(162,492,330)
assert all(x not in H[x] and all(x in H[y] for y in H[x]) for x in V)
assert all(all(d in H[c] for c,d in combinations(H[x]&H[y],2))
           for x,y in combinations(V,2) if y not in H[x])
CL={(x,y,z) for x,y in E for z in H[x]&H[y] if y<z}
assert CL==F and all(not H[x]&H[y]&H[z] for x,y,z in F)
assert unit_pivots(E0,F0)==(33,33)
assert unit_pivots(E,F)==(330,330)
print("PASS",len(V),len(E),len(F),"full integer unit pivots 33 and 330")
