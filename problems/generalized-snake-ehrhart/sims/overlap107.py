"""Exact replay of overlap two-cut beta formula and two sufficient bounds."""
from math import comb, factorial
from fractions import Fraction as F
from itertools import product
from functools import lru_cache
from random import Random

def rook(a, b, lo, hi):
    dp=[[1]*(b+1)]+[[0]*(b+1) for _ in range(min(a,b))]
    for i in range(a):
        prev=[r[:] for r in dp]
        for k in range(1,len(dp)):
            for j in range(1,b+1):
                dp[k][j]=dp[k][j-1]+prev[k][j]-prev[k][j-1]+(prev[k-1][j-1] if lo[i]<=j-1<hi[i] else 0)
    return [d[-1] for d in dp]

def direct(u,v,w,s,b,z):
    a=u+v+w; c=s+b+z; n=a+c
    h=rook(a,c,[0]*u+[s]*v+[s]*w,[s+b]*u+[s+b]*v+[c]*w)
    return sum(F((-1)**k*r,n*comb(n-1,k)) for k,r in enumerate(h))

@lru_cache(None)
def beta(a,b):
    return F(factorial(a-1)*factorial(b-1),factorial(a+b-1))

def terms(u,v,w,s,b,z):
    R=min(s,u)+min(z,w); M=s+z+v+u+w; q=[0]*(R+1)
    for j in range(b+1):
        k=b-j; weight=comb(s+j-1,j)*comb(z+k-1,k)
        for h in range(min(s,u)+1):
            for l in range(min(z,w)+1):
                q[h+l]+=weight*comb(s,h)*comb(u+j,u-h)*comb(z,l)*comb(w+k,w-l)
    return [c*beta(M-r,b+r+1) for r,c in enumerate(q)]

def threshold(u,w,s,b,z):
    C1=(b+1)*(s*u+z*w)
    C2=min(s,u)*(s+u+z*(w+1)-1)+min(z,w)*(z+w+s*(u+1)-1)
    return min(C1,C2)

def alt(q): return sum((-1)**i*x for i,x in enumerate(q))

@lru_cache(None)
def rectangle_inner(u,S,w,Z,p):
    n=u+S+w+Z+p
    return sum((-1)**(h+l)*comb(u,h)*comb(S,h)*comb(w,l)*comb(Z,l)*beta(n-h-l,h+l+1) for h in range(min(u,S)+1) for l in range(min(w,Z)+1))

def via_rectangles(u,v,w,s,b,z):
    # [T^b](1-T)^v integral x^(v-1) (1-Tx)^(-(v-1)) R R
    ans=F(0)
    for i in range(min(v,b)+1):
        for h in range(b-i+1):
            mult=comb(v+h-2,h) if v>=2 else int(h==0)
            if not mult:continue
            for j in range(b-i-h+1):
                k=b-i-h-j
                ans+=(-1)**i*comb(v,i)*mult*rectangle_inner(u,s+j,w,z+k,v+h)
    return ans

if __name__=='__main__':
    count=0
    for u,v,w,s,b,z in product(range(4),range(1,5),range(4),range(1,4),range(4),range(1,4)):
        q=terms(u,v,w,s,b,z); x=alt(q)
        assert direct(u,v,w,s,b,z)==x==via_rectangles(u,v,w,s,b,z),(u,v,w,s,b,z,x)
        if v>=threshold(u,w,s,b,z):
            assert all(a>b for a,b in zip(q,q[1:])) and x>0
        count+=1
    print('independent exact identity comparisons:',count)
    rng=Random(107)
    count=0
    for _ in range(1000):
        u,w=rng.randrange(16),rng.randrange(16);s,z=rng.randrange(1,16),rng.randrange(1,16);b=rng.randrange(101)
        v=max(1,threshold(u,w,s,b,z));q=terms(u,v,w,s,b,z)
        assert all(a>b for a,b in zip(q,q[1:])) and alt(q)>0
        count+=1
    print('threshold strict alternation checks:',count)
    # Full padding still fails to imply Legendre cone positivity.
    a=b=12;n=a+b;h=rook(a,b,[0]*10+[1]*2,[10]+[12]*11)
    j=6
    c=sum((2*j+1)*(-1)**(k+r+j-i)*F(hk*comb(k,r)*comb(j,i)*comb(j+i,i),n-k+r+i) for k,hk in enumerate(h) for r in range(k+1) for i in range(j+1))
    assert c==F(-11953,16860600)
    assert alt([F(hk,n*comb(n-1,k)) for k,hk in enumerate(h)])==F(1,276)
    print('full-padding obstruction:',h,'L6=',c)
