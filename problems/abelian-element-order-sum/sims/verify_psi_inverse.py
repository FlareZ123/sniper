#!/usr/bin/env python3
"""Exact regression checks for local inverse algorithms, not order census."""
from collections import defaultdict
from math import gcd
from psi_inverse import partitions,psi,inverse_local_ratio,inverse_fixed_tails,inverse_prime_candidates,nearest_root_candidates,v_p,is_prime,inverse_components

def main():
    groups=ratios=pairs=nodes=0
    for p in (2,3,5,7,11,13):
        for e in range(2,10):
            vals=[(psi(p,x),x) for x in partitions(e)]
            groups+=len(vals)
            assert len({x for x,_ in vals})==len(vals)
            data=defaultdict(set)
            for x,A in vals:
                for y,B in vals:
                    if x<=y: continue
                    g=gcd(x,y);data[x//g,y//g].add((A,B));pairs+=1
            for (a,b),true in data.items():
                ratios+=1;stat=[]
                assert set(inverse_local_ratio(p,e,a,b,stats=stat))==true
                nodes+=sum(stat)
                assert (a-b)%(p*p*(p-1)**2)==0
                cs=set(inverse_prime_candidates(a,b,e,max_prime=17))
                for A,B in true:
                    delta=A[0]-B[0]
                    assert (p,delta) in cs
                    assert inverse_fixed_tails(p,a,b,A[1:],B[1:])==(e,A,B)
                    S=[sum(min(j,z) for z in A) for j in range(e+1)]
                    T=[sum(min(j,z) for z in B) for j in range(e+1)]
                    j=next(j for j in range(1,e) if S[j]!=T[j])
                    assert v_p(a-b,p)==j+min(S[j],T[j])
            for a,b in list(data)[:5]:
                for z in (1,p*p*(p-1)**2):
                    c=a+z;g=gcd(c,b);x,y=c//g,b//g
                    assert set(inverse_local_ratio(p,e,x,y))==data.get((x,y),set())
    print(f'{groups=} {pairs=} {ratios=} {nodes=}')
    checked=0
    for p in range(2,100):
        if not is_prime(p):continue
        for A,B in [((4,),(2,2)),((4,),(2,1,1))]:
            x,y=psi(p,A),psi(p,B)
            if B==(2,2):
                t=p*p-p+1;F=p**4+p**3+p*p+1
                assert t*y<x<(t+1)*y and F%t==t-1
            else:
                t=p*p-1;F=p**4+p**3+p*p+p+1
                assert t*y<x<(t+1)*y
            assert x-y==p*p*(p-1)**2*F
            for q in nearest_root_candidates(x,y,1):
                assert q<=p or not is_prime(q) or F%(q*q)!=0
            checked+=1
    print(f'{checked=} quartic exceptional interval regressions')
    M=256;D=defaultdict(set)
    for p in range(2,17):
        if not is_prime(p):continue
        for e in range(2,9):
            if p**e>M:break
            vals=[(psi(p,x),x) for x in partitions(e)]
            for x,A in vals:
                for y,B in vals:
                    if x>y:
                        g=gcd(x,y);D[x//g,y//g].add((p,e,A,B))
    for (a,b),true in D.items():
        assert set(inverse_components(a,b,M))==true
    print('complete inverse component local order <=256:',len(D),'ratios',sum(map(len,D.values())))
    print('PASS')

if __name__=='__main__':main()
