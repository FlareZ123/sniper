#!/usr/bin/env python3
"""Check all low-Fourier-weight exceptions from ternary-rank-four.cpp."""
import itertools, collections, sys
A=sorted(itertools.product(range(3),repeat=4),
         key=lambda x:sum(x[i]*3**i for i in range(4)))
idx={x:i for i,x in enumerate(A)}
dirs=[x for x in A if any(x) and next(t for t in x if t)!=2]
N=len(A)
ALL=(1<<N)-1
shifts=[[idx[tuple((a+b)%3 for a,b in zip(x,s))] for x in A] for s in dirs]
def shift(f,s):
    return sum(((f>>k)&1)<<j for k,j in enumerate(shifts[s]))
linmasks=[sum(1<<j for j,s in enumerate(dirs)
              if sum(a*b for a,b in zip(l,s))%3) for l in dirs]
counts=collections.Counter()
cases=set()
for row in open(sys.argv[1]):
    if not row.startswith("COUNTER"): continue
    a,b,c=map(int,row.split()[1:4])
    assert (a,b,c) not in cases
    cases.add((a,b,c))
    f=a|(b<<27)|(c<<54)
    R=[f&shift(f,i) for i in range(len(dirs))]
    U=[ALL^(f|shift(f,i)) for i in range(len(dirs))]
    S=[i for i in range(len(dirs))
       if not (R[i]&shift(R[i],i) or U[i]&shift(U[i],i))]
    mask=sum(1<<i for i in S)
    n=sum(mask&~l==0 for l in linmasks)
    assert n>0, (a,b,c,[dirs[i] for i in S])
    counts[n]+=1
assert len(cases)==88 and counts=={8:80,5:8}, counts
print("88 exceptions independently checked: number of common functionals",counts)
