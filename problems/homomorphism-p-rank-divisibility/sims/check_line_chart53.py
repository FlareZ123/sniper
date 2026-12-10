#!/usr/bin/env python3
"""Independent literal checks for line-gated short shears (Agent 53).

Source P = <x,y,t | x^p=y^p=1, t^(p^2)=1, t central,
[x,y]=t^p>, p odd.  Its order is p^4, abelianization C_p^3.
For p=3, enumerate all literal generator images in W_(1,n)
at n=4,5, using actual cyclotomic quotient multiplication; compare
ALL acting/short-residue fibers, including forbidden ones.  Also
enumerate actual generator images in the Heisenberg line gate.
No use of the transfer formula in the enumeration itself.
"""
from collections import Counter, defaultdict
from itertools import product


def addvec(a,b,p):
    return tuple((x+y)%p for x,y in zip(a,b))


def subvec(a,b,p):
    return tuple((x-y)%p for x,y in zip(a,b))


def scale(a,k,p):
    return tuple(k*x%p for x in a)


def literal_source_images(G, mul, identity, coord, p):
    """Count tuples satisfying the full source presentation.

    Use xy=yx*t^p (since t commutes with x,y) instead of inverses.
    coord returns the two quotient-coordinate values of one element.
    """
    def power(g,k):
        r=identity
        for _ in range(k):
            r=mul(r,g)
        return r
    pth={g:power(g,p) for g in G}
    orderp=[g for g in G if pth[g]==identity]
    orderp2=[g for g in G if pth[pth[g]]==identity]
    by_power=defaultdict(set)
    for t in orderp2:
        by_power[pth[t]].add(t)
    centralizes={
        x:{t for t in orderp2 if mul(x,t)==mul(t,x)}
        for x in orderp
    }
    # For each ordered x,y, t^p is uniquely determined by xy=yx*t^p.
    # Enumerate its possible values from the power image, which is small.
    # A lookup is cheaper than full inverse/commutator computation.
    inverse={}
    for x in orderp:
        inverse[x]=power(x,p-1)
    result=Counter()
    for x in orderp:
        a,c=coord(x)
        for y in orderp:
            b,d=coord(y)
            # Compute (yx)^-1*(xy); by presentation this equals t^p.
            k=mul(mul(mul(inverse[x],inverse[y]),x),y)
            cand=by_power.get(k)
            if not cand:
                continue
            for t in cand & centralizes[x] & centralizes[y]:
                e,h=coord(t)
                result[((a,b,e),(c,d,h))]+=1
    return result


def heisenberg(p):
    G=list(product(range(p),repeat=3))
    def mul(g,h):
        u,v,z=g
        a,b,c=h
        return ((u+a)%p,(v+b)%p,(z+c+u*b)%p)
    return G,mul,(0,0,0),lambda g:g[:2]


def shear3(n):
    """Actual O/(pi^n), O=Z[zeta_3], pi=zeta_3-1.

    pi^2=-3*zeta, so for even n=2k the ideal is (3^k).
    For n=2k+1 use mod 3^(k+1) and the additional relation
    3^k*(-1,1)=0.  Canonical coordinates a mod 3^(k+1),
    b mod 3^k.  No finite-field reduction of the long module.
    """
    assert n>=4
    ma=3**((n+1)//2)
    mb=3**(n//2)
    def red(a,b):
        if n%2:
            q,b=divmod(b,mb)
            a+=q*mb
        else:
            b%=mb
        return (a%ma,b)
    def add(x,y):
        return red(x[0]+y[0],x[1]+y[1])
    def neg(x):
        return red(-x[0],-x[1])
    def zeta(x):
        return red(-x[1],x[0]-x[1])
    def pi(x):
        return add(zeta(x),neg(x))
    m=(1,0)
    for _ in range(n-4):
        m=pi(m)
    w=red(3*m[0],3*m[1])  # short height j=1, source exponent 3^2
    assert w!=(0,0) and red(3*w[0],3*w[1])==(0,0)
    M=list(product(range(ma),range(mb)))
    G=list(product(range(3),range(3),range(ma),range(mb)))
    def sig(c,m):
        return add(zeta(m),red(c*w[0],c*w[1]))
    act={}
    for c in range(3):
        for m in M:
            act[(0,c,m)]=m
            act[(1,c,m)]=sig(c,m)
            act[(2,c,m)]=sig(c,act[(1,c,m)])
            assert sig(c,act[(2,c,m)])==m
    def mul(x,y):
        t,c,a,b=x
        s,d,e,f=y
        u,v=act[(t,d,(e,f))]
        a,b=red(a+u,b+v)
        return ((t+s)%3,(c+d)%3,a,b)
    return G,mul,(0,0,0,0),lambda g:g[:2]


def verify(p,n):
    V=list(product(range(p),repeat=3))
    zero=(0,0,0)
    G,mul,one,coord=heisenberg(p)
    H=literal_source_images(G,mul,one,coord,p)
    for u in V:
        for v in V:
            dep=(u==zero or any(v==scale(u,k,p) for k in range(p)))
            assert H[u,v]==(p**3 if dep else 0),(p,u,v,H[u,v])
    print("Heisenberg",p,"all",len(V)**2,"fibers PASS",flush=True)
    if p!=3:
        return
    G,mul,one,coord=shear3(n)
    W=literal_source_images(G,mul,one,coord,p)
    B=(p-1)*3
    for f in V:
        for c in V:
            if f==zero:
                expected=p**B
            else:
                allowed=(c==zero or (f[2]==0 and c[:2]==(0,0)))
                expected=p**(n+2) if allowed else 0
            assert W[f,c]==expected,(p,n,f,c,W[f,c],expected)
    for u in V:
        count=sum(H[u,v]*W[v,subvec(v,u,p)] for v in V)
        expected=p**(3+B) if u==zero else p**3*(p**B+p**(n+2))
        assert count==expected,(p,n,u,count,expected)
    print("Literal shear n=",n,"all",len(V)**2,"fibers and",
          len(V),"combined root fibers PASS; maps",sum(W.values()),flush=True)


def structural_profile(p):
    # For the explicit source, q=t-coordinate and beta=x wedge y.
    # Check all nonzero f: K' equals W iff f_t != 0; when f_t=0
    # allowed nonzero transfer residues are multiples of q.
    V=list(product(range(p),repeat=3))
    zero=(0,0,0)
    for f in V[1:]:
        H=[v for v in V if sum(x*y for x,y in zip(f,v))%p==0]
        beta_nonzero=any((u[0]*v[1]-u[1]*v[0])%p for u in H for v in H)
        assert beta_nonzero==(f[2]!=0)
        S={zero} if beta_nonzero else {(0,0,k) for k in range(p)}
        assert f not in S
        good=[]
        for alpha in range(p):
            v=scale(f,alpha,p)
            if v==zero or subvec(v,f,p) in S:
                good.append(alpha)
        assert good==[0,1]
    print("Structural profile",p,"all",len(V)-1,"nonzero characters PASS",flush=True)


if __name__=="__main__":
    verify(3,4)
    verify(3,5)
    verify(5,0)
    for p in (3,5,7,11):
        structural_profile(p)
