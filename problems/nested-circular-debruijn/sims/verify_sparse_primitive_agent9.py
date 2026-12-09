"""Verify sparse primitive-register witnesses without enumerating 2^n states.

Usage: python verify_sparse_primitive_agent9.py sparse_primitive_agent9.json
Only Python's standard library is needed. Prime64 uses the same deterministic
64-bit Miller-Rabin bases as verify_nonprimitive_cosets_agent9.py.
"""
import json
from math import prod
from pathlib import Path
import sys


def prime64(n):
    if n < 2 or n >= 1 << 64:
        return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0:
            return n == p
    d, s = n - 1, 0
    while d % 2 == 0:
        d //= 2
        s += 1
    for a in (2, 325, 9375, 28178, 450775, 9780504, 1795265022):
        if a % n == 0:
            continue
        x = pow(a, d, n)
        if x == 1 or x == n - 1:
            continue
        for _ in range(s - 1):
            x = x*x % n
            if x == n - 1:
                break
        else:
            return False
    return True


def mul(a,b,p):
    n=p.bit_length()-1
    r=0
    while b:
        if b&1:r^=a
        b>>=1;a<<=1
        if a>>n:a^=p
    return r


def power(a,k,p):
    r=1
    while k:
        if k&1:r=mul(r,a,p)
        k>>=1;a=mul(a,a,p)
    return r


def reverse_bits(x,n):
    return int(format(x,'0%db'%n)[::-1],2)


def verify(row):
    n,p,fac,repair,loglist=row
    p=int(p,16);fac={int(q):e for q,e in fac};repair=[int(t,16) for t in repair]
    Q=1<<n;M=Q-1;v=Q>>1;m=v-1
    assert n>=2 and p.bit_length()==n+1 and p&1
    assert all(prime64(q) and e>0 for q,e in fac.items())
    assert prod(q**e for q,e in fac.items())==M
    # Order M implies all nonzero residues are powers of X and hence units:
    # this verifies irreducibility as well as primitivity, no assumed tables.
    assert power(2,M,p)==1
    assert all(power(2,M//q,p)!=1 for q in fac)
    tap=reverse_bits(p&M,n)
    def L(x):return ((x<<1)&M)|((x&tap).bit_count()%2)
    assert L(v)==1 and (p&M).bit_count()%2==0 # p(1)=1, h(complement)=h+1
    # Derive the map from physical standard basis to field residues by
    # reducing the triangular cyclic-vector basis L^i v.
    basis=[0]*n;x=v
    for i in range(n):
        a=x;b=1<<i
        for j in range(n):
            if basis[j] and (a>>j)&1:a^=1<<j;b^=basis[j]
        assert a and a&(a-1)==0 and b
        basis[a.bit_length()-1]=b
        x=L(x)
    def F(x):
        a=0
        for j in range(n):
            if (x>>j)&1:a^=basis[j]
        return a
    assert F(v)==1 and all(F(L(1<<j))==mul(2,F(1<<j),p) for j in range(n))
    # The forced pairs are computed afresh, not trusted as supplied evidence.
    forbidden={0,m};forced=[]
    for j in range(1,n-1):
        t=m^((1<<(n-1-j))-1)
        forbidden.update((t,t^m))
        if (L(v|t)&1):forced.append(t)
    assert all(0<t<m and t not in forbidden for t in repair)
    def make_swaps(pairs):
        swaps={0:v,v:0}
        for t in pairs:
            for s in (t,t^m):
                assert s not in swaps and s^v not in swaps
                swaps[s]=s^v;swaps[s^v]=s
        return swaps
    swaps=make_swaps(forced+repair)
    # The entire permutation H is L composed with this sparse involution.
    # Check its forced monotone wrap explicitly.
    def H(x):return L(swaps.get(x,x))
    R=[M^((1<<(n-i))-1) for i in range(n+1)]
    assert all(H(R[i])==R[i-1] for i in range(1,n+1))
    assert H(0)==1
    logs={int(x,16):z for x,z in loglist}
    assert len(logs)==len(loglist) and set(logs)==set(swaps)-{0}
    assert all(0<=z<M and power(2,z,p)==F(x) for x,z in logs.items())
    assert len(set(logs.values()))==len(logs)
    def cycles(s):
        xs=sorted((x for x in s if x),key=logs.__getitem__)
        next_cut={0:0}
        next_cut.update({x:xs[(i+1)%len(xs)] for i,x in enumerate(xs)})
        P={x:next_cut[y] for x,y in s.items()}
        seen=set();count=0
        for x in P:
            if x in seen:continue
            count+=1;y=x
            while y not in seen:seen.add(y);y=P[y]
            assert y==x
        return count
    before=cycles(make_swaps(forced));after=cycles(swaps)
    assert before%2==1 and after==1
    # Each nonconstant suffix and its complement have their feedback toggled
    # together; the sole unpaired toggle is suffix zero. Thus H has constant
    # feedback 1 on both constant suffixes and anti-complement elsewhere.
    # Small orders can additionally replay the entire permutation directly.
    if n<=16:
        seen=set();x=0
        while x not in seen:seen.add(x);x=H(x)
        assert x==0 and len(seen)==Q
        def G(x):return H(x)^1
        assert G(0)==0 and G(M)==M
        seen={0,M};x=1
        while x not in seen:seen.add(x);x=G(x)
        assert x==1 and len(seen)==Q
    return n,len(forced),before,len(repair),len(logs)


if __name__=='__main__':
    path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('sparse_primitive_agent9.json')
    rows=json.loads(path.read_text())
    out=[verify(row) for row in rows]
    assert len({r[0] for r in out})==len(out)
    for n,f,c,r,l in out:print(n,f,c,r,l)
    print('PASS',len(out),'orders;',sum(r[1] for r in out),'forced pairs;',sum(r[3] for r in out),'repair pairs;',sum(r[4] for r in out),'verified nonzero cut logs')
