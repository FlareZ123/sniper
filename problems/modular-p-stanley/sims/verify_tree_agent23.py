#!/usr/bin/env python3
"""Recursive exact verifier for heterogeneous modular p-free digit trees.
The proof requires prime p, checked directly. Each node omits exactly one low digit.
A mixed-radix hex integer lists omitted digits in preorder, least significant first.
Internal height >=2 digits use radix p; height 1 uses radix 2 (omit 0 or p-1).
Children visited by increasing digit. At depth zero the only set is {0}.
"""
import argparse,hashlib,math
from pathlib import Path

def coverage(p,q,M,F,b):
    """Ordered endpoints b+q*t, given actual upper fiber membership words."""
    full=(1<<M)-1;R=0
    for d0 in range(1,q):
        rows=[(b-j*d0)%q for j in range(1,p)]
        if any(r not in F for r in rows):continue
        offsets=[(j*d0-b+q-1)//q for j in range(1,p)]
        S=[F[r]<<c for r,c in zip(rows,offsets)]
        for e in range(((q*M-1)//(p-2)-d0)//q+1):
            X=S[0]<<e
            for j in range(1,p-1):
                X &= S[j]<<((j+1)*e)
                if not X:break
            R|=(X|(X>>M))&full
        if R==full:return R
    return R

def interleave(q,F):
    X=0
    for b,U in F.items():
        while U:
            a=U&-U;U-=a
            X|=1<<(b+q*(a.bit_length()-1))
    return X

def decode(p,k,word,stats):
    value=int(word,16)
    def node(h):
        nonlocal value
        if not h:return 1
        value,b=divmod(value,p if h>=2 else 2)
        if h==1:b*=p-1
        F={r:node(h-1) for r in range(p) if r!=b}
        M=p**(h-1)
        assert coverage(p,p,M,F,b)==(1<<M)-1,('invalid node',h,b)
        stats[h]=stats.get(h,0)+1
        return interleave(p,F)
    X=node(k);assert value==0
    assert X.bit_count()==(p-1)**k and X.bit_length()<=p**k
    return X

def verify(path):
    lines=Path(path).read_text().splitlines();header=lines[0].split()
    p,q,k,n,shift=map(int,header[:5]);digest=header[5]
    assert 5<=p and all(p%d for d in range(2,math.isqrt(p)+1))
    M=p**k;N=q*M;stats={};F={}
    for line in lines[1:]:
        b,word=line.split();b=int(b);assert 0<=b<q and b not in F
        F[b]=decode(p,k,word,stats)
    assert all(not all((b+j*d)%q in F for j in range(1,p)) for d in range(1,q) for b in F)
    for b in range(q):
        if b not in F:assert coverage(p,q,M,F,b)==(1<<M)-1,('exterior',b)
    A=interleave(q,F);a=(A&-A).bit_length()-1;assert a==shift;A>>=a
    assert A&1 and A.bit_length()<=N and A.bit_count()==n==len(F)*(p-1)**k
    z=n
    while z>1 and z%(p-1)==0:z//=p-1
    assert z>1
    assert hashlib.sha256(A.to_bytes((N+7)//8,'little')).hexdigest()==digest
    print(f'PASS p={p} N={N} size={n} shift={shift} nodes={stats} digest={digest}')

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('witnesses',nargs='+');args=parser.parse_args()
    for path in args.witnesses:verify(path)
