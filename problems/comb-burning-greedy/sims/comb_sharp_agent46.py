from heapq import heapify, heappop, heappush
from math import isqrt


def capacity(n,t,s):
    a=[t-abs(j-s) for j in range(n)]; heapify(a)
    for r in range(t-2,-1,-1): heappush(a,heappop(a)+2*r+1)
    return a[0]


def formula(n,t):
    q,r=divmod(t-1,n)
    return t-n+1+q*q*n+2*q*r+r+((n-r-1)//2 if q%2==0 else max(0,(r-1)//2))


def check_cover(n,m,t,balls):
    assert sorted(balls)==list(range(t))
    for j in range(n):
        ints=[]
        for r,(p,d) in balls.items():
            assert 0<=p<n and 0<=d<m
            if p==j: a,b=max(0,d-r),min(m-1,d+r)
            else: a,b=0,min(m-1,r-d-abs(j-p))
            if a<=b: ints.append((a,b))
        end=-1
        for a,b in sorted(ints):
            assert a<=end+1,(n,m,t,j,a,end)
            end=max(end,b)
        assert end==m-1


def construct(n,t,h=None):
    h=h if h is not None else isqrt(n-1)+1
    assert n<=t-h<=2*n and 1<=h<=n
    L=t-h; a=L-n; D=((n+h-1)//h)//2
    m=5*t-4*n-5*h+1-D
    assert m>0
    balls={}
    for i in range(h):
        p=(i*n//h+((i+1)*n//h-1))//2
        balls[t-1-i]=(p,0)
    c=[max(r+1-abs(j-p) for r,(p,d) in balls.items()) for j in range(n)]
    groups=[(i,2*a-1-i) for i in range(a)]+[(r,) for r in range(2*a,L)]
    assert len(groups)==n
    for j,g in enumerate(groups):
        end=c[j]
        for r in g:
            balls[r]=(j,min(end+r,m-1))
            end+=2*r+1
        assert end>=m
    check_cover(n,m,t,balls)
    return m


def family(k):
    t=9+8*k; m=(t*t+2*t-3)//4
    groups=[[6,1],[7],[4,3],[5,2,0]]
    for b in range(k):
        start=8+8*b
        for j in range(4): groups[j]+=[start+j,start+7-j]
    balls={t-1:(1,0)}
    for j,g in enumerate(groups):
        end=t-abs(j-1)
        for r in sorted(g,reverse=True):
            balls[r]=(j,end+r);end+=2*r+1
        assert end==m
    check_cover(4,m,t,balls)
    assert (t-1)**2+2*(t-1)+1<4*m
    assert max(capacity(4,t,s) for s in range(4))==m-1
    assert capacity(4,t+1,0)==m+(t-1)//2


if __name__=='__main__':
    for k in range(101): family(k)
    f=0; a=0; c=0
    for n in range(2,81):
        for t in range(n,5*n+1):
            assert formula(n,t)==max(capacity(n,t,s) for s in {0,(n-1)//2,n//2,n-1})
            f+=1
        h=isqrt(n-1)+1
        for t in range(n+h,2*n+1):
            m=construct(n,t,h); assert m<=5*t-4*n; c+=1
    for n in range(2,1001):
        for t in range(n,5*n+1):
            upper=(t*t+(n-2)*t+1)//n
            if t<2*n: upper=min(upper,5*t-4*n)
            s=(20*t+18)//19+1
            assert formula(n,s)>=upper,(n,t,upper,s,formula(n,s))
            a+=1
    for n in (100,1000,10000):
        t=19*n//10; h=isqrt(n-1)+1
        m=5*t-4*n-5*h+1-((n+h-1)//h)//2
        lo=n; hi=2*n+1
        while lo<hi:
            mid=(lo+hi)//2
            if formula(n,mid)>=m: hi=mid
            else: lo=mid+1
        print('sharpness',n,t,m,lo,lo/t)
    print('PASS family=101 formula=',f,'covers=',c,'bounds=',a)
