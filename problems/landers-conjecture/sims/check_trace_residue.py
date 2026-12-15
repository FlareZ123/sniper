#!/usr/bin/env python3
"""Exact replay of quotient trace-residue nonexistence certificates.

Default: validate the shipped certificates using integer arithmetic only.
Optional: --cyclic CSV --abelian CSV reruns discovery on pinned source files.
No external dependency and no solver required.
"""
import argparse
import csv
import functools
import hashlib
import math
from collections import Counter
from pathlib import Path

FIELDS = 'v k l group q Q N L d j M Pmax Kmax kind'.split()
SOURCE = {
    'cyclic': '0d38407c8ec278c75cd9daa96a55832306694df8',
    'abelian': '0fa13bc5e2a31200dcde9883e578b0421572c047',
}

@functools.lru_cache(None)
def factor(n):
    assert n >= 1
    a, p = [], 2
    while p*p <= n:
        if n % p == 0:
            e = 0
            while n % p == 0:
                n //= p
                e += 1
            a.append((p, e))
        p = 3 if p == 2 else p+2
    if n > 1:
        a.append((n, 1))
    return tuple(a)

def divisors(n):
    ds = [1]
    for p, e in factor(n):
        ds = [d*p**i for d in ds for i in range(e+1)]
    return sorted(ds)

@functools.lru_cache(None)
def self_conjugate(q, d):
    if d <= 2:
        return 0
    assert math.gcd(q, d) == 1
    order = math.prod((p-1)*p**(e-1) for p,e in factor(d))
    for p, _ in factor(order):
        while order % p == 0 and pow(q, order//p, d) == 1:
            order //= p
    if order % 2 == 0 and pow(q, order//2, d) == d-1:
        return order//2
    return None

@functools.lru_cache(None)
def roots(q, N):
    return tuple(r for r in range(q) if r*r % q == N % q)

def in_interval(lo, hi, q, rs, parity=None):
    if lo > hi:
        return False
    for r in rs:
        a = lo+(r-lo)%q
        if parity is not None and a%2 != parity:
            if q==2:
                continue
            a += q
        if a <= hi:
            return True
    return False

def classify(k, l, q, Q, N, L, d):
    M = L//Q
    B = l*(L-1)
    Pmax = B//(Q*(Q-1))
    Kmax = min(k//Q, M*q*d)
    if M == 0:
        return 'constant', M, Pmax, Kmax
    if Pmax < N:
        return 'energy', M, Pmax, Kmax
    rs = roots(q, N)
    if not rs:
        return 'nonsquare-residue', M, Pmax, Kmax
    if in_interval(N, min(Pmax, Kmax), q, rs):
        return None, M, Pmax, Kmax
    for P in range(N, min(N+1, Pmax)+1):
        lo = max((P+M-1)//M, -(-(Q*Q*P-B)//Q), 0)
        hi = min(N-1, P, Kmax)
        if in_interval(lo, hi, q, rs, P%2):
            return None, M, Pmax, Kmax
    return ('binary-residue' if M==1 else 'multilevel'), M, Pmax, Kmax

def certificates(v, k, l, group):
    assert 0<l<k<v and l*(v-1)==k*(k-1)
    n = k-l
    for q,e in factor(n):
        if e<2 or v%q:
            continue
        Q = q**(e//2)
        N = n//(Q*Q)
        for L in divisors(v//q):
            d = v//(q*L)
            if d%q==0:
                continue
            j=self_conjugate(q,d)
            if j is None:
                continue
            kind,M,Pmax,Kmax=classify(k,l,q,Q,N,L,d)
            if kind:
                yield dict(zip(FIELDS,(v,k,l,group,q,Q,N,L,d,j,M,Pmax,Kmax,kind)))

def read_certificates(path):
    with open(path, newline='') as f:
        reader=csv.DictReader(f)
        assert reader.fieldnames==FIELDS
        return [{k:(v if k in ('group','kind') else int(v)) for k,v in row.items()} for row in reader]

def verify(row):
    v,k,l,q,Q,N,L,d,j,M,Pmax,Kmax = (row[t] for t in 'v k l q Q N L d j M Pmax Kmax'.split())
    assert 0<l<k<v and l*(v-1)==k*(k-1)
    assert factor(q)==((q,1),)
    assert Q>=q and factor(Q)[0][0]==q and len(factor(Q))==1
    assert k-l==Q*Q*N and N>0
    assert v==q*L*d and d%q!=0 and j>=0
    assert pow(q,j,d)==(-1)%d
    if row['group']!='cyclic':
        assert math.prod(map(int,row['group'].split('x')))==v
    assert M==L//Q and Pmax==l*(L-1)//(Q*(Q-1))
    assert Kmax==min(k//Q,M*q*d)
    # Independent exhaustive enumeration for these small certificates, rather than
    # relying on the interval reduction used in the discovery pass.
    B=l*(L-1)
    for P in range(N,Pmax+1):
        for K in range((P+max(M,1)-1)//max(M,1), min(P,Kmax)+1):
            admissible = (P<=M*K and (P-K)%2==0 and
                          Q*Q*P-Q*K<=B and K*K%q==N%q)
            assert not admissible, (row,P,K)
    # Also check the efficient implementation and label.
    assert classify(k,l,q,Q,N,L,d)==(row['kind'],M,Pmax,Kmax)

def self_test():
    # Exhaustively compare the efficient existence test with the original
    # two-variable inequalities on a small Cartesian range. Here B is arbitrary,
    # so encode it as l*(L-1) with L=Q*M and varied l.
    count=0
    for q in (2,3,5,7):
      for M in range(1,5):
       for N in range(1,16):
        Q=q; L=M*Q; d=2 if q!=2 else 3
        for l in range(1,21):
         k=Q*Q*N+l; B=l*(L-1)
         kind,_,pmax,kmax=classify(k,l,q,Q,N,L,d)
         direct=any(P<=M*K and (P-K)%2==0 and Q*Q*P-Q*K<=B and K*K%q==N%q
                    for P in range(N,pmax+1) for K in range(0,min(P,kmax)+1))
         assert (kind is None)==direct,(q,M,N,l,kind,direct)
         count+=1
    return count

def scan(path,typ):
    raw=Path(path).read_bytes()
    sha=hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()
    assert sha==SOURCE[typ],(typ,sha,SOURCE[typ])
    rank={'constant':0,'energy':1,'nonsquare-residue':2,'binary-residue':3,'multilevel':4}
    result=[]
    with open(path,newline='') as f:
        for row in csv.DictReader(f):
            if row['status']!='undecided':
                continue
            v,k,l=(int(row[c]) for c in ('v','k','lambda'))
            group=row.get('group','cyclic')
            cs=list(certificates(v,k,l,group))
            if cs:
                result.append(min(cs,key=lambda x:(rank[x['kind']],x['L'],x['q'])))
    return result

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--certificates',type=Path,default=Path(__file__).with_name('trace_residue_certificates.csv'))
    ap.add_argument('--cyclic',type=Path)
    ap.add_argument('--abelian',type=Path)
    args=ap.parse_args()
    rows=read_certificates(args.certificates)
    for row in rows:
        verify(row)
    assert len({(r['v'],r['k'],r['l'],r['group']) for r in rows})==len(rows)
    print('PASS certificates:',len(rows),'parameter triples:',len({(r['v'],r['k'],r['l']) for r in rows}),'kinds:',dict(Counter(r['kind'] for r in rows)))
    print('PASS exact interval regression:',self_test())
    for typ in ('cyclic','abelian'):
        path=getattr(args,typ)
        if path:
            got=scan(path,typ)
            want=[r for r in rows if (r['group']=='cyclic')==(typ=='cyclic')]
            assert got==want,(typ,len(got),len(want))
            print('PASS pinned full discovery scan',typ,len(got))
if __name__=='__main__':
    main()
