"""Exact rational diagnostics for the all-interior two-level gap. Python 3."""
from fractions import Fraction as F
from itertools import combinations
from math import comb
from random import Random


def choose(n,k):
    return comb(n,k) if 0 <= k <= n else 0


def poly_value(a,t):
    return sum(c*t**d for d,c in enumerate(a))


def poly_deriv(a,t):
    return sum(d*c*t**(d-1) for d,c in enumerate(a) if d)


def coefficients(n,r,k,l,j):
    # t^(l-j) [z^(k-l)] (1+tz)^(n-r-l) (1+(t+1)z)^(r-j)
    a = [0]*(k+1)
    for h in range(min(r-j,k-l)+1):
        a[k-j-h] += choose(r-j,h)*choose(n-l-j-h,k-l-h)
    return a


def constants(n,r,k,t):
    e=coefficients(n,r,k,0,0)
    E,Ep=poly_value(e,t),poly_deriv(e,t)
    d={}; L={}
    for l in range(1,min(3,r,n-r)+1):
        for j in range(l+1):
            c=coefficients(n,r,k,l,j)
            d[l,j]=(poly_deriv(c,t)*E-poly_value(c,t)*Ep)/E**2
        assert d[l,l]<0
        L[l]=(1+sum(choose(l,j)*abs(d[l,j])*L[j] for j in range(1,l)))/(-d[l,l])
    if r==2: L[3]=F(0)
    elif n-r==2: L[3]=3*(L[1]+L[2])
    C=F(r*(n-r),n*n*(n-1)); tau=C*F(n-2*r,n*(n-2))
    gamma=C**3-tau**2
    assert gamma==C**2*F((r-1)*(n-r-1),(n-1)*(n-2)**2)>0
    return E,Ep/E,d,L,gamma/(L[3]+18*L[1]+6*L[2])


def det(a):
    a=[list(row) for row in a]; s=F(1); n=len(a)
    for i in range(n):
        p=next((j for j in range(i,n) if a[j][i]),None)
        if p is None: return F(0)
        if p!=i: a[i],a[p]=a[p],a[i]; s=-s
        q=a[i][i]; s*=q
        for j in range(i+1,n):
            f=a[j][i]/q
            for h in range(i+1,n): a[j][h]-=f*a[i][h]
    return s


def projection(n,r,rng,steps):
    u=[[F(i==j) for j in range(r)] for i in range(n)]
    for _ in range(steps):
        v=[rng.randrange(-2,3) for _ in range(n)]; vv=sum(x*x for x in v)
        if not vv: continue
        d=[2*sum(v[i]*u[i][j] for i in range(n))/vv for j in range(r)]
        u=[[u[i][j]-v[i]*d[j] for j in range(r)] for i in range(n)]
    return [[sum(u[i][j]*u[h][j] for j in range(r)) for h in range(n)] for i in range(n)]


def check(n,r,k,t,P):
    E,G,d,L,gap=constants(n,r,k,t)
    sets={j:list(combinations(range(n),j)) for j in range(k+1)}
    a={T:det([[P[i][j] for j in T] for i in T]) for level in sets.values() for T in level}
    b={j:F(choose(r,j),choose(n,j)) for j in sets}
    assert all(sum(a[T] for T in sets[j])==choose(r,j) for j in sets)
    w={}; wp={}
    for S in sets[k]:
        c=[sum(a[T] for T in combinations(S,k-j)) for j in range(k+1)]
        w[S]=poly_value(c,t); wp[S]=poly_deriv(c,t)
    assert sum(w.values())==E and sum(wp.values())==G*E
    delta=G-min(wp[S]/w[S] for S in w)
    assert delta>=gap>0
    for l in range(1,min(3,r,n-r)+1):
        for T in sets[l]:
            actual=sum((wp[S]-G*w[S])/E for S in w if set(T)<=set(S))
            pred=sum(d[l,j]*sum(a[J]-b[j] for J in combinations(T,j)) for j in range(1,l+1))
            assert actual==pred and abs(actual)<=delta
    for l in range(1,4):
        assert all(abs(a[T]-b[l])<=delta*L[l] for T in sets[l])


if __name__=='__main__':
    rng=Random(882419); cases=0; scalars=0
    for n in range(6,19):
        for r in range(2,n-1):
            for k in range(3,n-2):
                for t in (F(1,10),F(1),F(10)):
                    constants(n,r,k,t); scalars+=1
    for n in range(6,10):
        for r in range(2,n-1):
            for steps in (0,2):
                P=projection(n,r,rng,steps)
                for k in range(3,n-2):
                    for t in (F(1,3),F(2)):
                        check(n,r,k,t,P); cases+=1
    print('PASS',scalars,'scalar parameter cases;',cases,'exact projection/subset cases')
