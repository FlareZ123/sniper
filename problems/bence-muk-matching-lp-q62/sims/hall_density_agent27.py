"""Exact parametric Hall density decomposition and tensorization.

Uses sparse_hall_agent27's prefix-cap earliest representative and Dinic.
No floating point arithmetic is used.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import accumulate
from math import gcd, lcm, prod
import random
from sparse_hall_agent27 import members, prefixes, earliest, Flow, coupling, cap_from_literal


def density(Btype,Ctype,cap,u=1,v=1):
    """Return descending-density blocks as (B-count, C-count).

    Blocks have a full coupling after separately normalizing both marginals.
    Edges are only from a block to itself or an earlier (higher density) one.
    Zero-denominator (isolated B) and zero-numerator blocks are allowed.
    """
    L,b=Btype; M,c=Ctype; n=sum(L)
    assert n==sum(M)==len(cap)-1 and u>0 and v>0
    B,C=members(L,b),members(M,c)
    mass=Counter(); missing=0
    for x in B:
        q=tuple((z-u*p)//v for z,p in zip(cap,prefixes(x,n)))
        y=earliest(q,M,c)
        if y is None: missing+=1
        else: mass[y]+=1
    live=set(C); blocks=[]
    if missing: blocks.append((missing,0))
    while mass:
        # Removed C blocks are successor-closed; all remaining C0 survive.
        assert set(mass)<=live
        nodes=sorted(live); idx={x:i for i,x in enumerate(nodes)}
        total=sum(mass.values()); a,b=0,1; last=None
        # Dinkelbach: positive surplus increases the density ratio strictly.
        while True:
            S,T=len(nodes),len(nodes)+1; f=Flow(T+1); D=b*total
            for y,i in idx.items():
                f.edge(S,i,b*mass.get(y,0)); f.edge(i,T,a)
                off=0
                for ell in M:
                    for t in range(off,off+ell-1):
                        if (y>>t)&3==1 and (z:=y^(3<<t)) in idx:
                            f.edge(i,idx[z],D+1)
                    off+=ell
            val,reach=f.solve(S,T,D)
            if val==D: break
            H={y for y,i in idx.items() if i in reach}
            k=sum(mass.get(y,0) for y in H); h=len(H)
            assert k and h and b*k-a*h==D-val>0
            # No shift arc crosses the residual cut.  H is exactly the
            # neighborhood of its sources at positive target price; at
            # price 0 this is also true because there is no nonzero flow.
            for y in H:
                off=0
                for ell in M:
                    for t in range(off,off+ell-1):
                        if (y>>t)&3==1 and (z:=y^(3<<t)) in live:
                            assert z in H
                    off+=ell
            last=H,k,h
            g=gcd(k,h); a,b=k//g,h//g
        assert last is not None
        H,k,h=last; blocks.append((k,h))
        for y in H: mass.pop(y,None)
        live-=H
    if live: blocks.append((0,len(live)))
    assert sum(x for x,y in blocks)==len(B) and sum(y for x,y in blocks)==len(C)
    for (a,b),(c,d) in zip(blocks,blocks[1:]): assert a*d>=c*b
    return tuple(blocks)


def component_data(Btype,Ctype,cap,u=1,v=1):
    L,b=Btype; M,c=Ctype
    LB=list(accumulate((0,)+L)); LC=list(accumulate((0,)+M))
    assert LB[-1]==LC[-1]==len(cap)-1
    cuts=sorted(set(LB)&set(LC))
    for x,y in zip(cuts,cuts[1:]):
        p,q=LB.index(x),LB.index(y); i,j=LC.index(x),LC.index(y)
        offset=u*sum(b[:p])+v*sum(c[:i])
        yield (L[p:q],b[p:q]),(M[i:j],c[i:j]),tuple(z-offset for z in cap[x:y+1])


def ratio(a,b):
    return Fraction(a,b) if b else None


def product_blocks(Btype,Ctype,cap,u=1,v=1):
    """Product density blocks merged by equal unnormalized density ratio."""
    current={Fraction(1):(1,1)}
    for B,C,q in component_data(Btype,Ctype,cap,u,v):
        blocks=density(B,C,q,u,v); nxt=defaultdict(lambda:[0,0])
        for x,y in current.values():
            for a,b in blocks:
                k,h=x*a,y*b
                if k or h:
                    z=nxt[ratio(k,h)]; z[0]+=k;z[1]+=h
        current={r:tuple(z) for r,z in nxt.items()}
    return tuple(current.values())


def parametric_mass(blocks,a=1,b=1):
    """Mass of max subcoupling when source/target uniform laws scaled a,b."""
    a,b=Fraction(a),Fraction(b)
    assert a>=0 and b>=0
    N=sum(x for x,y in blocks); M=sum(y for x,y in blocks)
    return sum((min(a*x/N,b*y/M) for x,y in blocks),Fraction(0))


def asymmetric_rows(blocks):
    """All positive-ratio breakpoints for a*dB+b*dC >= F(a,b)*y."""
    N=sum(x for x,y in blocks); M=sum(y for x,y in blocks)
    out=[]
    for tau in sorted({Fraction(x*M,y*N) for x,y in blocks if x and y}):
        F=parametric_mass(blocks,1,tau)
        if F: out.append((1/F,tau/F))
    return tuple(out)


def literal_scaled_mass(Btype,Ctype,cap,a,b,u=1,v=1):
    """Independent dense integer oracle for arbitrary rational scales."""
    B,C=members(*Btype),members(*Ctype); n=sum(Btype[0]); a,b=Fraction(a),Fraction(b)
    p,q=a/len(B),b/len(C); D=lcm(p.denominator,q.denominator)
    p,q=int(p*D),int(q*D); S,T=len(B)+len(C),len(B)+len(C)+1
    f=Flow(T+1); total=p*len(B)
    Cp=[prefixes(y,n) for y in C]
    for i,x in enumerate(B):
        f.edge(S,i,p); X=prefixes(x,n)
        for j,Y in enumerate(Cp):
            if all(u*s+v*t<=z for s,t,z in zip(X,Y,cap)):
                f.edge(i,len(B)+j,total+1)
    for j in range(len(C)): f.edge(len(B)+j,T,q)
    return Fraction(f.solve(S,T,total)[0],D)


def test():
    # Each lane is restricted to its late element in a different component.
    B=((2,2),(1,0)); C=((2,2),(0,1)); cap=cap_from_literal(4,5)
    blocks=product_blocks(B,C,cap)
    assert parametric_mass(blocks)==Fraction(1,2)
    assert literal_scaled_mass(B,C,cap,1,1)==Fraction(1,2)
    local=[parametric_mass(density(X,Y,q)) for X,Y,q in component_data(B,C,cap)]
    assert local==[Fraction(1,2),Fraction(1,2)] and prod(local)==Fraction(1,4)
    # Only B needs to be late: exact asymmetric charge (2,1).
    B=((2,2),(1,0)); C=((2,2),(0,1)); cap=cap_from_literal(4,1)
    blocks=product_blocks(B,C,cap)
    assert asymmetric_rows(blocks)==((Fraction(2),Fraction(1)),)
    assert parametric_mass(blocks,2,1)==1
    # Exact Hall obstruction, and weighted scales at its breakpoints.
    B=C=((10,),(2,)); cap=cap_from_literal(10,92)
    blocks=product_blocks(B,C,cap)
    assert parametric_mass(blocks)==Fraction(44,45)
    for a,b in asymmetric_rows(blocks): assert literal_scaled_mass(B,C,cap,a,b)==1
    rng=random.Random(2702); cases=0; nontrivial=0; strict=0
    for n in range(1,11):
        for _ in range(100):
            def typ():
                cuts=[0]+[j for j in range(1,n) if rng.randrange(3)==0]+[n]
                L=tuple(b-a for a,b in zip(cuts,cuts[1:]))
                return L,tuple(rng.randrange(l+1) for l in L)
            B,C=typ(),typ(); u,v=rng.randrange(1,3),rng.randrange(1,3)
            # Realistic deadlines with some slack, as well as arbitrary caps.
            cap=cap_from_literal(n,rng.randrange(1<<n),rng.randrange(n+1)) if rng.randrange(3) else tuple(rng.randrange(-1,2*n+1) for _ in range(n+1))
            blocks=product_blocks(B,C,cap,u,v); z=parametric_mass(blocks)
            f,k,_=coupling(B,C,cap,u,v); assert z==Fraction(f,k)
            if 0<z<1: nontrivial+=1
            loc=[parametric_mass(density(X,Y,q,u,v)) for X,Y,q in component_data(B,C,cap,u,v)]
            assert prod(loc)<=z<=min(loc)
            if prod(loc)<z: strict+=1
            a,b=Fraction(rng.randrange(1,5),rng.randrange(1,5)),Fraction(rng.randrange(1,5),rng.randrange(1,5))
            assert parametric_mass(blocks,a,b)==literal_scaled_mass(B,C,cap,a,b,u,v), (B,C,cap,u,v,a,b,blocks)
            for a,b in asymmetric_rows(blocks): assert parametric_mass(blocks,a,b)==1
            cases+=1
    print('Tensorized parametric Hall: cases',cases,'nontrivial',nontrivial,'strict product improvement',strict,'; all exact dense comparisons passed')


if __name__=='__main__': test()
