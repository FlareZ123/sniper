"""Exact histogram diagnostics for common-slope low-trim/central-band packing."""
from fractions import Fraction as Q
from math import comb
from random import Random


def mass(c):
    return sum(v << r for r,v in enumerate(c))


def tails(c):
    out=[0]*(len(c)+1)
    for r in range(len(c)-1,-1,-1):out[r]=out[r+1]+(c[r]<<r)
    return out


def expand(c):
    return [
        (c[r] if r<len(c) else 0)+(c[r-1] if r else 0) for r in range(len(c)+1)]


def greedy(stock,W):
    take=[0]*len(stock)
    for r in range(len(stock)-1,-1,-1):
        take[r]=min(stock[r],W>>r);W-=take[r]<<r
    assert W==0
    return take


def subtract(a,b):
    assert len(a)==len(b) and all(x>=y for x,y in zip(a,b))
    return [x-y for x,y in zip(a,b)]


def reserve_step(stock,W,a,keep_high):
    """Expand a full interval, protect one per rank, exact dyadic selection."""
    pre=expand(stock)
    assert all(pre)
    E=[(v-1 if r>=a else 0) for r,v in enumerate(pre)]
    if W>mass(E):raise ValueError('ineligible test profile')
    if keep_high:
        kept=greedy(E,mass(E)-W)
        leaves=subtract(E,kept)
    else:leaves=greedy(E,W)
    post=subtract(pre,leaves)
    assert all(post) and mass(leaves)==W
    assert all(v==0 for v in leaves[:a])
    e=mass(pre)-mass(E)
    if keep_high:
        for t,old in zip(tails(post),tails(pre)):
            assert t+e+(1<<len(stock))>=min(mass(post),old)
    return post,leaves,e


def primitive(r,s,K):
    d=r+s;M=K//d
    q=[comb(d*j,r*j) for j in range(M+1)]
    g=[0]*(M+1)
    for j in range(1,M+1):
        g[j]=q[j]-sum(g[i]*q[j-i] for i in range(1,j))
        assert g[j]>=0
    return g


def full_head(W,h,d):
    free=[1];n=0
    for j in range(1,h+1):
        pre=expand(free)
        if j==2 and d==2:
            leaves=[0,W[j]//2,0]
            free=subtract(pre,leaves)
        elif j==3 and d==2 and not all(pre[r]>=2 for r in range(1,len(pre)-1)):
            assert W[j]==0;free=pre;leaves=[0]*len(pre)
        else:
            free,leaves,_=reserve_step(free,W[j],1,False)
        n+=sum(leaves)
    assert all(free) and free[0]==free[-1]==1
    return free,n


def audit_profile(r,s,K,rng):
    d=r+s;g=primitive(r,s,K);W=[0]*(K+1)
    # Subsets of primitive return prefix language: literal UD realizations.
    for t in range(1,len(g)):
        q=rng.randrange(g[t]+1) if g[t] else 0
        W[t*d]=q<<(t*r)
    h=min(K, max(9,K//5));H=max(h,K-8)
    # Sparse late band, to exercise the exact high-rank allocation.
    for j in range(H+1,K+1):
        if j%d==0:W[j]=(W[j]>>(r*(j//d)))//32 << (r*(j//d))
    full,_=full_head(W,h,d)
    stock=full[:-1]  # remove the literal a^h cylinder
    I=tails(stock);untrim=I.copy()
    err=0;cells=0
    for j in range(h+1,H+1):
        a=max(1,min(r*j//d, (2*j)//3-3)) if W[j] else 1
        try:post,leaves,e=reserve_step(stock,W[j],a,True)
        except ValueError:return cells,0
        # All tails here are integer masses at their own depth; expansion
        # multiplies the denominator by three and sends T(r)->T(r)+2T(r-1).
        def et(T):
            return [(T[i] if i<len(T) else 0)+2*(T[i-1] if i else T[0]) for i in range(len(T)+1)]
        IP=et(I);untrim=et(untrim);R=IP[0]-W[j]
        I=[min(R,x) for x in IP]
        err=3*err+e+(1<<j)
        for act,ideal,u in zip(tails(post),I,untrim):
            assert act+err>=ideal
            assert ideal*untrim[0]>=R*u
            cells+=1
        stock=post
    band=0
    for j in range(H+1,K+1):
        a=r*j//d if W[j] else 1
        try:stock,leaves,e=reserve_step(stock,W[j],a,False)
        except ValueError:return cells,band
        if W[j]:
            assert sum(leaves)<=W[j]//(1<<a)
            band+=1
    return cells,band


def run():
    rng=Random(3304205);cells=band=0
    for r,s in [(1,2),(1,1),(2,1),(3,2),(3,1),(4,3)]:
        for _ in range(60):
            K=rng.randrange(24,81)
            a,b=audit_profile(r,s,K,rng);cells+=a;band+=b
    headers=0
    for _ in range(10000):
        r,s=rng.randrange(1,40),rng.randrange(1,40);d=r+s
        j=d*rng.randrange(1,20);l=rng.randrange(0,j+1)
        A=r*j//d;a=r*l//d
        assert 0<=A-a<=j-l
        headers+=1
    print(f'{cells} exact low-trim dominance cells; {band} nonzero high-band selections; {headers} header extension cells PASS')

if __name__=='__main__':run()
