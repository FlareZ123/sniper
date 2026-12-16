"""Exact four-step spectrum at 3^v for v<=55, using a Lucas order certificate.
Only Python standard library is needed. The analytic reduction is in the manuscript.
"""
import base64
import json
from math import prod
from pathlib import Path
import zlib


def certified_factors():
    p=Path(__file__).with_name('power_three_four_certificate.b64')
    data=json.loads(zlib.decompress(base64.b64decode(p.read_text())))
    P={int(n):x for n,x in data['prime_certificates'].items()}
    certified=set()
    for n,(a,fs) in sorted(P.items()):
        assert n>=2 and 0<a<n
        assert all(q in certified and k>=1 for q,k in fs)
        assert len({q for q,k in fs})==len(fs)
        assert prod(q**k for q,k in fs)==n-1
        assert pow(a,n-1,n)==1
        assert all(pow(a,(n-1)//q,n)!=1 for q,k in fs)
        certified.add(n)
    F={tuple(map(int,key.split(','))):fs for key,fs in data['factorizations'].items()}
    assert set(F)=={(v,e) for v in range(1,56) for e in (-1,1)}
    for (v,e),fs in F.items():
        assert all(q in certified and k>=1 for q,k in fs)
        assert len({q for q,k in fs})==len(fs)
        assert prod(q**k for q,k in fs)==3**v+e
    return F,len(certified)


def divisors(fs):
    ds=[1]
    for p,k in fs:
        ds=[d*p**j for d in ds for j in range(k+1)]
    return ds


def check_four(v,F):
    r=3**v
    hits=[]
    ndiv=tests=0
    for e in (-1,1):
        N=r+e
        bs=divisors(F[v,e]); ndiv+=len(bs)
        for s in range(1,v):
            for A in (-3**s,3**s):
                q=A-1
                if N%q or r+e*A<=0 or abs(q*A)-1>N:continue
                for b in bs:
                    for B in (-b,b):
                        if B in (0,1,A) or (B-1)%(q*A):continue
                        u=(B-1)//(q*A); h=u-1
                        if r+e*B<=0:continue
                        tests+=1
                        Q=1+q*B+h*B*(B-1)
                        M=B*(B-1)*(B-A)
                        if (-e*r-Q)%M:continue
                        c=(-e*r-Q)//M
                        def G(z):return 1+q*z+h*z*(z-1)+c*z*(z-1)*(z-A)
                        assert [G(x) for x in (0,1,A,B)]==[1,A,B,-e*r]
                        assert len({r,r+e,r+e*A,r+e*B,0})==5
                        hits.append((e,s,A,B,h,c))
    return hits,ndiv,tests


def check_family(v0,T,e,A,B,h):
    q=A-1
    assert B==1+q*A*(h+1) and B not in (0,1,A)
    M=abs(B*(B-1)*(B-A)); Q=1+q*B+h*B*(B-1)
    M1=M
    while M1%3==0:M1//=3
    assert (-e*pow(3,v0,M)-Q)%M==0
    assert pow(3,T,M1)==1 and 3**v0%(M//M1)==0
    assert min(3**v0+e*z for z in (0,1,A,B))>0
    return M,Q


if __name__=='__main__':
    F,npr=certified_factors();ndiv=tests=0
    for v in range(1,56):
        h,d,t=check_four(v,F);ndiv+=d;tests+=t
        if v<55:assert not h,(v,h)
        else:assert h==[(-1,1,3,-23,-5,-12155045360167236557356)],h
    print('PASS:',len(F),'factorizations;',npr,'Lucas certificates;',ndiv,'positive divisor lists total;',tests,'admissible signed offset tests; unique v=55 hit')
    for family in [(55,132,-1,3,-23,-5),(145,320,1,-3,61,4),(621,920,-1,3,-47,-9)]:
        print('family',family,'modulus and value',check_family(*family))
