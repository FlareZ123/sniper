#!/usr/bin/env python3
"""Exhaustive restricted aggregate quotient-deck exclusion. Requires g++,
Python >=3.10, SymPy. Peak memory is dominated by a 512 MiB C++ bitset."""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess, hashlib, struct
from collections import Counter, defaultdict
from sympy.combinatorics import Permutation, PermutationGroup

N=32
I=tuple(range(N))
G=[tuple(x^1 for x in range(N)),tuple((x&28)|((x&1)<<1)|((x&2)>>1) for x in range(N)),tuple(x^((x>>1)&1) for x in range(N)),tuple(((x<<1)|(x>>4))&31 for x in range(N))]
ORDER=32*31*30*28*24*16
def compose(f,g):return tuple(f[x] for x in g)
def inv(f):
    z=[0]*N
    for x,y in enumerate(f):z[y]=x
    return tuple(z)
def luts(f):
    return [[sum(1<<f[8*j+b] for b in range(8) if u>>b&1) for u in range(256)] for j in range(4)]
def act(l,m): return l[0][m&255]|l[1][m>>8&255]|l[2][m>>16&255]|l[3][m>>24]
GL=[luts(g) for g in G]
def stab(a,orbit_size):
    target=ORDER//orbit_size
    if target==1:return []
    trans={a:I}; queue=[a]
    for x in queue:
        t=trans[x]
        for g,l in zip(G,GL):
            y=act(l,x)
            if y not in trans:trans[y]=compose(g,t);queue.append(y)
    assert len(queue)==orbit_size
    inverses={x:inv(t) for x,t in trans.items()}
    gens=[]; pg=PermutationGroup(Permutation(list(I)))
    for x in queue:
        t=trans[x]
        for g,l in zip(G,GL):
            y=act(l,x)
            h=compose(inverses[y],compose(g,t));p=Permutation(list(h))
            if not pg.contains(p):
                assert act(luts(h),a)==a
                gens.append(h);pg=PermutationGroup(*[Permutation(list(q)) for q in gens]);order=pg.order()
                if order==target:return gens
                assert target%order==0
    assert pg.order()==target
    return gens
def b_require(a):
    w=a.bit_count()
    t=sum(((sum(a>>x&1 for x in range(N) if x>>i&1)//2)%2)<<i for i in range(5))
    if w%2 or any(sum(a>>x&1 for x in range(N) if (s&x).bit_count()%2)%4!=2*((s&t).bit_count()%2) for s in range(1,N)):return None
    return (w//2%2)<<5|t
TRI=[(i,j,i^j) for i in range(1,16) for j in range(i+1,16) if j<(i^j)]
Q=[[(x,x^v) for x in range(32) if not x&(1<<(v.bit_length()-1))] for v in range(1,32)]
def wht(a):
    a=list(a); s=1
    while s<len(a):
        for i in range(0,len(a),2*s):
            for j in range(i,i+s): a[j],a[j+s]=a[j]+a[j+s],a[j]-a[j+s]
        s*=2
    return a
def cheap(q):
    w=wht(q)
    return (tuple(sorted(q)),tuple(sorted(abs(x) for x in w)),tuple(sorted(w[i]*w[j]*w[k] for i,j,k in TRI)))
def deck(m): return tuple(sorted(cheap(tuple(m[x]+m[y] for x,y in pairs)) for pairs in Q))
def sig(m):
    buf=bytearray()
    for q,w,tri in deck(m):
        buf.extend(bytes(q));buf.extend(bytes(w));buf.extend(struct.pack('<35i',*tri))
    return hashlib.sha256(buf).digest()
def mult(a,b):return tuple((a>>x&1)+2*(b>>x&1) for x in range(32))

def main():
    src=Path(__file__).resolve().parent
    with TemporaryDirectory() as d:
        d=Path(d); mask=d/'mask'; dense=d/'dense'; stabfile=d/'stab.txt'
        subprocess.run(['g++','-std=c++17','-O3',str(src/'affine5_mask_orbits_agent22.cpp'),'-o',str(mask)],check=True)
        subprocess.run(['g++','-std=c++17','-O3',str(src/'dense_four_agent22.cpp'),'-o',str(dense)],check=True)
        rows=[(int(l.split()[0],16),int(l.split()[1]),int(l.split()[2])) for l in subprocess.check_output([mask],text=True).splitlines()]
        assert len(rows)==48 and sum(z for _,_,z in rows)==2**26
        allowed=[]
        with stabfile.open('w') as f:
            for a,w,orb in rows:
                rhs=b_require(a)
                if rhs is None:continue
                gs=stab(a,orb)
                f.write(f'{a:08x} {rhs} {len(gs)}\n')
                for g in gs:f.write(' '.join(map(str,g))+'\n')
                allowed.append(a)
        assert len(allowed)==9
        seen=defaultdict(list);counts=Counter();total=0
        for a in sorted(allowed):
            out=subprocess.check_output([dense,f'{a:08x}',str(stabfile)],text=True)
            for l in out.splitlines():
                aa,bb,n,sz=l.split();aa=int(aa,16);bb=int(bb,16);n=int(n)
                assert a==aa
                m=mult(aa,bb)
                assert sum(m)==n and sum(x!=0 for x in m)>=25 and all((n-h)%8==0 for h in wht(m))
                seen[sig(m)].append((aa,bb,n));counts[n]+=1;total+=1
        collisions=[]
        for candidates in seen.values():
            if len(candidates)>1:
                exact=defaultdict(list)
                for a,b,n in candidates: exact[deck(mult(a,b))].append((hex(a),hex(b),n))
                collisions.extend(g for g in exact.values() if len(g)>1)
        print('TOTAL',total,'digest classes',len(seen),'exact collision groups',len(collisions))
        print('rank counts',sorted((2*n,c) for n,c in counts.items()))
        print('collisions',collisions)
        assert total==12486 and len(seen)==total and not collisions
if __name__=='__main__':main()
