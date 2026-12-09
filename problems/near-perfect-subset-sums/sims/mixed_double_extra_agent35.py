#!/usr/bin/env python3
"""Exact finite diagnostics for the mixed double-extra orbit packing theorem."""
from collections import Counter
from itertools import combinations
from math import comb, isqrt

def primes(n):
    return [p for p in range(2,n+1)
            if all(p%q for q in range(2,isqrt(p)+1))]

def row(p,s,y):
    # Independent indexed subset expansion (two zero extras are distinct indices).
    E=(0,0,1)
    result=Counter()
    for mask in range(8):
        t=[E[i] for i in range(3) if mask>>i&1]
        x=(y-sum(t))*pow(s-len(t),-1,p)%p
        result[x]+=(-1)**len(t)
    return {x:v for x,v in result.items() if v}

def low_terms(p,s,y):
    return [(y*pow(s,-1,p)%p,1),
            ((y-1)*pow(s-1,-1,p)%p,-1),
            (y*pow(s-2,-1,p)%p,1),
            ((y-1)*pow(s-3,-1,p)%p,-1)]

def nonzero(counter):
    return {x:v for x,v in counter.items() if v}

def orbit_checks(p,s):
    A=(s-1)*pow(s-2,-1,p)%p
    H=[1]
    while H[-1]*A%p!=1:
        H.append(H[-1]*A%p)
    d=len(H)
    assert d>=3
    y0=s-1
    w=sum(x*v for x,v in row(p,s,y0).items())%p
    assert w!=0
    unused=set(range(1,p)); good=[]; bad=0
    while unused:
        t=min(unused)
        T={t*h%p for h in H}
        unused-=T
        Y=sorted((y0+h)%p for h in T)
        assert sum(Y)%p==d*y0%p
        total=Counter(); low=Counter(); labels=[]
        for y in Y:
            rr=row(p,s,y)
            assert rr.get(0,0)==rr.get(1,0)==0
            total.update(rr)
            for x,v in low_terms(p,s,y):
                low[x]+=v
                labels.append(x)
        assert nonzero(total)==nonzero(low)
        assert sum(x*v for x,v in total.items())%p==d*w%p
        if len(set(labels))<4*d:
            bad+=1
            continue
        assert set(low.values())=={-1,1} and len(low)==4*d
        assert sum(low.values())==0 and 0 not in low and 1 not in low
        good.append((Y, sorted(x for x,v in low.items() if v==1),
                     sorted(x for x,v in low.items() if v==-1)))
    assert bad<=6*d
    assert len(good)>=max(0,(p-1)//d-6*d)
    supports=[set(pos+neg) for _,pos,neg in good]
    occurrences=Counter(x for S in supports for x in S)
    assert max(occurrences.values(),default=0)<=4
    chosen=0
    while supports:
        S=supports.pop()
        supports=[G for G in supports if G.isdisjoint(S)]
        chosen+=1
    lower=max(0,((p-1)//d-6*d+12*d)//(12*d+1))
    assert chosen>=lower
    return d,bad,chosen,good

def direct_through(p,c,b,s):
    r=b*p+s; m=c*p+3
    lam=comb(c-1,b)
    sign=(-1)**(r-1+b)
    C,rem=divmod(comb(m-1,r-1),p)
    assert rem==0
    rows=[row(p,s,y) for y in range(p)]
    checks=0
    for x in range(p):
        multiplicities=[c+2*(v==0)+(v==1)-(v==x) for v in range(p)]
        dp=[[0]*p for _ in range(r)]
        dp[0][0]=1
        used=0
        for v,n in enumerate(multiplicities):
            for _ in range(n):
                used+=1
                for k in range(min(r-1,used),0,-1):
                    for z in range(p):
                        dp[k][(z+v)%p]+=dp[k-1][z]
        for y in range(p):
            assert dp[r-1][(y-x)%p]==C+sign*lam*rows[y].get(x,0)
            checks+=1
    return checks

def main():
    cases=entries=through=0
    for p in primes(149):
        for s in range(4,p):
            if (2*s-3)%p==0:
                continue
            orbit_checks(p,s)
            cases+=1
            entries+=p-1
    for p in primes(11):
        for c in (1,2,3):
            for b in range(c):
                for s in range(4,p):
                    through+=direct_through(p,c,b,s)
    d,bad,chosen,good=orbit_checks(67,14)
    assert d==3 and bad==11 and chosen>=2
    W1=([4,15,20],[11,18,24,25,29,45],[20,26,32,49,50,53])
    W2=([6,11,22],[10,13,34,40,59,63],[7,8,21,37,42,48])
    assert W1 in good and W2 in good
    Y1,P1,N1=W1; Y2,P2,N2=W2
    assert len(set(P1+N1+P2+N2))==24
    assert sum(Y1)%67==sum(Y2)%67
    assert sum(P1+N2)%67==sum(N1+P2)%67
    assert 12<=min(14,70-14)
    print(f"PASS {cases} noncentral orbit profiles, {entries} nonfixed rows, "
          f"{through} direct through-index entries; C67 two-switch certificate.")

if __name__=="__main__":
    main()
