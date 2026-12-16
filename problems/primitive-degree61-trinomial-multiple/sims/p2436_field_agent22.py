#!/usr/bin/env python3
"""Independent field certificate and bounded BSGS exponent recovery.
Usage: python p2436_field_agent22.py N transcript.log
"""
from math import gcd,isqrt,prod
import sys
F=(1<<61)|(1<<45)|(1<<32)|5
P=(1<<61)-1
FACTORS={2:1,3:2,5:2,7:1,11:1,13:1,31:1,41:1,61:1,151:1,331:1,1321:1}

def rem(v):
    while v.bit_length()>61:
        v^=F<<(v.bit_length()-62)
    return v

def mul(x,y):
    z=0
    while y:
        b=y&-y; z^=x<<(b.bit_length()-1); y^=b
    return rem(z)

def power(x,n):
    a=1
    while n:
        if n&1:a=mul(a,x)
        n>>=1;x=mul(x,x)
    return a

def certify():
    assert all(61%k for k in range(2,isqrt(61)+1))
    # No linear factor, and f divides the square-free x^(2^61)-x.
    assert F&1 and F.bit_count()%2==1
    r=2
    for _ in range(61):r=mul(r,r)
    assert r==2
    # Complete factorization of P-1; the order of 37 modulo P is P-1.
    assert prod(q**e for q,e in FACTORS.items())==P-1
    assert all(all(q%k for k in range(2,isqrt(q)+1)) for q in FACTORS)
    assert pow(37,P-1,P)==1
    residues={q:pow(37,(P-1)//q,P) for q in FACTORS}
    assert all(gcd(r-1,P)==1 for r in residues.values())
    # The above forces order P-1, hence phi(P)>=P-1 and P prime.
    assert power(2,P)==1 and 2!=1
    print('irreducible, prime-order field model; P-1 factors:',FACTORS)
    print('order witnesses:',residues)

def recover(N,pairs):
    m=isqrt(N)+1
    babies={};v=1
    for j in range(m):
        assert v not in babies;babies[v]=j
        v=mul(v,2)
    step=power(2,P-m)
    def dlog(v):
        target=v
        for i in range(N//m+1):
            if v in babies:
                k=i*m+babies[v]
                if 1<=k<=N:
                    assert power(2,k)==target
                    return k
            v=mul(v,step)
        raise ValueError(f'no exponent in range for {target}')
    result=[]
    for x,y in pairs:
        assert x^y==1
        a,b=sorted((dlog(x),dlog(y)))
        assert 0<a<b<=N and power(2,a)^power(2,b)==1
        result.append((a,b))
    result.sort(key=lambda t:(t[1],t[0]))
    assert len(set(result))==len(result)
    print('pairs ordered by b:')
    for a,b in result:print(a,b)
    return result

if __name__=='__main__':
    N=int(sys.argv[1]);lines=open(sys.argv[2]).read().splitlines();certify()
    generated=[[] for _ in range(128)];buckets={};pairs=[];stored=0
    for line in lines:
        x=line.split()
        if x[0]=='generated':
            lo,hi=int(x[1]),int(x[2]);start,end,count=int(x[4]),int(x[6]),int(x[8]);assert count==hi-lo+1
            assert power(2,lo-1)==start and power(2,hi)==end
            if len(x)>9:
                retained,klo,khi=int(x[10]),int(x[12]),int(x[13]);assert 0<=retained<=count and 0<=klo<khi<=128
            else:retained,klo,khi=count,0,128
            stored+=retained
            for k in range(klo,khi):generated[k].append((lo,hi))
        elif x[0]=='bucket':
            k,c,p=int(x[1]),int(x[3]),int(x[5]);assert k not in buckets;buckets[k]=(c,p)
        elif x[0]=='pair':pairs.append((int(x[1]),int(x[2])))
    for intervals in generated:
        intervals.sort()
        assert intervals[0][0]==1 and intervals[-1][1]==N
        assert all(x[1]+1==y[0] for x,y in zip(intervals,intervals[1:]))
    assert stored==N
    assert set(buckets)==set(range(128))
    assert sum(c for c,p in buckets.values())==N and sum(p for c,p in buckets.values())==len(pairs)
    assert len(pairs)==len(set(pairs))
    print('coverage:',N,'entries;',len(pairs),'pairs; final residue',power(2,N))
    recover(N,pairs)
