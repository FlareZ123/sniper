"""Exact central-geometry generator and diagnostic constructor for fixed disjoint-arm cores.
The universal tail theorem is analytic; these bounded checks are not its proof.
Python standard library only.
"""
from fractions import Fraction as F
from itertools import product
from math import comb, factorial, prod


def compositions(n):
    if n==0:
        yield ()
    else:
        for a in range(1,n+1):
            for tail in compositions(n-a):yield (a,)+tail


def core_shapes(m):
    # Normalized connected skew shapes of m cells, row lengths a, mu_last=0.
    for a in compositions(m):
        ds=[range(max(0,a[i+1]-a[i]),a[i+1]) for i in range(len(a)-1)]
        for delta in product(*ds):
            mu=[0]*len(a)
            for i in range(len(a)-2,-1,-1):mu[i]=mu[i+1]+delta[i]
            yield tuple(x+y for x,y in zip(a,mu)),tuple(mu)


def geometries(m):
    # e = number of non-arm rows below top before the leftmost column starts.
    for lam,mu in core_shapes(m):
        ell=len(lam); z=sum(x>0 for x in mu)
        for e in range(z,ell):
            lower_mu=tuple(mu[i]+1 if i<e else 0 for i in range(ell))
            for u in range(max(1,lower_mu[0]),lam[0]+1):
                assert 1<=u+e<=m
                yield lam,mu,e,u


def extend(g,r,s):
    lam,mu,e,u=g; ell=len(lam); tail=s-(ell-e)
    if tail<0 or r+u<lam[0]+1:return None
    a=(r+u,)+tuple(x+1 for x in lam)+(1,)*tail
    b=(u,)+tuple(mu[i]+1 if i<e else 0 for i in range(ell))+(0,)*tail
    return a,b


def cells(lam,mu):return [(i,j) for i,(l,m) in enumerate(zip(lam,mu)) for j in range(m+1,l+1)]


def geometry_check(lam,mu,r,s,m,g):
    C=cells(lam,mu); assert len(C)==r+s+m
    assert all(lam[i]>=lam[i+1]>mu[i]>=mu[i+1] for i in range(len(lam)-1))
    A=[x for x in C if x[0]==0]; B=[x for x in C if x[1]==1]; T=[x for x in C if x[0]>0 and x[1]>1]
    assert len(A)==r and len(B)==s and len(T)==m
    le=lambda a,b:a[0]<=b[0] and a[1]<=b[1]
    assert all(not le(a,b) and not le(b,a) for a in A for b in B)
    assert all(not le(a,b) for a in A[m:]+B[m:] for b in T)
    h={}
    for c in C:h[c]=1+max((v for a,v in h.items() if le(a,c)),default=0)
    if max(r,s)>=2*m:assert max(h.values())==max(r,s)
    eta_l=tuple(x-1 for x in lam[1:]); eta_m=mu[:-1]
    assert all(x>=y for x,y in zip(eta_l,eta_m))
    assert sum(x-y for x,y in zip(eta_l,eta_m))==m-g[2]-g[3]


def choose(n,k):
    if k<0:return 0
    if n>=0:return comb(n,k) if k<=n else 0
    return (-1)**k*comb(k-n-1,k)


def det(a):
    # Bareiss elimination, including exact pivoting.
    a=[row.copy() for row in a]; n=len(a)
    if not n:return 1
    old=1; sign=1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((i for i in range(k+1,n) if a[i][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k];sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                v=a[i][j]*p-a[i][k]*a[k][j]; q,r=divmod(v,old); assert r==0
                a[i][j]=q
            a[i][k]=0
        old=p
    return sign*a[-1][-1]


def omega(lam,mu,t):
    while lam and lam[-1]==mu[-1]==0:lam,mu=lam[:-1],mu[:-1]
    n=len(lam)
    return det([[choose(t+lam[i]-mu[j]-1,lam[i]-mu[j]-i+j) for j in range(n)] for i in range(n)])


def radix(num,base,d):
    q,z=divmod(num,base**d)
    if q:yield (base,)*d,q
    for j in range(d-1,-1,-1):
        a,z=divmod(z,base**j)
        if a:yield (base,)*j+(a,)+(1,)*(d-j-1),1


def poly_word(a):
    p=[1]
    for x in a:
        q=[0]*(len(p)+1)
        for i,v in enumerate(p):q[i]+=x*v;q[i+1]+=v
        p=q
    return p


def interpolate(values):
    # Newton forward differences based at t=1.
    d=len(values)-1; out=[F(0)]*(d+1); cur=[F(x) for x in values]
    for j in range(d+1):
        for k,x in enumerate(poly_word(tuple(-i for i in range(1,j+1)))):out[k]+=cur[0]*x/factorial(j)
        cur=[b-a for a,b in zip(cur,cur[1:])]
    return out


def construct(g,r,s,check_extra=False):
    shape=extend(g,r,s)
    if shape is None:return None
    lam,mu=shape; tau_l,tau_m,e,u=g; m=sum(x-y for x,y in zip(tau_l,tau_m)); b=e+u; d=m-b; N=r+s+m
    R,S=max(r,s),min(r,s); K=R-1+int(r==s and b%2==0)
    assert S>=2*m+2
    geometry_check(lam,mu,r,s,m,g)
    C=factorial(N)//(factorial(r)*factorial(s)); P=factorial(N)//factorial(r+s+b)
    D=prod(r+i for i in range(1,u))*prod(s+i for i in range(1,e+1))
    eta_l=tuple(x-1 for x in lam[1:]);eta_m=mu[:-1]
    words=[]
    for k in range(S):
        H=P*D*r*s*comb(r-1,k)*comb(s-1,k)*omega(eta_l,eta_m,1-k)
        assert F(abs(H),C)<=F(r*s*comb(r-1,k)*comb(s-1,k)*(k**d if k else 1),(r+s+b)*comb(r+s,s))
        if not H:continue
        if not k:
            assert H>0
            rows=radix(H,K,m+1)
        elif b%2:
            assert H*(-1)**(m+1)>0
            rows=((tuple(k-x for x in a),v) for a,v in radix(abs(H),k,m+1))
        else:
            assert H*(-1)**m>0 and k+1<=K
            rows=((tuple(k-x for x in a)+(k+1,),v) for a,v in radix(abs(H),k,m))
        total=0
        for a,v in rows:
            assert len(a)==m+1 and all(0<=x<=K for x in a) and v>0
            total+=v*prod(x-k for x in a);words.append((k,a,v))
        assert total==H
    def value(t):
        Q=F(factorial(N)*omega(lam,mu,t),prod(t+i for i in range(r))*prod(t+i for i in range(s)))
        return Q-sum(F(v*prod(t+x for x in a),t+k) for k,a,v in words)
    p=interpolate([value(t) for t in range(1,m+2)])
    assert all(x.denominator==1 for x in p)
    if check_extra:
        t=m+2;assert sum(x*t**j for j,x in enumerate(p))==value(t)
    original=tuple(p); p=list(map(int,p)); completion=[]
    for j in range(m+1):
        if p[j]<0:return False,j,original
        for a,v in radix(p[j],K,m-j):
            a=(0,)*j+a;completion.append((a,v))
            for l,x in enumerate(poly_word(a)):p[l]-=v*x
    assert not any(p)
    restored=[0]*(m+1)
    for a,v in completion:
        assert len(a)==m and v>0 and all(0<=x<=K for x in a)
        for j,x in enumerate(poly_word(a)):restored[j]+=v*x
    assert tuple(restored)==original
    return True,None,original

if __name__=='__main__':
    import sys
    first,last=map(int,sys.argv[1:]) if len(sys.argv)==3 else (1,5)
    for m in range(first,last+1):
        gs=list(geometries(m)); cs=list(core_shapes(m)); assert len(cs)<=3**(m-1) and len(gs)<=m*m*3**(m-1)
        tested=passed=0;bad=[];S=2*m+2
        for g in gs:
            for r,s in [(S,S),(S,S+2),(S+2,S),(2*S,2*S)]:
                ret=construct(g,r,s,True); assert ret is not None
                tested+=1;passed+=int(ret[0])
                if not ret[0]:bad.append((g,r,s,ret[1]))
        print('m',m,'cores',len(cs),'geometries',len(gs),'tests',tested,'constructive successes',passed,'failures',len(bad),flush=True)
        if bad:print('first failure',bad[0],flush=True)
