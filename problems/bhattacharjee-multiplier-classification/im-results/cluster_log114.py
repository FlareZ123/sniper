"""Exact p-adic factor-constant tests for Bhattacharjee 9.1, h=2.
The general theorem in gap-log-agent114.md proves the analytic and arithmetic
identities; this is a finite arithmetic check, not an irreducibility oracle.
No external libraries. Exclusions only if both p-adic orbit logs are nonzero.
"""
from functools import lru_cache
from math import gcd, isqrt
from array import array


def vp(n,p):
    if n==0: raise ValueError('zero has infinite valuation')
    v=0
    while n%p==0: n//=p; v+=1
    return v


def vbin(A,j,d,p):
    """v_p(prod_{r=1}^{A*j-1} (d*r+j)/(d*r)), with p not dividing d."""
    M=A*j-1
    w=p;v=0
    while w<=d*M+j:
        r=(-j*pow(d,-1,w))%w
        if r and M%w>=r:v+=1
        w*=p
    return v


@lru_cache(maxsize=8)
def unit_prefix(p,M):
    mod=p**M
    if mod>2000000:
        return None
    a=array("I",[1])*(mod+1)
    for r in range(mod):
        a[r+1]=a[r]*(r if r%p else 1)%mod
    assert a[-1]==mod-1
    return a


def units_interval(t,n,p,M):
    """Product of nonmultiples of p in t,...,t+n-1 modulo p**M."""
    mod=p**M;t%=mod
    cycles,r=divmod(n,mod)
    out=-1 if cycles%2 else 1
    a=unit_prefix(p,M)
    if a is None:
        for k in range(t,t+r):
            if k%p:out=out*(k%mod)%mod
        return out%mod
    e=t+r
    if e<=mod: return out*a[e]*pow(a[t],-1,mod)%mod
    return out*a[-1]*pow(a[t],-1,mod)*a[e-mod]%mod


def ap_vunit(s,d,n,p,M):
    """Exact valuation and p-stripped unit of product s+d*i (0<=i<n)."""
    if n==0:return 0,1
    mod=p**M
    r0=(-s*pow(d,-1,p))%p
    k=0 if r0>=n else 1+(n-1-r0)//p
    u=pow(d,n-k,mod)*units_interval(s*pow(d,-1,mod),n,p,M)%mod
    if k==0:return 0,u
    v,vunit=ap_vunit((s+d*r0)//p,d,k,p,M)
    return k+v,u*vunit%mod


def bin_vunit(A,j,d,p,M):
    n=A*j-1;mod=p**M
    vn,un=ap_vunit(d+j,d,n,p,M)
    vd,ud=ap_vunit(d,d,n,p,M)
    v=vn-vd
    assert v==vbin(A,j,d,p)
    return v,un*pow(ud,-1,mod)%mod


@lru_cache(maxsize=128)
def sqrt2_signed(p,M):
    eps=-1 if p%8==3 else 1
    x=next(x for x in range(1,p) if (x*x-2*eps)%p==0)
    w=p
    for _ in range(1,M):
        t=(-(x*x-2*eps)//w*pow(2*x,-1,p))%p
        x+=w*t;w*=p
    assert (x*x-2*eps)%w==0
    return eps,x


def log_residues(a,b,p,q=1,M=8):
    """Return normalized logs of the two proper orbit factors modulo p**M.
    Parameters: p=3 mod 4 prime, q a power of p, gcd(a,b)=1.
    Only log deviations from the Q=0 constants are tested. The latter must
    equal 1 for a rational unit factor. Divide by p**(vp(a)+b*q).
    """
    assert p%4==3 and q==p**vp(q,p) and a>0 and b>0 and gcd(a,b)==1
    mod=p**M;va=vp(a,p);vq=vp(q,p);A=a*q;B=b*q
    eps,w=sqrt2_signed(p,M)
    U=V=0
    # For p>=3, vp(j)<=(j-1)/2, so j>2M gives normalized valuation >=M.
    for j in range(1,2*M+1):
        r=j%8
        if r in (2,6):continue
        shift=B*(j-1)-va-vq-vp(j,p)
        vb=vbin(A,j,4,p)
        s=shift+vb
        assert s>=0
        if s>=M:continue
        precision=M-s;mm=p**precision
        v,unit=bin_vunit(A,j,4,p,precision)
        den=4*q*j//p**(vq+vp(j,p))
        c=unit*pow(den,-1,mm)*p**s
        if j%2==0:c=-c
        if r==0:U+=2*c
        elif r==4:U-=2*c
        elif eps==-1:V+=c if r in (1,3) else -c
        else:V+=c if r in (1,7) else -c
    return (U+V*w)%mod,(U-V*w)%mod


def min_data(a,b,p,q=1):
    """For h=2, all nonzero moments are units. Min p-free index <=4."""
    vals=[b*q*j+vbin(a*q,j,4,p)-vp(q*j,p) for j in (1,3,4) if j%p]
    m=min(vals)
    return vals.count(m)==1,m-vp(a,p)-b*q


def unique_min(a,b,p,q=1):
    return min_data(a,b,p,q)[0]


def certified(a,b,p,q=1,M=8):
    if p%8==3 and a%2: return True # known constant obstruction
    if p**b>=4*a: return True # prior linear threshold, not dominance
    if p**((3 if p==3 else 2)*b*q)>=4*(a//p**vp(a,p)): return True
    if unique_min(a,b,p,q):return True
    return all(log_residues(a,b,p,q,M))


def primes_upto(n):
    return [p for p in range(3,n+1,4) if all(p%d for d in range(3,isqrt(p)+1,2))]


def sweep_all(Amax,precisions=(4,8,12,16,24),minp=3,maxp=None):
    """All p=3 mod 4, h=2, all b,q for a<=Amax. Only nontrivial cases
    left by p^(delta*b*q)>=4*a_pfree and constant obstruction are looped.
    Counts per prime, exact and exhaustive in these ranges."""
    total=0;bad=[];summaries=[]
    for p in primes_upto(isqrt(4*Amax-1)):
        if p<minp or maxp is not None and p>maxp:continue
        delta=3 if p==3 else 2
        q=1;rows=[]
        while p**(delta*q)<4*Amax:
            b=1
            while p**(delta*b*q)<4*Amax:
                th=p**(delta*b*q);count=0;tie=[]
                # If p^(delta*b*q)>=4*a_pfree already done by theorem.
                for a in range((th//4)+1,Amax+1):
                    if gcd(a,b)!=1 or p%8==3 and a%2:continue
                    if th>=4*(a//p**vp(a,p)):continue
                    count+=1
                    if not unique_min(a,b,p,q):tie.append(a)
                ntie=len(tie);depth={};unresolved=[]
                for a in tie:
                    _,s=min_data(a,b,p,q)
                    for M in range(s+1,max(max(precisions),s+16)+1):
                        if all(log_residues(a,b,p,q,M)):
                            depth[M]=depth.get(M,0)+1
                            break
                    else:unresolved.append(a)
                tie=unresolved
                rows.append(dict(q=q,b=b,tested=count,ties=ntie,precision_histogram=depth,unresolved=tie[:100]))
                bad.extend((p,a,b,q) for a in tie);total+=count
                b+=1
            q*=p
        if rows:
            rec=dict(p=p,rows=rows);summaries.append(rec);print(rec,flush=True)
    result=dict(Amax=Amax,total=total,unresolved=bad,rows=summaries)
    print(dict(Amax=Amax,total=total,unresolved=bad),flush=True)
    return result

def selftest():
    # Compare valuation and unit against direct p-stripping.
    for p in (3,7,11):
        mod=p**4
        for s in (1,2,3,7,17,100,999):
            for d in (1,2,4):
                for n in (0,1,2,5,10,31,100,1000):
                    v,u=0,1
                    for i in range(n):
                        t=s+d*i;w=vp(t,p);v+=w;u=u*(t//p**w)%mod
                    assert ap_vunit(s,d,n,p,4)==(v,u)
    # Reduction consistency across precisions.
    for p in (3,7,11,19):
        for a in range(2,80):
            for b in (1,2,3):
                if gcd(a,b)!=1:continue
                for q in (1,p):
                    x=log_residues(a,b,p,q,3)
                    y=log_residues(a,b,p,q,5)
                    assert tuple(t%(p**3) for t in y)==x


if __name__=='__main__':
    import argparse,time
    parser=argparse.ArgumentParser()
    parser.add_argument('--max-a',type=int,default=20000)
    parser.add_argument('--prime',type=int,default=3)
    parser.add_argument('--b',type=int,default=1)
    parser.add_argument('--q',type=int,default=1)
    parser.add_argument('--precision',type=int,default=8)
    parser.add_argument('--all',action='store_true')
    parser.add_argument('--output')
    parser.add_argument('--minp',type=int,default=3)
    parser.add_argument('--maxp',type=int)
    args=parser.parse_args();selftest();t=time.time();count=0;bad=[];old=0;new=0
    if args.all:
        import json
        result=sweep_all(args.max_a,minp=args.minp,maxp=args.maxp)
        if args.output:
            with open(args.output,'w') as f:json.dump(result,f,indent=2)
        print('seconds',round(time.time()-t,3));raise SystemExit
    p,b,q,M=args.prime,args.b,args.q,args.precision
    for a in range(1,args.max_a+1):
        if gcd(a,b)!=1 or p%8==3 and a%2 or p**b>2**a: continue
        count+=1
        if p**b>=4*a:old+=1
        if p**((3 if p==3 else 2)*b*q)>=4*(a//p**vp(a,p)):new+=1
        if not certified(a,b,p,q,M):bad.append(a)
    print(dict(p=p,b=b,q=q,M=M,tested=count,old_threshold=old,new_threshold=new,certified=count-len(bad),unresolved=bad,seconds=round(time.time()-t,3)))
