"""Exact finite contrast tail for order-2p mixed directions."""
from math import comb,isqrt

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def C(n,r):return comb(n,r) if 0<=r<=n else 0
def raw(n,a,k,x,y):
    return sum(max(0,1+(k-r-((x-r*y)%n)//a)//(n//a))
               for r in range(1,k+1) if (x-r*y)%a==0)

def rawcontrast(p,g,h,X):
    m=p*g; L=(p-1)//2; j=p*h+L;k=2*j; s=X%2
    T=X%p
    F=lambda v:(2*v-s+p-1-T)//p
    D0=h*sum(F(v) for v in range(1,p+1))+p*h*(h-1)+sum(F(v)+2*h for v in range(1,L+1))
    def unit(y):
        return sum(max(0,1+(k-g*v-(X-v*y)%(2*p))//(2*p)) for v in range(1,k//g+1))
    D1,D2=unit(1),unit(p+1)
    return -m*(2*D0-D1-D2)

def oddraw(f,k):
    v=k//f
    return -f*(k*(k+1)//2-v*(k+1)+f*v*(v+1)//2)
def evenraw(f,j,eps):return -eps*f*(j-j//f)
def inclusive_odd(m,d,f,k):
    if f==1:return 0
    return sum((-1)**l*comb(2*m//d,l)*oddraw(f,k-d*l) for l in range((k-1)//d+1))
def inclusive_even(m,d,f,j,eps):
    if f==1:return 0
    return sum((-1)**l*comb(m//d,l)*evenraw(f,j-d*l,eps) for l in range((j-1)//d+1))
def contrast(p,g,h,X):
    m=p*g;L=(p-1)//2;j=p*h+L;k=2*j;eps=(-1)**X
    out=rawcontrast(p,g,h,X)-oddraw(g,k)-evenraw(g,j,eps)
    out-=p*p*L*(C(2*g-3,2*h)-C(2*g-3,2*h-1))
    out-=p*eps*(-1)**h*L*(C(g-2,h)-C(g-2,h-1))
    d=p*p
    while d<=g:
        f=d//p
        out+=inclusive_odd(m,d,d,k)-inclusive_odd(m,d,f,k)
        out+=inclusive_even(m,d,d,j,eps)-inclusive_even(m,d,f,j,eps)
        d*=p
    return out

def smalloutside():
    checks=0
    for p in (3,5):
        for k in range(p+1,p*p,2):
            for s in (0,1):
                assert any(sum((k-r+1+(-1)**s*(r%2==0))//2 for r in range(r0,k+1,p))%p!=0
                           for r0 in range(1,p))
                checks+=1
    return checks

def full_dp(n,a,m):
    dp=[[0]*n for _ in range(m)];dp[0][0]=1
    seen=0
    for y in range(n):
        if y in (0,a):continue
        seen+=1
        for k in range(min(seen,m-1),0,-1):
            prev=dp[k-1];row=dp[k]
            for x in range(n):row[(x+y)%n]+=prev[x]
    return dp
def inc(dp,n,k,x,y):
    return sum((-1)**(r-1)*dp[k-r][(x-r*y)%n] for r in range(1,k+1))

def literal_dp_checks():
    cnt=0
    for p,g in ((3,3),(3,9),(3,27),(5,5),(5,25),(7,7)):
        m=p*g;n=2*m;L=(p-1)//2;dp=full_dp(n,g,m)
        for h in range(1,(g-1)//2+1):
            k=p*(2*h+1)-1
            for X in (L,L+p):
                x=g*X
                exact=m*(2*inc(dp,n,k,x,m)-inc(dp,n,k,x,1)-inc(dp,n,k,x,m+1))
                assert exact==contrast(p,g,h,X)
                cnt+=1
    return cnt

if __name__=='__main__':
    assert smalloutside()==26
    print('outside small-prime divisibility profiles 26',flush=True)
    pairs=[];profiles=0;directchecks=0
    for p in range(3,2048,2):
        if not prime(p):continue
        g=p
        while g<2048:
            if g!=p or p<19:
                count=0
                for h in range(1,(g-1)//2+1):
                    for X in ((p-1)//2,(p-1)//2+p):
                        v=contrast(p,g,h,X)
                        assert (v==0)==(h==(g-1)//2),(p,g,h,X,v)
                        count+=1
                        if g<=27:
                            m=p*g;k=p*(2*h+1)-1;x=g*X
                            assert rawcontrast(p,g,h,X)==-m*(2*raw(2*m,g,k,x,m)-raw(2*m,g,k,x,1)-raw(2*m,g,k,x,m+1))
                            directchecks+=1
                pairs.append((p,g,count));profiles+=count
                print('PASS',p,g,count,flush=True)
            g*=p
    assert (len(pairs),profiles,directchecks)==(27,11786,108)
    print('pairs',len(pairs),'profiles',profiles,'literal raw checks',directchecks)
    assert literal_dp_checks()==70
    print('literal subset DP contrasts 70 PASS')
