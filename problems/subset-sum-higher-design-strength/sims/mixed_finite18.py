"""Finite mixed-primary zero-target certificate for p<53.
Requires mixed_cutoff18.py (proved cutoff in M) beside this file.
"""
from math import comb,isqrt,prod
from itertools import product
from functools import lru_cache
from collections import Counter
from mixed_cutoff18 import H,cutoff

def prime(n):return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
PS=[p for p in range(3,200*47+1,2) if prime(p)]

# Ratio bounds valid for all M>=max(a+1,p+2), by monotonicity of
# binom(N,l)/N^s for l>=s.
def analytic(p,a):
    M=max(a+1,p+2);b=a//2;c=a//p
    u=(a+1)//2;v=min(a-c,M//2);n=((p-2)*M+p-1)//p;w=min(b-c,n//2)
    return u>=2 and v>=5 and w>=4 and comb(M,u)>16*p*M*M and comb(M,v)>40*p*p*M**5 and comb(n,w)*(p-2)**4>5*p**6*n**4

def hier(p,k,m):
    M=m//p;a=k//p;b=a//2;c=a//p;n=M//p
    A=comb(2*M-1,a);B=comb(M-1,b);C=comb(2*n-1,c)
    return A>16*p*M*M*B and A>40*p*p*M**5*C and B>5*p*p*M**4*C

@lru_cache(None)
def partitions(s,lo=1):
    if not s:return ((),)
    return tuple((e,)+rest for e in range(lo,s+1) for rest in partitions(s-e,e))

# All M<mcut as prime multisets with factors >=p and <=k.
# Group order m=p*M. We enforce at least one prime different from p.
def orders(p,k,mcut):
    ps=[r for r in PS if p<=r<=k and r<mcut]
    def rec(start,left,fac,cur):
        if fac and any(r!=p for r,e in fac):
            yield p*cur,fac
        for i in range(start,len(ps)):
            r=ps[i]
            if r>=left:break
            R=r;e=1
            while R<left:
                yield from rec(i+1,(left-1)//R+1,fac+((r,e),),cur*R)
                R*=r;e+=1
    for m,fac in rec(0,mcut,(),1):
        if fac[0][0]==p:fac=((p,fac[0][1]+1),)+fac[1:]
        else:fac=((p,1),)+fac
        if m>k+1:yield m,fac

@lru_cache(None)
def char_types(fac):
    return tuple(product(*(tuple((p,part) for part in partitions(s)) for p,s in fac)))

def vp(z,p):
    assert z>0;n=0
    while z%p==0:z//=p;n+=1
    return n

def char_k(p,part,i):return p**sum(min(i,x) for x in part)

@lru_cache(None)
def weighted(m,d,k,l):
    # positive-numerator-only sum of H_l(k-di); l|d.
    M=m//d;a=k//d;X=k+1;R=X-d*a;D=2*M-1;den=(M-1)*D
    c=(X%l)*(l-X%l)
    num=den*(R*R+c-l*R)-2*a*d*R*(M-1)-d*d*a*(M-a)+l*d*a*(M-1)
    v=(-1)**a*comb(2*M-1,a)*num
    assert v%(2*l*den)==0
    return v//(2*l*den)-H(k,l)

@lru_cache(None)
def unweighted(m,d,j,l):
    M=m//d;b=j//d;den=M-1
    num=(j-j%l)*den-d*M*b
    v=(-1)**b*comb(M-1,b)*num
    assert v%(l*den)==0
    return v//(l*den)-j//l

def contrast(m,A,k,eps,pidx=0,ridx=1):
    p,part=A[pidx];r,rpart=A[ridx];E=part[-1];j=k//2
    C=H(k,r)-H(k,r*p**E)+eps*(j//r-j//(r*p**E))
    assert C>0
    # p-adic rank bound
    L=0
    while p**(L+1)<=k:L+=1
    if len(part)>L+vp(C,p):return 1
    ans=m*C
    opts=[range(part[-1]+1) for s,part in A]
    for ex in product(*opts):
        i=ex[pidx]
        if not i:continue
        d=prod(s**l for (s,part),l in zip(A,ex))
        if d>k:continue
        Ki=char_k(p,A[pidx][1],i);Kprev=char_k(p,A[pidx][1],i-1)
        terms=[(1,Ki-Kprev),(p**i,-Ki),(p**(i-1),Kprev)]
        mult=1
        for idx,((s,part),l) in enumerate(zip(A,ex)):
            if idx==pidx or not l:continue
            K=char_k(s,part,l);K0=char_k(s,part,l-1)
            if idx==ridx and l==part[-1]:
                terms=[(v,w0) for t,w in terms for v,w0 in ((t*r,w*K),(t,-w*K0))]
            else:mult*=K-K0
        for l,w in terms:
            if w:ans+=mult*w*(weighted(m,d,k,l)+eps*unweighted(m,d,j,l))
    return ans

def run():
    total=Counter();hits=[];maxM=0;maxm=0
    for p in (3,5,7,11,13,17,19,23,29,31,37,41,43,47):
        pc=Counter()
        for a in range(2,200):
            if analytic(p,a):continue
            for k in range(p*a+(p*a)%2,p*(a+1),2):
                if k==2*p:continue
                for eps in [-1,1]:
                    M0=cutoff(p,k,eps);maxM=max(maxM,M0);pc['profiles']+=1
                    for m,fac in orders(p,k,M0):
                        pc['order_profiles']+=1
                        if k<p*p and len(fac)!=2:continue
                        if hier(p,k,m):continue
                        pc['orders_after_hier']+=1;maxm=max(maxm,m)
                        for A in char_types(fac):
                            exps=[r**part[-1] for r,part in A];q=prod(exps)
                            if q//min(exps)>k:continue
                            pc['group_profiles']+=1
                            if contrast(m,A,k,eps):continue
                            pc['first_survivors']+=1
                            if contrast(m,A,k,eps,1,0):continue
                            hits.append((p,k,eps,m,A));print('HIT',hits[-1],flush=True)
                    weighted.cache_clear();unweighted.cache_clear()
        total.update(pc);print(p,dict(pc),'cumulative',dict(total),'maxM',maxM,'maxm',maxm,flush=True)
    print('total',dict(total),'maxM',maxM,'maxm',maxm,'hits',hits,flush=True)
    assert not hits and total=={'profiles':13332,'order_profiles':1101778,'orders_after_hier':118388,'group_profiles':124940,'first_survivors':1}
    assert maxM==23269 and maxm==302633
if __name__=='__main__':run()
