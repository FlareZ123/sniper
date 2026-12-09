from math import log, asinh, isqrt
from fractions import Fraction as F

def eg(d):
    n=len(d); d=sorted(d,reverse=True); pref=0
    for k in range(1,n+1):
        pref+=d[k-1]
        assert pref<k*(k-1)+sum(min(k,v) for v in d[k:]), (n,k)
    assert sum(d)%2==0

def delta(d,S,T):
    return len(S)*(len(d)-len(T)-1)-sum(d[i] for i in S)+sum(d[i] for i in T)

def check(m,parity):
    n=2*m+1+parity
    d=[m]+[m+i+parity for i in range(2,m)]+[2*m-1+parity]+list(range(m,0,-1))+[m]+([m-1] if parity else [])
    assert len(d)==n
    eg(d)
    assert sum(d)==(n*n-5)//2 if not parity else sum(d)==n*n//2-6
    for k in range(2,m+1):
        S=set(range(k-1,m))
        T=set(range(m+k-1,2*m))
        assert delta(d,S,T)==1
        assert delta(d,S,T-{m+k-1})==1
    if m<=25:
        cuts=[(set(range(k-1,m)), set(range(m+k-1,2*m))-({m+k-1} if shift else set())) for k in range(2,m+1) for shift in range(2)]
        for k in range(m-2):
            for i in range(2,m-k):
                for a,b in [(i+k-1,m+i-1),(i-1,m+i+k)]:
                    c=sum(((a in S) != (b in T)) for S,T in cuts)
                    assert c==2*k+1,(m,k,i,a,b,c)
for m in range(3,201):
    check(m,0);check(m,1)
for m in range(2,101):
    a=[2*m+2*i-2 for i in range(1,m+1) for _ in range(2)]
    b=[2*m-2*i+1 for i in range(1,m+1) for _ in range(2)]
    for i in [-2,-1]:a[i]-=1;b[i]+=1
    d=a+b;eg(d)
    for k in range(1,m+1):assert delta(d,set(range(2*k-2,2*m)),set(range(2*m+2*k-2,4*m)))==4
q=F(19,10)
s=sum(F(r,1+q**r) for r in range(1,20,2))
assert s>1
print('396 odd/even unit-slack families; 99 original dense families; exact pair multiplicities for m<=25; rational lower certificate: PASS')
print('Partial sum at exp(g)=19/10:',float(s))
import math
lo,hi=.5,1.0
for _ in range(70):
    x=(lo+hi)/2
    if sum(r/(1+math.exp(r*x)) for r in range(1,601,2))>1:lo=x
    else:hi=x
C=.9**.9*.1**.1
print('g* (numerical):',lo)
print('upper constant:',2/.9*asinh(math.sqrt(C)/2))
