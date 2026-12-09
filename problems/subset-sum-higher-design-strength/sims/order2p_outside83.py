"""Exact finite outside-target contrast certificate for order-2p mixed directions."""
from math import comb
from order2p_mixed83 import prime,C,raw,full_dp,inc

def count_res(f,N,T):
    r0=T or f
    return 0 if r0>N else (N-r0)//f+1
def oddraw(f,k,T):
    T%=f;r0=T or f;v=count_res(f,k,T)
    return -f*((k*(k+1)//2 if T==0 else 0)-v*(k-r0+1)+f*v*(v-1)//2)
def evenraw(f,j,T,eps):
    T%=f;r0=T*((f+1)//2)%f;v=count_res(f,j,r0)
    return -eps*f*((j if T==0 else 0)-v)
def inclusive_odd(m,d,f,k,x):
    if f==1:return 0
    T=x%f;out=0;c=1;n=2*m//d
    for l in range((k-1)//d+1):
        out+=(-1)**l*c*oddraw(f,k-d*l,T)
        c=c*(n-l)//(l+1)
    return out
def inclusive_even(m,d,f,j,x):
    if f==1:return 0
    T=x%f;out=0;c=1;n=m//d;eps=(-1)**x
    for l in range((j-1)//d+1):
        out+=(-1)**l*c*evenraw(f,j-d*l,T,eps)
        c=c*(n-l)//(l+1)
    return out
def rawcontrast(p,g,k,x):
    m=p*g;R=x%g
    assert R!=0
    def unit(y):
        out=0
        for r in range(R,k+1,g):
            i=((x-r*y)//g)%(2*p)
            if i<=k-r:out+=1+(k-r-i)//(2*p)
        return out
    return m*(unit(1)+unit(m+1))
def leading(p,g,h,offset,x):
    c0=(p-1)*(p+2)//2;c1=(p-1)*(p-2)//2
    a=C(2*g-3,2*h-1);b=C(2*g-3,2*h-2)
    if offset==2:c0,c1=c1,c0
    return p*(c0*a-c1*b)-(-1)**(x+h-1)*p*(p-1)*C(g-2,h-1)
def contrast(p,g,h,offset,x):
    m=p*g;k=2*p*h-offset;j=k//2
    out=rawcontrast(p,g,k,x)-oddraw(g,k,x)-evenraw(g,j,x,(-1)**x)
    out+=leading(p,g,h,offset,x)
    d=p*p
    while d<=g:
        f=d//p
        out+=inclusive_odd(m,d,d,k,x)-inclusive_odd(m,d,f,k,x)
        out+=inclusive_even(m,d,d,j,x)-inclusive_even(m,d,f,j,x)
        d*=p
    return out
def profiles(p,e):
    g=p**e;m=p*g
    for v in range(1,e):
        b=g//p**v
        for h in range(b,(g-1)//2+1,b):
            for off in (0,2):
                for t in range(1,p):
                    for x in (p**v*t,p**v*t+m):yield h,off,x
def finite():
    pairs=[];count=0
    for p in range(3,46,2):
        if not prime(p):continue
        e=2
        while p**e<2048:
            g=p**e;cnt=0
            for h,off,x in profiles(p,e):
                a=contrast(p,g,h,off,x)
                assert a!=0,(p,e,h,off,x)
                cnt+=1
            print('PASS',p,e,g,cnt,flush=True)
            count+=cnt;pairs.append((p,e,cnt));e+=1
    return pairs,count
def literal():
    cnt=0
    for p,e in ((3,2),(3,3),(5,2)):
        g=p**e;m=p*g;n=2*m;dp=full_dp(n,g,m)
        for h,off,x in profiles(p,e):
            k=2*p*h-off
            exact=m*(2*inc(dp,n,k,x,m)-inc(dp,n,k,x,1)-inc(dp,n,k,x,m+1))
            assert exact==contrast(p,g,h,off,x),(p,e,h,off,x,exact,contrast(p,g,h,off,x))
            assert rawcontrast(p,g,k,x)==m*(raw(n,g,k,x,1)+raw(n,g,k,x,m+1))
            cnt+=1
        print('literal DP',p,e,'PASS',flush=True)
    return cnt
if __name__=='__main__':
    ps,cnt=finite()
    assert (len(ps),cnt)==(21,22184)
    print('pairs',len(ps),'profiles',cnt,flush=True)
    assert literal()==80
    print('literal checks 80 PASS')
