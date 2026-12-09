"""Exact integer replay of small-side-root (6,2)-splitting of K_{3,8}.
Requires NumPy >= 2.0. No numerical optimization, random choices or data files.
"""
import itertools as it
from collections import Counter
from functools import lru_cache
import numpy as np

@lru_cache(maxsize=256)
def partitions(row):
    arr=[]
    for a in it.combinations(row,2):
        rem=tuple(x for x in row if x not in a)
        for b in it.combinations(rem,2):
            c=tuple(x for x in rem if x not in b)
            arr.append(tuple(sum(1<<x for x in z) for z in (a,b,c)))
    return np.array(arr,dtype=np.uint32)

@lru_cache(None)
def leaves(n):
    return np.array([sum(1<<x for x in a) for a in it.combinations(range(n),6)],dtype=np.uint32)

def make_rows(root_types, c):
    a=tuple(range(6));b=[i for i,t in enumerate(root_types) if t&1];d=[i for i,t in enumerate(root_types) if t&2];n=6
    b+=list(range(n,n+c));d+=list(range(n,n+c));n+=c
    b+=list(range(n,n+6-len(b)));n=max([5]+b+d)+1
    d+=list(range(n,n+6-len(d)));n=max([5]+b+d)+1
    assert len(b)==len(d)==6
    return a,tuple(b),tuple(d),n

def bad_matrix(rows, root=None, rootB=None):
    a,b,c,n=rows
    A=partitions(a); B=partitions(b); C=partitions(c)
    if rootB is None:
        A=A[:1] if root is None else np.array([root],dtype=np.uint32)
    else:
        rr=np.array(rootB,dtype=np.uint32)
        A=A[np.all((A&rr)==0,axis=1)];B=B[np.all((B&rr)==0,axis=1)];C=C[np.all((C&rr)==0,axis=1)]
    masks=(A[:,None,None,:]|B[None,:,None,:]|C[None,None,:,:]).reshape(-1,3)
    masks=np.unique(masks,axis=0)
    L=leaves(n)
    one=np.bitwise_count(masks)<=4
    pair=np.stack((masks[:,0]&masks[:,1],masks[:,0]&masks[:,2],masks[:,1]&masks[:,2]),axis=1)
    triple=masks[:,0]&masks[:,1]&masks[:,2]
    if np.any(np.all(one,axis=1)&np.all(np.bitwise_count(pair)<=2,axis=1)&(triple==0)):
        return None,L,masks
    N=(len(L)+7)//8
    out=np.zeros((len(masks),N),dtype=np.uint8)
    for data,thr in ((masks,4),(pair,2),(triple[:,None],0)):
        for j in range(data.shape[1]):
            values,inv=np.unique(data[:,j],return_inverse=True)
            bit=np.zeros((len(values),N),dtype=np.uint8)
            for i,v in enumerate(values):
                if int(v).bit_count()>thr:
                    bit[i]=np.packbits(np.bitwise_count(L&v)>thr)
            out|=bit[inv]
    out=np.unique(out,axis=0)
    return out,L,masks

def all_root_profiles():
    types=list(it.combinations_with_replacement(range(4),2))
    for rr in it.combinations_with_replacement(types,3):
        root_types=sum(rr,())
        n1=sum(bool(t&1) for t in root_types);n2=sum(bool(t&2) for t in root_types)
        for c in range(min(6-n1,6-n2)+1):
            yield root_types,c

# Exact dual witnesses, zero-based indices in lexicographically sorted packed rows.
CERT = {
    '000101:2': (2, [646, 165, 1062, 9, 466, 254, 917, 1213, 0, 1183, 192, 345, 492, 572, 3071, 900, 1291]),
    '000111:2': (1, [5, 30, 382, 0, 1334, 1696, 4268, 5858, 3084]),
    '000112:2': (1, [0, 4, 51, 198, 387, 492, 11, 13, 1398]),
    '000113:1': (1, [832, 4, 155, 2354, 980, 465, 1198, 72, 5147]),
    '000122:2': (1, [0, 54, 146, 422, 468, 8, 13, 4272, 7218]),
    '000123:1': (1, [1137, 4, 240, 1446, 1262, 359, 2666, 2115, 3625]),
    '000202:2': (2, [1157, 284, 617, 883, 252, 1127, 645, 432, 192, 402, 164, 1336, 1367, 1003, 976, 925, 6941]),
    '000211:2': (1, [0, 54, 215, 422, 537, 7, 15, 4272, 7218]),
    '000212:2': (1, [0, 4, 51, 135, 387, 429, 15, 1156, 2567]),
    '000213:1': (2, [682, 366, 7, 247, 193, 1448, 927, 1305, 2332, 0, 598, 427, 338, 959, 2434, 608, 2367]),
    '000222:2': (2, [272, 3, 5, 96, 52, 4, 30, 316, 382, 162, 250, 4713, 1395, 2602, 12, 3230, 5075]),
    '000223:1': (1, [790, 523, 2393, 217, 926, 4489, 3753, 3774, 1858]),
    '001323:0': (1, [411, 94, 2589, 1065, 1309, 239, 2254, 581, 1238]),
}

def main():
    counts=Counter();seen=set()
    for p,c in all_root_profiles():
        key=''.join(map(str,p))+':'+str(c)
        assert key not in seen;seen.add(key)
        out,L,masks=bad_matrix(make_rows(p,c))
        if out is None:
            assert key not in CERT
            counts['universal']+=1
            continue
        B=np.unpackbits(out,axis=1,count=len(L))
        if key in CERT:
            cap,inds=CERT[key]
            assert len(set(inds))==len(inds) and min(inds)>=0 and max(inds)<len(B)
            assert len(inds)>8*cap and int(B[inds].sum(axis=0).max())<=cap
            counts['short-dual']+=1
            continue
        cc=np.bitwise_count(out).sum(axis=1)
        for th in np.unique(cc)[:20]:
            sel=B[cc<=th]
            if 8*int(sel.sum(axis=0).max())<len(sel):
                counts['uniform']+=1;break
        else:
            raise AssertionError(('unproved profile',key))
    assert len(seen)==704 and set(CERT)<=seen
    assert counts=={'universal':468,'uniform':223,'short-dual':13},counts
    print(dict(counts),'all 704 exact profiles passed')

if __name__=='__main__':main()
