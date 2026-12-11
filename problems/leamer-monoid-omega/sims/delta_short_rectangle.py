"""Exact short-rectangle maximum Delta and fast full-set certification.

For every Leamer monoid, a maximum Delta gap is witnessed by an upper
factorization length <= mu+1, where mu is the maximum minimum length
(Haarmann et al., Lemma 3.9). The finite atom-type rectangle preserves
all short lengths exactly. If all smaller gaps are found, no Presburger
call is necessary. Otherwise use the verified general algorithm.
"""
from leamer_omega import Columns
from leamer_invariants import atom_types, bit_deltas, delta_set


def short_lengths(C,X,N,K=None):
    """Exact length bits up to K (or all lengths if K is None)."""
    types=atom_types(C)
    points=[(t.x,t.n) for t in types if not t.ray]
    vertical=[(t.x,t.n) for t in types if t.ray=='n']
    horizontal=next(t.x for t in types if t.ray=='x')
    mask=(1<<(K+1))-1 if K is not None else -1
    grid=[[0]*(N+1) for _ in range(X+1)]; grid[0][0]=1
    px=[[0]*(N+1) for _ in range(X+1)]; px[0][0]=1
    pn=[[0]*(N+1) for _ in range(X+1)]; pn[0]=[1]*(N+1)
    for x in range(1,X+1):
        fp=[(p,q) for p,q in points if p<=x]
        vp=[(p,q) for p,q in vertical if p<=x]
        px[x][0]=1
        for n in range(1,N+1):
            b=px[x-horizontal][n-1] if x>=horizontal else 0
            for p,q in fp:
                if q<=n:b|=grid[x-p][n-q]
            for p,q in vp:
                if q<=n:b|=pn[x-p][n-q]
            grid[x][n]=(b<<1)&mask
            pn[x][n]=pn[x][n-1]|grid[x][n]
            px[x][n]=px[x-1][n]|grid[x][n]
    return grid


def fast_mu(C,types=None):
    if types is None:types=atom_types(C)
    Mx=max(t.x for t in types); N=2*C.H+1
    G=short_lengths(C,N*Mx+1,N,N)
    return max(2,max(((b&-b).bit_length()-1 for x,row in enumerate(G)
                     for n,b in enumerate(row) if b and n and x<=n*Mx+1),default=1))


def short_delta(C,mu=None):
    """Return exact max Delta, subset of Delta, witness triples, and box."""
    types=atom_types(C)
    if mu is None:mu=fast_mu(C,types)
    K=mu+1
    X=K*max(t.x for t in types)+1; N=K*max(t.n for t in types)+1
    G=short_lengths(C,X,N,K)
    wit={}
    for x,row in enumerate(G):
        for n,b in enumerate(row):
            prev=None
            while b:
                q=b&-b;k=q.bit_length()-1;b-=q
                if prev is not None:wit.setdefault(k-prev,(x,n,prev))
                prev=k
    assert wit, 'all Leamer monoids have a unit gap'
    return max(wit),set(wit),wit,(X,N,K)


def full_delta(C,details=False):
    M,D,wit,box=short_delta(C)
    if D==set(range(1,M+1)):
        return (D,wit,box,'short rectangle certifies interval') if details else D
    exact,ww=delta_set(C,M,True)
    assert D<=exact and max(exact)==M
    wit.update({d:w for d,w in ww.items() if d not in wit})
    return (exact,wit,box,'exact Presburger completion') if details else exact


def regression():
    from math import gcd
    from itertools import product
    C=Columns.from_gens([19,26,28,30,36],17)
    assert fast_mu(C)==4
    M,D,wit,box=short_delta(C)
    assert (M,D,box)==(3,{1,3},(456,21,5))
    G=short_lengths(C,114,6)
    for x,n,L in [(66,3,[2,3]),(95,5,[2,5]),(114,6,[2,3,4,6])]:
        assert [j for j in range(n+1) if G[x][n]>>j&1]==L
    count=0
    for a,h,k,d in product(range(2,8),range(1,4),range(1,7),range(1,4)):
        if k>=a or gcd(a,d)!=1:continue
        B=(a-2)//k+1
        C=Columns.from_gens([a]+[a*h+i*d for i in range(1,k+1)],d)
        if C.F>100:continue
        mu=fast_mu(C)
        assert mu==B+1,(a,h,k,d,mu)
        M,D,_,_=short_delta(C,mu)
        expected=B if k==1 or d>B*(h-1) else max(1,B-1)
        assert M==expected,(a,h,k,d,M,expected)
        q=h*(B+2)+d-1
        G=short_lengths(C,a*q+d*(a-1),k*B+2)
        gaps=set()
        for beta in range(1,B+1):
            x=a*q+(d*(B-beta) if k==1 else 0); n=k*beta+2
            gaps.update(bit_deltas(G[x][n]))
        assert gaps==set(range(1,expected+1)),(a,h,k,d,gaps,expected)
        count+=1
    print('PASS short rectangle warning and generalized arithmetic theorem:',count)


if __name__=='__main__':
    import argparse,time
    p=argparse.ArgumentParser()
    p.add_argument('gens',nargs='*',type=int)
    p.add_argument('--step',type=int)
    p.add_argument('--regression',action='store_true')
    a=p.parse_args()
    if a.regression:regression()
    else:
        C=Columns.from_gens(a.gens,a.step);t=time.monotonic()
        print(full_delta(C,True));print('seconds',time.monotonic()-t)
