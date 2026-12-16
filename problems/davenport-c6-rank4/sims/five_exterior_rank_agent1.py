#!/usr/bin/env python3
"""Exact five-type hyperplane projection theorem at p=5.

First stage of the five-exterior mass-at-least-six theorem: exclude mass4
and reduce mass5 to one scalar pattern. The companion program
five_exterior_rank_rigidity_agent1.py excludes that pattern using the
shared three-dimensional H-coordinate space.

All H-components remain arbitrary. This is a necessary-condition proof,
not a construction of the intermediate survivor and not a proof of D(C10^4)=37.

Run: python3 five_exterior_rank_agent1.py [--mass 4|5] [--shape 0..6]
Requires a C++17 compiler. Only a temporary executable is written.
"""
from collections import Counter,defaultdict
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product
from pathlib import Path
import argparse, hashlib, json, subprocess, tempfile, time

SHAPES=((4,5,6,7,8),(4,5,6,8,9),(4,5,6,8,12),(4,5,6,8,15),
        (4,5,8,9,12),(4,5,8,9,14),(4,5,8,10,12))
ORBIT_SIZES=(24,144,144,48,72,72,288)
EXPECTED_CANONICAL={4:(230,1042,1042,402,909,527,1796),
                    5:(5926,29940,29940,10884,27509,15012,54863)}
EXCEPTION=((1,),(2,2,2),(2,2,2),(4,4,4,4,4,4,4),(4,))

def compositions(n,k):
    if k==1:
        yield (n,);return
    for a in range(n+1):
        for b in compositions(n-a,k-1):yield (a,)+b

def linear(x,basis):
    return (basis[0] if x&1 else 0)^(basis[1] if x&2 else 0)

@lru_cache(None)
def automorphisms():
    gl=tuple((a,b) for a,b in product(range(1,4),repeat=2) if a!=b)
    return tuple(tuple(4*linear(g>>2,A)+(linear(g&3,B)^linear(g>>2,L))
                       for g in range(4,16))
                 for A,B,L in product(gl,gl,product(range(4),repeat=2)))

@lru_cache(None)
def permutations(E):
    ans=set()
    for f in automorphisms():
        out=tuple(f[g-4] for g in E)
        if set(out)==set(E):ans.add(tuple(E.index(g) for g in out))
    return tuple(sorted(ans))

def verify_shapes():
    orbit=Counter()
    for E in combinations(range(4,16),5):
        c=min(tuple(sorted(f[g-4] for g in E)) for f in automorphisms())
        orbit[c]+=1
    assert tuple(sorted(orbit))==SHAPES
    assert tuple(orbit[E] for E in SHAPES)==ORBIT_SIZES
    assert sum(orbit.values())==792
    return orbit

@lru_cache(None)
def fiber_options(m):
    # Deficit at most1: an active fiber is either constant nonzero,
    # has one exceptional position, or is an arbitrary mass1 triple.
    n=2*m+1
    if m==0:seq=((t,) for t in range(1,5))
    elif m==1:seq=combinations_with_replacement(range(5),3)
    else:seq={tuple(sorted((t,)*(2*m)+(s,))) for t in range(1,5) for s in range(5)}
    out=[]
    for v in seq:
        if not any(v):continue
        largest=max(v.count(t) for t in range(1,5))
        deficit=m-max(0,largest-m-1)
        if deficit<=1:out.append((v,deficit,sum(v)%5))
    return tuple(sorted(out))

@lru_cache(None)
def scaled(v,s):return tuple(sorted(s*x%5 for x in v))

def canonical(f,E):
    return min(tuple(g[i] for i in perm) for s in range(1,5)
               for g in [tuple(scaled(v,s) for v in f)] for perm in permutations(E))

def raw_count(M):
    # A separate generating-function convolution, not the orbit loop.
    table=[]
    for m in range(6):
        count=Counter((d,s) for v,d,s in fiber_options(m))
        table.append([[count[d,s] for s in range(5)] for d in range(2)])
    assert table==[
       [[0,1,1,1,1],[0,0,0,0,0]],
       [[0,1,1,1,1],[6,6,6,6,6]],
       [[4,0,0,0,0],[0,4,4,4,4]],
       [[0,1,1,1,1],[4,3,3,3,3]],
       [[0,1,1,1,1],[4,3,3,3,3]],
       [[0,1,1,1,1],[4,3,3,3,3]]]
    dp={(0,0,0):1}
    for j in range(5):
        nxt=defaultdict(int)
        for (total,deficit,residue),a in dp.items():
            for m in range(M-total+1):
                for d in range(M-4-deficit+1):
                    for s,b in enumerate(table[m][d]):nxt[total+m,deficit+d,(residue+s)%5]+=a*b
        dp=nxt
    ans=sum(dp.get((M,d,0),0) for d in range(M-3))
    assert ans=={4:14280,5:438284}[M]
    return ans

def selections(opts,budget,j=0,residue=0,prefix=()):
    if j==len(opts):
        if residue%5==0:yield prefix
        return
    for v,d,s in opts[j]:
        if d<=budget:yield from selections(opts,budget-d,j+1,residue+s,prefix+(v,))

def census(E,M):
    cases=set();generated=0;perms=permutations(E)
    for m in compositions(M,5):
        # Every mass orbit has a lexicographically least member.
        if m!=min(tuple(m[i] for i in perm) for perm in perms):continue
        opts=[fiber_options(a) for a in m]
        # Every global nonzero scalar orbit has a member with least first fiber.
        opts[0]=tuple(x for x in opts[0] if x[0]==min(scaled(x[0],s) for s in range(1,5)))
        for f in selections(opts,M-4):
            generated+=1;cases.add(canonical(f,E))
    return sorted(cases),generated

def run(exe,E,M,index):
    started=time.monotonic();cases,generated=census(E,M)
    expected=EXPECTED_CANONICAL[M][index]
    if expected is not None:assert len(cases)==expected,(E,M,len(cases),expected)
    data=[f'5 5 {M-1} '+' '.join(map(str,E))+f' {len(cases)}']
    data+=[' '.join(str(x) for v in f for x in (len(v),*v)) for f in cases]
    source='\n'.join(data)+'\n'
    proc=subprocess.run([str(exe)],input=source,text=True,capture_output=True,check=True)
    survivors=[];profile_counts={};tested=None
    for line in proc.stdout.splitlines():
        if line.startswith('survivor '):survivors.append(cases[int(line.split()[1])])
        elif line.startswith('tested '):
            a=line.split();tested=(int(a[1]),int(a[3]))
        elif line.startswith('Q'):
            a,b=line.split(':');profile_counts[a]=int(b)
        else:raise AssertionError(('unexpected output',line))
    assert tested==(len(cases),len(survivors))
    assert sum(profile_counts.values())+len(survivors)==len(cases)
    expected_survivors=[EXCEPTION] if M==5 and index==0 else []
    assert survivors==expected_survivors,(E,M,survivors)
    result={'E':E,'mass':M,'raw':raw_count(M),'symmetry_filtered':generated,
            'canonical':len(cases),'survivors':survivors,'profile_counts':profile_counts,
            'input_sha256':hashlib.sha256(source.encode()).hexdigest(),
            'seconds':round(time.monotonic()-started,3)}
    print(json.dumps(result,separators=(',',':')),flush=True)
    return result

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--mass',type=int,choices=(4,5))
    parser.add_argument('--shape',type=int,choices=range(7))
    args=parser.parse_args();verify_shapes()
    here=Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory(prefix='five_exterior_',dir=Path.cwd()) as temp:
        exe=Path(temp)/'coset'
        subprocess.run(['g++','-O3','-std=c++17','-Wall','-Wextra','-Werror',str(here/'five_exterior_coset_agent1.cpp'),'-o',str(exe)],check=True)
        for M in ([args.mass] if args.mass else (4,5)):
            for i in ([args.shape] if args.shape is not None else range(7)):
                run(exe,SHAPES[i],M,i)

if __name__=='__main__':main()
