"""Run orbit70_profiles.py first; requires NumPy. Exact exhaustive multiplier-9 search."""
import itertools, collections, numpy as np
from functools import lru_cache

D=collections.defaultdict(list)
for v in itertools.product(range(4),repeat=6):
    t=np.array([v[min(j,10-j)] for j in range(10)])
    w=np.array([1,1,-1,-1])[t]; x=np.array([1,-1,-1,1])[t]
    key=tuple(int((5+y.sum())//2) for y in (w[::2],w[1::2],x[::2],x[1::2]))
    D[key].append(t)
P=np.loadtxt('orbit70_profiles.txt',dtype=int)
counts=[]
for p in P:
    k=[tuple(p[[i,i+1,i+12,i+13]]) for i in range(0,12,2)]
    n=[len(D[x]) for x in k]
    counts.append((int(np.prod(n[:3])),int(np.prod(n[3:]))))
assert len(P)==1584
print('profiles',len(P),'A candidates',sum(a for a,b in counts),'B candidates',sum(b for a,b in counts))
H={pow(9,k,70) for k in range(6)}
H=H|{(-h)%70 for h in H}
shifts=[]; used={0}
for s in range(1,70):
    if s not in used:
        shifts.append(s); used.update(s*h%70 for h in H)
print('shift representatives',shifts)
rowidx=np.array([0 if j%7==0 else 1 if j%7 in (1,2,4) else 2 for j in range(70)])
posidx=np.arange(70)%10
re=np.array([1,0,-1,0],dtype=np.int16); im=np.array([0,1,0,-1],dtype=np.int16)
@lru_cache(None)
def signatures(keys):
    rows=np.array(list(itertools.product(*(D[key] for key in keys))),dtype=np.int8)
    seq=rows[:,rowidx,posidx]
    sig=np.empty((len(seq),2*len(shifts)),dtype=np.int8)
    for i,s in enumerate(shifts):
        diff=(seq-np.roll(seq,-s,axis=1))%4
        sig[:,2*i]=re[diff].sum(axis=1); sig[:,2*i+1]=im[diff].sum(axis=1)
    return {bytes(k):tuple(row.tolist()) for k,row in zip(sig,seq)}
target=np.tile(np.array([-2,0],dtype=np.int8),len(shifts))
match=0
for idx,p in enumerate(P):
    k=tuple(tuple(p[[i,i+1,i+12,i+13]]) for i in range(0,12,2))
    A=signatures(k[:3]); B=signatures(k[3:])
    for b,bs in B.items():
        t=(target.astype(np.int16)-np.frombuffer(b,dtype=np.int8)).astype(np.int8).tobytes()
        if t in A:
            a=A[t]
            print('FOUND',idx,a,bs,flush=True); match+=1
print('matching profiles/signatures',match,'cache',signatures.cache_info())
