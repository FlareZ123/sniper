"""Independent labelled-matrix check for bipartite geodesic maxima n<=8.
Uses first-positive powers of the adjacency matrix, not the C++ BFS.
Run: python geodesic-small-crosscheck34.py
Requires numpy; all arithmetic is exact int64 (n<=8).
"""
import itertools
import numpy as np

EXPECTED = {
    (2,1):(3,1), (3,1):(6,1), (4,1):(10,1), (4,2):(12,1),
    (5,1):(15,1), (5,2):(20,1), (6,1):(21,1), (6,2):(30,1),
    (6,3):(33,1), (7,1):(28,1), (7,2):(42,1), (7,3):(49,2),
    (8,1):(36,1), (8,2):(56,1), (8,3):(69,1), (8,4):(74,2),
}

def canon(mat):
    a,b=mat.shape
    return min(tuple(sorted(sum(int(mat[i,j])<<(b-1-k)
                                for k,j in enumerate(p)) for i in range(a)))
               for p in itertools.permutations(range(b)))

for (n,a),target in EXPECTED.items():
    b=n-a;best=0;winners=[]
    for start in range(0,1<<(a*b),1024):
        masks=np.arange(start,min(start+1024,1<<(a*b)),dtype=np.int64)
        B=((masks[:,None]>>np.arange(a*b))&1).reshape(-1,a,b)
        A=np.zeros((len(B),n,n),dtype=np.int64)
        A[:,:a,a:]=B; A[:,a:,:a]=B.transpose(0,2,1)
        P=np.broadcast_to(np.eye(n,dtype=np.int64),A.shape).copy()
        seen=P.astype(bool); count=P.sum(axis=(1,2))
        for k in range(1,n):
            P=P@A
            new=(P>0)&~seen
            count+=(P*new).sum(axis=(1,2))
            seen|=new
        valid=seen.all(axis=(1,2))
        scores=(count+n)//2
        scores[~valid]=0
        bb=int(scores.max())
        if bb>best:best=bb;winners=[]
        if bb==best:
            winners.extend(int(x) for x in masks[scores==best])
    keys=set()
    for mask in winners:
        mat=np.array([(mask>>i)&1 for i in range(a*b)]).reshape(a,b)
        k=canon(mat)
        if a==b:k=min(k,canon(mat.T))
        keys.add(k)
    assert (best,len(keys))==target,(n,a,best,len(keys),target)
    print(n,a,b,best,len(keys),len(winners))
