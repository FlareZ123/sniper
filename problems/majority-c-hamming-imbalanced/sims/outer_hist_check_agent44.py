#!/usr/bin/env python3
"""Exhaustive exact degree-histogram certificate for small nonbinary outer supports."""
from fractions import Fraction as Q
from math import lcm
from lex_criterion_agent44 import greedy, digits


def shapes(a,maxd):
    def rec(rem,last,cur):
        if rem<=0:
            yield tuple(cur);return
        for d in range(2,last+1):
            yield from rec(rem-d+1,d,cur+[d])
    return rec(a,maxd,[])


def phi_lower(k,d):
    if d<k:return Q(k-d)
    q,u=divmod(d-k+1,k-1)
    return Q(k-u,k**(q+1))


def verify(k):
    n=0;profiles=0
    for s in range(1,k-1):
        a=k-s
        for J in shapes(a,k-1):
            if max(J)==2:continue
            F=greedy(J,a)
            if F<=a+1:continue
            E=greedy((s,*J),k-1)
            assert E is not None
            g=[min(Q(k-d,k+s),Q(1,2)) if d<a else phi_lower(k,d)/E for d in range(F)]
            den=lcm(*(x.denominator for x in g));g=[int(x*den) for x in g]
            assert all(2*g[d]>=g[d-1]+g[d+1] for d in range(2,a-1))
            assert all(2*g[d]<=g[d-1]+g[d+1] for d in range(a+1,F-1))
            es=0;profiles+=1
            for m in range(1,F):
                es+=digits(m-1,J)
                if m<=a:continue
                for b in range(2,m):
                    hh=m-b
                    lo=b;hi=min(b*(a-1),2*es-hh*a)
                    for L in range(lo,hi+1):
                        H=min(hh*(m-1),2*es-L)
                        d,v=divmod(H,hh)
                        assert a<=d<=m-1
                        high=(hh-v)*g[d]+v*g[d+1] if v else hh*g[d]
                        if a==2:low=b*g[1]
                        else:
                            q,u=divmod(L-b,a-2)
                            low=q*g[a-1]+(b-q-bool(u))*g[1]+(g[1+u] if u else 0)
                        n+=1
                        assert low+high>=den,(k,s,J,m,b,L,H,Q(low+high,den))
    return n,profiles

if __name__=='__main__':
    total=profiles=0
    for k in range(3,10):
        n,p=verify(k);total+=n;profiles+=p
        print(k,'inequalities',n,'prefix profiles',p,flush=True)
    assert total==18761137 and profiles==214
    print('All exact inequalities:',total,'prefix profiles:',profiles)
