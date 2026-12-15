#!/usr/bin/env python3
"""Independent exact verifier for compact grid-trade certificates.
No reliance on the generator's search, transpose, repair, or rank routines.
"""
import argparse,json
from functools import lru_cache

def mulmod(a,b,f):
    z=0
    for i in range(b.bit_length()):
        if b>>i&1:z^=a<<i
    while z.bit_length()>=f.bit_length():z^=f<<(z.bit_length()-f.bit_length())
    return z

def remainder(a,b):
    while a and a.bit_length()>=b.bit_length():a^=b<<(a.bit_length()-b.bit_length())
    return a

def gcd(a,b):
    while b:a,b=b,remainder(a,b)
    return a

@lru_cache(maxsize=None)
def is_irreducible(f):
    n=f.bit_length()-1
    if n<1 or f&1==0:return False
    x=2;y=x
    for i in range(1,n+1):
        y=mulmod(y,y,f)
        # Every proper factor of a reducible polynomial has an irreducible
        # factor of degree <= n/2 (unless f itself is irreducible).
        if i<=n//2 and gcd(f,y^x)!=1:return False
    return y==x

def xor(xs):
    z=0
    for x in xs:z^=x
    return z

def binary_rank(xs):
    # Eliminate vector columns, independently of generator row-space method.
    piv={}
    for x in xs:
        while x:
            j=(x&-x).bit_length()-1
            if j in piv:x^=piv[j]
            else:piv[j]=x;break
    return len(piv)

def check(c):
    k=c['k'];d=1<<k;r=d-1;h=r-k;m=c['m'];f=int(c['field_poly'],16)
    a=[int(x,16) for x in c['a']];b=c['b'];holes=set(c.get('holes',[]))
    assert 0<k<r and f.bit_length()==h+1 and is_irreducible(f)
    assert m>0 and m&(m-1)==0 and m<=1<<h
    assert len(a)==len(b)==d and b[0]==0
    assert all(0<t<d and b[t]==0 for t in holes) and xor(holes)==0
    assert all(0<x<1<<h for x in a) and all(0<=x<m for x in b)
    ordinary=[t|(a[t]<<k) for t in range(d)]
    assert 0 not in ordinary and len(set(ordinary))==d and xor(ordinary)==0
    assert binary_rank(ordinary)==d-1
    for u in range(m):
        col=[t|(mulmod(a[t],u^b[t],f)<<k) for t in range(d)]
        if u==0:
            assert col[0]==0
            col=[col[t] for t in range(1,d) if t not in holes]
        assert 0 not in col and len(set(col))==len(col) and xor(col)==0
        assert binary_rank(col)==max(0,len(col)-1)
    if not holes and 'index' not in c:print(f'PASS rank={r} h={h} finite matrices={m+1} certificate rows={d} optimal circuit count=2^{h}')
    return r,holes

def main():
    p=argparse.ArgumentParser();p.add_argument('certificates',nargs='+');p.add_argument('--orbits');args=p.parse_args()
    if args.orbits:
        with open(args.orbits) as f: expected={int(i):(int(h),int(n)) for i,h,n in (line.split() for line in f)}
    count=0
    for path in args.certificates:
        with open(path) as f:cs=json.load(f)
        if isinstance(cs,dict):cs=[cs]
        seen=set();ranks=set()
        for c in cs:
            r,holes=check(c);count+=1;ranks.add(r)
            if args.orbits:
                i=c['index'];assert i not in seen;seen.add(i)
                assert expected[i]==(sum(1<<t for t in holes),c['orbit_size'])
        if args.orbits:
            assert seen==set(expected) and len(ranks)==1
            print(f'PASS rank={next(iter(ranks))} all {len(seen)} hole orbits')
    print(f'PASS {count} certificates')
if __name__=='__main__':main()
