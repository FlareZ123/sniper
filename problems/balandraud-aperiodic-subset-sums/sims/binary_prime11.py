#!/usr/bin/env python3
"""Exact scalar certificate for the binary-prime BGGH theorem.
No external libraries. The analytic proof gives strict-minority leaders at
N>=256; here only N=4,...,128 and three explicit small exceptions are checked.
"""
from itertools import combinations
from math import comb


def bad_subsets(b, w, k):
    return sum(comb(w, j)*comb(b-w, k-j)
               for j in range((w+1)//2, min(k,w)+1)
               if 0 <= k-j <= b-w)


def scalar_check():
    exceptions=[]
    for N in (4,8,16,32,64,128):
        nrows=0
        for b in range(1,N-1):
            k=(b+1)**2//(4*N)
            if k==0:
                continue
            for w in range(1,min(b,N//2,2*k)+1):
                if w<b+1-N//2 or 2*(b+1-w)**2 >= (b+1)**2:
                    continue
                nrows+=1
                if (N-1)*bad_subsets(b,w,k)>=comb(b,k):
                    exceptions.append((N,b,w,k))
        print('N',N,'necessary scalar rows',nrows)
    assert exceptions==[(8,5,2,1),(16,11,4,2),(16,13,6,3)],exceptions
    print('exceptions',exceptions)
    # The manuscript resolves these by a sum of two missing labels.
    # Independent exhaustive corroboration of that construction.
    for N,b,w,k in exceptions:
        cuts=[sum(1<<(h-1) for h in range(1,N) if (f&h).bit_count()%2)
              for f in range(1,N)]
        count=0
        for hs in combinations(range(1,N),b):
            O=sum(1<<(h-1) for h in hs)
            missing=set(range(1,N))-set(hs)
            v=next(a^d for a,d in combinations(missing,2) if a^d not in missing)
            assert v in hs
            I=(v,)+tuple(h for h in hs if h!=v)[:k-1]
            mask=sum(1<<(h-1) for h in I)
            assert all(2*(mask&c).bit_count() < (O&c).bit_count() for c in cuts)
            count+=1
        print('exception constructions',N,b,count)
    assert 256*3**20<4**20
    assert 4*256>20*49
    assert 2*5**2>7**2
    for k in range(5,100):
        assert 2**k>=k*(k+1)
    print('PASS binary-prime certificate')


if __name__=='__main__':
    scalar_check()
