#!/usr/bin/env python3
"""Independent exact checks for split abelian-by-C_p exponent/class caps.
These finite tests are diagnostics; the manuscript proves all parameters.
"""
from itertools import product
from math import comb


def valuations(n, p):
    assert n > 0
    k = 0
    while n % p == 0:
        k += 1
        n //= p
    return k


def mixed_action_checks(p, heights):
    mod = tuple(p ** h for h in heights)
    pts = list(product(*(range(m) for m in mod)))
    idx = {x:i for i,x in enumerate(pts)}
    z = idx[(0,) * len(mod)]
    ident = tuple(range(len(pts)))
    add = tuple(tuple(idx[tuple((a+b)%m for a,b,m in zip(x,y,mod))] for y in pts) for x in pts)
    neg = tuple(idx[tuple(-x % m for x,m in zip(a,mod))] for a in pts)
    def scalar(n,x):
        return idx[tuple(n*a%m for a,m in zip(pts[x],mod))]
    def compose(f,g):
        return tuple(f[x] for x in g)
    def powmap(f,n):
        out = ident
        while n:
            if n&1: out=compose(f,out)
            n//=2
            f=compose(f,f)
        return out
    allowed = [[x for x in ident if scalar(m,x)==z] for m in mod]
    checked = actions = caps = 0
    for cols in product(*allowed):
        def apply(a):
            v=z
            for n,x in zip(a,cols):v=add[v][scalar(n,x)]
            return v
        T=tuple(apply(a) for a in pts)
        if powmap(T,p)!=ident:continue
        actions+=1
        U=tuple(add[T[x]][neg[x]] for x in ident)
        power=U;cl=1
        while any(x!=z for x in power):
            cl+=1;power=compose(U,power)
            assert cl<=1+max(heights)*(p-1)
        Norm=[]
        for x in ident:
            v=z;y=x
            for _ in range(p):v=add[v][y];y=T[y]
            Norm.append(v)
        for e in range(1,max(heights)+2):
            base={x for x in ident if scalar(p**e,x)==z}
            active={x for x in ident if scalar(p**(e-1),Norm[x])==z}
            checked+=1
            if cl<=e*(p-1):
                assert active==base,(p,heights,T,e,cl)
                caps+=1
            if len(base)==len(pts)==len(active):
                assert cl<=e*(p-1),(p,heights,T,e,cl)
    return actions,checked,caps


def cyclotomic_caps(p,e):
    # Multiplication by pi and exact pi-adic digits in Z[pi]/Phi_p(1+pi).
    q=p-1;n=e*q+1
    coef=[comb(p,i+1) for i in range(q)]
    def shift(v):
        return tuple((v[i-1] if i else 0)-coef[i]*v[-1] for i in range(q))
    def canon(v):
        out=[]
        for _ in range(n):
            d=v[0]%p;out.append(d)
            w=(v[0]-d,)+v[1:];last=-w[0]//p
            v=tuple(w[i+1]+coef[i+1]*last for i in range(q-1))+(last,)
        return tuple(out)
    one=(1,)+(0,)*(q-1)
    assert any(canon(tuple(p**e*x for x in one)))
    assert not any(canon(tuple(p**(e+1)*x for x in one)))
    v=one
    for i in range(n):
        assert any(canon(v)),(p,e,i)
        v=shift(v)
    assert not any(canon(v))
    return n+3


def tail_check(p, t, e, d, b, h, prof):
    # Exact A65 count and new fixed-length multiple-block count.
    a=e*(p-1);B0=(p-1)*h;beta=p*d*b
    alpha=min(slope for tau,slope in prof)
    assert 0<alpha<beta
    totals=[]
    for ell in (1,alpha):
        c=valuations(sum(p**(ell*tau) for tau,slope in prof if slope==alpha),p)
        k=ell*a+c
        delta=beta-alpha
        M=max(c+1,1,(k+alpha-ell*B0+delta-1)//delta)
        C=k+alpha*M
        if ell==alpha:
            assert C<=k+alpha*(k+alpha)<=(p*t)**3
        else:
            assert C<=p*(p+2)*t*t+(p+1)*t
        for v in range(C,C+3*alpha+1):
            m,s=divmod(v-k,alpha)
            assert m>=M and 0<=s<alpha and v<ell*B0+beta*m
            n=p**(ell*B0+beta*m)+sum(p**(ell*(a+tau)+s+m*slope) for tau,slope in prof)
            assert valuations(n,p)==v
        totals.append((C,3*alpha+1))
    return totals


def profiles_abelian(p, heights):
    # A nonzero character detects a shortest height r in its support.
    # Its kernel has that height decreased by one. Norm on kernel is p,
    # and s^p kills precisely the remaining cyclic factor of that height.
    d=len(heights);t=sum(heights);b=min(heights);e=max(heights);h=t
    prof=[]
    for f in product(range(p),repeat=d):
        if not any(f):continue
        i=min((i for i in range(d) if f[i]),key=lambda i:heights[i])
        hs=list(heights);hs[i]-=1
        hb=sum(min(b,x) for x in hs)
        # In E/pE, z is one basis element if the shortened height is positive.
        tau=sum(x>0 for x in hs)-(hs[i]>0)
        assert tau==d-1
        prof.append((tau,(p-1)*b+hb))
    return p,t,e,d,b,h,prof


if __name__=='__main__':
    A=B=C=0
    for p, cases in [(2,[(1,),(2,),(3,),(4,),(1,1),(1,2),(1,3),(2,2),(2,3),(3,3),(1,1,1)]),
                     (3,[(1,),(2,),(3,),(1,1),(1,2),(2,2),(1,1,1)]),
                     (5,[(1,),(2,),(1,1),(1,2)]), (7,[(1,),(1,1)])]:
        for hs in cases:
            a,b,c=mixed_action_checks(p,hs);A+=a;B+=b;C+=c
            print('action',p,hs,a,b,c)
    print('total actions, root/exponent tests, class-cap root equalities:',A,B,C)
    n=sum(cyclotomic_caps(p,e) for p in (2,3,5,7,11) for e in range(1,7))
    print('exact cyclotomic sharp-cap checks:',n)
    n=0
    for p in (2,3,5):
        for d in range(1,4):
            for hs in product(range(1,4),repeat=d):
                if tuple(sorted(hs))!=hs:continue
                a,b=tail_check(*profiles_abelian(p,hs));n+=a[1]+b[1]
    print('exact A65 and fixed-length affine-tail valuations:',n)
