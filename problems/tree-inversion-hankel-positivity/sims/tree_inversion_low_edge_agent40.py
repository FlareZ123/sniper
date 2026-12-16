#!/usr/bin/env python3
"""Two-increment formulas at the lowest degree of normalized minors."""
from fractions import Fraction as F
from itertools import combinations
from tree_inversion_support_agent40 import normalized, det, prediction

def params(I,J,t):
    alive=[a for a in range(len(I)) if -I[a]<=t<=J[a]]
    nxt=[a for a in range(len(I)) if -I[a]<=t+1<=J[a]]
    both=sorted(set(alive)&set(nxt))
    if not both:return (0,0)
    a=1+alive.index(both[0])-nxt.index(both[0])
    return a,len(both)

def C(a,m):return a*m
def R(a,m):return F(m,a+m)
def C2(a,m):return F(m*(m+1)*a*(a-1),2)
def R2(a,m):return F(m*(m+1),2*(a+m)*(a+m+1))
def C11(a,m):return F(m*(m-1)*a*(a+1),2)
def R11(a,m):return F(m*(m-1),2*(a+m-1)*(a+m))
def both(a,m):return F(m*(a*m+1),a+m)

def first_two(I,J):
    r=len(I)
    times=list(range(-I[-1]+1,J[-1]))
    p={t:params(I,J,t-1) for t in times};z={t:params(I,J,t) for t in times}
    w={t:C(*p[t])*R(*z[t]) for t in times if p[t][0]>0}
    v=F(0)
    for t,u in combinations(times,2):
        if u>t+1:
            v+=w.get(t,0)*w.get(u,0)
        elif t in w:
            v+=C(*p[t])*both(*z[t])*R(*z[u])
    for t in w:
        v+=C2(*p[t])*R2(*z[t])
        if r>=2 and -I[-2]<t<J[-2]:
            v+=C11(*p[t])*R11(*z[t])
    return sum(w.values(),F(0)),v

def main():
    a=[normalized(n) for n in range(13)]
    count=0
    for r in range(1,5):
        rows=list(combinations(range(6 if r<4 else 5),r))
        for k,I in enumerate(rows):
            for J in rows[k:]:
                L,U,cL,cU=prediction(I,J)
                d=det(I,J,a)
                v=first_two(I,J)
                expected=tuple(d[L+k]/cL if L+k<=U else F(0) for k in (1,2))
                assert v==expected,(I,J,v,expected)
                assert v[0]**2>=v[1],(I,J,v)
                count+=1
    print(f'{count} normalized arbitrary-gap minors: exact first-two lower-edge coefficients and LC PASS')
if __name__=='__main__':main()
