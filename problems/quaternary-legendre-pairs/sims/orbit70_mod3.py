from itertools import combinations,product
from collections import Counter
from functools import lru_cache
import numpy as np

M={k:np.array([sum(1<<i for i in c) for c in combinations(range(5),k)],dtype=np.uint8) for k in range(6)}
@lru_cache(None)
def parity_rows(w,x):
    a,b=np.meshgrid(M[w],M[x],indexing='ij')
    a=a.ravel();b=b.ravel()
    W=((a[:,None]>>np.arange(5))&1).astype(np.int8)*2-1
    X=((b[:,None]>>np.arange(5))&1).astype(np.int8)*2-1
    return ((W+X)//2).astype(np.int8),((W-X)//2).astype(np.int8)
@lru_cache(None)
def paf(w0,w1,x0,x1):
    er,ei=parity_rows(w0,x0);orr,oi=parity_rows(w1,x1)
    a,b=np.meshgrid(np.arange(len(er)),np.arange(len(orr)),indexing='ij');a=a.ravel();b=b.ravel()
    R=np.empty((len(a),10),dtype=np.int8);I=R.copy();R[:,::2]=er[a];R[:,1::2]=orr[b];I[:,::2]=ei[a];I[:,1::2]=oi[b]
    out=[]
    for s in range(1,6):
        rr=np.roll(R,-s,axis=1);ii=np.roll(I,-s,axis=1)
        out.append((R*rr+I*ii).sum(axis=1))
        if s!=5:out.append((I*rr-R*ii).sum(axis=1))
    return np.array(out,dtype=np.int8).T
@lru_cache(None)
def residue_hist(profile):
    return Counter(map(tuple,paf(*profile)%3))
T=(1,0,1,0,1,0,1,0,1)
@lru_cache(None)
def compatible_count(a,b):
    A,B=residue_hist(a),residue_hist(b)
    return sum(n*B.get(tuple((x-y)%3 for x,y in zip(T,k)),0) for k,n in A.items())
def key(p,z,h):
    j=z*6+h*2;return (p[j],p[j+1],p[j+12],p[j+13])
if __name__=='__main__':
    profiles=[list(map(int,line.split())) for line in open('orbit70_profiles.txt')]
    n=0;cnts=Counter();survivors=[]
    for i,p in enumerate(profiles):
        k=compatible_count(key(p,0,0),key(p,1,0));cnts[k]+=1
        if k:survivors.append(i);n+=k
    print('profiles surviving mod3:',len(survivors),'of',len(profiles))
    print('compatible ordered f pairs:',n)
    print('profile match counts:',sorted(cnts.items()))
    assert len(survivors)==1072 and n==3224000
    with open('orbit70_profiles_mod3.txt','w') as f:
        for i in survivors:print(*profiles[i],file=f)
