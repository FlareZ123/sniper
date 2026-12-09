#!/usr/bin/env python3
"""Exact CRT/linear-algebra diagnostic for binary orthogonal multiplicity.

Usage: python3 check_orthogonal.py [max_degree] (default 13).
A polynomial is its integer coefficient bit mask, least significant bit first.
All computations are exact over F_2. No dependencies.
"""
from collections import Counter
from sys import argv

X, Y, C = 2, 3, 6

def deg(a): return a.bit_length()-1

def mul(a,b):
    z=0
    while b:
        if b&1: z^=a
        a<<=1; b>>=1
    return z

def div(a,b):
    q=0
    while a and deg(a)>=deg(b):
        d=deg(a)-deg(b); q^=1<<d; a^=b<<d
    return q,a

def rem(a,b): return div(a,b)[1]

def powpoly(p,e):
    q=1
    for _ in range(e): q=mul(q,p)
    return q

def inv(a,b):
    r,s=b,rem(a,b); u,v=0,1
    while s:
        q,t=div(r,s); r,s=s,t; u,v=v,u^mul(q,v)
    assert r==1, (a,b,r)
    return rem(u,b)

def irreducibles(N):
    ps=[]
    for n in range(1,N+1):
        for p in range(1<<n,1<<(n+1)):
            if all(rem(p,q) for q in ps if 2*deg(q)<=n): ps.append(p)
    return ps

def factors(p,ps):
    out=[]
    for q in ps:
        if 2*deg(q)>deg(p): break
        e=0
        while p!=1:
            r,s=div(p,q)
            if s: break
            e+=1; p=r
        if e: out.append((q,e))
    if p!=1: out.append((p,1))
    return out

def tau(a,p): return (rem(a,p)>>(deg(p)-1))&1

def residue_at_zero(p):
    a=(p&-p).bit_length()-1
    # For p=x^a h, the residue of dx/(x(x+1)p) at zero is
    # coefficient x^a of ((x+1)h)^-1 modulo x^(a+1).
    return (inv(mul(Y,p>>a),1<<(a+1))>>a)&1

def translate_one(p):
    z=0
    for i in range(deg(p)+1):
        if (p>>i)&1:
            z^=powpoly(Y,i)
    return z

def criterion(p,ps):
    f0=0; kernel=[]
    for prime,e in factors(p,ps):
        Q=powpoly(prime,e); R,r=div(p,Q); assert not r
        # CRT lift u -> R * ((R^-1 u) mod Q).
        def lift(u): return mul(R,rem(mul(inv(R,Q),u),Q))
        f0 ^= lift(inv(Y if prime==X else X,Q))
        if prime not in (X,Y): kernel.append(lift(inv(C,Q)))
    assert rem(f0^mul(C,mul(f0,f0)),p)==1
    assert all(rem(u^mul(C,mul(u,u)),p)==0 for u in kernel)
    local = all(tau(u,p)==0 for u in kernel)
    rho0=residue_at_zero(p); rho1=residue_at_zero(translate_one(p))
    assert tau(f0,p)==rho0
    assert (sum(tau(u,p) for u in kernel)+rho0+rho1)%2==0
    gate = rho0==1
    assert (local and gate)==(local and rho0==rho1==1)
    return ((1<<len(kernel)) if local and gate else 0), local, gate

def solve_moments(p):
    n=deg(p); eq=[]
    for j in range(n):
        f=1<<j
        eq.append(rem(f^mul(C,mul(f,f)),p)|((j==n-1)<<n))
    eq.append(1|(1<<n))
    rank=0; piv=[]
    for j in range(n):
        k=next((k for k in range(rank,len(eq)) if (eq[k]>>j)&1),None)
        if k is None: continue
        eq[rank],eq[k]=eq[k],eq[rank]
        for k in range(len(eq)):
            if k!=rank and ((eq[k]>>j)&1): eq[k]^=eq[rank]
        piv.append(j); rank+=1
    if any(row==(1<<n) for row in eq): return []
    free=[j for j in range(n) if j not in piv]; out=[]
    mask=(1<<n)-1
    for f in range(1<<len(free)):
        a=sum(((f>>k)&1)<<j for k,j in enumerate(free))
        for i,j in enumerate(piv):
            v=((eq[i]>>n)&1)^((eq[i]&mask&a).bit_count()&1)
            a|=v<<j
        assert all(((row&mask&a).bit_count()&1)==(row>>n) for row in eq)
        out.append(a)
    return out

def reconstruct(p,a):
    def L(g): return (rem(g,p)&a).bit_count()&1
    old,cur=0,1; w=[]
    for j in range(deg(p)):
        assert L(mul(cur,cur))==1
        bit=L(mul(X,mul(cur,cur))); w.append(bit)
        old,cur=cur,(cur<<1)^(cur if bit else 0)^old
    assert cur==p
    return tuple(w)

def main(N):
    ps=irreducibles(N//2+1)
    pairs=[(1,0)]; total=words=missing_gate=0
    first=None
    for n in range(1,N+1):
        pairs=[(p<<1^q^(p if b else 0),p) for p,q in pairs for b in (0,1)]
        cnt=Counter(p for p,q in pairs)
        check_moments=n<=11
        local_only=0
        for p in range(1<<n,1<<(n+1)):
            m,loc,gate=criterion(p,ps)
            assert m==cnt[p],(n,p,m,cnt[p])
            if loc and not gate:
                assert not rem(p,X) and not rem(p,Y)
                local_only+=1
                if first is None: first=p
            if check_moments:
                moments=solve_moments(p)
                assert len(moments)==m
                ws={reconstruct(p,a) for a in moments}
                assert len(ws)==m
                words+=len(ws)
            total+=1
        missing_gate+=local_only
        print(f'n={n:2d} b_n={len(cnt):7d} residue-only false positives={local_only:7d}',flush=True)
    print(f'PASS {total} polynomials, {words} independently reconstructed words, {missing_gate} false positives; first mask={first}')

if __name__=='__main__': main(int(argv[1]) if len(argv)>1 else 13)
