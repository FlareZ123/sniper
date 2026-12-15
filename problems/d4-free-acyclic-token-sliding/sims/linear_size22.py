#!/usr/bin/env python3
"""Linear-size criterion: no local iteration, no tuple comparisons.
Independent checks against the previously verified regional algorithm.
"""
from regional_review22 import Core, comps
from fixed_point22 import strong as fixed_strong
import argparse,random

def local_strong(C,k,l,s):
    if l==s:return True
    a,j=C.block(l),C.block(s)
    D=j+C.r;dmin=a+C.r+1
    if C.start(a+1)!=l+1 or dmin>D or C.start(D+1)-C.start(D)!=1:return False
    return all(k<3 or C.start(d-1)>C.start(d-C.r)+k-3 for d in range(dmin+1,D+1))

def size_criterion(C,k):
    if k<=1:return True
    if k>max(C.R(x)-x+1 for x in range(C.n)):return False
    S=C.bounds(k)
    if not S:return True
    if len(S)>1 and any(C.block(s)==C.block(s+1) for s in S):return False
    for i,s in enumerate(S):
        p=S[i-1] if i else S[-1]-C.n
        l=next(x for x in range(p+1,s+1) if C.R(x)-x+1>=k)
        if not local_strong(C,k,l,s):return False
    return True

def test(C,k,literal=False):
    x=size_criterion(C,k);y=fixed_strong(C,k)
    assert x==y,(C.c,k,x,y,C.regional_data(k))
    if literal:
        z,_,_=C.strong_oracle(k);assert x==z,(C.c,k,x,z)
    for l,s,H,L,E,X in C.regional_data(k):
        assert local_strong(C,k,l,s)==C.local(k,H,L,l,s),(C.c,k,l,s)

def main():
    p=argparse.ArgumentParser();p.add_argument('--maxn',type=int,default=13);p.add_argument('--literal-maxn',type=int,default=9);p.add_argument('--random',type=int,default=10000);a=p.parse_args()
    count=0
    for n in range(3,a.maxn+1):
        for q in range(3,n+1,2):
            for c in comps(n,q):
                C=Core(c)
                for k in range(2,max(C.R(x)-x+1 for x in range(C.n))+2):
                    test(C,k,n<=a.literal_maxn);count+=1
        print(n,count,flush=True)
    rng=random.Random(2222)
    for _ in range(a.random):
        q=rng.randrange(1,16)*2+1;c=tuple(rng.randrange(1,13) for _ in range(q));C=Core(c)
        k=rng.choice([C.R(x)-x+1 for x in range(C.n)]);test(C,k);count+=1
    print('PASS',count,'instances')
if __name__=='__main__':main()
