#!/usr/bin/env python3
"""Finite necessary-condition filter for the factor-five semiprime theorem.
No external libraries. Every pruned condition is proved in the accompanying note.
The surviving rows still require the analytic group arguments, not just this code.
"""
from math import comb, factorial
from functools import lru_cache

UPPER={35:18,55:18,65:17,85:22,95:30,115:30,145:30}

def divs(n):
    return [i for i in range(1,n+1) if n%i==0]

@lru_cache(None)
def bipartite_possible(t,e):
    # n is the number of nontrivial components; each has u,v vertices
    # in its two classes, e0 edges. i components have the first orientation.
    for n in divs(e):
        e0=e//n
        for u in divs(e0):
            for v in divs(e0):
                if not 1<=u<=v<=t or not u+v-1<=e0<=u*v:
                    continue
                if any(i*u+(n-i)*v<=t and i*v+(n-i)*u<=t for i in range(n+1)):
                    return True
    return False

def rows(d,c):
    for k in divs(d):
        if not 2<=k<=c:
            continue
        t=d//k
        # All d in this certificate are products of distinct primes.
        for b in range(1,c+1):
            r=d-b
            if c*t%b:
                continue
            a=c*t//b
            if a<max(r+1,t) or a*r%2:
                continue
            for mu in (1,t):
                if a%mu:
                    continue
                N=a//mu
                s=t//mu
                if N>comb(c,b) or s>comb(c-1,b-1):
                    continue
                if factorial(c)%N or factorial(c-1)%s:
                    continue
                if (factorial(c)*factorial(mu)**N)%(a*r//2):
                    continue
                if (2*factorial(b)*factorial(c-b)*factorial(mu)**N)%r:
                    continue
                if mu==1:
                    overlap=tuple(j for j in range(b)
                        if min(N-1,comb(b,j)*comb(c-b,b-j))*mu>=r
                        and j*r<=b*(t-1)<=j*r+b*(a-1-r))
                    if overlap:
                        yield ('I',c,k,t,b,a,overlap)
                else:
                    f=N
                    if f<2 or r>(f-1)*t:
                        continue
                    if not any(r%(eps*l)==0 and r//(eps*l)<=t
                               for eps in (1,2) for l in range(1,f)):
                        continue
                    pairs=tuple((m,t*r//m) for m in range(1,f)
                           if t*r%m==0 and t*r//m<=t*t
                           and bipartite_possible(t,t*r//m))
                    trans=tuple((m,r//m) for m,e in pairs
                           if r%m==0 and r//m<=t and
                           (r//m in (1,t-1,t) or (t-1)%(r//m)==0
                            or (r//m)*(r//m-1)%(t-1)==0))
                    trivial=t<=f-1 and factorial(f)%(a*r//2)==0 and bool(pairs)
                    if trans or trivial:
                        yield ('D',c,k,t,b,a,trans,trivial)

# Explicit compact form of ALL surviving tuples below the upper bounds.
EXPECTED={
    35:{('I',16,5,7,2,56,(0,)),('I',16,7,5,2,40,(0,))},
    55:{('D',c,5,11,1,11*c,((9,6),),c>=12) for c in range(10,18)},
    65:{('D',c,5,13,1,13*c,(),True) for c in (14,15,16)}|
       {('I',16,5,13,2,104,(0,)),('D',16,5,13,2,104,((7,9),),False)},
    85:{('D',c,5,17,1,17*c,(),True) for c in range(18,22)},
    95:{('I',24,5,19,4,114,(0,)),('I',25,5,19,5,95,(1,)),('I',27,5,19,3,171,(0,))},
    115:{('D',c,5,23,1,23*c,(),True) for c in range(24,30)}|
        {('I',24,5,23,3,184,(0,)),('I',25,5,23,5,115,(1,)),('I',27,5,23,3,207,(0,))},
    145:{('D',c,5,29,1,29*c,((18,8),),False) for c in range(19,30)},
}

EQUALITY={
    35:{('D',18,5,7,1,126,((17,2),),True),('I',18,5,7,3,42,(0,)),
        ('D',18,7,5,1,90,((17,2),),True)},
    55:{('D',18,5,11,1,198,((9,6),),True),('I',18,5,11,3,66,(0,))},
    65:{('D',17,5,13,1,221,((16,4),),True),('D',17,13,5,1,85,((16,4),),True)},
    85:{('D',22,5,17,1,374,((21,4),),True),('D',22,17,5,1,110,((21,4),),True)},
    95:{('I',30,5,19,3,190,(0,)),('I',30,5,19,5,114,(0,1)),
        ('D',30,5,19,5,114,((5,18),),False)},
    115:{('D',30,5,23,1,690,(),True),('I',30,5,23,3,230,(0,)),
         ('I',30,5,23,5,138,(0,1)),('D',30,5,23,5,138,((5,22),),False)},
    145:{('D',30,5,29,1,870,((18,8),),True),('I',30,5,29,5,174,(0,1)),
         ('D',30,5,29,5,174,((5,28),),False)},
}

if __name__=='__main__':
    for d,upper in UPPER.items():
        got={row for c in range(1,upper) for row in rows(d,c)}
        assert got==EXPECTED[d],(d,'unexpected',got-EXPECTED[d],'missing',EXPECTED[d]-got)
        assert set(rows(d,upper))==EQUALITY[d],(d,'equality mismatch',list(rows(d,upper)))
        print(d,upper,len(got),len(EQUALITY[d]),'lower and equality tables pass')
