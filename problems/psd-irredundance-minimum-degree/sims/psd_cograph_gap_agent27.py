#!/usr/bin/env python3
"""Scalar recurrence for lower PSD forcing/irredundance of cographs.

Input: a binary cotree: None = K1; (0,A,B) = disjoint union;
(1,A,B) = join. All factors nonempty. The recurrence itself is independent
of the modular DP; the optional regression compares both algorithms and
literal closure on canonical unlabeled cographs.
"""
from dataclasses import dataclass
from functools import lru_cache
from itertools import combinations_with_replacement
import argparse

@dataclass(frozen=True)
class Value:
    n: int
    isolates: int
    alpha: int
    rho: int
    edge: bool
    edge_plus_one: bool
    edge_plus_two: bool

    @property
    def Z(self):
        return self.n + self.isolates - self.alpha

    @property
    def ir(self):
        return self.n + self.isolates - self.rho

@lru_cache(None)
def values(T):
    if T is None:
        return Value(1,1,1,1,False,False,False)
    op,A,B=T
    a,b=values(A),values(B)
    if op:
        return Value(a.n+b.n,0,max(a.alpha,b.alpha),
                     max(a.rho,b.rho,4 if a.edge_plus_two and b.edge_plus_two else 0),
                     True,a.edge_plus_one or b.edge_plus_one,
                     a.edge_plus_two or b.edge_plus_two)
    return Value(a.n+b.n,a.isolates+b.isolates,a.alpha+b.alpha,a.rho+b.rho,
                 a.edge or b.edge,
                 a.edge_plus_one or b.edge_plus_one or a.edge or b.edge,
                 a.edge_plus_two or b.edge_plus_two or a.edge_plus_one or b.edge_plus_one
                 or (a.edge and b.alpha>=2) or (b.edge and a.alpha>=2))

@lru_cache(None)
def complement(T):
    if T is None:return None
    op,A,B=T
    return 1-op,complement(A),complement(B)

def fold(op,parts):
    T=parts[0]
    for x in parts[1:]:T=(op,T,x)
    return T

@lru_cache(None)
def connected_cotrees(n):
    """One cotree for each unlabeled connected cograph of order n."""
    if n==1:return (None,)
    # The complement of a connected cograph of order >1 is a disjoint
    # union of >=2 connected cographs. Enumerate multisets of its components.
    def multisets(k,m):
        if k==0:
            yield ()
            return
        for s in range(min(k,m),0,-1):
            arr=connected_cotrees(s)
            for cnt in range(1,k//s+1):
                for ix in combinations_with_replacement(range(len(arr)),cnt):
                    for rest in multisets(k-s*cnt,s-1):
                        yield tuple(arr[i] for i in ix)+rest
    return tuple(fold(1,tuple(complement(t) for t in parts))
                 for parts in multisets(n,n-1) if len(parts)>=2)

def all_cotrees(n):
    for T in connected_cotrees(n):
        yield T
        if n>1:yield complement(T)

@lru_cache(None)
def modular(T):
    if T is None:return None
    op,A,B=T
    return ((2,1) if op else (0,0)),(modular(A),modular(B))

@lru_cache(None)
def profile_table(T):
    from psd_module_profiles_agent27 import WHITE,BLUE,compose_aug
    if T is None:return {WHITE:0,BLUE:1}
    op,A,B=T
    q=(2,1) if op else (0,0)
    out={}
    for a,x in profile_table(A).items():
        for b,y in profile_table(B).items():
            s=compose_aug(q,(a,b))
            out[s]=min(out.get(s,10**9),x+y)
    return out

def profile_numbers(T):
    from psd_module_profiles_agent27 import maximal_ir,minimal_forcing
    t=profile_table(T)
    return min(v for s,v in t.items() if maximal_ir(s)),min(v for s,v in t.items() if minimal_forcing(s))

def literal_numbers(T):
    from psd_module_profiles_agent27 import expand,closure_spectra
    A=expand(modular(T));I,F,_,_=closure_spectra(A)
    return min(I),min(F)

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--max-order',type=int,default=12)
    p.add_argument('--literal-order',type=int,default=8)
    args=p.parse_args()
    tested=literal=0
    for n in range(1,args.max_order+1):
        count=gapmax=connmax=neq=0
        for T in all_cotrees(n):
            a=values(T);gap=a.Z-a.ir
            assert (a.ir,a.Z)==profile_numbers(T),(T,a,profile_numbers(T))
            if n<=args.literal_order:
                assert (a.ir,a.Z)==literal_numbers(T),(T,a,literal_numbers(T))
                literal+=1
            assert 0<=gap<=n//8
            assert 4*a.Z<=5*a.ir
            if 4*a.Z==5*a.ir:
                assert a.Z>0 and n%8==0 and a.Z==5*(n//8)
            gapmax=max(gapmax,gap)
            if T is not None and T[0]==1:
                connmax=max(connmax,gap);neq+=int(gap>0)
            count+=1
        assert gapmax==n//8
        assert connmax==(0 if n<8 else max(1,(n-1)//8))
        if n==8:assert neq==1
        tested+=count
        print(f'n={n} cographs={count} gap_max={gapmax} connected_gap_max={connmax}',flush=True)
    print(f'PASS profile cross-checks={tested}; independent literal closure checks={literal}',flush=True)
    # Verify large sharp connected families without profile enumeration.
    B=(0,(0,(1,None,None),None),None);X=(1,B,B)
    for k in range(1,51):
        U=fold(0,(X,)*k)
        a=values(U);assert (a.ir,a.Z)==(4*k,5*k)
        for r in range(1,9):
            K=fold(1,(None,)*r);a=values((1,K,U))
            assert (a.ir,a.Z)==(4*k+r,5*k+r)
    print('PASS 50 disjoint-union and 400 connected sharp-family formulas')

if __name__=='__main__':main()
