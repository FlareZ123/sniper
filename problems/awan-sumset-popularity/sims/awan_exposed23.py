"""Exact diagnostics for Awan rank-two exposure lemma (not its proof)."""
from fractions import Fraction
from itertools import combinations, product
from math import gcd, comb
from random import Random


def det(p,q): return p[0]*q[1]-p[1]*q[0]
def dot(p,q): return p[0]*q[0]+p[1]*q[1]
def wt(d): return sum(max(0,x) for x in d)
def corner(d): return tuple(max(0,x) for x in d)
def neg(p): return tuple(-x for x in p)
def leq(x,y): return all(a<=b for a,b in zip(x,y))

def active(rows,h):
    m,i,j=max((abs(det(a,b)),i,j) for i,a in enumerate(rows) for j,b in enumerate(rows) if i<j)
    if not m: return {}
    # Cramer's rule, each full coordinate of an active relation is <=h in absolute value.
    R=h*(abs(rows[i][1])+abs(rows[j][1]))//m
    S=h*(abs(rows[i][0])+abs(rows[j][0]))//m
    if max(R,S)>30: return {}
    return {p:d for p in product(range(-R,R+1),range(-S,S+1)) if gcd(*p)==1
            for d in [tuple(dot(p,z) for z in rows)] if wt(d)<=h}

def generic(rows,P):
    return (all(det(a,b) for a,b in combinations(rows,2))
            and all(all(d) for d in P.values())
            and all(len({d[j] for d in P.values()})==len(P) for j in range(len(rows))))

def redundant(d,e):
    t=[Fraction(y,x) for x,y in zip(d,e)]
    out=set()
    for sign in (-1,1):
        ids=[j for j,x in enumerate(d) if sign*x>0]
        if len(ids)>=3:
            ids.sort(key=lambda j:t[j]);out.update(ids[1:-1])
    return out

def test(rows,h,P):
    k=len(rows)
    p=min(P,key=lambda p:(wt(P[p]),p))
    q=min((q for q in P if det(p,q)),key=lambda q:(wt(P[q]),q))
    d,e=P[p],P[q]
    L,M=redundant(d,e),redundant(e,d)
    choices=[(i,j,l,m) for i,j in combinations(range(k),2)
             if d[i]*d[j]<0 and e[i]*e[j]<0
             for l in L-{i,j} for m in M-{i,j}]
    assert choices, (rows,h,p,q,L,M)
    i,j,l,m=choices[0]
    for a,l in ((p,l),(q,m)):
        if P[a][i]>0:a=neg(a)
        d=P[a];c=corner(d)
        oriented=[r for r in P.values() if r[i]<0]
        assert d[j]>0 and d[i]<0 and l not in (i,j)
        assert all(r==d or not leq(corner(r),c) for r in oriented)
        x=list(c);x[l]+=h+1-wt(d)
        assert x[i]==0 and sum(x)==h+1 and x[j]==d[j]
        x[j]-=1
        assert sum(x)==h and not any(leq(corner(r),x) for r in oriented)
    return i,j

def compositions(h,k):
    if k==1:yield (h,);return
    for a in range(h+1):
        for b in compositions(h-a,k-1):yield (a,*b)

def literal_deficit(rows,h):
    k=len(rows);i,j=next((i,j) for i,j in combinations(range(k),2) if det(rows[i],rows[j]))
    u,v=rows[i];s,t=rows[j];D=u*t-v*s
    keys=set()
    for x in compositions(h,k):
        A=t*x[i]-v*x[j];B=u*x[j]-s*x[i]
        keys.add((A%abs(D),B%abs(D),*(D*x[l]-rows[l][0]*A-rows[l][1]*B for l in range(k) if l not in (i,j))))
    return comb(h+k-1,k-1)-len(keys)

def row_deficit(rows,h,P,i,j):
    rest=[l for l in range(len(rows)) if l not in (i,j)]
    oriented=[d for d in P.values() if d[i]<0]
    out=0
    # y ranges over weak compositions with sum <=h, using a dummy coordinate.
    for y0 in compositions(h,len(rest)+1):
        y=y0[:-1];N=y0[-1]
        z=[max(0,d[j]) for d in oriented if all(x>=d[l] for x,l in zip(y,rest))]
        if z:out+=max(0,N-min(z)+1)
    return out


def main():
    rng=Random(2026121123);profiles=0;rows_checked=0;small=0
    for k in range(6,11):
        count=0
        for _ in range(5000):
            rows=[(rng.randrange(-20,21),rng.randrange(-20,21)) for _ in range(k-1)]
            rows.append(tuple(-sum(x[j] for x in rows) for j in range(2)))
            h=max(wt(tuple(x[0] for x in rows)),wt(tuple(x[1] for x in rows)))+rng.randrange(0,20)
            P=active(rows,h)
            if not P or not any(det(p,q) for p,q in combinations(P,2)) or not generic(rows,P):continue
            test(rows,h,P);count+=1
        profiles+=count;print('k',k,'generic profiles',count)
    # Independent literal quotient-image check of the row formula on smaller integer lattices.
    for _ in range(500):
        k=rng.randrange(4,8);h=rng.randrange(3,10)
        rows=[(rng.randrange(-4,5),rng.randrange(-4,5)) for _ in range(k-1)]
        rows.append(tuple(-sum(x[j] for x in rows) for j in range(2)))
        P=active(rows,h)
        if not P or not any(det(p,q) for p,q in combinations(P,2)):continue
        D=literal_deficit(rows,h);small+=1
        for i,j in combinations(range(k),2):
            if any(d[i]==0 for d in P.values()):continue
            assert row_deficit(rows,h,P,i,j)==D,(rows,h,i,j,D)
            rows_checked+=1
    print('PASS',profiles,'generic rank-two profiles;',2*profiles,'explicit exposure witnesses;',small,'small quotient profiles;',rows_checked,'literal row comparisons')

if __name__=='__main__':main()
