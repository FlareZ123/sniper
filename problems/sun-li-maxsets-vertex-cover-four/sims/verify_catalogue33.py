#!/usr/bin/env python3
"""Independent exact enumeration of optional-vertex kernels by cover masks.
No external dependency. The input catalogue uses canonical degree-ordered
adjacency bit codes. Completeness follows by choosing any maximum independent
set of the kernel; its complement has a<=4 vertices.
"""
from collections import defaultdict, Counter
from itertools import combinations_with_replacement, permutations, product
from pathlib import Path

def bit(i,j):
    if i>j:i,j=j,i
    return j*(j-1)//2+i

def adjacency(n,g):
    A=[0]*n
    for j in range(n):
        for i in range(j):
            if g>>bit(i,j)&1:
                A[i]|=1<<j;A[j]|=1<<i
    return A

def encode(A,p):
    return sum(1<<bit(i,j) for j in range(len(p)) for i in range(j) if A[p[i]]>>p[j]&1)

def canonical(A):
    by=defaultdict(list)
    for i,adj in enumerate(A):by[adj.bit_count()].append(i)
    return min(encode(A,sum(ps,())) for ps in product(*(tuple(permutations(by[d])) for d in sorted(by))))

def connected(A):
    if not A:return False
    s=1
    while True:
        t=s
        for i in range(len(A)):
            if s>>i&1:t|=A[i]
        if t==s:return s==(1<<len(A))-1
        s=t

def independent(A,S):
    return all(not (A[i]&S) for i in range(len(A)) if S>>i&1)

def kernels():
    out=defaultdict(set);tested=0
    for a in range(5):
        for b in range(a+1):
            if b==0 and a:continue # nonempty graph has independence number >=1
            for g in range(1<<(a*(a-1)//2)):
                A0=adjacency(a,g)
                ind=[S for S in range(1<<a) if independent(A0,S)]
                for rows in combinations_with_replacement(range(1,1<<a),b):
                    tested+=1;aa=bb=T=0;ok=True
                    for S in ind:
                        B=sum(1<<j for j,R in enumerate(rows) if R&S)
                        d=B.bit_count();k=S.bit_count()
                        if d<k:ok=False;break
                        if d==k:T+=1;aa|=S;bb|=B
                    if not ok or aa!=(1<<a)-1 or bb!=(1<<b)-1:continue
                    A=A0[:]+list(rows)
                    for j,R in enumerate(rows):
                        for i in range(a):
                            if R>>i&1:A[i]|=1<<(a+j)
                    if a==4 and not connected(A):continue
                    out[a,b,T].add(canonical(A))
    return out,tested

def load(p):
    out={}
    for l in Path(p).read_text().splitlines():
        a,b,T,c,*codes=map(int,l.split());assert c==len(codes) and len(set(codes))==c
        assert (a,b,T) not in out;out[a,b,T]=set(codes)
    return out

def direct_info(A):
    n=len(A);b=-1;T=0;core=corona=0
    for S in range(1<<n):
        if not independent(A,S):continue
        k=S.bit_count()
        if k>b:b=k;T=1;core=corona=S
        elif k==b:T+=1;core&=S;corona|=S
    return b,T,core,corona

if __name__=='__main__':
    import sys
    p=sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('catalogue33.txt')
    expect=load(p);got,tested=kernels();assert got==expect
    print('independent cover-mask census:',tested,'representations;',sum(map(len,got.values())),'canonical kernels in',len(got),'groups')
    for (a,b,T),codes in got.items():
        for g in codes:
            A=adjacency(a+b,g);assert direct_info(A)==(b,T,0,(1<<(a+b))-1)
            assert canonical(A)==g
            if a==4:assert connected(A)
    print('all kernel properties and codes PASS')
