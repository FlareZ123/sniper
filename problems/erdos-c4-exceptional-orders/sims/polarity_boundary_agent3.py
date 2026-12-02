#!/usr/bin/env python3
"""Independent boundary-column diagnostic for field-coordinate polarity arrays.
The manuscript proves the theorem without enumeration. This checks necessary
per-column supports for all listed small fields and an explicit order-3 trade.
"""
from itertools import combinations
from random import Random


def field(p, extension=False, c=0):
    # F_p or F_p[t]/(t^2-c), c a nonsquare if extension.
    q = p*p if extension else p
    def add(a,b):
        if not extension: return (a+b)%p
        return (a%p+b%p)%p + p*((a//p+b//p)%p)
    def mul(a,b):
        if not extension: return a*b%p
        x,y=a%p,a//p; u,v=b%p,b//p
        return (x*u+c*y*v)%p+p*((x*v+y*u)%p)
    A=[[add(a,b) for b in range(q)] for a in range(q)]
    M=[[mul(a,b) for b in range(q)] for a in range(q)]
    N=[A[a].index(0) for a in range(q)]
    I=[0]+[M[a].index(1) for a in range(1,q)]
    return q,A,M,N,I


def supports(F,G):
    # Normalize source i=0; translation/scaling of coordinates is harmless.
    q,A,M,N,I=F
    S=set(range(q))-set(G)
    U=[N[I[l]] for l in G]
    candidates={k:[d for d in range(1,q)
                    if all(A[k][M[d][u]] in S for u in U)] for k in S}
    return candidates


def test_field(p, extension=False, c=0, samples=None):
    F=field(p,extension,c); q=F[0]; g=(q-1)//2
    if samples is None: sets=combinations(range(1,q),g)
    else:
        rng=Random(20261202+q)
        sets=(tuple(sorted(rng.sample(range(1,q),g))) for _ in range(samples))
    n=0; all_supported=0; max_supported=0
    for G in sets:
        cand=supports(F,G)
        k=sum(bool(v) for v in cand.values())
        n+=1; max_supported=max(max_supported,k)
        all_supported+=k==len(cand)
    if q==3: assert all_supported==n
    else: assert all_supported==0
    print(f'q={q}: {n} good sets, all-changed support possible {all_supported}, max supported {max_supported}/{q-g}')


def q3_trade():
    q=3; G={1}; S={0,2}
    def b(i,k,u): return (i*k-u)%q
    def b2(i,k,u):
        return ((2-i)*k-2*(1-i)-u)%q if i in S and k in S else b(i,k,u)
    for f in (b,b2):
        for i in range(q):
            for k in range(q):
                assert {f(i,k,u) for u in range(q)}==set(range(q))
                for u in range(q):
                    assert f(k,i,f(i,k,u))==u
                    comp=[f(l,k,f(i,l,u)) for l in range(q)]
                    assert comp==[u]*q if i==k else len(set(comp))==q
    assert all((b(i,k,u)!=b2(i,k,u))==(i in S and k in S)
               for i in range(q) for k in range(q) for u in range(q))
    print('q=3 explicit symmetric trade: all 12 remaining block entries changed; both arrays valid')


if __name__=='__main__':
    for p in (3,5,7,11,13,17): test_field(p)
    test_field(3,True,2)   # t^2=2 over F3
    test_field(5,True,3,1000) # t^2=3 over F5
    q3_trade()
