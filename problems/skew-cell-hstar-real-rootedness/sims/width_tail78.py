#!/usr/bin/env python3
"""Exact reproducible checks for the width-three tail theorem. Python stdlib only."""
from math import comb, factorial
from fractions import Fraction as Q
from itertools import permutations
from collections import defaultdict

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def base(s,b,c,k):
    return C(s,k)*C(b,k)-C(s+c-1,k-1)*C(b-c+1,k+1)

def moment(s,b,c,k):
    return C(s,k+1)*C(b,k)-C(s+c-1,k-1)*C(b-c+1,k+2)

def tail(s,b,c,t):
    h=[0]*(s+b+t+1)
    for a in range(s+1):
        for k in range(min(s-a,b)+1):
            w=(int(k==0) if a==s else C(s-a-1,k-1)*C(b,k)
               -C(s+c-1,k-1)*C(b-c-a,k))
            assert w>=0
            if not w: continue
            for j in range(min(t,s+b-a-1-k)+1):
                h[k+j]+=w*C(s+b-a-1-k,j)*C(t+k,k+j)
    while h[-1]==0: h.pop()
    return h

def word_dp(s,b,c,t):
    # Natural row-block labeling A<B<C. State counts, last row, descents.
    cur={(0,0,0,-1,0):1}
    for _ in range(s+b+t):
        nxt=defaultdict(int)
        for (a,e,f,last,d),v in cur.items():
            for i,ok in enumerate((a<s,e<b and e+1<=a+c,f<t and e>=1)):
                if ok:
                    w=[a,e,f]; w[i]+=1
                    nxt[(*w,i,d+(last>i))]+=v
        cur=nxt
    h=[0]*(s+b+t+1)
    for (a,e,f,last,d),v in cur.items():
        assert (a,e,f)==(s,b,t)
        h[d]+=v
    while h[-1]==0: h.pop()
    return h

def det3(a):
    return sum((-1)**sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))
               *a[0][p[0]]*a[1][p[1]]*a[2][p[2]] for p in permutations(range(3)))

def determinant_witness():
    lam,mu=(52,45,1),(6,0,0)
    n=sum(a-b for a,b in zip(lam,mu))
    E=[det3([[C(m+lam[i]-mu[j],lam[i]-mu[j]-i+j) for j in range(3)]
              for i in range(3)]) for m in range(47)]
    return [sum((-1)**j*C(n+1,j)*E[k-j] for j in range(k+1)) for k in range(47)]

def scaled_jet(h,q):
    r=h[::-1]; d=len(r)-1
    return tuple(sum(r[i]*factorial(i)//factorial(i-j)*(-1)**(i-j)*q**(d-i)
                     for i in range(j,d+1)) for j in range(3))

# 1. Independent literal row-word DP over every small valid parameter tuple.
checks=0
for s in range(1,7):
    for b in range(1,7):
        for c in range(max(0,b-s),b):
            for t in range(5):
                assert tail(s,b,c,t)==word_dp(s,b,c,t)
                checks+=1
print('small word-DP agreements:',checks)
# 2. New 92-cell example: three independent coefficient methods.
h=tail(46,45,6,1)
assert h==word_dp(46,45,6,1)==determinant_witness()
assert h==[(d+1)*base(46,45,6,d)+(91-d)*base(46,45,6,d-1)
           -moment(46,45,6,d-1) if d else 1 for d in range(47)]
assert h[0]==1 and len(h)==47 and h[-1]==2069
v,u,w=scaled_jet(h,39)
assert u*u-v*w<0
print('witness degree:',len(h)-1,'jet:',v,u,w,'defect:',u*u-v*w)
# 3. Entire-function limiting Laguerre sign; explicit interval with tails.
q,c,Y,L=15,3,118,60
coef=lambda k: Q(factorial(q),factorial(k)*factorial(q+k))-(
    Q(factorial(q),factorial(k-c)*factorial(q+c+k)) if k>=c else 0)
S=[sum(coef(k)*Q(factorial(k),factorial(k-j))*(-Y)**(k-j) for k in range(j,L+1))
   for j in range(3)]
eps=Q(1,10**50)
for j in range(3):
    assert Y*2 < (L+2-j)*(q+L+2)
    # Coefficients nonnegative and at most q!/(k!(q+k)!).
    assert 2*Q(factorial(q)*Y**(L+1-j),factorial(L+1-j)*factorial(q+L+1))<eps
    assert abs(S[j])<1
assert S[1]**2-S[0]*S[2]<-Q(1,10**13)
assert 4*eps+2*eps**2<Q(1,10**13)
print('limit Laguerre defect < -10^-13 + 4*10^-50 + 2*10^-100')
