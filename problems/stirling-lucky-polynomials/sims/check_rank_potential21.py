#!/usr/bin/env python3
"""Independent exact local diagnostic for the rank-denominator transition.
No reliance on numerical profile optimization or the moment checker.
"""
from fractions import Fraction as F
from itertools import combinations

def states(m):
    return (p for p in combinations(range(1,2*m+1),m)
            if all(x>=2*(i+1) for i,x in enumerate(p)))

def step(H,g):
    tags=[(p+2*(p>g),i) for i,p in enumerate(H)] + [(g+1,-1),(g+2,-2)]
    tags.sort(); return tags[1:]

def T(x,y):
    return max(y/(1+y),y/(1+2*(y-x)))

def main(N=8):
    states_n=updates=survivors=branches=0
    for m in range(1,N+1):
        q=2*m+1
        for H in states(m):
            states_n+=1;h=H[0];x=F(h,q)
            assert x<=F(2,3)
            for g in range(q):
                updates+=1
                out=step(H,g);P=[p for p,i in out]
                assert all(p>=2*(i+1) for i,p in enumerate(P))
                new=[]
                for r,(p,i) in enumerate(out):
                    v=F(p,q+2+2*r)
                    if i>=0:
                        old=F(H[i],q+2*i)
                        assert v>=old or min(v,old)>=F(1,2)
                        survivors+=1
                    else:new.append(v)
                if g<h:
                    assert len(new)==1
                    assert new[0]>=F(g+1,q) or min(new[0],F(g+1,q))>=F(1,2)
                else:
                    C=sum(p<=g for p in H)
                    assert 1<=C<=g//2 and C<=g-h+1
                    assert new==[F(g+1,q+2*C),F(g+2,q+2*C+2)]
                    a=T(x,F(2*g+1,2*q));b=T(x,F(g+1,q))
                    if x<=F(1,2):
                        assert new[0]>=a and new[1]>=b
                    else:assert min(new[0],new[1],a,b)>=F(1,4)
                    branches+=1
    print('rank transition states',states_n,'updates',updates,'survivors',survivors,'B envelope pairs',branches,'PASS')
if __name__=='__main__':main()
