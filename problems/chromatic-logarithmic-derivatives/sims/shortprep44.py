#!/usr/bin/env python3
"""Convert rank-five core/automorphism list from Agent45 to extended exact terms."""
import math,sys
from shortcount44 import load

def terms(S):
    p=len(S);C=[sum(((a&v).bit_count()%2)<<j for j,v in enumerate(S)) for a in range(32)]; assert len(set(C))==32 and C[0]==0
    n=1<<p;count=[0]*n
    for x in C:count[x]=1
    for i in range(p):
        for x in range(n):
            if x>>i&1:count[x]+=count[x^(1<<i)]
    assert all(x>0 and x&(x-1)==0 for x in count)
    A=[[int(j==x.bit_length()-1) for j in range(6)] for x in count]
    for i in range(p):
        for x in range(n):
            if x>>i&1:A[x]=[u-v for u,v in zip(A[x],A[x^(1<<i)])]
    ans=[]
    for x,row in enumerate(A):
        for k in range(6):
            v=(-1)**k*sum(math.comb(j,k)*row[j] for j in range(k,6))
            if v:ans.append((x,k,v))
    assert sum(abs(v) for x,k,v in ans)<=742
    return ans,C[1:]

if __name__=='__main__':
    R=list(load(sys.argv[1])); assert len(R)==67
    with open(sys.argv[2],'w') as f:
        print(5,len(R),file=f)
        for i,(S,A) in enumerate(R):
            T,C=terms(S); print(i,len(S),len(A),len(T),len(C),file=f);print(*S,file=f)
            for a in A:print(*a,file=f)
            for t in T:print(*t,file=f)
            print(*C,file=f)
