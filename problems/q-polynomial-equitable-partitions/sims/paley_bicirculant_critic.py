#!/usr/bin/env python3
"""Exact Paley two-orbit conference construction for prime p = 3 (mod 4).
No numerical FFT, no third-party packages. All three common-neighbor
identities are checked for every cyclic difference. Run with p as argument.
"""
import argparse
import hashlib
from math import isqrt


def construct(p):
    assert p >= 3 and p % 4 == 3 and all(p % i for i in range(2, isqrt(p)+1))
    q = p*p
    n = (q+1)//2
    zero, one = (0,0), (1,0)
    def add(a,b): return ((a[0]+b[0])%p, (a[1]+b[1])%p)
    def mul(a,b): return ((a[0]*b[0]-a[1]*b[1])%p, (a[0]*b[1]+a[1]*b[0])%p)
    def chi(a):
        norm=(a[0]*a[0]+a[1]*a[1])%p
        if not norm: return 0
        z=pow(norm,(p-1)//2,p)
        assert z in (1,p-1)
        return 1 if z==1 else -1
    d=next((a,b) for a in range(p) for b in range(p) if chi((a,b))==-1)
    def emul(x,y):
        a,b=x; c,e=y
        return (add(mul(a,c),mul(d,mul(b,e))),add(mul(a,e),mul(b,c)))
    def epow(x,k):
        z=(one,zero)
        while k:
            if k&1: z=emul(z,x)
            x=emul(x,x); k//=2
        return z
    def enorm(x):
        a,b=x
        return add(mul(a,a),mul(((-d[0])%p,(-d[1])%p),mul(b,b)))
    factors=[]; nn=n; ell=2
    while ell*ell<=nn:
        if nn%ell==0:
            factors.append(ell)
            while nn%ell==0: nn//=ell
        ell+=1
    if nn>1: factors.append(nn)
    identity=(one,zero)
    # Deterministic candidate search. No assertion of primitive full-field order needed.
    w=h=None
    for a in range(p):
        for b in range(p):
            v=((a,b),one)
            if chi(enorm(v)) != -1: continue
            u=epow(v,2*(q-1))
            if epow(u,n)==identity and all(epow(u,n//l)!=identity for l in factors):
                w,h=v,u; break
        if w is not None: break
    assert w is not None
    assert enorm(h)==one and chi(enorm(w))==-1
    s=[]; t=[]; z=identity
    for j in range(n):
        s.append(chi(z[1]))
        t.append(chi(emul(w,z)[1]))
        z=emul(z,h)
    assert z==identity and s[0]==0 and all(abs(x)==1 for x in s[1:]) and all(abs(x)==1 for x in t)
    assert all(s[j]==s[-j] for j in range(1,n))
    assert sum(s)==0 and abs(sum(t))==p
    if sum(t)<0: t=[-x for x in t]
    S=[int(x==-1) for x in s]; R=[int(x==1) for x in s]; T=[int(x==-1) for x in t]
    m=(p-1)//2; k=m*p; mu=m*m; lam=mu-1
    assert sum(S)==sum(R)==m*(m+1) and sum(T)==mu
    def bits(a): return int.from_bytes(bytes(sum(a[i+j]<<j for j in range(min(8,len(a)-i))) for i in range(0,len(a),8)),'little')
    sb,rb,tb=map(bits,(S,R,T)); nt=bits([T[-j%n] for j in range(n)]); mask=(1<<n)-1
    def sh(x,j): return ((x<<j)|(x>>(n-j)))&mask
    for j in range(n):
        c1=(sb&sh(sb,j)).bit_count()+(tb&sh(tb,j)).bit_count()
        c2=(rb&sh(rb,j)).bit_count()+(nt&sh(nt,j)).bit_count()
        c3=(sb&sh(nt,j)).bit_count()+(tb&sh(rb,j)).bit_count()
        assert c1==(k if j==0 else mu-S[j]), ('S',j,c1)
        assert c2==(k if j==0 else mu-R[j]), ('R',j,c2)
        assert c3==mu-T[j], ('T',j,c3)
    digest=hashlib.sha256(bytes(S+R+T)).hexdigest()
    print(f'p={p}, q={q}, n={n}, d={d}, w={w}, h={h}')
    print(f'SRG({2*n},{k},{lam},{mu}); {3*n} exact common-neighbor identities; SHA256(S||R||T bytes)={digest}')
    return S,R,T

if __name__=='__main__':
    parser=argparse.ArgumentParser(); parser.add_argument('p',type=int,nargs='*',default=[3,7,11,19,239]); args=parser.parse_args()
    for p in args.p: construct(p)
