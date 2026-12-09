#!/usr/bin/env python3
"""Exact A3 graph-ring Smith checker: cubic bipartite core census (Agent57)."""
from itertools import combinations, permutations
from collections import Counter, deque
import sympy as sp
from sympy.matrices.normalforms import smith_normal_form

def exponents(n,d):
    if n==0:
        if d==0: yield ()
    elif 0<=d<=2*n:
        for i in range(max(0,d-2*(n-1)),min(2,d)+1):
            for a in exponents(n-1,d-i):
                yield (i,)+a

def add_scaled(v, w, scale):
    for i, a in w.items():
        b = v.get(i, 0) + scale * a
        if b:
            v[i] = b
        else:
            v.pop(i, None)

def quotient_smith_fast(nrows, relations):
    pivots={}
    order={}
    pending=deque(relations)
    residual=[]
    while pending:
        v=pending.popleft()
        while True:
            i=min((i for i in v if i in pivots), key=order.__getitem__, default=None)
            if i is None: break
            add_scaled(v,pivots[i],-v[i])
        if not v: continue
        i=next((i for i,c in v.items() if abs(c)==1),None)
        if i is None:
            residual.append(v);continue
        if v[i]==-1: v={j:-c for j,c in v.items()}
        order[i]=len(order)
        pivots[i]=v
        newres=[]
        for w in residual:
            if i in w: pending.append(w)
            else: newres.append(w)
        residual=newres
    rank=len(pivots)
    primary=Counter()
    if residual:
        rows=sorted(set().union(*(v.keys() for v in residual)))
        pos={i:k for k,i in enumerate(rows)}
        a=[[0]*len(residual) for _ in rows]
        for j,v in enumerate(residual):
            for i,c in v.items(): a[pos[i]][j]=c
        from sympy.matrices.normalforms import smith_normal_form
        D=smith_normal_form(sp.Matrix(a),domain=sp.ZZ)
        for i in range(min(D.shape)):
            q=abs(int(D[i,i]))
            if q:
                rank+=1
                for p,k in sp.factorint(q).items(): primary[int(p)**int(k)]+=1
    return nrows-rank,primary

def literal_grade_fast(n,E,d):
    basis=list(exponents(n,d));idx={a:i for i,a in enumerate(basis)}
    rel=[]
    if d>=2:
        for a in exponents(n,d-2):
            for i,j in E:
                v={}
                for u,w in [(2,0),(1,1),(0,2)]:
                    if a[i]+u<=2 and a[j]+w<=2:
                        b=list(a);b[i]+=u;b[j]+=w
                        k=idx[tuple(b)];v[k]=v.get(k,0)+1
                if v: rel.append(v)
    return quotient_smith_fast(len(basis),rel),len(basis),len(rel)

def orbit_families(a):
    N=[s for r in range(3,a) for s in combinations(range(a),r)]
    idx={s:i for i,s in enumerate(N)}
    perms=[[idx[tuple(sorted(p[i] for i in s))] for s in N]
           for p in permutations(range(a))]
    seen=set()
    out=[]
    for mask in range(1<<len(N)):
        if mask in seen:
            continue
        inds=[i for i in range(len(N)) if mask>>i&1]
        seen.update(sum(1<<p[i] for i in inds) for p in perms)
        E=[N[i] for i in inds]
        if all(sum(j in s for s in E)>=3 for j in range(a)):
            out.append((a,mask,E))
    assert seen==set(range(1<<len(N)))
    return out

def chrom3(a, N):
    from itertools import product
    return sum(sp.prod(3-len({colors[i] for i in s}) for s in N)
               for colors in product(range(3), repeat=a))

def profile(a,N):
    n=a+len(N)
    E=[(i,a+j) for j,s in enumerate(N) for i in s]
    F=[];T={}
    for d in range(2*n+1):
        (r,t),_,_=literal_grade_fast(n,E,d)
        if not r and not t: break # graded ring generated in degree one
        F.append(r)
        if t:T[d]=dict(t)
    return dict(a=a,N=N,free=F,torsion=T,chi3=int(chrom3(a,N)),
                flat=(not T and sum(F)==chrom3(a,N)))

def main():
    import json
    small4=orbit_families(4)
    assert len(small4)==1 and len(small4[0][2])==4
    a,mask,N=small4[0]
    q=profile(a,N)
    assert q["flat"] and q["free"]==[1,8,24,35,30,14,2] and q["chi3"]==114
    print(json.dumps(q),flush=True)
    candidates=[(a,mask,N) for a,mask,N in orbit_families(5) if len(N)==5]
    assert len(candidates)==18
    for a,mask,N in candidates:
        q=profile(a,N)
        q["mask"]=mask
        print(json.dumps(q),flush=True)
if __name__=="__main__":
    main()
