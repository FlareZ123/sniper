#!/usr/bin/env python3
"""Exact diagnostics for the one-third lower-exponent construction; stdlib only."""
from itertools import product

# (t, y, x), q=9; x in {t,9-t}.
BASE = [(-4,0,-4),(-3,1,-3),(-2,-1,-2),(-1,3,-1),(0,4,0),
        (1,-2,8),(2,-3,2),(3,2,6),(4,-4,4)]

def I(q):
    return range(-(q//2),q//2+1)

def canon(b,q):
    r=q//2
    return b+r if b<=0 else b-r-1

def repair(ell):
    if ell==0: return [(0,0,0)]
    q=9**(ell-1); sub=repair(ell-1); out=[]
    for a,v,u in BASE:
        s=u+v
        if s==0:
            assert (a,v,u)==(4,-4,4)
            for b,w,x in sub:
                out.append((q*a+b,q*v+w,q*u+x))
        else:
            eps=1 if a==u else -1
            for b in I(q):
                x=eps*b
                y=canon(b,q) if s<0 else x
                assert s>=0 or eps==1
                out.append((q*a+b,q*v+y,q*u+x))
    return out

def check_repair(q,tab):
    r=q//2
    assert sorted(t for t,_,_ in tab)==list(I(q))
    assert sorted(y for _,y,_ in tab)==list(I(q))
    assert all(x in (t,q-t) for t,y,x in tab)
    assert sorted(x+y for _,y,x in tab)==list(range(-r,0))+list(range(0,2*r+1,2))
    assert (r,-r,r) in tab

def langford(k):
    # Differences 2,...,k, positions 1,...,2k-2.
    full=(1<<(2*k-2))-1; pairs={}
    def go(d,mask):
        if d==1: return mask==full
        for i in range(1,2*k-1-d):
            b=(1<<(i-1))|(1<<(i+d-1))
            if mask&b: continue
            pairs[d]=(i,i+d)
            if go(d-1,mask|b):return True
        return False
    assert go(k,0)
    return [(d,k+a,k+b) for d,(a,b) in pairs.items()]

def rot(e,i=1):return e[i%3:]+e[:i%3]

def coarse(k):
    m=3*k
    patch=[(-m,1,m-1),(-m+1,m-1,0),(-1,-m+1,m),(0,m,-m),
           (1,0,-1),(m-1,-m,1),(m,-1,-m+1)]
    good=[]
    for a,b,c in langford(k):
        e=(a,b,-c)
        for i in range(3):
            f=rot(e,i);good.extend([f,tuple(-v for v in f)])
    check_matching(patch+good,2*m+1)
    assert set(rot(e) for e in good)==set(good)
    return patch,good

def check_matching(rows,q):
    assert len(rows)==q and all(sum(e)==0 for e in rows)
    for j in range(3):assert sorted(e[j] for e in rows)==list(I(q))

def fine(k,ell):
    q=9**ell; m=3*k; M=2*m+1; patch,good=coarse(k)
    tab=repair(ell);check_repair(q,tab)
    rows={}
    for e in patch+good:
        a,b,c=e
        if abs(c)<m:
            for t in I(q): rows[e,t]=(q*a+t,q*b+t,q*c-2*t)
    ep=(-1,-m+1,m);em=(0,m,-m)
    for t,y,x in tab:
        s=x+y
        rows[ep,t]=(-q+x,q*(-m+1)+y,q*m-s)
        rows[em,t]=(-x,q*m-y,-q*m+s)
    check_matching(list(rows.values()),M*q)
    return rows,good

def switching(k,ell):
    rows,good=fine(k,ell); q=9**ell; N=(6*k+1)*q
    P=[(-1,0,1),(0,1,-1),(1,-1,0)]
    base={}
    for i,e,t in product(range(3),set(e for e,t in rows),I(q)):
        base[i,e,t]=tuple(N*a+b for a,b in zip(P[i],rot(rows[e,t],-i)))
    check_matching(list(base.values()),3*N)
    switched=base.copy(); wanted=set()
    # Deterministic disjoint submatching of varying size, different across g.
    for j,g in enumerate(good):
        for t in I(q):
            if (t+j)%3==0:continue
            v=canon(t,q);w=-t-v
            keys=[(i,rot(g,i),u) for i,u in enumerate((t,v,w))]
            old=[base[x] for x in keys]
            for i,key in enumerate(keys):
                switched[key]=(old[i][0],old[(i+1)%3][1],old[(i+2)%3][2])
            wanted.add((g,t,v,w))
    check_matching(list(switched.values()),3*N)
    # Recover only from the actual output and the fixed baseline.
    invx={row[0]:key for key,row in base.items()}
    invy={row[1]:key for key,row in base.items()}
    invz={row[2]:key for key,row in base.items()}
    got=set()
    for row in switched.values():
        i,g,t=invx[row[0]]
        if i!=0:continue
        j,h,v=invy[row[1]]
        if j==0:continue
        l,z,w=invz[row[2]]
        assert j==1 and l==2 and h==rot(g,1) and z==rot(g,2)
        got.add((g,t,v,w))
    assert got==wanted
    return len(got),3*N

if __name__=='__main__':
    for ell in range(6):check_repair(9**ell,repair(ell))
    print('repair q=1,9,81,729,6561,59049 PASS')
    tests=0; trades=0; vertices=0
    for k in (4,5,8,9,12,13,16,17):
        for ell in (0,1,2,3):
            a,b=switching(k,ell);tests+=1;trades+=a;vertices+=b
    print(f'{tests} full literal switched matchings, {vertices} rows, {trades} recovered trades PASS')
