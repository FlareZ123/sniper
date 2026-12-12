#!/usr/bin/env python3
"""Exact replay of the centroid-augmented 4x4 grid positive-moment lift.
No external dependencies. Run beside centroid16_data.json.gz (or pass its path).
All identities and positivity assertions use rational arithmetic.
"""
from fractions import Fraction as F
from itertools import permutations, product
from math import comb, factorial, prod
import json
import gzip
from pathlib import Path
import sys

# Representatives for the invariant degree-six monomial moments.
E = [(6,0,0,0,0,0,0),(4,2,0,0,0,0,0),(3,1,1,1,0,0,0),
     (2,4,0,0,0,0,0),(2,2,2,0,0,0,0),(2,2,0,0,2,0,0),
     (1,3,1,1,0,0,0),(1,1,1,1,2,0,0),(0,6,0,0,0,0,0),
     (0,4,2,0,0,0,0),(0,4,0,0,2,0,0),(0,2,2,2,0,0,0),
     (0,2,2,0,2,0,0),(0,1,1,1,1,1,1)]

def comps(n, k):
    if n == 1:
        yield (k,)
    else:
        for i in range(k+1):
            for v in comps(n-1,k-i):
                yield (i,)+v

def canonical(e):
    a,b=tuple(sorted(e[1:4])),tuple(sorted(e[4:]))
    if len(set(i%2 for i in a))>1 or len(set(i%2 for i in b))>1:
        return None
    a,b=sorted((a,b))
    return (e[0],)+a+b

assert set(canonical(e) for e in E)=={canonical(e) for e in comps(7,6)}-{None}
assert len(set(canonical(e) for e in E))==len(E)==14

def multi(e):
    return factorial(sum(e))//prod(factorial(i) for i in e)

def block(a,p,es):
    # Average the coordinate monomial under all block permutations and
    # all sign choices with parity p. Repeated permutations are intentional.
    return sum(F(prod((x*z)**e for x,z,e in zip(b,sg,es)),24)
               for b in permutations(a) for sg in product((-1,1),repeat=3)
               if prod(sg)==p)

def vec(s,a,b,p,q):
    return [s**e[0]*(block(a,p,e[1:4])*block(b,q,e[4:])+
                     block(b,q,e[1:4])*block(a,p,e[4:]))/2 for e in E]

def seed(s,a,b,p,q):
    s=F(s); assert s>=0 and len(a)==len(b)==3 and p in (-1,1) and q in (-1,1)
    assert all(type(z)==int and z>=0 for z in a+b) and (s or any(a+b))
    return s,a,b,p,q

def direct(t):
    return [1+t,F(t+7,15),F(1,5),F(7,15),F(1,5),F(1,5),F(1,5),F(1,15),
            F(1),F(7,15),F(7,15),F(1,5),F(1,5),F(0)]

def scaled(r,k):
    return [k,(1+6*k*r*r)/15,k*r/5,(k+6*r*r)/15,(k+2*r*r)/15,
            (k+2*r*r)/15,r/5,r/15,F(1),F(7,15),F(7,15),F(1,5),F(1,5),F(0)]

def expand_target(q_center_weight, center_scale, multiplier):
    # Directly expand q_t as the average of all grid fourth powers, plus t*s^4.
    # center_scale rescales the center variable; multiplier is its coefficient
    # in the already-rescaled quadratic multiplier.
    signs=[v for v in product((-1,1),repeat=3) if prod(v)==1]
    nodes=[(center_scale,)+a+b for a in signs for b in signs]
    q={e:F(multi(e),16)*sum(prod(v[i]**e[i] for i in range(7)) for v in nodes)
       for e in comps(7,4)}
    q[(4,0,0,0,0,0,0)]+=q_center_weight*center_scale**4
    p={e:F(0) for e in comps(7,6)}
    for e,v in q.items():
        for i in range(7):
            f=list(e);f[i]+=2;p[tuple(f)]+=v*(multiplier if i==0 else 1)
    return [p[e]/multi(e) for e in E]

# Verify polynomial target formulas by direct coefficient expansion. The
# scaled formula is polynomial of degree <=2 after q_center_weight=r^-4-1;
# evaluate at three distinct nonzero rationals and also check symbolic degree
# <=2: q0 has only center exponents 0,1,2,4 (the latter combines to 1).
assert direct(0)==expand_target(F(0),F(1),F(1))
assert direct(8)==expand_target(F(8),F(1),F(1))
for r in (F(1,5),F(1,3),F(1)):
    assert scaled(r,F(3,4))==expand_target(r**-4-1,r,F(3,4))

def bp(e,j,lo,hi,N):
    # Bernstein coefficient of r^e on [lo,hi] in degree N.
    return sum(F(comb(e,l)*comb(j,l),comb(N,l))*lo**(e-l)*(hi-lo)**l
               for l in range(min(e,j)+1))

def btarget(j,lo,hi,k,N):
    u=bp(1,j,lo,hi,N);v=bp(2,j,lo,hi,N)
    return [k,(1+6*k*v)/15,k*u/5,(k+6*v)/15,(k+2*v)/15,(k+2*v)/15,
            u/5,u/15,F(1),F(7,15),F(7,15),F(1,5),F(1,5),F(0)]

def main():
    data=json.loads(gzip.decompress(Path(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('centroid16_data.json.gz')).read_bytes()))
    t=data['direct']['t']; assert t==8
    y=[F(0)]*14
    for s,a,b,p,q,w in data['direct']['terms']:
        w=F(w); assert w>0
        for i,v in enumerate(vec(*seed(s,a,b,p,q))):y[i]+=w*v
    assert y==direct(t)
    print('direct endpoint t=8:',len(data['direct']['terms']),'positive orbits, all 14 moment equations')
    N=data['N'];k=F(data['k']); assert N==6 and k==F(3,4)
    prev=F(0);count=0
    for row in data['intervals']:
        lo,hi=F(row['lo']),F(row['hi']);assert lo==prev and lo<hi;prev=hi
        Y=[[F(0)]*14 for _ in range(N+1)]
        for j,kind,s,a,b,p,q,w in row['terms']:
            s,a,b,p,q=seed(s,a,b,p,q);w=F(w);assert w>0
            v=vec(s,a,b,p,q)
            if kind=='m':
                assert j==-1
                # This seed has center r*s, constant positive weight w.
                for h in range(N+1):
                    for i,e in enumerate(E):Y[h][i]+=w*v[i]*bp(e[0],h,lo,hi,N)
            else:
                assert kind=='f' and 0<=j<=N
                # This seed is fixed; w is a nonnegative Bernstein coefficient.
                for i in range(14):Y[j][i]+=w*v[i]
        for h in range(N+1):assert Y[h]==btarget(h,lo,hi,k,N),(lo,hi,h)
        print('scaled interval',lo,hi,':',len(row['terms']),'positive coefficients, all',14*(N+1),'moment equations')
        count+=len(row['terms'])
    assert prev==F(3,5) and (1+t)*prev**4>=1
    print('PASS: all t>=0; 7 direct orbits +',count,'scaled coefficients')

if __name__=='__main__':main()
