"""Exact all-power residue-class certificate for the fifth-root digit lift."""
from five_lift_sieve70 import sieve,divisors,binom,phi
from review_mixed_three70 import mu
from functools import lru_cache
from math import gcd

@lru_cache(None)
def rd(d,w):return sum(mu(d//z)*z for z in divisors(d) if w%z==0)

@lru_cache(None)
def coeffweights(m,s,c,ell,h,ce,eps):
    out=[];T=2*ell+1
    for d in divisors(m):
        arr=[0]*d
        for L in range(s//d+1):
            B=5*s+c-5*d*L
            if B<=0:continue
            v=(-1)**L*binom(m//d,L)
            if not v:continue
            LB=max(0,B-5*d)
            for u0 in (1,2,3,4,6,7,8,9):
                for A in range((T-d*ce*u0)%10,2*B+1,10):
                    if eps:
                        UB=min(5*d,B,A,2*B-A)
                        if UB<=LB:continue
                        count=(UB*h-1-d*u0)//(10*d)-(LB*h-1-d*u0)//(10*d)
                    else:
                        if A<=0:continue
                        UB=min(10*d,2*B,2*B-A)
                        if UB<=2*LB:continue
                        count=(UB*h-1-2*d*u0)//(20*d)-(2*LB*h-1-2*d*u0)//(20*d)
                    if count:arr[((A*h-1)*pow(2,-1,d) if d>1 else 0)%d]+=v*count
        out.append((d,tuple((j,w) for j,w in enumerate(arr) if w)))
    return tuple(out)

@lru_cache(None)
def cmpweights(m,s,c,ell,h):
    out=[0]*m; T=2*ell+1
    for L in range(s//m+1):
        B=5*s+c-5*m*L
        if B<=0:continue
        weight=(-1)**L*binom(1,L)
        for A in range(1,min(10*m,2*B),2):
            low=max(1,(B-5*m)*h)
            high=min(5*m*h-1,((2*B-A)*h-1)//2)
            if high<low:continue
            count=sum(mu(d)*(high//d-(low-1)//d) for d in divisors(5*m))
            out[((A*h-1)//2)%m]+=weight*count*(4 if (A-T)%10==0 else -1)
    return tuple((j,w) for j,w in enumerate(out) if w)

def coeff(m,s,c,ell,h,ce,eps,b,t):
    return sum(w*rd(d,(j*b-t)%d) for d,arr in coeffweights(m,s,c,ell,h,ce,eps) for j,w in arr)
def cmp(m,s,c,ell,h,b,t):return sum(w*rd(m,(j*b-t)%m) for j,w in cmpweights(m,s,c,ell,h))

def direct(m,s,c,ell,h,ce,eps,b,t):
    q=5*h;k=(5*s+c)*h-1;e=(ce*h+eps)//2;T=((2*ell+1)*h-1)//2;ans=0
    for d in divisors(m):
        for u in range(1,q):
            if u%5==0 or d*u>k:continue
            L,v=divmod(k-d*u,q*d)
            ans+=(-1)**L*binom(m//d,L)*sum(rd(d,(j*b-t)%d) for j in range((T-d*u*e)%q,v+1,q))
    return ans
def directcmp(m,s,c,ell,h,b,t):
    q=5*h;k=(5*s+c)*h-1;T=((2*ell+1)*h-1)//2;ans=0
    for i in range(1,min(q*m-1,k)+1):
        if gcd(i,5*m)!=1:continue
        L,v=divmod(k-i,q*m)
        ans+=(-1)**L*binom(1,L)*sum((4 if (j-T)%q==0 else -1)*rd(m,(j*b-t)%m) for j in range(T%h,v+1,h))
    return ans

def isp5(h):
    if h<5:return False
    while h%5==0:h//=5
    return h==1
def powers(m):
    mod=10*m;r=5%mod;seen=set()
    while r not in seen:
        seen.add(r);yield r;r=5*r%mod

def differences(m,s,c,ell,h,b,t):
    if c==5:return (4*phi(m)*(coeff(m,s,c,ell,h,0,0,b,t)-coeff(m,s,c,ell,h,2,0,b,t))-cmp(m,s,c,ell,h,b,t),)
    c5=coeff(m,s,c,ell,h,5,1,b,t)
    return tuple(coeff(m,s,c,ell,h,ce,1,b,t)-c5 for ce in (1,3,7,9))

def main():
    tails=sieve();checks=0
    for m,s,F,H,fi,fo in tails:
        assert F==1 and H==(m,)
        for c in range(1,6):
            if (c<5 and not fi) or (c==5 and not fo) or 2*(5*s+c)>=5*m:continue
            for ell in (range(5) if c<5 else (0,1,3,4)):
                for h in (5,25):
                    for ce,eps in ([(1,1),(3,1),(5,1),(7,1),(9,1)] if c<5 else [(0,0),(2,0)]):
                        assert coeff(m,s,c,ell,h,ce,eps,1,2)==direct(m,s,c,ell,h,ce,eps,1,2),(m,s,c,ell,h,ce,eps)
                        checks+=1
                    if c==5:
                        assert cmp(m,s,c,ell,h,1,2)==directcmp(m,s,c,ell,h,1,2),(m,s,c,ell,h)
                        checks+=1
    print('direct checks',checks,flush=True)
    profiles=classes=roots=ident=0;bad=[]
    for m,s,F,H,fi,fo in tails:
        for c in range(1,6):
            if (c<5 and not fi) or (c==5 and not fo) or 2*(5*s+c)>=5*m:continue
            for ell in (range(5) if c<5 else (0,1,3,4)):
                for b in ([0,1,7] if m==49 else [0,1]):
                    for t in range(m):
                        profiles+=1
                        for r in powers(m):
                            a=differences(m,s,c,ell,r,b,t);v=differences(m,s,c,ell,r+10*m,b,t)
                            slopes=tuple(x-y for x,y in zip(v,a));classes+=1
                            nz=next((i for i,z in enumerate(slopes) if z),None)
                            if nz is None:
                                if not any(a):ident+=1;bad.append(('ident',m,s,c,ell,b,t,r))
                                continue
                            if (-a[nz])%slopes[nz]:continue
                            j=-a[nz]//slopes[nz];h=r+10*m*j
                            if isp5(h) and all(x+j*y==0 for x,y in zip(a,slopes)):
                                roots+=1;bad.append(('root',m,s,c,ell,b,t,h))
        print('finished',m,s,'totals',profiles,classes,roots,ident,flush=True)
    print('FINAL',profiles,classes,roots,ident,'bad',bad[:50],flush=True)
    assert not bad
    return bad
if __name__=='__main__':main()
