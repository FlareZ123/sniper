"""Exact all-order linear-profile feasibility certificate, no floating point.

Run python3 linear_limit59.py. The finite prefix enumeration proves exclusion
for 11..33; the elementary envelope proves 34..999 and seeds the analytic tail.
The manuscript proves that every excluded node violates a necessary condition.
"""
from bisect import bisect_left, bisect_right
from math import isqrt
from fractions import Fraction as Q
from functools import cmp_to_key

# X <= sqrt(r) Y / X >= sqrt(r) Y, when Y >= 0.
def le(r,x,y):
    assert y>=0
    return x<=0 or x*x<=r*y*y

def ge(r,x,y):
    assert y>=0
    return x>=0 and x*x>=r*y*y

def limits(r,n,v,is_sum):
    s=isqrt(r); T=s*(s+1)//2; b=r-1
    if is_sum:
        return ge(r,b*(v+r)-(r*s-T),b*n+s-T) and le(r,b*v+r*s-T,b*(n+1)-s+T)
    return ge(r,b*r*(v+1)-r*(s-T),b*n+r*s-T) and le(r,b*r*v+r*(s-T),b*n+r*(b-s)+T)

def exclude(r):
    a=[0,1,2,2]; p=[0,1,3,5]; nodes=0; depth=0
    def S(n): return p[n]-p[max(0,n-r)]
    def append(v):
        n=len(a);a.append(v);p.append(p[-1]+v)
        return limits(r,n,v,False) and limits(r,n,S(n),True)
    def trim(sz): del a[sz:];del p[sz:]
    def rec(m,prev):
        nonlocal nodes,depth
        nodes+=1;depth=max(depth,m)
        assert m<=24, ('a feasible branch survived the certified depth',r,m)
        assert len(a)>m+1
        lo=max(S(m),prev+1);hi=min(S(m+1)-1,prev+r)
        old=len(a)
        for b in range(old-1,hi+1):
            if b>=old and not append(m): break
            if b<lo: continue
            sz=len(a); assert sz>m+2
            rec(m+1,b);trim(sz)
        trim(old)
    for b2 in (3,4):
        trim(4)
        if not all(limits(r,n,a[n],False) and limits(r,n,S(n),True) for n in range(1,4)):continue
        if not append(3 if b2==3 else 2):continue
        rec(3,b2)
    return nodes,depth

def prefix_envelope(N=999):
    L=[0,1,2,2,2];U=[0,1,2,2,3];SL=[0,1,3,5,7];SU=[0,1,3,5,8]
    for n in range(5,N+1):
        l=max(L[-1],bisect_right(SU,n)-1)
        u=min(U[-1]+1,bisect_left(SL,n))
        assert l<=u
        L.append(l);U.append(u);SL.append(SL[-1]+l);SU.append(SU[-1]+u)
    # Crude rational-power induction seeds, 17/20 n^(3/5) <= a(n) <= 8/5 n^(5/8).
    for n in range(1,101):
        assert (20*L[n])**5>=17**5*n**3
        assert (5*U[n])**8<=8**8*n**5
    # Inductive inequalities at n>=100 and analytic r>=1000 tail.
    assert 32**5*2**8 < 17**5*3**8  # (32/17)^(5/8) < 3/2
    assert 3**5*100**3 > 40**5  # .15 n^(.6)>2
    assert 100**5 > 10**8 # .1 n^(.625)>1
    assert 1000*20**10 > 39**10 # r^(.1)>39/20
    assert Q(17,32)*Q(39,20)>1+Q(1,1000)
    for r in range(34,N+1):
        assert not limits(r,r,SL[r],True) and not le(r,(r-1)*SL[r]+r*isqrt(r)-isqrt(r)*(isqrt(r)+1)//2,(r-1)*(r+1)-isqrt(r)+isqrt(r)*(isqrt(r)+1)//2)
    print('Envelope excludes all r=34..999; analytic tail seeds pass.',flush=True)

# Exact rational quadratic arithmetic, pair (A,B) = A+B sqrt(r).
def add(x,y):return x[0]+y[0],x[1]+y[1]
def neg(x):return -x[0],-x[1]
def sub(x,y):return add(x,neg(y))
def mul(r,x,y):return x[0]*y[0]+r*x[1]*y[1],x[0]*y[1]+x[1]*y[0]
def cmp(r,x,y):
    a,b=sub(x,y)
    sign=lambda x:(x>0)-(x<0)
    if not b:return sign(a)
    if not a:return sign(b)
    if sign(a)==sign(b):return sign(a)
    return sign(a)*sign(a*a-r*b*b)
def fl(r,x):
    a,b=x;s=isqrt(r)
    lo=min(a+b*s,a+b*(s+1));hi=max(a+b*s,a+b*(s+1))
    lo=lo.numerator//lo.denominator;hi=hi.numerator//hi.denominator+1
    while hi-lo>1:
        m=(lo+hi)//2
        if cmp(r,x,(Q(m),Q(0)))>=0:lo=m
        else:hi=m
    return lo

def positive_case(r,d,prefix):
    c=(Q(0),Q(1,r));zero=(Q(0),Q(0))
    b=lambda n:fl(r,add(d,(Q(0),Q(n,r))))
    a=lambda n:0 if n<=0 else prefix[n-1] if n<=len(prefix) else b(n)
    # Sawtooth Phi at all breakpoints, computed exactly on the whole circle.
    vals=[]
    for k in range(r):
        v=zero
        for j in range(r):
            z=(Q(0),Q(k-j,r));v=add(v,sub(z,(Q(fl(r,z)),Q(0))))
        vals.append(v)
    order=cmp_to_key(lambda x,y:cmp(r,x,y))
    K=min(vals,key=order);H=add(max(vals,key=order),(Q(1),Q(0)))
    D=sub(mul(r,(Q(1),Q(1)),d),(Q(r-1,2),Q(0)))
    assert cmp(r,D,mul(r,c,H))>=0
    upper=cmp(r,D,add((Q(1),Q(0)),mul(r,c,K)))
    if r==2:assert upper==0 and d==c and cmp(r,vals[0],vals[1])<0
    else:assert upper<0
    N=len(prefix)+r
    assert a(1)==1 and all(a(n)<=a(n+1)<=a(n)+1 for n in range(1,N+1))
    for n in range(1,N):assert a(sum(a(n-j) for j in range(r)))==n,(r,n)
    assert sum(a(N-j) for j in range(r))>len(prefix)
    # For n>=N both the window and outer argument use b; all-phase bounds
    # imply the tail equation (r=2 equality at phase 0 never occurs at n>=2).
    print('exact positive order',r,'patch length',len(prefix),flush=True)

def positives():
    for r,d,p in [(2,(Q(0),Q(1,2)),[]),(3,(Q(17,20),Q(0)),[]),(5,(Q(9,8),Q(0)),[]),(6,(Q(6,5),Q(0)),[]),(7,(Q(34,25),Q(0)),[]),(8,(Q(139,100),Q(0)),[1,2,2,3]),(10,(Q(15553,10000),Q(0)),[1,2,2,3,3,3,3,4,4,4,5,5,5,6,6,6,7])]:
        positive_case(r,d,p)
    for r,period,inc,prefix,b in [(4,4,2,[],lambda n:2*(n//4)+min(n%4,2)),(9,3,1,[1,2,2,3],lambda n:(n+4)//3)]:
        a=lambda n:0 if n<=0 else prefix[n-1] if n<=len(prefix) else b(n)
        N=len(prefix)+r
        assert a(1)==1 and all(a(n)<=a(n+1)<=a(n)+1 for n in range(1,N+period+1))
        assert sum(a(N-j) for j in range(r))>len(prefix)
        for n in range(1,N+period):assert a(sum(a(n-j) for j in range(r)))==n,(r,n)
        assert r*inc==period*isqrt(r)
        # S(n+period)=S(n)+r inc, and b shifts by inc per period;
        # for these square cases b(S+r inc)=b(S)+period.
        assert r*inc*inc==period*period
        print('exact periodic positive order',r,'patch length',len(prefix),flush=True)

if __name__=='__main__':
    positives();prefix_envelope()
    count=0
    for r in range(11,34):
        nodes,depth=exclude(r);count+=nodes
        print('excluded',r,nodes,'depth',depth,flush=True)
    print('total nodes',count)
