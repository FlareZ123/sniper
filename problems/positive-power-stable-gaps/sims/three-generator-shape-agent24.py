from math import gcd
import heapq,random

def shape(a,b,c):
    assert gcd(a,b)==1
    l,y=a,0
    w,h=(c*pow(b,-1,a))%a,1
    while c*h-b*w<0:
        assert w>0 and l>w and h>y
        q=(l+w-1)//w
        if q==2:
            d=l-w; e=h-y
            z=min(w//d,(b*w-c*h+c*e+b*d-1)//(c*e+b*d))
            assert z>0
            l,w,y,h=l-z*d,w-z*d,y+z*e,h+z*e
        else:
            l,w,y,h=w,q*w-l,h,q*h-y
    assert 0<=w<l and 0<=y<h and l*h-w*y==a
    assert b*l-c*y>0 and c*h-b*w>=0
    return l,w,h,y

def fg(a,b,c):
    l,w,h,y=shape(a,b,c)
    F=max((l-1)*b+(h-y-1)*c,(l-w-1)*b+(h-1)*c)-a
    S=b*(h*l*(l-1)-y*w*(2*l-w-1))//2+c*(l*h*(h-1)-w*y*(2*h-y-1))//2
    G=(S-a*(a-1)//2)//a
    assert (S-a*(a-1)//2)%a==0
    X,Y,U,V=b*l,c*h,b*w,c*y
    m,M=min(U,V),max(U,V)
    delta=2*G-F-1
    assert delta*(X*Y-U*V)==m*(X-M)*(Y-M)
    assert 9*delta<=X+Y-m
    return F,G

def direct(a,b,c):
    d=[None]*a;d[0]=0;heap=[(0,0)]
    while heap:
        s,r=heapq.heappop(heap)
        if d[r]!=s:continue
        for g in (b,c):
            t=s+g;v=t%a
            if d[v] is None or t<d[v]:
                d[v]=t;heapq.heappush(heap,(t,v))
    return max(d)-a,(sum(d)-a*(a-1)//2)//a

def check():
    rng=random.Random(0)
    for _ in range(1000):
        a,b,c=(rng.randrange(2,100) for i in range(3))
        if gcd(a,b)==1:assert fg(a,b,c)==direct(a,b,c)
    print('PASS direct random')
    rows=[]
    for k in range(2,1001):
        a,b,c=(q**k-1 for q in (2,3,5))
        if gcd(a,b)!=1:continue
        F,G=fg(a,b,c)
        assert F<7**k-1
        rows.append((F/G,k))
    print('count',len(rows),'lowest ratios',sorted(rows)[:10])
if __name__=='__main__':check()
