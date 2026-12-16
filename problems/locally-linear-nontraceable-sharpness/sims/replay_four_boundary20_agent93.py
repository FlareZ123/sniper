#!/usr/bin/env python3
"""Replay the five UNSAT certificates and verify literal nontraceable witnesses.

Requires Python 3, Lean 4.36.0-rc2 with --run, and CaDiCaL with LRAT support.
No solver model is needed for either the theorem or the explicit examples.
"""
from pathlib import Path
from itertools import combinations
from array import array
import argparse, hashlib, subprocess, tempfile
from four_boundary20_agent93 import encode

# One vertex ordering is 0,...,19. Edges are sorted unordered pairs.
WITNESSES = {
    '4448_separator': ((4,4,4,8), [
        (0,1),(0,3),(0,19),(1,2),(1,15),(1,19),(2,3),(2,11),(2,15),(3,11),(3,17),(3,19),
        (4,5),(4,7),(4,19),(5,6),(5,9),(5,15),(5,19),(6,7),(6,9),(7,9),(7,13),(7,19),
        (8,9),(8,11),(8,17),(9,10),(9,13),(9,15),(9,16),(9,17),(10,11),(10,13),(11,13),
        (11,14),(11,15),(11,17),(12,13),(12,19),(13,14),(13,19),(14,15),(15,16),(15,19),
        (16,17),(17,18),(17,19),(18,19)]),
    '4466_separator': ((4,4,6,6), [
        (0,1),(0,3),(0,19),(1,2),(1,17),(1,19),(2,3),(2,15),(2,17),(3,13),(3,15),(3,19),
        (4,5),(4,7),(4,19),(5,6),(5,11),(5,19),(6,7),(6,9),(6,11),(7,9),(7,13),(7,19),
        (8,9),(8,13),(9,10),(9,11),(9,13),(10,11),(11,12),(11,14),(11,15),(11,19),
        (12,13),(12,15),(13,15),(13,19),(14,15),(14,19),(15,16),(15,17),(16,17),
        (17,18),(17,19),(18,19)]),
    '4448_nonseparator': ((4,4,4,8), [
        (0,1),(0,3),(0,19),(1,2),(1,11),(1,15),(1,19),(2,3),(2,15),(3,7),(3,15),(3,19),
        (4,5),(4,7),(4,17),(4,19),(5,6),(5,9),(5,13),(5,17),(6,7),(6,13),(6,15),(7,15),(7,19),
        (8,9),(8,11),(8,15),(8,17),(9,10),(9,13),(9,17),(10,11),(10,13),(10,19),(11,15),
        (11,19),(12,13),(12,19),(13,14),(13,15),(13,19),(14,15),(15,16),(15,17),(16,17),
        (17,18),(17,19),(18,19)])
}

# length tuple, separator-exclusion flag, four-cut-exclusion flag, variables,
# clauses, exact CNF sha256. Proof action counts may depend on solver version.
CASES = [
    ((4,4,5,7), False, False, 18220, 376079, 'ace6100db4fe4c951a00bd32b54e53f59782e0ae71aa7d9c08415a47e9a65c19'),
    ((4,5,5,6), False, False, 18456, 392716, '329d5a251328f71aca4b2ab74768ef64f021fa7c9542f9e4a757a5ebdf449cc8'),
    ((5,5,5,5), False, False, 19430, 412840, 'b6f667cd6b763a0536fb4714473c0ed6626324f54295dd48da21d4d261f68aef'),
    ((4,4,6,6), True, False, 18318, 377888, 'dfad679fe4b8e10b9e309618b7952be93208f0653d675143972d03a719e1ef12'),
    ((4,4,4,8), True, True, 18270, 360032, 'bd87a92cc2e9f5e91e8692bc522132e28cc64ab0c0eded51e1bcdbde44ecce6a')
]

def bits(x):
    while x:
        y=x&-x;yield y.bit_length()-1;x^=y

def components(adj,mask):
    c=0
    while mask:
        c+=1;front=mask&-mask;mask^=front
        while front:
            v=front&-front;front^=v;nb=adj[v.bit_length()-1]&mask
            mask^=nb;front|=nb
    return c

def validate_graph(edges,lengths):
    n=sum(lengths); assert n==20
    assert len(edges)==len(set(edges)) and all(0<=a<b<n for a,b in edges)
    adj=[0]*n
    for a,b in edges: adj[a]|=1<<b;adj[b]|=1<<a
    assert components(adj,(1<<n)-1)==1
    for v in range(n):
        N=adj[v]; ds=[(adj[w]&N).bit_count() for w in bits(N)]
        assert len(ds)>=2 and ds.count(1)==2 and ds.count(2)==len(ds)-2 and components(adj,N)==1
    boundary={p for p in edges if (adj[p[0]]&adj[p[1]]).bit_count()==1}
    target=set();start=0
    for d in lengths:
        target.update(tuple(sorted((start+i,start+(i+1)%d))) for i in range(d));start+=d
    assert boundary==target
    return adj

def path_dp(adj):
    n=len(adj);full=(1<<n)-1
    # Bit v in end[mask] means a path with vertex set mask ends at v.
    end=array('I',[0])*(full+1)
    for i in range(n): end[1<<i]=1<<i
    for mask in range(1,full+1):
        for v in bits(end[mask]):
            for u in bits(adj[v]&~mask): end[mask|1<<u]|=1<<u
    return bool(end[full])

def path_dfs(adj):
    n=len(adj);full=(1<<n)-1;dead=set()
    def dfs(mask,v):
        if mask==full:return True
        key=(mask,v)
        if key in dead:return False
        for u in sorted(bits(adj[v]&~mask),key=lambda u:(adj[u]&~mask).bit_count()):
            if dfs(mask|1<<u,u):return True
        dead.add(key);return False
    return any(dfs(1<<v,v) for v in sorted(range(n),key=lambda v:adj[v].bit_count()))

def check_witnesses():
    for name,(lengths,edges) in WITNESSES.items():
        a=validate_graph(edges,lengths); full=(1<<20)-1
        assert not path_dfs(a) and not path_dp(a)
        if name.endswith('_nonseparator'):
            T=sum(1<<v for v in (13,15,17,19))
            remain=full^T
            assert all(a[v]&remain==0 for v in (12,14,16,18))
            assert all(a[v]&remain==(1<<(v//4*4+(v+1)%4))|(1<<(v//4*4+(v-1)%4)) for v in (0,2,4,6,8,10))
            excess=max(components(a,full^S)-S.bit_count() for S in range(full+1))
            assert excess==1
            print(name,len(edges),'edges; graph, two path searches, all 2^20 deletions PASS; max excess',excess,flush=True)
        else:
            S=sum(1<<v for v in (9,11,13,15,17,19))
            assert components(a,full^S)==8
            print(name,len(edges),'edges; graph, two path searches, separator PASS',flush=True)

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--cadical',default='cadical');p.add_argument('--lean',default='lean')
    p.add_argument('--witnesses-only',action='store_true');p.add_argument('--certificates-only',action='store_true')
    a=p.parse_args()
    if not a.certificates_only:check_witnesses()
    if a.witnesses_only:return
    checker=Path(__file__).with_name('CheckFourLRAT37.lean').resolve()
    assert checker.is_file()
    for L,sep,core,n,m,h in CASES:
        with tempfile.TemporaryDirectory() as d:
            cnf=Path(d)/'case.cnf';lrat=Path(d)/'case.lrat'
            f=encode(L,exclude_separator=sep,exclude_core=core)
            assert f.n==n and len(f.clauses)==m
            f.write(cnf);assert hashlib.sha256(cnf.read_bytes()).hexdigest()==h
            print(L,'separator exclusion',sep,'core exclusion',core,n,m,h,flush=True)
            out=subprocess.run([a.cadical,'--lrat','--no-binary',str(cnf),str(lrat)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
            if out.returncode!=20:raise RuntimeError(out.stdout[-4000:])
            subprocess.run([a.lean,'--run',str(checker),str(cnf),str(lrat)],check=True)
if __name__=='__main__':main()
