import sys
import numpy as np
from collections import Counter
from schur_profile58 import *
from flat_kernel58 import diff

# Pair signatures computed with cached difference invariants. Each chart
# restriction is computed once; signatures are constant under chart difference.
def labels(C,split=False):
    n=len(C.vertices);cache={};label={};arr=np.empty((n,n),dtype=np.int16)
    Rs={(i,I):C.restrict(S,a,I) for i,(S,a) in enumerate(C.vertices) for I in C.sub[S]}
    for i,(S,a) in enumerate(C.vertices):
        for j,(T,b) in enumerate(C.vertices):
            I=C.inter[S,T];x,y=Rs[i,I],Rs[j,I]
            w,m=diff(C,x,y);key=I,w,m
            if key not in cache:
                p=profile(C,I,x,y)
                cache[key]=p+(('w',len(C.f.rref(w,C.wdim))),) if split else p
            sig=len(S),len(T),len(I),cache[key]
            if sig not in label:label[sig]=len(label)
            arr[i,j]=label[sig]
    return arr,label

def wl(arr):
    n=len(arr);a=arr.copy()
    while True:
        k=int(a.max())+1
        # use BLAS for exact integer counts; n << 2^53
        # progressively split colors by individual products
        M=[(a==i).astype(np.float64) for i in range(k)]
        masks=[np.flatnonzero(a.ravel()==i) for i in range(k)]
        signatures=np.zeros((n*n,),dtype=np.int32);signatures[:]=a.ravel()
        for i,j in product(range(k),repeat=2):
            r=(M[i]@M[j]).astype(np.int32).ravel()
            if all(len(np.unique(r[idx]))==1 for idx in masks):continue
            p=np.stack([signatures,r],axis=1)
            _,signatures=np.unique(p,axis=0,return_inverse=True)
        ncolors=int(signatures.max())+1
        print('WL',k,'->',ncolors,flush=True)
        a=signatures.reshape(n,n).astype(np.int16)
        if ncolors==k:return a

if __name__=='__main__':
    case=tuple([sys.argv[1]]+[int(s) for s in sys.argv[2:5]])
    C=Charts(*case)
    a,L=labels(C);print('N',len(a),'initial',len(L),flush=True)
    b=wl(a)
    for sig,l in sorted(L.items(),key=lambda x:x[1]):
        num=len(np.unique(b[a==l]));
        if num>1:print('split',sig,num,flush=True)
    a2,L2=labels(C,True);print('w-split',len(L2),flush=True)
    print('equivalence',len(np.unique(np.stack([a2.ravel(),b.ravel()],axis=1),axis=0)), 'w-split',len(L2),'coh',len(np.unique(b)),flush=True)
