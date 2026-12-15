#!/usr/bin/env python3
"""Finite diagnostics for the frozen-row hinge proof; not an exhaustive theorem check."""
from itertools import combinations, product
from math import gcd
from random import Random


def det(a,b):
    return a[0]*b[1]-a[1]*b[0]


def dot(a,b):
    return a[0]*b[0]+a[1]*b[1]


def w(d):
    return sum(max(0,x) for x in d)


def corner(d):
    return tuple(max(0,x) for x in d)


def oriented(d,k):
    return d[k]<0 or (d[k]==0 and next(x for j,x in enumerate(d) if j!=k and x)!=0 and next(x for j,x in enumerate(d) if j!=k and x)>0)


def dominates(x,c):
    return all(a>=b for a,b in zip(x,c))


def active_rows(rows,h):
    a,b=max(combinations(rows,2),key=lambda ab:abs(det(*ab)))
    m=abs(det(a,b))
    if not m: return []
    # Every active zero-sum vector has |d_j|<=h. Inverse of pivot.
    P=h*(abs(a[1])+abs(b[1]))//m
    Q=h*(abs(a[0])+abs(b[0]))//m
    out=[]
    for p in product(range(-P,P+1),range(-Q,Q+1)):
        if p==(0,0): continue
        d=tuple(dot(r,p) for r in rows)
        if 0<w(d)<=h: out.append((p,d))
    return out


def check(rows,h):
    A=active_rows(rows,h)
    if not A or not any(det(A[0][0],p) for p,d in A): return (0,0,0)
    frozen=0; hinges=0; tied=0
    for i in range(5):
        feasible=[(p,d,k) for p,d in A if d[i]<=0 for k in range(5) if k!=i and d[k]<0]
        assert feasible, (rows,h,i,'no oriented active corner avoiding frozen row')
        frozen+=1
        # All feasible anchor choices, including cases with lexicographic ties.
        for k in sorted({z[2] for z in feasible}):
            p,d,_=next(z for z in feasible if z[2]==k)
            O=[(q,b,corner(b)) for q,b in A if oriented(b,k)]
            singleton={}
            for q,b,c in O:
                pos=[j for j in range(5) if c[j]>0]
                if len(pos)==1: singleton[pos[0]]=q
            assert len(singleton)<=2, (rows,h,k,singleton)
            if len(singleton)==2: assert det(*singleton.values())
            tied+=sum(b[k]==0 for _,b,_ in O)
            e=next(j for j in range(5) if j not in (i,k) and j not in singleton)
            x=list(corner(d)); assert x[i]==x[k]==0
            x[e]+=h+1-sum(x)
            assert any(dominates(x,c) for _,_,c in O)
            for j in range(5):
                if j in (i,k,e): continue
                while x[j]:
                    y=x.copy(); y[j]-=1; y[e]+=1
                    if not any(dominates(y,c) for _,_,c in O):
                        assert sum(x)==h+1 and x[j]>0 and x[i]==x[k]==0
                        xx=x.copy(); xx[j]-=1
                        assert not any(dominates(xx,c) for _,_,c in O)
                        E=[(q,b,c) for q,b,c in O if all(c[z]<=x[z] for z in range(5) if z not in (j,k))]
                        assert min(c[j] for _,_,c in E)==x[j]
                        q,b,c=next(t for t in E if t[2][j]==x[j])
                        s=next(s for s in range(2) if q[s])
                        assert c[j]==b[j]>0 and q[s]!=0
                        hinges+=1
                        break
                    x=y
                else: continue
                break
            else: raise AssertionError(('no face exit',rows,h,i,k))
    return (frozen,hinges,tied)


def slope_check():
    cases=0
    for h in range(1,21):
        for U in range(1,h+1):
            for V in range(U,h+1):
                P=max(1,h//U); Q=max(1,h//V)
                for W in (U,V):
                    actual=set()
                    for x in range(-U,U+1):
                        for y in range(-W,W+1):
                            g=gcd(x,y)
                            if not g or (abs(y)//g<=P and abs(x)//g<=Q): actual.add((x,y))
                    generated={(0,0)}
                    for p in product(range(-P,P+1),range(-Q,Q+1)):
                        if gcd(*p)!=1: continue
                        for m in range(-max(U,W),max(U,W)+1):
                            x,y=m*p[1],-m*p[0]
                            if abs(x)<=U and abs(y)<=W: generated.add((x,y))
                    assert actual==generated
                    # Loose explicit dyadic constants only for this diagnostic.
                    if W==V: assert len(actual)<=1+16*h
                    else: assert len(actual)<=1+16*U*Q*(1+(P//Q).bit_length())
                    cases+=1
    return cases


def main():
    rng=Random(1195405)
    totals=[0,0,0]; profiles=0
    for _ in range(2000):
        rows=[(rng.randrange(-5,6),rng.randrange(-5,6)) for _ in range(4)]
        rows.append(tuple(-sum(r[s] for r in rows) for s in range(2)))
        h=rng.randrange(2,19)
        ans=check(rows,h)
        profiles+=bool(ans[0])
        totals=[a+b for a,b in zip(totals,ans)]
    print(f'PASS: {profiles} active-rank-two profiles, {totals[0]} frozen-row checks, {totals[1]} exact face-exit hinges, {totals[2]} oriented tie incidences, {slope_check()} primitive-slope boxes')

if __name__=='__main__': main()
