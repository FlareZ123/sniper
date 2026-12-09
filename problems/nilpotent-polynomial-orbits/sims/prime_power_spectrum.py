"""Exact targeted prime-power orbit search with normalized Newton coefficients.
Necessary filters: residue rigidity, prime-power period lifting, finite exceptional
indices, and the six-step obstruction. Each witness is checked by exact evaluation.
"""
from functools import lru_cache
from math import isqrt, prod
import sys

@lru_cache(maxsize=200000)
def divisors(n):
    ds=[]
    for i in range(1,isqrt(n)+1):
        if n%i==0:
            ds.append(i)
            if i*i!=n:ds.append(n//i)
    return tuple(sorted(ds))

def isprime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))

def prime_or_square(n):
    return isprime(n) or (isqrt(n)**2==n and isprime(isqrt(n)))

def records(p):
    """Necessary (m, base period, multiplicative lift, primitive required) records.
    Excludes pure p-powers; m=2 separately realized.
    """
    out=set()
    for l in range(2,p):
        for d in divisors(p-1):
            m=l*d
            if m<=2:continue
            ks=[k for k in divisors(m) if k<m and k%l]
            if len(ks)>2 or len({k%l for k in ks})!=len(ks):continue
            if d>1 and not prime_or_square(d):continue
            q=isqrt(d)
            if d>1 and q*q==d and isprime(q):
                if not any(pow(a,d,p)==1 and pow(a,q,p)!=1 and (pow(a,q,p)+a-2)%p==0 for a in range(1,p)):continue
            if m==6 and p%4==3:continue
            out.add((m,l,d))
    fixed=set()
    for m,l,d in out:
        primitive=d>1 or (p-1)%l!=0 or not prime_or_square(l)
        q=isqrt(l)
        if not primitive and q*q==l and isprime(q):
            primitive=not any(pow(a,l,p)==1 and pow(a,q,p)!=1 and (pow(a,q,p)+a-2)%p==0 for a in range(1,p))
        fixed.add((m,l,d,primitive))
    for q in range(2,p):
        if not isprime(q):continue
        l=p if (p-1)%q==0 else q
        m=p*q
        if m==6 and p%4==3:continue
        fixed.add((m,l,q if l==p else 1,True))
    return sorted(fixed)

def newton_value(zs,cs,x):
    a=0
    for z,c in zip(reversed(zs),reversed(cs)):
        a=c+(x-z)*a
    return a

def search(p,v,m,l,D,e,stop_first=True):
    r=p**v; R=r//D
    assert r%D==0 and D>0
    nodes=0;hits=[]
    if m>R or R+e<=0:return hits,nodes
    if m==6 and (p%4!=1 or v%2 or D!=1 or e!=1):return hits,nodes
    if m>=5 and 2**m>3*R+1:return hits,nodes
    ds=divisors(m)
    powers=[p**s for s in range(v+1) if p**s<R]
    fixed={k:tuple(sign*x for x in powers for sign in (-1,1) if (x%p==0)==(k%l==0)) for k in ds if 1<k<m}
    if m==6:
        fixed[3]=tuple(p**s for s in range(1,v) if v%(2*s)==0 and (v//(2*s))%2==1)
    todo=[((0,1),(1,))]
    while todo:
        zs,cs=todo.pop();i=len(zs)-1;z=zs[-1];x=R+e*z;nodes+=1
        Q=newton_value(zs[:-1],cs,z);M=prod(z-a for a in zs[:-1])*D**max(0,i-1);M=abs(M)
        if i+1==m:candidates=(-e*R,)
        elif i+1 in fixed:candidates=fixed[i+1]
        else:
            lo,hi=sorted((-e*R,e*(2*x-R)))
            first=lo+(Q-lo)%M
            if (hi-first)//M+1 <= 2*isqrt(x):
                candidates=range(first,hi+1,M)
            else:
                candidates=(z+e*sgn*d for d in divisors(x) for sgn in (-1,1))
        for w in candidates:
            y=R+e*w;delta=w-z
            if not delta or y<0 or y>2*x or w in zs or x%delta:continue
            if delta%(z-zs[-2]) or (w-Q)%M:continue
            if i+1<m:
                if y==0:continue
                if any((w-a)%R==0 for a in zs):continue
                if any(((w-a)%p==0)!=((i+1-j)%l==0) for j,a in enumerate(zs)):continue
                if i+1==m-1 and (R+e)%w:continue
                if any((m-j)%(i+1-j)==0 and (R+e*a)%(w-a) for j,a in enumerate(zs)):continue
            else:
                if y!=0:continue
            c=(w-Q)//prod(z-a for a in zs[:-1]);assert c%D**max(0,i-1)==0
            nz=zs+(w,);nc=cs+(c,)
            if i+1==m:
                assert [newton_value(nz[:-1],nc,a) for a in nz[:-1]]==list(nz[1:])
                hits.append((D,e,l,nz,nc))
                if stop_first:return hits,nodes
            else:todo.append((nz,nc))
    return hits,nodes

def spectrum(p,v):
    assert p>=3 and isprime(p) and v>=1
    r=p**v;S={p**a for a in range(v+1)}|{2};count=0;witnesses={}
    for m,l,d,primitive in records(p):
        if m in S or m>r or (m>=5 and 2**m>3*r+1):continue
        for j in range(1 if primitive else v):
            D=p**j
            for e in (-1,1):
                h,n=search(p,v,m,l,D,e);count+=n
                if h:
                    S.add(m);witnesses[m]=h[0];break
            if m in S:break
    return sorted(S),count,witnesses

if __name__=='__main__':
    if len(sys.argv)==2:
        p=int(sys.argv[1]); print(records(p));sys.exit()
    p,N=map(int,sys.argv[1:3])
    for v in range(1,N+1):
        S,n,w=spectrum(p,v)
        print(p,v,p**v,S,n,w,flush=True)
