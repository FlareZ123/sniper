#!/usr/bin/env python3
"""A129 independent exact arithmetic for A41 mixed-direction review.
All finite cutoffs are justified by the analytic monotonicity arguments in
A41's manuscripts and the A129 review. Terminal bounds use only prime factors
of the group order: no abelian type enumeration, incidence vectors or subsets.
"""
from math import comb
from functools import lru_cache

def C(n,k):return comb(n,k) if 0<=k<=n else 0
@lru_cache(None)
def fac(n):
    p=2;out={}
    while p*p<=n:
        while n%p==0:out[p]=out.get(p,0)+1;n//=p
        p+=1 if p==2 else 2
    if n>1:out[n]=1
    return out

def divisors(n):
    ds=[1]
    for p,a in fac(n).items():ds=[d*p**b for d in ds for b in range(a+1)]
    return sorted(ds)
def H(m,k,d,h):
    if h>k:return 0
    if d>k:return 2*(k-h+1)
    return d*(C(2*m//d-2,(k-h)//d)+C(m//d-1,(k-h)//(2*d)))
def HD(m,k,d,h):
    if h%2==0:h+=d
    if h>k:return 0
    if 2*d>k:return k-h+1
    return d*C(m//d-2,(k-h)//(2*d))
def Jraw(k):return k*(k+3)//2

def maxJ2(m,k,signed=False):
    # noncyclic groups of m; exponent contains every prime; <= m/min prime
    from math import gcd,prod
    p=min(fac(m));rad=prod(fac(m))
    f=HD if signed else H
    # all groups considered here have exponent at least p*nextprime>p^2
    return max(sum(f(m,k,d,h) for h in range(1,min(d,k+1)) if gcd(h,d)==1) for d in divisors(m) if d%rad==0 and d<=m//p)

def tail(m,p,k,mode='general',signed=False):
    # no abelian type enumeration; uniform primary root bound
    f=HD if signed else H; F=fac(m); out=0
    for d in divisors(m):
        if d<=p or d%p:continue
        D=fac(d); a=D[p]
        if mode=='rank2' and a>F[p]-1:continue # exponent restriction
        if mode=='rank1':mult=p**(a-1)
        elif a==1:mult=1
        else:mult=p**(F[p]-1)
        for q,b in D.items():
            if q==p:continue
            # order exactly q^b; at most all nonzero primary elements
            mult*=q**F[q]-1
        out+=mult*sum(f(m,k,d,(d//p)*u) for u in range(1,p))
    return out

def vals(p,g,S,r):
    a=r*(r+1)//2-(r==p);b=(p-r-1)*(p-r-2)//2 if r<=p-2 else 0;c=p*(p-1)-a-b
    O=(-1)**S*(a*C(2*g-3,S)-c*C(2*g-3,S-1)+b*C(2*g-3,S-2))
    t=S//2;w=(p*S+r)//2-p*t;aa=min(w,p-1)
    E=(-1)**t*(aa*C(g-2,t)-(p-1-aa)*C(g-2,t-1))
    return O,E

# Independent finite remainders: all cutoffs are monotone in g by falling-factorial products.
from math import factorial,prod

def rat_gt(n,d,i,b):
    return i>=0 and n>=d*(i-1) and prod(n-d*h for h in range(i))>b*d**i*factorial(i)

def highsafe(p,s,g):
    if g>=32*p*p*(s+1):return True
    t=s//2;c=s//p;u=s-1-t;v=s-1-c;z=t-c
    return u>=1 and v>=2 and z>=2 and C(g-1,u)>4*p*g*s and rat_gt((2*p-2)*g-3*p,p,v,16*p*p*g*g*s*(s+1)) and rat_gt((p-2)*g-2*p,p,z,4*p*p*g*g*(s+1))
def lowsafe(p,s,g,inactive):
    t=s//2;u=s-1-t
    return C(g-1,u)>4*p*g*s and C(2*g-3,s-1)>(4*p if inactive else 8)*g*g*s*(s+1)**2 and C(g-2,t)>(2*p if inactive else 4)*g*(s+1)**2

def n_safe(p,s,g):return C(g,s-1-s//p)>16*g*p*(p-1)*(s+1)
def w_safe(p,j,g):return g>=3*j+1 and rat_gt((p-1)*g-2*p,p,j-j//p,36*p*g*(2*j+1))

def cutoff(lower,step,good):
    # lower itself is first eligible arithmetic progression member; search by index
    if good(lower):return lower
    lo=0;hi=1
    while not good(lower+step*hi):hi*=2
    while hi-lo>1:
        mid=(lo+hi)//2
        if good(lower+step*mid):hi=mid
        else:lo=mid
    assert good(lower+step*hi)
    return lower+step*hi

def oddceil(n):return n if n%2 else n+1

def elig(p,g,mode):
    F=fac(g)
    if mode=='rank2':return p in F and all(q>=p for q in F) and any(q>p for q in F)
    if mode=='inactive':return all(q>p for q in F) and any(e>=2 for e in F.values())
    if mode=='active':return all(q>=p for q in F) and any(q>p and e>=2 for q,e in F.items())
    raise ValueError(mode)

def V(q,k):return sum(k-h+2 for h in range(q,k+1,q))

def profiles_high(mode):
    Z=set();NZ=set();count=0;intervals=[]
    for p in (3,5,7,11,13):
        for s in range(p,120):
            lower=max(p*(p+2) if mode=='rank2' else (p+2)**2,s+1)
            if mode=='rank2':lower=p*oddceil((lower+p-1)//p);step=2*p
            else:lower=oddceil(lower);step=2
            upper=cutoff(lower,step,lambda g:highsafe(p,s,g))
            if upper>lower:intervals.append((p,s,lower,upper))
            for g in range(lower,upper,step):
                if not elig(p,g,mode):continue
                B=C(2*g//p,s//p)
                for r in range(1+(s%2==0),p+1,2):
                    m=p*g;k=p*s+r
                    if k>=m-1:continue
                    count+=1
                    O,E=vals(p,g,s,r)
                    if min(abs(O+E),abs(O-E))<=(2*m*k+2*k*k)*B:Z.add((p,g,s,r))
                    if C(2*g-2,s)-C(g-1,k//(2*p))<=4*g*k*(p-1)*B:NZ.add((p,g,s,r))
    print(mode,'high',len(intervals),'intervals, max cutoff',max(x[-1] for x in intervals),'profiles',count,'residuals',len(Z),len(NZ),len(Z|NZ))
    for p,g,s,r in sorted(Z|NZ):
        m=p*g;k=p*s+r;L=tail(m,p,k,'rank2' if mode=='rank2' else 'rank1');J=maxJ2(m,k);O,E=vals(p,g,s,r)
        z=min(abs(O+E),abs(O-E))-L-J
        nz=p*(C(2*g-2,s)-C(g-1,k//(2*p)))-2*(p-1)*L
        assert z>0 and nz>0,(mode,p,g,s,r,z,nz)
    return Z|NZ

def profiles_low(inactive):
    count=0;intervals=[]
    for p in range(7,150 if inactive else 48,2):
        if fac(p)!={p:1}:continue
        for s in range(5,p):
            lower=(p+2)**2 if inactive else p*(p+2);step=2 if inactive else 2*p
            upper=cutoff(lower,step,lambda g:lowsafe(p,s,g,inactive))
            if upper>lower:intervals.append((p,s,lower,upper))
            for g in range(lower,upper,step):
                if inactive and not elig(p,g,'inactive'):continue
                for r in range(1+(s%2==0),p+1,2):
                    k=p*s+r;O,E=vals(p,g,s,r);count+=1
                    R=(g-1)*V(p+2,k)+Jraw(k) if inactive else 2*g*(s+1)**2
                    assert min(abs(O+E),abs(O-E))>R,(p,g,s,r)
    print('inactive' if inactive else 'rank2','low',len(intervals),'intervals, max cutoff',max(x[-1] for x in intervals),'profiles',count)

def active():
    badN=set();badW=set();cn=cw=0;inN=[];inW=[]
    for p in (3,5,7,11,13):
        for s in range(max(p,4),15):
            lower=oddceil(max((p+2)**2,s+1));upper=cutoff(lower,2,lambda g:n_safe(p,s,g))
            if upper>lower:inN.append((p,s,lower,upper))
            for g in range(lower,upper,2):
                if not elig(p,g,'active'):continue
                B=C(2*g//p,s//p)
                for r in range(1+(s%2==0),p+1,2):
                    k=p*s+r
                    if k>=p*g-1:continue
                    cn+=1
                    if C(2*g-2,s-1)<=4*C(g-1,s//2)+8*g*k*(p-1)*B:badN.add((p,g,s,r))
    for p in (3,5,7,11,13,17,19,23):
        for j in range(p,25):
            lower=oddceil(max((p+2)**2,2*j+3));upper=cutoff(lower,2,lambda g:w_safe(p,j,g))
            if upper>lower:inW.append((p,j,lower,upper))
            for g in range(lower,upper,2):
                if not elig(p,g,'active'):continue
                k=(2*j+1)*p-1;A=C(g-2,j)-C(g-2,j-1);B=C(g//p,j//p);cw+=1
                z=(p-1)//4 if p%4==1 else (p+1)//4
                if p*z*A<=(p*k*k+2*(p-1)*p*g*k)*B:badW.add((p,g,j))
    print('active N',len(inN),'intervals, max cutoff',max(x[-1] for x in inN),'profiles',cn,'residuals',len(badN))
    print('active W',len(inW),'intervals, max cutoff',max(x[-1] for x in inW),'profiles',cw,'residuals',len(badW))
    for p,g,s,r in badN:
        k=p*s+r;L=tail(p*g,p,k,'rank1');assert p*C(2*g-2,s-1)>4*p*C(g-1,s//2)+4*(p-1)*L
    for p,g,j in badW:
        k=(2*j+1)*p-1;L=tail(p*g,p,k,'rank1',True);J=maxJ2(p*g,k,True);z=(p-1)//4 if p%4==1 else (p+1)//4
        assert p*z*(C(g-2,j)-C(g-2,j-1))>2*(p-1)*L+2*p*J
    return badN,badW

def full_scan():
    a=profiles_high('rank2');b=profiles_high('inactive');profiles_low(False);profiles_low(True);c,d=active();print('ALL universal-order terminal tests PASS',len(a),len(b),len(c),len(d))
def low_exception():
    from math import gcd
    for p,q,d in [(3,5,2),(3,7,3),(5,11,2)]:
        g=p*q**(d-1); k=3*p-1; s,r=divmod(k-1,q); r+=1
        O,E=vals(q,g,s,r)
        assert min(abs(O+E),abs(O-E))>(p-1)*V(p,k)+Jraw(k)
    O,E=vals(7,21,1,1); assert (O,E)==(-8,4)
    for e in (-1,1):
        A=[O+e*E,0,0]; B=[0,0,0]
        for h in (3,6):
            for a in (1,2):
                for i in range(9-h):A[(i-1)*a%3]+=1+e*(-1)**i
        for h in range(1,9):
            if gcd(h,21)==1:
                for i in range(9-h):B[(i-1)*pow(h,-1,3)%3]+=1+e*(-1)**i
        red=lambda L:(L[0]-L[2],L[1]-L[2])
        assert red(A)==(-8,0) and red(B)==((4,0) if e==-1 else (-4,2))
    print('low active exceptional families and final cubic coefficient PASS')

if __name__=='__main__':
    full_scan(); low_exception()
