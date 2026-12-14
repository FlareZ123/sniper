"""Exact diagnostics for sharp H0 <= 2 Hinf on one-relation count boxes."""
from itertools import product
from math import comb, prod
from random import Random


def alpha_num(n):
    return comb(n,n//2)


def check_binomial(n):
    a=alpha_num(n)
    assert (2+3*n)*a*a <= 2*4**n
    if n: assert 4*(n+1)*a*a <= 3*4**n


def residue_peak(n,v):
    rows=[0]*v
    for k in range(n+1): rows[k%v]+=comb(n,k)
    return max(rows)


def check_residue(n,v):
    A=min(v,n+1)
    R=residue_peak(n,v)
    a=alpha_num(A-1)
    assert R*2**(A-1)<=a*2**n
    if A>=2: assert 4*A*R*R<=3*4**n
    if n>=2*(v-1) and v>=2:
        a2=alpha_num(2*(v-1))
        assert R*2**(2*(v-1))<=a2*2**n
        assert 2*A*R*R<=4**n


def check_norm(n,v,p):
    A=min(v,n+1)
    for r in range(min(v,n+1)):
        s=sum(comb(n,k)**p for k in range(r,n+1,v))
        assert s*s*p*A*(n+1)**(p-1) <= 2**(2*n*p), (n,v,p,r)


def exact_box(ns,vs):
    """Independent exact enumeration of lattice classes by backwards stepping."""
    masses={}
    for x in product(*(range(n+1) for n in ns)):
        t=min(a//v for a,v in zip(x,vs))
        y=tuple(a-t*v for a,v in zip(x,vs))
        masses[y]=masses.get(y,0)+prod(comb(n,a) for n,a in zip(ns,x))
    L=len(masses); M=max(masses.values()); total=4**sum(ns)
    assert L==prod(n+1 for n in ns)-prod(max(0,n+1-v) for n,v in zip(ns,vs))
    assert sum(masses.values())==2**sum(ns)
    assert L*M*M<=total,(ns,vs,L,M,total)
    return L,M,total


def run():
    E=0
    for n in range(1,151):
        check_binomial(n)
        for v in range(1,n+10):
            check_residue(n,v)
            E+=1
    H=0
    for n in range(1,61):
        for v in range(1,n//2+2):
            if v!=1 and n<2*(v-1): continue
            for p in range(2,11):
                check_norm(n,v,p)
                H+=1
    T=0; best=(0,None)
    for n1 in range(1,10):
        for n2 in range(1,10):
            for v1 in range(1,8):
                for v2 in range(1,8):
                    L,M,D=exact_box((n1,n2),(v1,v2));T+=1
                    if L*M*M/D>best[0]: best=(L*M*M/D,((n1,n2),(v1,v2)))
    rng=Random(26090152950); R=0
    for _ in range(1800):
        t=rng.randrange(3,8)
        ns=tuple(rng.randrange(1,5) for i in range(t))
        vs=tuple(rng.randrange(1,7) for i in range(t))
        L,M,D=exact_box(ns,vs); R+=1
        if L*M*M/D>best[0]: best=(L*M*M/D,(ns,vs))
    print(f'binomial 150; residues {E}; norm {H}; exhaustive 2-type {T}; random higher {R}; maximum ratio {best}: PASS')

if __name__=='__main__': run()
