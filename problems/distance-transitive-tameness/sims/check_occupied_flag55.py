"""Exact A75 fixed-sheet arithmetic application of occupied-flag Hall.

Candidate enumeration is A75's divisor-complete arithmetic, not existence
of graphs. The exceptional infinite r=12 family is not enumerated.
"""
from functools import lru_cache

@lru_cache(None)
def divisors(n):
    n=abs(n); assert n
    a=[1]; p=2
    while p*p<=n:
        if n%p==0:
            b=a[:];q=1
            while n%p==0:
                n//=p;q*=p;a.extend(x*q for x in b)
        p=3 if p==2 else p+2
    if n>1:a.extend(x*n for x in a[:])
    return sorted(a)

def check(r,s,t,d):
    if s<2 or t<2 or d<1:return
    k=t*(t+s-1)
    if k%s:return
    l=k//s
    if not r<=l:return
    if r*(t+d-1)!=d*(2*t+s-1+d):return
    if k*(k-s)%r:return
    n=1+k+k*(k-s)//r
    b=t+d;a=b+s-1-r
    if a<0:return
    if ((n-1)*b-k)%(a+b):return
    f=((n-1)*b-k)//(a+b);g=n-1-f
    if min(f,g)<=0:return
    if (r-1)*n*t%(2*t+s-1):return
    m=(r-1)*n*t//(2*t+s-1);h=(r-1)*n-m
    if min(m,h)<=0:return
    if n*l%(s+1):return
    return (r,s,t,d,k,l,n,a,b)

def cases(r):
    out=[];exception=False
    for d in range(1,r):
        A=r-2*d;c=(d-1)*(r-d)
        if d==1:
            C=(r-1)**2*(r*r+1)*(r*r+r-1)
            for delta in divisors(C):
                if (delta+1)%r==0:out.append(((r-2)*(delta+1)//r,(delta+1)//r,d))
        elif d==r-1:continue
        elif A==0:
            s=d-1
            if s<2:continue
            if s==5:
                exception=True;continue
            C=(s-5)**2*(s-1)*(s+1)**2*(2*s+1)
            for delta in divisors(C):
                if (delta-s+1)%2==0:out.append((s,(delta-s+1)//2,d))
        else:
            C=c*(c+A)
            for s in divisors(C):
                if (d*s-c)%A==0:out.append((s,(d*s-c)//A,d))
    return sorted({x for s,t,d in out if (x:=check(r,s,t,d)) is not None}),exception

def prior(row):
    R,s,t,d,k,l,n,a,b=row;f=l-R;e=s*f-R
    return l==R or e<0 or f*(e+1)<R*(R-1) or (s==3 and f<=R-1)

def new(row):
    R,s,t,d,k,l,n,a,b=row;f=l-R
    return s>=3 and (s-2)*f<2*(R-1)

if __name__=='__main__':
    import sys
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 200
    old_unsolved=[];new_unsolved=[];rows=[];num=0;ss3=[]
    for r in range(2,lim+1):
        c,ex=cases(r);num+=len(c)
        if ex or any(not prior(q) for q in c):old_unsolved.append(r)
        if ex or any(not prior(q) and not new(q) for q in c):new_unsolved.append(r)
        for q in c:
            if q[1]==3:ss3.append(q)
            if not prior(q) and new(q):rows.append(q)
    print('candidates',num,'new Hall rows',len(rows))
    print('rows',rows)
    print('newly covered sheet counts',sorted(set(old_unsolved)-set(new_unsolved)))
    print('s=3 rows',ss3)
    if lim==200:
        assert num==92 and rows==[(56,3,21,40,483,161,4624,7,61)]
        assert set(old_unsolved)==set(new_unsolved)
