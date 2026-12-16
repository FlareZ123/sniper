"""Independent exact replay of Bell-Skandera rank exclusions.
No imported author code. Uses integer comparisons, exact KK supports,
fixed-point outward logarithms, and interval subdivision.
"""
from math import comb,isqrt
from fractions import Fraction as Q
from functools import lru_cache
import sys,time

S=2**52

def mullo(a,b):return a*b//S

def mulhi(a,b):return (a*b+S-1)//S

@lru_cache(maxsize=100000)
def log_unit(x,y):
    # exact input x/y in [1,2]; return log bounds in units 1/S.
    assert y<=x<=2*y
    zlo=(x-y)*S//(x+y); zhi=((x-y)*S+x+y-1)//(x+y)
    tlo=mullo(zlo,zlo); thi=mulhi(zhi,zhi)
    lo=hi=0; a,b=zlo,zhi
    for k in range(12):
        n=2*k+1
        lo+=2*a//n; hi+=(2*b+n-1)//n
        a=mullo(a,tlo);b=mulhi(b,thi)
    # omitted 2 z^25/25 * 9/8 <= z^25/10
    return lo,hi+(b+9)//10

L2=log_unit(2,1)

@lru_cache(maxsize=200000)
def log_bounds(x,y):
    assert x>0 and y>0
    if x<y:
        l,h=log_bounds(y,x);return -h,-l
    k=x.bit_length()-y.bit_length()
    if x < y<<k:k-=1
    y<<=k
    # round the mantissa to avoid large multiplications and increase caching
    a=x*S//y;b=(x*S+y-1)//y
    l=log_unit(a,S)[0]+k*L2[0]
    h=log_unit(b,S)[1]+k*L2[1]
    return l,h

def lq(x):return log_bounds(x.numerator,x.denominator)

def kk(a,i):
    total=0
    while a:
        lo=i;hi=2*i+1
        while comb(hi,i)<=a:hi*=2
        while hi-lo>1:
            mid=(hi+lo)//2
            if comb(mid,i)<=a:lo=mid
            else:hi=mid
        a-=comb(lo,i);total+=comb(lo,i+1);i-=1
    return total

def lower(d,i,B,T):
    n=B*B*5**min(i,d-i);den=4**min(i,d-i)
    l=isqrt(n//den);l+=l*l*den<n
    if d>=5:l=max(l,(B*T+d-1)//d)
    return l

def vertex(i,m,s):
    h=m-i;n=s.numerator;den=s.denominator
    aa=comb(m,i);bb=comb(m,i+1)
    if n==0:return aa+i-1,bb
    if i-1 <= h+1:
        for j in range(1,i):
            g=min(h,j*n//den)
            aa+=comb(j+g,j);bb+=comb(j+g,j+1)
    else:
        for g in range(h+1):
            lo=max(1,(g*den+n-1)//n)
            hi=i-1 if g==h else min(i-1,((g+1)*den-1)//n)
            if lo<=hi:
                aa+=comb(hi+g+1,g+1)-comb(lo+g,g+1)
                if g:bb+=comb(hi+g+1,g)-comb(lo+g,g)
    return aa,bb

def support(i,m,x):
    # Binary search slopes on mesh fine enough to isolate adjacent slopes.
    # ANY chosen slope yields a certified affine lower bound, even if search
    # does not find the optimal one. Round up at each candidate rational.
    scale=(i-1)**2+1
    low,hi=0,(m-i)*scale
    while low<hi:
        mid=(low+hi)//2
        a,_=vertex(i,m,Q(mid,scale))
        if a>=x:hi=mid
        else:low=mid+1
    s=Q(low,scale);a,b=vertex(i,m,s)
    return a,b,s

def newtonmask(d,i,a,b,B,T):
    # Compare exact powers for low ranks; log intervals otherwise.
    r=Q((i+1)*b,(d-i)*a); A=Q(a,B)
    if i<=16:
        return int(r**i>A) | (2*int(r**(i-1)>A*Q(d,T)))
    rl=lq(r)[0]; ah=lq(A)[1];tl=log_bounds(T,d)[0]
    return int(i*rl>ah) | (2*int((i-1)*rl>ah-tl))

def saddle(d,i,A,R):
    # Use rational bound log(1+1/R)>=1/(R+1).
    lA=lq(A)[1]; lZ=log_bounds(d+1,i+1)[1]
    return (d-i)*(R+1)<Q(11*d,8)+Q(3*d,4)/(R+1)-Q(3*d,2)*(Q(lA,S*i)+Q(lZ,S))

def coarse(d,i,B,T,a,ratio):
    # On a leading interval, ratio=(i+1)b/a >= positive value.
    k=d-i;r=ratio/k;A=Q(a,B)
    if i<=16:
        if r**i>A or r**(i-1)>A*Q(d,T):return True
    else:
        rl=lq(r)[0];ah=lq(A)[1];tl=log_bounds(T,d)[0]
        if i*rl>ah or (i-1)*rl>ah-tl:return True
    return i>d//2 and saddle(d,i,A,Q(i+1,1)/ratio)

def exclude(d,i,m,B,T,l,r):
    # A lower affine bound of KK_i(a)+1, valid over this whole m interval.
    stack=[(l,r)];nodes=0
    while stack:
        l,r=stack.pop();nodes+=1
        if l==r:
            b=kk(l,i)+1
            if newtonmask(d,i,l,b,B,T):continue
            if i>d//2 and saddle(d,i,Q(l,B),Q(l,b)):continue
            return l,b,nodes
        mid=(l+r)//2
        x,y,s=support(i,m,mid)
        bl=y+1+s*(l-x);br=y+1+s*(r-x)
        if min(bl,br)<=0:bl=br=Q(comb(m,i+1)+1)
        if newtonmask(d,i,l,bl,B,T)&newtonmask(d,i,r,br,B,T):continue
        if i>d//2 and saddle(d,i,Q(r,B),max(Q(l,bl),Q(r,br))):continue
        stack.append((l,mid));stack.append((mid+1,r))
    return None,None,nodes

def scan(d):
    T=17719*d//10000+1 if d>=5 else d
    stats=[0,0,0,0]
    for i in range(2,d):
        k=d-i
        if i<=d//2 and i>66:continue
        if i>d//2 and 5**k>=4**k*(d+7)**14:continue
        B=comb(d,i);amin=lower(d,i,B,T)
        if i<=66:q=Q(k,i)*sum((Q(1,k+j) for j in range(1,i+1)),Q(0))
        else:q=Q(k*log_bounds(d,k)[1],i*S)
        q=min(q,1-Q(i+1,2*d))
        cap=(2*(1-q).denominator-1)//(1-q).numerator
        # New analytic low-rank trace filter (4.1) evaluated exactly.
        for e in range(1,cap+1):
            m=d+e-1;h=m-i;top=comb(m+1,i)-1
            if top<amin:continue
            stats[0]+=1
            if i<=d//2 and k>=2 and (d+e)*(k+1)**(i-1)<=T*(k-1)**(i-1):continue
            if h>=2 and coarse(d,i,B,T,top,Q(h-1)):continue
            if k==1 and h==1 and Q(11,8)-Q(3*log_bounds(top,B)[1],2*S*i)>=1:continue
            # Support test for the rational uniform ratio h-1/2.
            lam=Q(2*h-1,2);a,b=vertex(i,m,lam/(i+1))
            if (i+1)*b>=lam*a and coarse(d,i,B,T,top,lam):continue
            stats[1]+=1
            a,b,nodes=exclude(d,i,m,B,T,max(amin,comb(m,i)),top)
            stats[2]+=nodes
            if a is not None:
                print('BAD',d,i,m,a,b,flush=True);stats[3]+=1;return stats
    return stats

if __name__=='__main__':
    lo,hi=map(int,sys.argv[1:]);s=[0]*4;t=time.monotonic()
    for d in range(lo,hi+1):
        r=scan(d);s=[x+y for x,y in zip(s,r)]
        if r[-1]:raise SystemExit(1)
        if d%10==0 or d==hi:print(d,r,s,round(time.monotonic()-t,2),flush=True)
