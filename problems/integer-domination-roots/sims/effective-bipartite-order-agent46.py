#!/usr/bin/env python3
"""Exact local certificates for the bipartite effective-order theorem.

No numerical optimization or whole-witness materialization. The analytic
proof constructs a finite expression; this replay independently checks the
signed seed DP, four-pendant derivative, local prime denominators, and
integer lattice recurrences used by that construction.
"""
from fractions import Fraction
from math import comb, gcd
from random import Random
import argparse

S_EDGES = [(0,2),(0,3),(0,4),(1,2),(1,3)]
R_EDGES = [(0,3),(0,4),(0,5),(0,6),(1,3),(1,5),(1,6),(2,3),(2,4)]
M_EDGES = [(0,3),(0,4),(0,5),(1,3),(1,4),(1,5),(2,3),(2,6),(6,7)]


def neighbourhoods(n, edges):
    out = [1 << i for i in range(n)]
    for i, j in edges:
        out[i] |= 1 << j
        out[j] |= 1 << i
    return out


def rooted(n, edges, r, a, modulus=None):
    closed = neighbourhoods(n, edges)
    allv = (1 << n) - 1
    ans = [0,0,0]
    for mask in range(1 << n):
        cover = 0
        for i in range(n):
            if mask >> i & 1:
                cover |= closed[i]
        if cover | (1 << r) != allv:
            continue
        state = 0 if mask >> r & 1 else 1 if cover >> r & 1 else 2
        ans[state] += pow(a,mask.bit_count())
    return tuple(x % modulus if modulus else x for x in ans)


def reduce_state(v, modulus):
    return tuple(x % modulus if modulus else x for x in v)


def pendant(v, a, count=1, modulus=None):
    for _ in range(count):
        A,B,C = v
        v = reduce_state((a*(A+B+C),A,B),modulus)
    return v


def bridge(v, w, modulus=None):
    A,B,C = v
    X,Y,Z = w
    return reduce_state((A*(X+Y+Z),B*(X+Y)+C*X,C*Y),modulus)


def graft_R(v, a, modulus=None):
    """Identify old root with vertex 2, mark output 4; exact local DP."""
    n, inp, out = 7, 2, 4
    closed = neighbourhoods(n,R_EDGES)
    allv = (1 << n) - 1
    ans = [0,0,0]
    for old, weight in enumerate(v):
        for mask in range(1 << n):
            selected = bool(mask >> inp & 1)
            if selected != (old == 0):
                continue
            cover = 0
            for i in range(n):
                if mask >> i & 1:
                    cover |= closed[i]
            # Old state B dominates the input externally. Old state C does not.
            if old == 1:
                cover |= 1 << inp
            if cover | (1 << out) != allv:
                continue
            s = 0 if mask >> out & 1 else 1 if cover >> out & 1 else 2
            ans[s] += weight*pow(a,mask.bit_count()-int(selected))
    return reduce_state(ans,modulus)


def seed(Q,a,modulus=None):
    """Return exact rooted state and graph order for Agent20's signed seed."""
    assert Q & 1
    digits = []
    while abs(Q)>1:
        delta = next(d for d in (-4,0,4) if (Q-d)%3==0)
        digits.append(delta)
        Q = (Q-delta)//3
    v = rooted(3,[(0,1),(1,2)],0,a,modulus)
    n = 3
    if Q == -1:
        v = pendant(graft_R(v,a,modulus),a,6,modulus)
        n += 12
    MS = rooted(8,M_EDGES,7,a,modulus)
    SS = rooted(5,S_EDGES,4,a,modulus)
    for delta in reversed(digits):
        v = pendant(bridge(v,MS,modulus),a,4,modulus)
        n += 12
        for _ in range((delta+4)//4):
            v = pendant(graft_R(v,a,modulus),a,6,modulus)
            n += 12
            v = pendant(bridge(v,SS,modulus),a,4,modulus)
            n += 9
    return v,n


def DT(v):
    A,B,C = v
    return A+B,A+B+C


def factors(n):
    p=2
    while p*p<=n:
        if n%p==0:
            e=0
            while n%p==0:
                n//=p; e+=1
            yield p,e
        p+=1 if p==2 else 2
    if n>1:
        yield n,1


def odd_lift(r,p):
    """Nonzero odd representative of a nonzero residue mod odd p."""
    r%=p
    assert r
    return r if r&1 else r+p


def seed_for_qprime(m,p,e,exact=False):
    q=m-1
    mod=None if exact else p*p
    a=-m
    if e==1:
        v,n=seed(p,a,mod)
        D,T=DT(v)
        assert D%p==0 and T%p==p-1
        current=(D//p)*pow(T%p,-1,p)%p
        target=q//p%p
        j=(target-current)*pow((-2*target)%p,-1,p)%p
        v=pendant(v,a,4*j,mod)
        D,T=DT(v)
        assert T%p==p-1 and D%p==0 and D%(p*p)!=0
        assert (D-q*T)%(p*p)==0
        if exact:
            P=Fraction(D,T)
            return P,n+4*j
        return None,n+4*j
    target=q//(p**e)%p
    units=[1]*(e-1)+[target]
    product=Fraction(1)
    total=0
    for u in units:
        Q=p*odd_lift(-u,p)
        v,n=seed(Q,a,mod)
        D,T=DT(v)
        assert T%p==p-1 and D%p==0 and D%(p*p)!=0
        assert (D//p)*pow(T%p,-1,p)%p==u
        total+=n
        if exact:
            product*=Fraction(D,T)
    return product if exact else None,total


def star_local(m,p):
    if p==2:
        return Fraction(1),2
    j=p-2 if p>=5 else 4
    a=-m; y=1+a
    D=a*y**j+a**j
    T=y**(j+1)-1
    assert D//a%p==1 and T//a%p==p-1
    P=Fraction(D,T)
    assert P>0
    return P,j+1


def qseed(m):
    """Explicit H evaluation and initial reciprocal ratio from pair guards."""
    a=-m; y=1-m; C=comb(m,2); C1=comb(m-1,2)
    D=0
    for s in range(m+1):
        f=comb(m-s,2)
        D+=a**(s+f)*y**(C-f)*(comb(m,s)*y+(a-y if s<=1 else 0))
    inc=a**(m-1)*y**C1
    DA=a*((1+y)*D-y*inc)
    DB=a*(1+y)*D
    return D,inc,DA,DB


def split_grid(q,k):
    # exact nearest integer to (q-1)k/(q+1), ties arbitrary
    i=(2*(q-1)*k+(q+1))//(2*(q+1))
    j=q*i-(q-1)*k
    assert q*i-j==(q-1)*k
    if abs(k)>q*q:
        assert (q+1)*max(abs(i),abs(j))<=q*abs(k)
    return i,j


def split_lattice(C,D,k):
    """Return i,j with C*i+(D-C)*j=k; nearest residue for smaller coeff."""
    E=D-C
    assert D>0 and gcd(C,D)==1 and C and E
    if abs(C)>=abs(E):
        M=abs(C)
        j=(k*pow(E%M,-1,M))%M if M>1 else 0
        if 2*j>M: j-=M
        i=(k-E*j)//C
    else:
        M=abs(E)
        i=(k*pow(C%M,-1,M))%M if M>1 else 0
        if 2*i>M: i-=M
        j=(k-C*i)//E
    assert C*i+E*j==k
    assert 2*M*max(abs(i),abs(j))<=2*abs(k)+M*M
    if C*E<0:
        assert M>=D and 2*D*max(abs(i),abs(j))<=2*abs(k)+D*M
    return i,j


def main(limit):
    assert rooted(5,S_EDGES,4,-1)==(-2,1,2)
    assert rooted(8,M_EDGES,7,-1)==(2,1,-2)
    assert rooted(7,R_EDGES,4,-1)==(1,-2,-1)
    assert rooted(8,R_EDGES+[(2,7)],4,-1)==(0,-1,0)
    # Four-pendant dual-number derivative, all three independent basis states.
    deriv=[]
    for i in range(3):
        v=tuple(int(j==i) for j in range(3)); old=v; w=(0,0,0)
        for _ in range(4):
            w=(sum(v)-sum(w),w[0],w[1])
            v=pendant(v,-1)
        assert v==old
        deriv.append(w)
    matrix=tuple(tuple(deriv[i][j] for i in range(3)) for j in range(3))
    assert matrix==((-1,1,0),(0,-1,1),(-1,-1,-2))
    assert tuple(matrix[0][j]+matrix[1][j] for j in range(3))==(-1,0,1)
    signed=0
    for Q in range(-301,302,2):
        v,n=seed(Q,-1)
        assert v==(1,Q-1,-1)
        signed+=1
    # Independent exhaustive enumeration of pair-guard reciprocal seed m=4.
    m=4; R=list(range(m)); edges=[]; g=m
    for i in range(m):
        for j in range(i+1,m):
            edges += [(i,g),(j,g)];g+=1
    edges += [(i,g) for i in range(m) if i!=0];g+=1
    D,inc,DA,DB=qseed(m)
    assert D==sum(rooted(g,edges,0,-m)[:2])
    # Root A hub is adjacent to all marks except mark 1; B to all marks.
    eA=edges+[(g,i) for i in R if i!=1]+[(g,g+1)]
    eB=edges+[(g,i) for i in R]+[(g,g+1)]
    assert DT(rooted(g+2,eA,0,-m))==(DA,DB)
    assert sum(rooted(g+2,eB,0,-m)[:2])==DB
    # Exact local prime tests and actual fraction checks on selected ranks.
    qcases=mcases=exactcases=positive_large=0
    for m in range(4,limit+1,2):
        q=m-1
        for p,e in factors(q):
            seed_for_qprime(m,p,e)
            qcases+=1
            if m<=80 or m in (4096,4098,10008,65536):
                P,n=seed_for_qprime(m,p,e,True)
                if P!=q:
                    assert (P/(P-q)).denominator%p==0
                if m>=4096:
                    assert P>0
                    positive_large+=1
                exactcases+=1
        for p,e in factors(m):
            P,_=star_local(m,p)
            if P!=q:
                assert (P/(P-q)).denominator%p==0
            mcases+=1
    for m in (4096,4098,10008,65536):
        if m<=limit: continue
        for p,e in factors(m-1):
            P,n=seed_for_qprime(m,p,e,True)
            assert P>0
            if P!=m-1:
                assert (P/(P-(m-1))).denominator%p==0
            positive_large+=1
            exactcases+=1
    initial=0
    for m in range(4,102,2):
        D,inc,DA,DB=qseed(m)
        if DA==0 or DB==0: continue
        r=Fraction(DA,DB)
        n=8*((m-1).bit_length()); q=m-1
        g=Fraction(q**(n//2), (q-1)**n)*(r-1)
        # numerator is supported on primes dividing m*(m-1).
        A=abs(g.numerator)
        for p,e in factors(m*(m-1)):
            while A%p==0: A//=p
        assert A==1
        assert comb(n,n//2)>=(q-1)*q*q and comb(n,n//2+1)>=q*q
        # A generous explicit bound for the reciprocal initial real gap.
        assert abs(1/g)<(m+1)**(5*m+2*n)
        initial+=1
    rng=Random(46462026)
    for _ in range(5000):
        q=rng.randrange(3,1000,2)
        k=rng.randrange(-10**30,10**30)
        split_grid(q,k)
    lattice=0
    for _ in range(5000):
        t=rng.randrange(1,1000)
        P=Fraction(rng.randrange(1,10000),rng.randrange(1,10000))
        if P==t: continue
        c=P/(P-t)
        k=rng.randrange(-10**30,10**30)
        split_lattice(c.numerator,c.denominator,k)
        lattice+=1
    print('signed seeds:',signed,'; primitive gadget and four-pendant derivative checks PASS')
    print('pair-guard direct m=4 checks PASS; initial rational gaps:',initial)
    print('local q-prime checks:',qcases,'; m-prime checks:',mcases,'; exact fraction checks:',exactcases,'; large-rank positive checks:',positive_large)
    print('grid recurrences: 5000; lattice recurrences:',lattice,'; all PASS')

if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--limit',type=int,default=1000)
    main(ap.parse_args().limit)
