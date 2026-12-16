#!/usr/bin/env python3
"""Exact fourth Steiner-Wiener exception set below certified cofinite tail."""
from math import comb
from hashlib import sha256
from pathlib import Path

BOUND=273872

def surplus(n,a):
    return comb(n,4)-comb(a,4)-comb(n-a,4)-comb(n-1,3)

def star(n):
    return (n-1)*comb(n-1,3)

def sums(a,b,mask):
    if not a or not b:return 0
    if a.bit_count()>b.bit_count():a,b=b,a
    ans=0
    while a:
        low=a&-a
        ans|=b<<(low.bit_length()-1)
        a^=low
    return ans&mask

def spectrum(n,bound=BOUND):
    g=star(n);cap=bound-1-g
    if cap<0:return 0
    mask=(1<<(cap+1))-1
    # F_s is all rooted-forest surplus sums with total s vertices.
    # T_s includes the extra edge attaching the root to its parent.
    F=[1];T=[0]
    for s in range(1,n):
        w=surplus(n,s);assert w>=0
        T.append((F[s-1]<<w)&mask)
        x=0
        for a in range(1,s+1):
            x|=sums(T[a],F[s-a],mask)
        F.append(x)
    return F[n-1]<<g

def main():
    covered=0;n=4
    while star(n)<BOUND:
        sp=spectrum(n);covered|=sp
        print(n,star(n),sp.bit_count(),covered.bit_count(),flush=True)
        n+=1
    mask=(1<<BOUND)-2
    missing=mask&~covered
    vals=[i for i in range(1,BOUND) if (missing>>i)&1]
    print('stop order',n,'minimum',star(n))
    print('e4',len(vals),'N04',vals[-1])
    data=('\n'.join(map(str,vals))+'\n').encode()
    digest=sha256(data).hexdigest()
    print('sha256',digest)
    assert n==38 and covered.bit_count()==259772
    assert (len(vals),vals[-1],len(data))==(14099,80163,76111)
    assert digest=='c5abe94bd3405d695e42b9e8970f9a95a6ac00e138f0959290cef19ca62c349f'
    Path('fourth-index-missing.txt').write_bytes(data)
    print('last 50',vals[-50:])

if __name__=='__main__':main()
