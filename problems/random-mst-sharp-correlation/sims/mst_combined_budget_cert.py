"""Exact rational certificate for a combined rank/residual MST bound.

Every accepted interval is proved with directed Taylor bounds and rational
subdivision of the unknown rank-one mass. Floating point only proposes tests.
"""
from fractions import Fraction as Q
from functools import lru_cache

SCALE = 10**10

@lru_cache(None)
def exp_interval(x):
    assert x >= 0
    term = total = Q(1)
    for n in range(1, 41):
        term *= -x/n
        total += term
        if n == 39:
            lo = total
    hi = total
    return (Q(lo.numerator*SCALE//lo.denominator, SCALE),
            Q(-(-hi.numerator*SCALE//hi.denominator), SCALE))


def root_upper(g, T, k, n=2):
    """Strict rational upper enclosure of the cross-mass root, or None."""
    def no_mix(z):
        return n*(g-z)**k - (n-1)*(g-Q(n,n-1)*z)**k
    cap=Q(n-1,n)*g
    if no_mix(cap) >= T:
        return None
    a, b = 0, int(cap*100000)
    if no_mix(Q(b, 100000)) >= T:
        M = cap
    else:
        while a+1 < b:
            mid = (a+b)//2
            if no_mix(Q(mid, 100000)) < T:
                b = mid
            else:
                a = mid
        M = Q(b, 100000)
    assert 0 < M <= cap and no_mix(M) < T
    return M


def cert(e, l, u, B, k, bins=12):
    r = 1-e
    alpha = (1-e/r)/2
    lo = exp_interval(u)[0]
    hi = exp_interval(l)[1]
    delta = e*u*exp_interval(r*l)[1]
    G = hi+(delta+B)/2
    q = 1-lo+e/2
    if not (0<G<1 and 0<=q<1 and alpha>0):
        return False
    C = 1+q/(2*(1-q))
    H = lo-e/2
    T = exp_interval(k*u)[0]-e/2
    if T<=0:
        return False
    if G**k<T:
        return True
    lim = min(B, (G-H)/alpha)
    if lim<0:
        return True
    for j in range(bins):
        L0, L1 = lim*j/bins, lim*(j+1)/bins
        g = G-alpha*L0
        if g**k<T:
            continue
        ok=False
        for n in (2,4):
            M=root_upper(g,T,k,n)
            if M is None:
                continue
            if n==2:
                s0,s1,V=g-M,g+L1,M+C*L1
                wmax=C*L1
            else:
                s0,s1,V=g-M,g,M+L1
                wmax=V
            if not (0<s0<=s1<1 and 0<=V<=1):
                continue
            w=min(V/3,wmax)
            lhs=min(s0*(1-s0),s1*(1-s1))
            rhs=V+max(Q(0),2*s1-1)*w+w*w-(V-w)**2/(2*s1+V-w)
            if lhs>rhs:
                ok=True
                break
        if not ok:
            return False
    return True


def propose(e, l, u, B, k, bins=12):
    # Floating point is only a heuristic for proposing certificates.
    # Every interval counted by run() is separately verified by cert().
    from math import exp
    e,l,u,B=map(float,(e,l,u,B))
    r=1-e;alpha=(1-e/r)/2
    lo=exp(-u);hi=exp(-l)
    G=hi+(e*u*exp(-r*l)+B)/2
    q=1-lo+e/2
    if not (0<G<1 and 0<=q<1 and alpha>0):return False
    C=1+q/(2*(1-q));H=lo-e/2;T=exp(-k*u)-e/2
    if T<=0:return False
    if G**k<T:return True
    lim=min(B,(G-H)/alpha)
    if lim<0:return True
    for j in range(bins):
        L0,L1=lim*j/bins,lim*(j+1)/bins
        g=G-alpha*L0
        if g**k<T:continue
        ok=False
        for n in (2,4):
            cap=g*(n-1)/n
            def nomix(z):
                return n*(g-z)**k-(n-1)*max(0.,g-n*z/(n-1))**k
            if nomix(cap)>=T:continue
            a,b=0.,cap
            for _ in range(18):
                m=(a+b)/2
                if nomix(m)<T:b=m
                else:a=m
            M=b+1e-5
            if n==2:
                s0,s1,V=g-M,g+L1,M+C*L1;wmax=C*L1
            else:
                s0,s1,V=g-M,g,M+L1;wmax=V
            if not (0<s0<=s1<1 and 0<=V<=1):continue
            w=min(V/3,wmax)
            lhs=min(s0*(1-s0),s1*(1-s1))
            rhs=V+max(0.,2*s1-1)*w+w*w-(V-w)**2/(2*s1+V-w)
            if lhs>rhs:ok=True;break
        if not ok:return False
    return True


def run(e=Q(7,125),step=Q(1,500),grid=1000,kmax=18,bins=12):
    total=Q(0);count=0
    certs=[]
    for i in range(1,int(Q(2)/step)):
        l=i*step;u=l+step;best=0;bk=0
        for k in range(2,kmax+1):
            if not propose(e,l,u,Q(best+1,grid),k,bins):
                continue
            low,high=best+1,grid//2
            while low+1<high:
                m=(low+high)//2
                if propose(e,l,u,Q(m,grid),k,bins):
                    low=m
                else:
                    high=m
            best,bk=low,k
        while best and not cert(e,l,u,Q(best,grid),bk,bins):
            best-=1
        if best:
            assert cert(e,l,u,Q(best,grid),bk,bins)
            count+=1
            total+=step*Q(best,grid)
            certs.append((l,u,Q(best,grid),bk))
    print('epsilon',e,'intervals',count,'area',total,'budget',e/(1-e),flush=True)
    return total, certs

if __name__=='__main__':
    total,certs=run()
    assert total>Q(7,118)
    print('PASS: contradiction',flush=True)
