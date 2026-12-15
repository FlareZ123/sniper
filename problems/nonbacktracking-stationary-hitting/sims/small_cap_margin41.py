"""Quantitative J0 margins at small high-cut genuine caps."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from sole_two_cut_agent41 import flow,R,W
from nb_cap8_highcut_all_orders_agent57 import A,M

def T(n,k):return A*(n-1)+M*k/2

def exact_green(n,E,ground):
    ids=[i for i in range(n) if i!=ground];ind={v:i for i,v in enumerate(ids)};m=n-1
    L=[[F(0) for _ in range(m)] for _ in range(m)]
    for i,j in E:
        if i!=ground:L[ind[i]][ind[i]]+=1
        if j!=ground:L[ind[j]][ind[j]]+=1
        if i!=ground and j!=ground:L[ind[i]][ind[j]]-=1;L[ind[j]][ind[i]]-=1
    Z=[row+[F(i==j) for j in range(m)] for i,row in enumerate(L)]
    for i in range(m):
        pivot=next(j for j in range(i,m) if Z[j][i]);Z[i],Z[pivot]=Z[pivot],Z[i]
        d=Z[i][i];Z[i]=[x/d for x in Z[i]]
        for j in range(m):
            if i!=j:
                d=Z[j][i]
                if d:Z[j]=[x-d*y for x,y in zip(Z[j],Z[i])]
    P=[[F(0) for _ in range(n)] for _ in range(n)]
    for i,u in enumerate(ids):
        for j,v in enumerate(ids):P[u][v]=Z[i][j+m]
    return P

def cap10(k):
    missing={(0,i) for i in range(1,10-k)}|{(i,i+1) for i in range(10-k,10,2)}
    E=[e for e in combinations(range(10),2) if e not in missing]
    assert all(sum(i in e for e in E)==(k if i==0 else 8) for i in range(10))
    return E

def cap11root2():
    for parts in ((2,2,2,4),(2,2,3,3)):
        missing=set();off=1
        for s in parts:
            missing.add((0,off));missing.add((0,off+s-1));missing.update((i,i+1) for i in range(off,off+s-1));off+=s
        E=[e for e in combinations(range(11),2) if e not in missing]
        assert all(sum(i in e for e in E)==(2 if i==0 else 8) for i in range(11))
        yield E

def j0(n,E):
    P=exact_green(n,E,0)
    return sum((P[i][i]-P[i][j])**2+(P[j][j]-P[i][j])**2 for i,j in E)

def old_spectral(n,k):
    N=n-1;a=F(n*k,N);V=F(n,N)*(k-F(k*k,N));ell=18-n
    z=a-V/ell;mu=F(8*N-F(k,N),N-1)
    VC=72*N-k-F(2*k,N)+F(k*k,N*N)-(N-1)*mu**2
    assert ell>0 and z>0 and VC>=0
    Uc=(N-1)/mu**2+VC*(2*ell+mu)/(mu**3*ell**2)
    U=(1+V/ell**2)**2/z**2+2*V/(ell**3*z)+Uc
    return F(1,k+1)+F(N,9)+U-(k+1)*max(0,F(N,n)/a-F(1,k+1))**2

def old_kron(n,k):
    N=n-1;ell=17-n;mu=F(8*N-1,N-1)
    V=72*N-16+k-1-(N-1)*mu**2
    assert ell>0 and V>=0
    return F(N-k,9)+F(k,8)+(N-1)/mu**2+V*(2*ell+mu)/(mu**3*ell**2)+F(1,k)+F((k-1)**2,k*ell**2)-F(k-1,(N+1)**2)

def cutlb(k,s,r):return s*(9-s)-(8-k)*r+2*r*max(0,s-1-k)
@lru_cache(None)
def pack(n,k,K):
    cand=[(s,r) for s in range(2,n//2+1) for r in (0,1) if cutlb(k,s,r)<=K and cutlb(k,n-s,1-r)<=K]
    scores=[]
    @lru_cache(None)
    def forest(s,r):return max([0]+[v+forest(s-u,r-f) for v,u,f in scores if u<=s and f<=r and u-f<=s-r])
    for s,r in cand:
        v=1+max(forest(s-1,r) if s-r>0 else 0,forest(s-1,r-1) if r else 0)
        scores.append((v,s,r))
    return max(forest(n-1,0),forest(n-1,1))

# Enhanced A57 finite endpoint calculation valid from n>=11.
TAU=F(2,9);C=F(9,40);D1=F(1,360);LAM=F(1,640);D7=F(7,576)
P0=F(31,35)**7;P4=F(559,630)**7
@lru_cache(None)
def finite(n,k):
    assert n>=11
    N=n-1;m0=4*N-k//2;ell=F(k+6,8*k-1);tmax=3*N//2+int(k==6)
    H=(D1-LAM)*(m0-tmax)+LAM*(4*N-k*(k-1)//2)
    L=N*P0+F(tmax,2)*(P4-P0)-k*(P0-(F(31,35)-(ell-C)/7)**7)
    U=W(n,7)
    # Use exact profile packing with both lower bounds; avoid asymptotic q8 where not sharp.
    q={K:pack(n,k,K) for K in range(8,21,2)}
    q[8]=min(q[8],(6*n-(33 if k==2 else 48))//13)
    if n in (20,21) and k==6:q[8]=min(q[8],4)
    out=[]
    for B in (8,10,12,14,16,18,20):
        beta=F(2,B)
        const=beta*N+(F(1,4)-beta)*L+sum((F(2,K)-F(2,K+2))*q[K] for K in range(8,B,2))
        def ordinary(mu):return (TAU+U)*(N-mu)-TAU*U*m0-((U-TAU)*H-D7*(N-mu-TAU*m0))
        if k==2:
            lo=F(5,9);r=R(n-1,7);hi=min((1+r)/(2+r),(N-TAU*m0-H)/2)
            if lo<=hi:out.append(max(ordinary(2*w)+2*w*w+2*(1-beta)*(1-w)+const for w in (lo,hi)))
        else:
            V=W(n,k-1);lo=k*ell;hi=min(k*V,N-TAU*m0-H)
            if lo<=hi:out.append(max(ordinary(mu)+(ell+V)*mu-ell*V*k+(F(2,k)-beta)*((k-mu)/(k-1))**(k-1)+const for mu in (lo,hi)))
    return T(n,k)-min(out)/3

@lru_cache(None)
def margin(n,k):
    if n==10:return T(n,k)-j0(10,cap10(k))
    if n==11 and k==2:return T(n,k)-max(j0(11,E) for E in cap11root2())
    v=finite(n,k)
    if n<=14:v=max(v,T(n,k)-min(old_spectral(n,k),old_kron(n,k)))
    return v
if __name__=='__main__':
    for n in range(10,23):print(n,*(round(float(margin(n,k)),8) for k in (2,4,6)))
