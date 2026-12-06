"""Exact rank-graded Motzkin support, with literal checks. python sandwich_rank_agent42.py 14 7."""
from collections import Counter, defaultdict
from itertools import product
from math import comb
from sandwich_full_agent42 import geom, signature, motzkin, wordlegal
import sys

def params(s):
    z=r=height=0
    for x in s:
        if x=='+':height+=1;r+=1
        elif x=='-':height-=1
        elif height==0:z+=1
    assert height==0
    return r,z,len(s)-2*r-z

def realize(s,k):
    a,A=geom(s); r,z,c=params(s)
    assert r+z<=k<=r+z+c
    # Endpoints get maximal labels, covered flats get the least active label.
    w=[None]*len(s); fresh=r; promote=k-r-z
    for x,(f,l) in enumerate(a):w[f-1]=w[l-1]=x
    for j,x in enumerate(w):
        if x is not None:continue
        active=A[j]
        if not active or promote:
            if active:promote-=1
            w[j]=fresh;fresh+=1
        else:w[j]=(active&-active).bit_length()-1
    assert fresh==k and promote==0
    return tuple(w)

def formula(n,r,z):
    c=n-2*r-z
    if r<0 or z<0 or c<0:return 0
    if r==0:return int(c==0)
    return sum(e*comb(2*r-e,r-e)//(2*r-e)*comb(z+e,e)*comb(c+2*r-e-1,2*r-e-1) for e in range(1,r+1))

def grade(n,k):
    if n==0:return int(k==0)
    if k<1 or k>n:return 0
    return sum(formula(n,r,z) for r in range(min(k,n-k)+1) for z in range(min(k-r,n-2*r)+1))

def check(N,literalN):
    constructed=motz=literal=weighted=0
    for n in range(N+1):
        shapes=Counter(); grades=Counter()
        for s in motzkin(n):
            r,z,c=params(s);shapes[r,z]+=1;motz+=1
            for k in range(r+z,r+z+c+1):
                w=realize(s,k);constructed+=1
                assert len(set(w))==k and signature(w)==s and wordlegal(w,2),(s,k,w)
                if n:
                    j=w.index(0);v=w[:j]+(0,0,0)+w[j+1:]
                    assert wordlegal(v,2)
                    weighted+=1
                grades[k]+=1
        for r in range(n//2+1):
            for z in range(n-2*r+1):assert shapes[r,z]==formula(n,r,z),(n,r,z)
        for k in range(n+1):assert grades[k]==grade(n,k),(n,k)
        if n<=literalN:
            actual=set()
            if n==0:actual.add(('',0))
            else:
                for k in range(1,n+1):
                    for w in product(range(k),repeat=n):
                        if len(set(w))!=k:continue
                        literal+=1
                        if wordlegal(w,2):actual.add((signature(w),k))
            expect={(s,k) for s in motzkin(n) for k in range(sum(params(s)[:2]),sum(params(s)) + 1)}
            assert actual==expect,(n,actual-expect,expect-actual)
        print(n,len(list(motzkin(n))),[grades[k] for k in range(n+1)],flush=True)
    print('PASS',motz,'Motzkin shapes;',constructed,'constructive grades;',weighted,'minimal-block inflations;',literal,'literal packed words',flush=True)
if __name__=='__main__':check(int(sys.argv[1]) if len(sys.argv)>1 else 12,int(sys.argv[2]) if len(sys.argv)>2 else 7)
