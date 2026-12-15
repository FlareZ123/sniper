"""Independent direct double-sum replay of A106/A72, through order 40."""
from functools import cache
from math import comb, prod
import sys
BETA=512
MASK=(1<<BETA)-1
@cache
def W(c,j): return prod(c-2*i-1 for i in range(j))
@cache
def K(a,c,r):
    assert a>=2*r>=0 and c>=0
    if not c: return int(r==0)
    z=K(a,c-1,r)<<BETA
    if c>=2: z+=(c-1)*S(a,c-2,r)
    if r: z+=S(a-2,c,r-1)
    return z
@cache
def P(a,k):
    if a<2*k: return 0
    return P(a-1,k)+K(a,1,k)
@cache
def S(a,b,r):
    z=K(a,b+1,r)
    for t in range(b//2+1):
        for e in range(r+1):
            if 2*(t+e)<=a+b-1:
                z+=comb(t+e,e)*W(b,t)*K(a-2*e,b-2*t,r-e)*P(a+b-1,t+e)
    return z
@cache
def T(n,m):
    if n==0: return 1
    if m<=0: return 0
    if m>n: return T(n,n)
    z=sum(T(n-1,j) for j in range(1,m+1))<<BETA
    for u in range(1,min(m,n-1)+1): z+=(n-2+u)*(T(n-1,u)-T(n-1,u-1))
    for r in range((n-2-m)//2+1): z+=(n-2+m)*P(n-2-m,r)*D(n-2,m,r)
    return z
@cache
def D(p,m,r):
    l=p-2*r
    assert l>=m>=0
    return T(l,m)*prod(l+m+2*j for j in range(r))
seen=set()
with open(sys.argv[1]) as f:
    for line in f:
        if not line.startswith("ROW "): continue
        _,n,*vals=line.split(); n=int(n)
        if n>40: break
        z=T(n,n)
        a=[(z>>(BETA*e))&MASK for e in range(n+1)]
        assert a==list(map(int,vals)), n
        assert sum(a)==prod(range(1,2*n,2))
        seen.add(n)
assert seen==set(range(1,41))
print("PASS direct double-sum reference: every coefficient through n=40")
