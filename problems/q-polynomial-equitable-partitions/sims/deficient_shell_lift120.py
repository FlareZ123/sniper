#!/usr/bin/env python3
"""Exact elementary regressions for the deficient-shell lift obstruction.
No complex approximations or graph existence assertions. Counter vectors
are integer-linear relations valid for arbitrary additive phase groups.
"""
from collections import Counter
from itertools import product

def rank(x,p,e):
    x %= p**e
    if not x:
        return 0
    a=e
    while x%p==0:
        x//=p; a-=1
    return a

def rw(p,e,s,j):
    if s==0:
        return 1
    if s<=e-j:
        return (p-1)*p**(s-1)
    if s==e-j+1:
        return -p**(s-1)
    return 0

def check_ramanujan():
    n=0
    for p,e in product((3,5,7,11,13,17),range(1,9)):
        for b in range(1,e+1):
            D=p**(e-b+1)
            for a,a2,s in product(range(b+1),range(b+1),range(e+1)):
                assert (rw(p,e,s,a)-rw(p,e,s,a2))%D==0
                n+=1
    return n

def lin(*terms):
    out=Counter()
    for c,k in terms:
        out[k]+=c
    return {k:c for k,c in out.items() if c}

def combine(*terms):
    out=Counter()
    for c,v in terms:
        for k,a in v.items():out[k]+=c*a
    return {k:c for k,c in out.items() if c}

def edge(x,h,N):
    # A_x - A_(x-h) = B_h.
    return lin((1,("A",x%N)),(-1,("A",(x-h)%N)),(-1,("B",h%N)))

def ratio(x,h,d,N):
    """Two high-axis equations give one ratio equality."""
    return combine((1,edge(x,h,N)),(-1,edge(x-d,h-d,N)))

def ratio_form(x,h,d,N):
    return lin((1,("A",x%N)),(-1,("A",(x-d)%N)),
               (-1,("B",h%N)),(1,("B",(h-d)%N)))

def check_phase_bridges():
    counts=Counter()
    # all h,d and high unit classes for these groups; test all h-class pairs
    # at b=1,2.  For b=3 use every h,d but class representatives for h'.
    for p,e in product((3,5,7),range(1,4)):
        N=p**e
        for b in range(1,e+1):
            H=[x for x in range(N) if rank(x,p,e)==b]
            K=[x for x in range(N) if rank(x,p,e)<b]
            for a in range(b,e+1):
                X=[x for x in range(N) if rank(x,p,e)==a]
                for h,d in product(H,K):
                    assert rank((h-d)%N,p,e)==b
                    # Representative per high quotient class, plus a high
                    # coordinate at each actual rank-a coset when small.
                    reps=X if len(X)<=42 else X[:p]
                    for x in reps:
                        assert rank(x-d,p,e)==a
                        if rank(x-h,p,e)==a:
                            assert ratio(x,h,d,N)==ratio_form(x,h,d,N)
                            counts['ratio']+=1
                    assert any(rank(x-h,p,e)==a for x in X[:p])
            # Compare actual h with all h' for b<=2, representative h' for b=3:
            unit_reps=[u*p**(e-b) for u in range(1,p)]
            HH=H if b<=2 else unit_reps
            X=[x for x in range(N) if rank(x,p,e)==e]
            for h,hp in product(H,HH):
                # If p=3 and both excluded residue classes, use conjugation.
                # Transform h' into delta-h' so it is in h's class.
                ds=K if b<=2 else K[:min(5,len(K))]
                for d in ds:
                    hh=hp
                    common=[x for x in X[:p] if rank(x-h,p,e)==e and rank(x-hh,p,e)==e]
                    if not common:
                        assert p==3 and e==b
                        hh=(d-hp)%N
                        common=[x for x in X[:p] if rank(x-h,p,e)==e and rank(x-hh,p,e)==e]
                        # B_(d-h')-B_(-h') = B_h'-B_(h'-d) modulo conjugation equations.
                        raw=lin((1,("B",hh)),(-1,("B",(hh-d)%N)),
                                (-1,("B",hp)),(1,("B",(hp-d)%N)))
                        c1=lin((1,("B",hh)),(1,("B",(-hh)%N)))
                        c2=lin((1,("B",(hh-d)%N)),(1,("B",(d-hh)%N)))
                        assert raw==combine((1,c1),(-1,c2))
                        counts['conjugation']+=1
                    assert common
                    x=common[0]
                    comp=combine((1,ratio(x,h,d,N)),(-1,ratio(x,hh,d,N)))
                    assert comp==lin((-1,("B",h)),(1,("B",(h-d)%N)),
                                     (1,("B",hh)),(-1,("B",(hh-d)%N)))
                    counts['common']+=1
    return dict(counts)

def check_ranks():
    n=0
    for p,e in product((3,5,7),range(1,4)):
        N=p**e
        for x,y in product(range(N),repeat=2):
            a,c,t=rank(x,p,e),rank(y,p,e),rank(x-y,p,e)
            assert t<=max(a,c)
            if a!=c:assert t==max(a,c)
            for b in range(1,e+1):
                if t<b and max(a,c)>=b:
                    assert a==c
            n+=1
    return n

def check_grade_classes():
    # Exhaust abstract residues mod D, not graph spectra. Equal residues allowed.
    n=0
    for D in (3,5,7,9,25):
        for th,eta,xi,la4 in product(range(D),repeat=4):
            if (xi-eta)%D or not (th-eta)%D:continue
            survivors=[ij for ij,tr in (
                ((2,2),2*eta),((2,3),eta+xi),
                ((3,3),2*xi),((3,4),xi+la4))
                if (tr-th-eta)%D==0]
            assert survivors==([(3,4)] if (th-la4)%D==0 else [])
            n+=1
    return n

def check_energy():
    # Entirely integer checks; the inequalities in the proof are algebraic,
    # these enumerations are illustrative regression tests, not prime bounds.
    n=0
    for x,s,t in product(range(-12,13),repeat=3):
        assert (2*(2*t-x-s)**2+3*(x+s)**2+(s-x)**2 ==
                6*x*x+8*x*(s-t)+4*s*s+2*(2*t-s)**2)
        assert 3*(s*s+2*t*t)-2*(s-t)**2 == (s+2*t)**2
        n+=1
    k=0
    for p in range(29,2001):
        assert (p-3)**2-24*(p-1)==(p-29)**2+28*(p-29)+4>0
        # exact condition for the spectral lower bound exceeding n^2
        assert p-3>0 and (p-3)**2>24*(p-1)
        k+=1
    c=0
    for p,Q in product(range(3,60,2),range(3,100,2)):
        assert Q < (Q-1)*(p-1)
        for s,z in product(range(-4,5),repeat=2):
            assert Q*(s*s+(Q-1)*z*z)-(Q-1)*(s-z)**2 == (s+(Q-1)*z)**2
            c+=1
    r=0
    for p,b in product((3,5,7,11,13,17,19,23,29,31,37),range(2,9)):
        for a in range(b,2*b+4):
            phi=(p-1)*p**(a-1)
            if a>=2*b-1: assert phi>p**(2*b-2)
            if a==2*b-2: assert p*phi==(p-1)*p**(2*b-2)
            r+=1
    return dict(expansions=n,thresholds=k,weighted_cauchy=c,rank_energy=r)

if __name__=="__main__":
    print("Ramanujan coefficients:",check_ramanujan(),flush=True)
    print("Rank-sum pairs:",check_ranks(),flush=True)
    print("Exact phase relations:",check_phase_bridges(),flush=True)
    print("Grade-collision cases:",check_grade_classes(),flush=True)
    print("Spectral energy certificates:",check_energy(),flush=True)
    print("PASS: elementary certificates (not full Fourier theorem)",flush=True)
