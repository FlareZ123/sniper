#!/usr/bin/env python3
"""New exact certificates for the mass204 J<=34 low-residue theorem.
All arithmetic integral. Inherited interpolation/row-catalog assumptions are in
the accompanying proof; this checks the newly used scalar and coupled domains.
"""
from itertools import combinations
from math import comb, prod
from functools import lru_cache
from collections import Counter

Q=17
C=17
INF=1000

def scalar():
    # A light slice with a distinct virtual pair, one singleton, or a single
    # negative -1 at a coincident virtual pair. B<=5 from the union bound.
    for j in (1,2):
        survivors=set()
        for B in range(6):
            for d in range(j): # at most one C row direction, only for j=2
                for n in range(19-B-d):
                    A=18-n-B-d
                    rhs=8*A+36*B+21*d-136
                    if rhs<0 or rhs%17:continue
                    ci=rhs//17
                    if any(9*r>17+j+comb(r,2)+ci for r in range(3,B+1)):continue
                    if d and n>2*d:continue
                    survivors.add((n,A,B,d,ci))
        assert survivors=={(1,17,0,0,0),(8,8,2,0,0)},survivors
        collapsed=set()
        for d in range(j):
            for n in range(j+1):
                A=17-n-d
                rhs=8*A+21*d
                if rhs%17==0:collapsed.add((n,A,d,rhs//17))
        assert collapsed=={(0,17,0,8)}
    # Coincident pair missing at its center, with C_i<=10 from the thin slices.
    dirty=set()
    for collapse in (0,1):
        for B in range(1 if collapse else 6):
            for d in range(9,19-collapse):
                for n in range(min(18-collapse-B-d,2*d-17)+1):
                    A=18-collapse-n-B-d
                    rhs=8*A+36*B+21*d-136*(1-collapse)
                    if rhs<0 or rhs%17:continue
                    ci=rhs//17
                    if ci>13:continue
                    if any(9*r>19+comb(r,2)+ci for r in range(3,B+1)):continue
                    assert not collapse
                    dirty.add((n,A,B,d,ci))
    assert min(t[-1] for t in dirty)==7
    assert all(t[1]>0 and t[3]>=9 for t in dirty if t[-1]<=9)
    # Degree-nine activity with C_i<=1 requires c_i=2, exactly eleven
    # degree-nine directions; costs 15 or21, all other costs multiples of4.
    assert 136+17*2==170 and 11*15<=170<12*15
    assert all((11*15+6*k+4*j)!=170 for k in range(12) for j in range(43))
    print("new scalar domains: PASS; coincident dirty min signed collision 7")

def representatives(n):
    seen=set()
    for a in combinations(range(Q),n):
        if a in seen:continue
        yield a
        for s in range(1,Q):
            for b in range(Q):
                seen.add(tuple(sorted((s*x+b)%Q for x in a)))

def omega(z):
    return [pow(prod((x-y)%Q for y in z if y!=x)%Q,-1,Q) for x in z]

def coincident():
    reps=list(representatives(10));assert len(reps)==75
    kind={0:0,1:1,16:1,8:2,9:2,3:3,14:3}
    hist=Counter()
    for z in reps:
        w=omega(z)
        for dirty in combinations(range(10),2):
            patterns=set()
            for a in range(Q):
                for b in range(Q):
                    v=tuple(kind.get(w[i]*(a+b*x)%Q,4) for i,x in enumerate(z))
                    if any(t>3 or (t==3 and i not in dirty) for i,t in enumerate(v)):continue
                    if any(v):patterns.add(v)
            hist[len(patterns)]+=1
    assert hist=={0:3105,1:270},hist
    print("two dirty, b=10: 3375 cases, nonzero type patterns",dict(sorted(hist.items())))

@lru_cache(None)
def lifts(r,mass,j):
    """Actual signed row lifts: cost -> least duplicate count required.
    r is the sorted multiset of 17 residues. Negative and positive lifts
    use disjoint positions, even when both allow residue 15 or 16.
    """
    sm=sum(r);base=sum(comb(v,2) for v in r)
    if (mass-sm)%17:return {}
    eligible=[i for i,v in enumerate(r) if v>=17-j]
    opts=[()]+[(i,) for i in eligible]
    if j==2:opts.extend((i,k) for i,k in combinations(eligible,2) if r[i]+r[k]==32)
    seen=set();out={}
    for neg in opts:
        rem=tuple(r[i] for i in neg)
        if rem in seen:continue
        seen.add(rem)
        shift=(mass-sm)//17+len(neg)
        if not 0<=shift<=C or sum(17-v for v in rem)>j:continue
        cb=base+sum(153-17*v for v in rem)
        avail=list(r)
        for v in rem:avail.remove(v)
        dp=[0]*(shift+1);dp[0]=1
        mask=(1<<(C-shift+1))-1
        for v in avail:
            if v+1>C:continue
            for h in range(shift,0,-1):
                dp[h]=(dp[h]|(dp[h-1]<<v))&mask
        for s in range(C-shift+1):
            if (dp[shift]>>s)&1:
                cost=cb+136*shift+17*s
                out[cost]=min(out.get(cost,INF),shift+s)
    return out

@lru_cache(None)
def profile_costs(mass,top,free,j):
    out={}
    for lower in range(Q) if free else (0,):
        p=[(top*pow(x,8,Q)+lower*x)%Q for x in range(Q)]
        for d in range(Q):
            r=tuple(sorted((v+d)%Q for v in p))
            for cost,t in lifts(r,mass,j).items():out[cost]=min(out.get(cost,INF),t)
    return out

def merge(a,b):
    out=a.copy()
    for cost,t in b.items():out[cost]=min(out.get(cost,INF),t)
    return out

def minC(mass,opts,cnt,jextra):
    base=comb(mass,2)
    for t in range(C+1):
        lim=base+17*(t+jextra);mask=(1<<(lim+1))-1;reach=1
        for costs,n in zip(opts,cnt):
            cc=[v for v,lb in costs.items() if lb<=t and v<=lim]
            for _ in range(n):
                nxt=0
                for cost in cc:nxt|=reach<<cost
                reach=nxt&mask
                if not reach:break
            if not reach:break
        if any((reach>>(base+17*c))&1 for c in range(t+jextra+1)):return t
    return INF

def heavy(j,reps):
    count=0;surv=[]
    for z in reps:
        w=omega(z)
        for h in (1,2):
            for untracked in combinations(range(9),h):
                light=[i for i in range(9) if i not in untracked]
                if any(w[i] not in (w[light[0]],-w[light[0]]%Q) for i in light):continue
                if j==1:masses_list=[(51,)] if h==1 else [(34,34)]
                else:masses_list=[(34,)] if h==1 else [(34,17),(17,34)]
                for masses in masses_list:
                    count+=1;opts=[]
                    for i,mass in zip(untracked,masses):
                        ratio=w[i]*pow(w[light[0]],-1,Q)%Q
                        def cs(v):return profile_costs(mass,ratio*v%Q,h-1,j)
                        opts.append([cs(0),merge(cs(1),cs(16)),merge(cs(9),cs(8))])
                    for typ,cnt in enumerate(((1,17,0),(8,8,2))):
                        if j==1:
                            m=sum(minC(m,o,cnt,1) for m,o in zip(masses,opts))
                        else:
                            # At most one coincident omitted level. For the zero
                            # matrix case h=1, this covers its coincident heavy.
                            m=min(sum(minC(m,o,cnt,3 if i==co else 2)
                                      for i,(m,o) in enumerate(zip(masses,opts)))
                                  for co in range(h))
                        if m<=C:surv.append((z,untracked,masses,typ,m))
    assert count==(10 if j==1 else 19)
    expected=[((0,1,2,3,4,6,10,11,15),(2,),(51,),0,14)] if j==1 else []
    assert surv==expected,(j,surv)
    print("residue",j,"heavy assignments",count,"relaxed survivors",surv)

def heavy_last():
    # The single residue-one relaxed survivor. Any non-minimum row cost
    # would exceed total slack 51. Check exactly the residues attaining minima.
    for top,minimum,expected in [(0,51,(3,)*17),(9,87,(2,)*8+(3,)*8+(11,)),
                                 (8,87,(2,)*8+(3,)*8+(11,))]:
        found=[]
        for d in range(Q):
            r=tuple(sorted((d+top*pow(x,8,Q))%Q for x in range(Q)))
            o=lifts(r,51,1)
            assert all(cost==minimum or cost>minimum+51 for cost in o)
            if minimum in o:
                assert sum(r)==51 and comb(3,2)==3
                assert sum(comb(v,2) for v in r)==minimum and o[minimum]==0
                found.append(r)
        assert found==[expected],found
    assert 17*87+51-comb(51,2)==17*15
    assert 17*2+3>51-17
    print("last relaxed heavy survivor: minimum rows imply clean virtual point; PASS")

if __name__=="__main__":
    scalar()
    coincident()
    reps=list(representatives(9));assert len(reps)==95
    heavy(1,reps)
    heavy(2,reps)
    heavy_last()
    print("J<=34 residue extensions: all new exact certificates PASS")
