#!/usr/bin/env python3
"""Exact certificate for cyclic simplex-code sextic positivity in dimension 7.
Requires Python 3 and a C++17 compiler (g++ with signed __int128).
No numerical optimization or tolerance is used in verification.
"""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter
from math import gcd, prod, isqrt
from functools import reduce
from pathlib import Path
import subprocess, tempfile, re

N=7
C={0,23,46,57,75,92,101,114}
ANALYTIC=[((-1,0,0,0),0),((-5433,1939,7851,0),4357),
          ((2,-2,-2,0),1),((1,1,-2,0),1),((-1,-1,-1,-6),0),
          ((-1,-1,0,-2),0),((-1,-1,0,2),0)]
CERTS=[(4,6,-6,3,-6),(4,4,-6,3,6),(3,0,0,0,11),(2,39,11,-2,64),
       (3,30,-2,13,64),(1,18,3,15,64),(1,64,5,1,64),(1,78,15,5,128),
       (37,64,-64,49,-64),(3,84,51,11,256),(1,64,8,-1,64),(1,64,2,4,-64),
       (0,13,8,2,32),(0,8,4,5,32),(0,163,83,4,256),(19,256,11,-28,-256),
       (6,44,13,1,-64)]

def sym(v):
    a,b,c,d=v
    return {(a,b,c,d),(b,c,a,d),(c,a,b,d)}

def rotate(w):return ((w<<1)|(w>>6))&127

def mul2(w):return sum(((w>>i)&1)<<((2*i)%7) for i in range(7))

def dist(i,j):return min((i-j)%7,(j-i)%7)

def check_combinatorics():
    assert len(C)==8 and all(x^y in C for x in C for y in C)
    assert all(w==0 or w.bit_count()==4 for w in C)
    assert {rotate(w) for w in C}==C and {mul2(w) for w in C}==C
    H=[s for s in range(128) if all((s&w).bit_count()%2==0 for w in C)]
    assert len(H)==16
    cosets=[{s^h for h in H} for s in [0]+[1<<i for i in range(7)]]
    assert sum(map(len,cosets))==len(set().union(*cosets))==128
    pairs=list(combinations(range(7),2));blocks=[]
    def mask(p):return (1<<p[0])|(1<<p[1])
    while pairs:
        p=pairs[0];block=[q for q in pairs if mask(p)^mask(q) in C]
        pairs=[q for q in pairs if q not in block];blocks.append(block)
    assert len(blocks)==7
    for block in blocks:
        assert len(block)==3 and len(set().union(*map(set,block)))==6
        assert sorted(dist(*p) for p in block)==[1,2,3]
    for ds,w in [({1},2),({1,2},3)]:
        assert max(len(s) for k in range(8) for s in combinations(range(7),k)
                   if all(dist(i,j) in ds for i,j in combinations(s,2)))==w
    v=[100,62,-22,-90,-90,-22,62]
    a=[-2*sum(v[i]*v[(i+j)%7] for i in range(7)) for j in (1,2,3)]
    b=sum(x*x for x in v);g=reduce(gcd,a+[b])
    assert [x//g for x in a]==[-5433,1939,7851] and b//g==4357

def cuts():
    K={(v,b) for a,b in ANALYTIC for v in sym(a)}
    assert len(K)==19
    K.update((v,c[0]) for c in CERTS for v in sym(tuple(-x for x in c[1:])))
    assert len(K)==68
    return sorted(K)

def exact_polytope(root):
    with tempfile.TemporaryDirectory() as td:
        cutexe=Path(td)/'cut';vertexexe=Path(td)/'vertices'
        for name,exe in [('verify_fano_cut_agent35.cpp',cutexe),('verify_sign7_vertices_agent35.cpp',vertexexe)]:
            subprocess.run(['g++','-O3','-std=c++17',str(root/name),'-o',str(exe)],check=True)
        stats=Counter()
        for i,c in enumerate(CERTS):
            p=subprocess.run([str(cutexe),*map(str,c),'5000000',str(int(i==len(CERTS)-1))],check=True,capture_output=True,text=True)
            assert p.stdout.startswith('PASS ')
            stats.update({k:int(v) for k,v in re.findall(r'(chambers|nodes|leaves)=(\d+)',p.stdout)})
        print('PASS 17 exact quartic cuts:',dict(stats))
        p=subprocess.run([str(vertexexe)],input=''.join(' '.join(map(str,(*a,b)))+'\n' for a,b in cuts()),check=True,capture_output=True,text=True)
        assert p.stderr.startswith('PASS 276 exact vertices, 68 inequalities')
        vs={tuple(F(x,v[0]) for x in v[1:]) for v in (list(map(int,l.split())) for l in p.stdout.splitlines())}
        assert len(vs)==276
        reps=sorted({min(sym(v)) for v in vs});assert len(reps)==94
        assert set().union(*(sym(v) for v in reps))==vs
        return reps

def compositions(n,d):
    if n==1:yield (d,);return
    for k in range(d+1):
        for e in compositions(n-1,d-k):yield (k,)+e

def parity(e):return sum((a%2)<<i for i,a in enumerate(e))

def basis(d):return sorted({tuple(sorted({e[i:]+e[:i] for i in range(7)})) for e in compositions(7,d) if parity(e) in C})

def lap(orb):
    ans=Counter()
    for e in orb:
        for i,k in enumerate(e):
            if k>=2:
                u=list(e);u[i]-=2;ans[tuple(u)]+=k*(k-1)
    return ans

def unpack(s):
    k=s[0];fields=s[1:].split(',');y=tuple(int(c) if c.isdigit() else 96-ord(c) for c in fields[0])
    assert len(y)==7 and any(y)
    if k=='i':assert len(fields)==1;return k,y,0,0
    assert all(v>=0 for v in y)
    if k=='e':assert len(fields)==1;return k,y,0,0
    assert k=='c' and len(fields)==3
    w,sgn=map(int,fields[1:]);assert w in C and w and sgn in (-1,1)
    z=prod(y[i] for i in range(7) if w>>i&1);r=isqrt(z);assert r*r==z
    return k,y,w,sgn*r

def monomial(e,atom):
    k,y,w,r=atom
    if k=='i':return prod(v**a for v,a in zip(y,e))
    p=parity(e)
    if p and (k!='c' or p!=w):return 0
    return prod(v**(a//2) for v,a in zip(y,e))*(r if p else 1)

def value(orb,atom):return sum(monomial(e,atom) for e in orb)

def solve(columns,target):
    # Full-column-rank overdetermined exact system. Reject any inconsistency.
    k=len(columns);m=[[F(x) for x in row]+[F(y)] for row,y in zip(zip(*columns),target)]
    n=len(m);assert 0<k<=n
    for i in range(k):
        p=next(j for j in range(i,n) if m[j][i]);m[i],m[p]=m[p],m[i]
        z=m[i][i];m[i]=[x/z for x in m[i]]
        for j in range(n):
            if j!=i and m[j][i]:
                z=m[j][i];m[j]=[x-z*y for x,y in zip(m[j],m[i])]
    assert all(not any(row) for row in m[k:]);w=[row[-1] for row in m[:k]]
    assert all(x>0 for x in w)
    assert all(sum(x*y for x,y in zip(w,row))==t for row,t in zip(zip(*columns),target))
    return w

def quadratures(reps,root):
    lines=(root/'sign7_atoms_agent35.txt').read_text().splitlines();atoms=list(map(unpack,lines[0].split()))
    assert len(atoms)==280 and len(set(atoms))==280 and len(lines)==95
    b6,b4=basis(6),basis(4);assert len(b6)==19 and len(b4)==5 and all(len(q)==7 for q in b4)
    M=[[lap(orb)[q[0]]*len(q) for q in b4] for orb in b6]
    E=[[value(orb,a) for orb in b6] for a in atoms];count=0
    for v,line in zip(reps,lines[1:]):
        ix=list(map(int,line.split()));assert len(set(ix))==len(ix) and all(0<=i<len(atoms) for i in ix)
        q=(F(1),*v);target=[sum(x*y for x,y in zip(row,q)) for row in M]
        w=solve([E[i] for i in ix],target);count+=len(w)
        yield v,[(x,atoms[i]) for x,i in zip(w,ix)]
    assert count==1669

def main():
    root=Path(__file__).resolve().parent;check_combinatorics();reps=exact_polytope(root)
    ds=list(quadratures(reps,root))
    print('PASS 276 exact vertices, 94 symmetry representatives, 1786 positive quadrature identities, 1669 atoms (280 distinct)')

if __name__=='__main__':main()
