"""Independent exact tests for Desai P10.2 fixed-tail strong separation.
Run: python check_fixed_tail_agent29.py
No external packages.
"""
from collections import Counter
from functools import lru_cache
from fractions import Fraction as Q
from itertools import permutations
from math import factorial, comb

@lru_cache(None)
def partitions(n,lo=1):
    if n==0: return ((),)
    return tuple((d,)+p for d in range(lo,n+1) for p in partitions(n-d,d))

def fall(x,r):
    p=1
    for i in range(r): p*=x-i
    return p

def poly_mul(x,y):
    z=[0]*(len(x)+len(y)-1)
    for i,a in enumerate(x):
        for j,b in enumerate(y): z[i+j]+=a*b
    return z

def generalized_binomial(x,r): return fall(x,r)//factorial(r)

@lru_cache(None)
def tail_hook(rho):
    p=[1]
    for a in rho:
        p=poly_mul(p,[1]+[0]*(a-1)+[-(-1)**a])
    q=[]
    for c in p[:-1]: q.append(c-(q[-1] if q else 0))
    assert p[-1]==q[-1]
    return tuple(q)

@lru_cache(None)
def subset_coeff(alpha):
    c=[1]
    for d in alpha: c=poly_mul(c,[1]+[0]*(d-1)+[-1])
    return c

def block_factor(alpha):
    P=1
    for d in alpha: P*=factorial(d-1)
    return P

def formula(n,alpha,rho):
    k=sum(alpha);s=len(alpha);a=sum(rho)
    assert 1<=a<n and k<=n
    c=subset_coeff(alpha);b=tail_hook(rho)
    P=block_factor(alpha)
    A=B=Q(0)
    for j in range(a):
        Aj=Bj=Q(0)
        for i in range(min(k,j)+1):
            if not c[i]: continue
            for r in range(j-i+1):
                x=c[i]*fall(n-k,r)
                if not x: continue
                Aj+=Q(x*(-1)**r*generalized_binomial(1-i,r),factorial(k-i)*fall(n,i+r))
                if i<=k-2:
                    Bj+=Q(x*comb(i+r,r),factorial(k-i-2)*fall(n,i+r+2))
        weight=Q(b[j]*factorial(j),fall(n-1,j))
        A+=weight*Aj;B+=weight*Bj
    return P*(A+(-1)**((n-s+len(rho))%2)*B)

def cycle_type(p):
    seen=set();sizes=[]
    for i in range(len(p)):
        if i in seen: continue
        j=i;d=0
        while j not in seen:
            seen.add(j);d+=1;j=p[j]
        sizes.append(d)
    return tuple(sorted(sizes))

@lru_cache(None)
def placement_probability(n,shape,alpha):
    # Direct injection of ordered marked labels into disjoint cycles of a
    # permutation of the indicated type; positions are distinct.
    if len(shape)<len(alpha): return Q(0)
    total=0
    for I in permutations(range(len(shape)),len(alpha)):
        p=1
        for i,d in zip(I,alpha): p*=fall(shape[i],d)
        total+=p
    return Q(total,fall(n,sum(alpha)))

def check_product_law(nmax=8):
    compared=0
    for n in range(2,nmax+1):
        hist={}
        # Fix sigma=(0 1 ... n-1), enumerate every tau; conjugation then
        # makes product uniform within its resulting conjugacy class.
        for p in permutations(range(n)):
            mu=cycle_type(p)
            lam=cycle_type(tuple((v+1)%n for v in p))
            hist.setdefault(mu,Counter())[lam]+=1
        cs=0
        for mu,h in hist.items():
            if len(mu)==1: continue
            m=sum(h.values())
            for i,L in enumerate(mu):
                if i and L==mu[i-1]: continue
                rho=mu[:i]+mu[i+1:]
                for k in range(1,n+1):
                    for alpha in partitions(k):
                        actual=sum((count*placement_probability(n,lam,alpha) for lam,count in h.items()),Q(0))/m
                        got=formula(n,alpha,rho)
                        assert actual==got,(n,mu,L,alpha,actual,got)
                        cs+=1
        compared+=cs
        print(f'n={n}: {cs} comparisons, {factorial(n)} product permutations',flush=True)
    print(f'PASS: {compared} exact separation comparisons',flush=True)

def term_list(alpha,rho,eps):
    k=sum(alpha);c=subset_coeff(alpha);b=tail_hook(rho);P=block_factor(alpha)
    for j,bj in enumerate(b):
        for i in range(min(k,j)+1):
            for r in range(j-i+1):
                p=P*c[i]*bj*factorial(j)
                q=Q((-1)**r*generalized_binomial(1-i,r),factorial(k-i))
                if p*q: yield (p*q,r,i+r,j)
                if i<=k-2:
                    q=Q(eps*comb(i+r,r),factorial(k-i-2))
                    if p*q: yield (p*q,r,i+r+2,j)

def principal_parts(alpha,rho,eps):
    a=sum(rho);k=sum(alpha);U=[Q(0) for _ in range(a+1)];V=U[:]
    for C,r,m,j in term_list(alpha,rho,eps):
        poles=list(range(m))+list(range(1,j+1))
        for h in set(poles):
            d=poles.count(h);others=[z for z in poles if z!=h]
            G=1
            for z in others:G*=h-z
            F=fall(h-k,r)
            if d==1:V[h]+=Q(C*F,G)
            if d==2:
                U[h]+=Q(C*F,G)
                Fd=sum((fall(h-k,l)*fall(h-k-l-1,r-l-1) for l in range(r)),0)
                V[h]+=Q(C,G)*(Fd-F*sum((Q(1,h-z) for z in others),Q(0)))
    return U,V

def check_principal_parts(amax=7,kmax=8):
    count=0
    for a in range(1,amax+1):
        for rho in partitions(a):
            for k in range(1,kmax+1):
                for alpha in partitions(k):
                    P=block_factor(alpha)
                    c=subset_coeff(alpha)
                    for par in (0,1):
                        eps=(-1)**((par-len(alpha)+len(rho))%2)
                        U,V=principal_parts(alpha,rho,eps)
                        for h in range(k,a):assert U[h]==0
                        T=lambda m:sum((-1)**b*c[b]*comb(m,b) for b in range(min(k,m)+1))
                        E=eps*tail_hook(rho)[-1]
                        if k>a:
                            assert V[a]==Q(P*E*(-1)**(a-1)*T(a-1),factorial(a)*factorial(k-a-1))
                        else:assert V[a]==0
                        if a>=2:
                            if k>=a:
                                assert U[a-1]==Q(P*E*(-1)**(a-2)*((k-a)*T(a-1)+a*T(a-2)),factorial(a-2)*factorial(k-a))
                            else: assert U[a-1]==0
                        n=max(a+1,k)+4;n+=(par-n)%2
                        for n in (n,n+2,n+4):
                            val=Q(P,factorial(k))+sum(U[h]/(n-h)**2+V[h]/(n-h) for h in range(a+1))
                            assert val==formula(n,alpha,rho),(a,k,alpha,rho,n,val,formula(n,alpha,rho))
                        count+=1
        print('a=',a,'checks=',count,flush=True)
    print('PASS',count,'pole data tests')

if __name__=='__main__':
    check_product_law()
    check_principal_parts()
