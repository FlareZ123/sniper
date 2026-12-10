"""Exact zero-row certificates in initial nim-product tables (numpy).
Output absence of a zero row does not certify nonsingularity.
"""
import numpy as np,sys
from nim_first_block28 import nim

def thresholds(d):
    N=1<<d
    prod=np.array([[nim(1<<j,1<<k) for k in range(d)] for j in range(d)],dtype=np.uint64)
    maxbit=int(prod.max()).bit_length()
    masks=np.array([[sum((int(prod[j,k])>>i&1)<<j for j in range(d)) for k in range(d)] for i in range(maxbit)],dtype=np.int32)
    vals=np.arange(N,dtype=np.int32);best=np.full(N,N,dtype=np.int32)
    for i in range(maxbit):
        v=np.zeros(N,dtype=np.int32)
        for k in range(d):
            h=1<<k;v[h:2*h]=v[:h]^masks[i,k]
        np.minimum.at(best,v,vals)
    for k in range(d):
        h=1<<k;a=best.reshape(-1,2*h);np.minimum(a[:,:h],a[:,h:],out=a[:,:h])
    return best

def check(d):
    w=thresholds(d);N=len(w);diff=np.zeros(N+1,dtype=np.int32)
    i=np.arange(1,N,dtype=np.int32);mask=w[i]>i
    np.add.at(diff,i[mask],1);np.add.at(diff,w[i[mask]],-1)
    z=np.cumsum(diff)[:-1]
    breaks=np.where(np.diff(np.r_[False,z>0,False].astype(int)))[0]
    print('d',d,'peak',max(z),'at',np.argmax(z),'intervals',list(zip(breaks[::2],breaks[1::2]-1)),flush=True)

if __name__=='__main__':
    for d in map(int,sys.argv[1:] or [4,8,16,18,20,22]):check(d)
