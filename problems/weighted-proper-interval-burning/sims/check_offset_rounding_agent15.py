#!/usr/bin/env python3
"""Exact rational diagnostics for boundary-offset rounding and mass compression.
Run Python 3 (stdlib only). Fixed seed. Not a premise of the analytic theorem.
"""
from fractions import Fraction as Q
from collections import defaultdict
from math import isqrt, ceil
import random

rng = random.Random(151206)
STATS = defaultdict(int)

def normalize(entries):
    out = defaultdict(Q)
    for p,w in entries:
        out[p] += w
    return {p:w for p,w in out.items() if w}

def boundaries(p):
    return set(p[1:-1])

def count(p):
    return len(p)-1

def load(p,d,R):
    return tuple(sum(d[a,b]>=r for a,b in zip(p,p[1:])) for r in range(R))

def demand(n):
    # Hereditary interval demand, not merely an additive distance instance.
    d = {(i,i+1):0 for i in range(n)}
    for s in range(2,n+1):
        for a in range(n-s+1):
            b = a+s
            d[a,b] = max(d[a+1,b], d[a,b-1], rng.randrange(0,21))
    return d

def average(blocks,d,R):
    f = [Q(0)]*R
    for a,b,dist in blocks:
        assert sum(dist.values())==1
        for p,w in dist.items():
            assert p[0]==a and p[-1]==b
            for r,x in enumerate(load(p,d,R)):
                f[r] += w*x
    return tuple(f)

def union_atoms(block):
    a,b,dist=block
    return tuple(sorted({a,b}.union(*(boundaries(p) for p in dist))))

def restrict(p,a,b):
    return (a,)+tuple(x for x in p if a<x<b)+(b,)

def split(block,cuts):
    a,b,dist=block
    ends=(a,)+tuple(cuts)+(b,)
    return [(u,v,normalize((restrict(p,u,v),w) for p,w in dist.items()))
            for u,v in zip(ends,ends[1:])]

def split_cost(block,cuts):
    a,b,dist=block
    return sum(w*len(set(cuts)-boundaries(p)) for p,w in dist.items())

def null_direction(columns):
    # Rational elimination of rows of the column matrix. Return a nonzero
    # null vector, or None if columns are linearly independent.
    n=len(columns)
    rows=[list(map(Q,x)) for x in zip(*columns)]
    piv=[]; i=0
    for j in range(n):
        z=next((z for z in range(i,len(rows)) if rows[z][j]),None)
        if z is None: continue
        rows[i],rows[z]=rows[z],rows[i]
        v=rows[i][j]; rows[i]=[x/v for x in rows[i]]
        for h in range(len(rows)):
            if h!=i and rows[h][j]:
                v=rows[h][j];rows[h]=[x-v*y for x,y in zip(rows[h],rows[i])]
        piv.append(j); i+=1
        if i==len(rows):break
    if len(piv)==n:return None
    free=next(j for j in range(n) if j not in piv)
    v=[Q(0)]*n;v[free]=1
    for i,j in enumerate(piv):v[j]=-rows[i][free]
    return v

def sparse(blocks,d,R,m):
    f=average(blocks,d,R)
    w=f[0]/m
    reps={}
    for r,x in enumerate(f):
        if x>0:reps.setdefault(ceil(x/w),r)
    rs=list(reps.values());assert len(rs)<=m
    entries=[];weights=[];cols=[]
    P=len(blocks)
    for i,(a,b,dist) in enumerate(blocks):
        for p,x in dist.items():
            v=load(p,d,R)
            cols.append(tuple(int(i==j) for j in range(P))+tuple(v[r] for r in rs))
            entries.append((i,p));weights.append(x)
    while True:
        v=null_direction(cols)
        if v is None:break
        assert any(z<0 for z in v) and any(z>0 for z in v)
        step=min(x/(-z) for x,z in zip(weights,v) if z<0)
        keep=[(e,x+step*z,c) for e,x,z,c in zip(entries,weights,v,cols) if x+step*z]
        entries,weights,cols=map(list,zip(*keep));STATS['pivots']+=1
    out=[]
    for i,(a,b,_) in enumerate(blocks):
        out.append((a,b,{p:w0 for (j,p),w0 in zip(entries,weights) if j==i}))
    g=average(out,d,R)
    assert all(f[r]==g[r] for r in rs)
    assert all(g[r]<=f[r]+w for r in range(R))
    assert all(g[r]==0 for r in range(R) if f[r]==0)
    assert sum(len(dist)-1 for _,_,dist in out)<=m
    STATS['sparse_steps']+=1
    return out,w

def offset_round(blocks,d,R):
    fixed=[]; cur=list(blocks); total=Q(0); first=average(cur,d,R)
    F0=sum(count(union_atoms(x)) for x in cur if len(x[2])>1)
    while cur:
        fixed.extend(x for x in cur if len(x[2])==1)
        cur=[x for x in cur if len(x[2])>1]
        if not cur:break
        F=sum(count(union_atoms(x)) for x in cur)
        f=average(cur,d,R);M=f[0]
        # Terminal min-count or all-atoms, whichever certified better.
        if 4*min(M,F-M)**2 <= 81*F:
            if M<=F-M:
                out=[(a,b,{min(dist,key=count):Q(1)}) for a,b,dist in cur]
            else:
                out=[(a,b,{union_atoms(x):Q(1)}) for x in cur for a,b,_ in [x]]
            g=average(out,d,R);D=min(M,F-M)
            assert all(y-x<=D for x,y in zip(f,g))
            total+=D;fixed.extend(out);break
        # Terminal condition fails only for F>81.
        k=5 if 4*F<=441 else 6 if F<=169 else (isqrt(F)+1)//2
        assert k>0 and k*k<F
        chunks=[];delta=Q(0)
        for x in cur:
            atoms=union_atoms(x)
            opts=[tuple(atoms[j] for j in range(1,len(atoms)-1) if j%k==s) for s in range(k)]
            charges=[split_cost(x,z) for z in opts]
            assert sum(charges)==count(atoms)-sum(w*count(p) for p,w in x[2].items())
            s=min(range(k),key=lambda j:charges[j])
            delta+=charges[s];chunks.extend(split(x,opts[s]))
        ff=average(chunks,d,R)
        assert ff[0]==M+delta and delta<=(F-M)/k
        assert all(y-x<=delta for x,y in zip(f,ff))
        out,w=sparse(chunks,d,R,k)
        total+=delta+w
        F1=sum(count(union_atoms(x)) for x in out if len(x[2])>1)
        assert F1<=k*k
        cur=out;STATS['offset_steps']+=1
    g=average(fixed,d,R)
    assert all(y-x<=total for x,y in zip(first,g))
    # Exact check total <= 4.5 sqrt(F0), avoid floating comparisons.
    assert 4*total*total<=81*F0
    return fixed,total

def balance(block,d,R):
    a,b,dist=block;dist=dict(dist)
    f=average([block],d,R);K=ceil(f[0])+1;E=Q(0)
    while max(map(count,dist))>K:
        unfixed=[p for p in dist if count(p)!=K]
        p=min(unfixed,key=count);q=max(unfixed,key=count)
        assert count(p)<=K-2 and count(q)>K
        for i in range(a+1,b+1):
            H=restrict(p,a,i)[:-1]+restrict(q,i,b) if i<b else p
            if count(H)<=K:break
        assert count(H)==K and i in q[1:]
        H2=restrict(q,a,i)[:-1]+restrict(p,i,b) if i<b else q
        delta=int(i not in p)
        assert count(H2)+K==count(p)+count(q)+delta
        assert count(p)<count(H2)<count(q)
        z=min(dist[p],dist[q]);E+=z*delta
        dist=normalize(list(dist.items())+[(p,-z),(q,-z),(H,z),(H2,z)])
        assert E<=sum(w for p,w in dist.items() if count(p)==K)
        STATS['balance_exchanges']+=1
    out=(a,b,dist);g=average([out],d,R)
    assert max(map(count,dist))<=K and E<=1
    assert all(y-x<=E for x,y in zip(f,g))
    return out

def mass_preprocess(block,d,R,k,m):
    a,b,dist=block;f=average([block],d,R);M=f[0]
    p=[sum(w for z,w in dist.items() if i in z) for i in range(a+1,b)]
    cuts=[];acc=Q(0)
    for i,x in zip(range(a+1,b),p):
        if acc+x>k-1:cuts.append(i);acc=Q(0)
        else:acc+=x
    D=len(cuts);assert D<=(M-1)/(k-1)
    chunks=split(block,cuts)
    assert all(average([x],d,R)[0]<=k for x in chunks)
    chunks=[balance(x,d,R) for x in chunks]
    assert all(max(map(count,x[2]))<=k+1 for x in chunks)
    out,w=sparse(chunks,d,R,m)
    F=sum(count(union_atoms(x)) for x in out if len(x[2])>1)
    assert F<=(2*k+1)*m
    g=average(out,d,R);A=1+2*D+w
    assert all(y-x<=A for x,y in zip(f,g))
    STATS['mass_steps']+=1
    return out

def randblock(n,s,probs):
    entries=[];W=[rng.randrange(1,21) for _ in range(s)]
    for w0 in W:
        p=rng.choice(probs)
        z=(0,)+tuple(i for i in range(1,n) if rng.random()<p)+(n,)
        entries.append((z,Q(w0,sum(W))))
    return (0,n,normalize(entries))

def mass_certificate():
    bands=[(86,88,12,5),(89,91,14,4),(92,96,13,5),(97,100,11,5),
           (101,108,13,5),(109,117,14,5),(118,196,15,5),(197,483,22,7)]
    for lo,hi,k,m in bands:
        for B in range(lo,hi+1):
            D=(B-1)//(k-1);a=m*(1+2*D)+B+1+2*D;H=(2*k+1)*m
            R=1369*B*m*m-16*a*a-324*H*m*m
            assert R>=0 and R*R>=(144*a*m)**2*H
            STATS['finite_mass']+=1

def main():
    mass_certificate()
    for n in (24,48,96,128,192):
        d=demand(n);R=22
        for _ in range(6):
            x=randblock(n,5,[.1,.2,.3,.5,.7,.9])
            balance(x,d,R);offset_round([x],d,R)
            mass_preprocess(x,d,R, max(2,isqrt(n)),max(1,isqrt(n)//2))
            STATS['trials']+=1
    print('PASS',dict(STATS))

if __name__=='__main__':main()
