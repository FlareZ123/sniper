#!/usr/bin/env python3
"""Verify every residual manifest row using only Python integer arithmetic.
Usage: python near_verify51.py manifest certificates.jsonl
"""
import sys,math,json

def verify(row):
    p1,p2,p3,p4,q=map(int,row['prefix']);ps=(p1,p2,p3,p4)
    A=math.prod(ps);B=math.prod(2*p-1 for p in ps);a=4*B-61*A;d=a*q-2*B;b=B*(2*q-1);e=(b+1)//2
    assert d>0 and d&1 and math.gcd(b,d)==1
    H,rem=divmod(b*b-d*e,4);assert rem==0 and H>0 and H==row['H']
    fs={int(p):int(k) for p,k in row['factors'].items()};cache={int(n):c for n,c in row['certificates'].items()};done=set()
    def cert(n):
        if n in done:return
        assert n>=2 and n in cache
        c=cache[n]
        if c is None:
            assert n<=1000000 and all(n%p for p in range(2,math.isqrt(n)+1))
        else:
            f={int(p):int(k) for p,k in c[0].items()};w={int(p):int(a) for p,a in c[1].items()}
            assert f.keys()==w.keys() and math.prod(p**k for p,k in f.items())==n-1
            for p,k in f.items():
                assert 2<=p<n and k>=1;cert(p);u=w[p]
                assert pow(u,n-1,n)==1 and math.gcd(pow(u,(n-1)//p,n)-1,n)==1
        done.add(n)
    assert math.prod(p**k for p,k in fs.items())==H
    ds=[1];lim=math.isqrt(H-1)
    for p,k in fs.items():
        assert p>=2 and k>=1;cert(p)
        ds=[v*p**j for v in ds for j in range(k+1) if v*p**j<=lim]
    hits=[]
    for w in ds:
        v=H//w;X,Y=b+2*w,b+2*v
        if X%d or Y%d:continue
        x,y=X//d,Y//d
        if q<x<y and x%2==1 and y%2==1:
            assert B*(2*q-1)*(2*x-1)*(2*y-1)+1==122*A*q*x*y
            hits.append([x,y])
    assert sorted(hits)==sorted(row['hits'])
    return len(hits),len(done)

def main():
    expected=[]
    for l in open(sys.argv[1]):
        if l.startswith('UNRESOLVED '):expected.append(tuple(map(int,l.split()[1:6])))
    assert len(set(expected))==len(expected)
    seen=set();hits=certs=0
    for l in open(sys.argv[2]):
        row=json.loads(l)
        if 'complete' in row:continue
        assert 'unresolved' not in row
        key=tuple(row['prefix']);assert key not in seen;seen.add(key)
        h,c=verify(row);hits+=h;certs+=c
    assert seen==set(expected)
    print(f'VERIFIED manifest={len(expected)} recursive_prime_nodes={certs} integral_pairs={hits}')
if __name__=='__main__':main()
