#!/usr/bin/env python3
"""Independent exact integer modular class-count recurrence (NumPy int64)."""
from itertools import product
from math import comb,lcm
import numpy as np

def table(p,center_clique):
    n=p
    a,b,c=np.ogrid[:n,:n,:n]
    E=a*(b+c)+b*(b-1)//2+c*(c-1)//2+center_clique*a*(a-1)//2
    powers=np.array([pow(2,int(i),p) for i in range(int(E.max())+1)],dtype=np.int64)
    T=powers[E]
    C=np.zeros_like(T)
    B=np.array([[comb(i,j)%p if j<=i else 0 for j in range(p)] for i in range(p)],dtype=np.int64)
    assert (p-1)**5*p**3<2**63
    for a,b,c in product(range(p),repeat=3):
        if a+b+c==0:continue
        q=(a,b,c)
        r=max(i for i,v in enumerate(q) if v)
        lo=[int(i==r) for i in range(3)]
        sl=tuple(slice(k,v+1) for k,v in zip(lo,q))
        rev=tuple(slice(v-k,None,-1) for k,v in zip(lo,q))
        weights=[B[v-k,:v+1-k] for v,k in zip(q,lo)]
        summand=C[sl]*T[rev]*weights[0][:,None,None]*weights[1][None,:,None]*weights[2][None,None,:]
        C[q]=(T[q]-int(summand.sum(dtype=np.int64)))%p
    return T,C

def residue_filter(primes,center_clique):
    L=1;good={(0,0,0)}
    for p in primes:
        T,C=table(p,center_clique)
        newL=lcm(L,p-1)
        lifted={v for a in good for v in product(*(range(x,newL,L) for x in a))}
        good={v for v in lifted if (lambda q:(2*C[q]-T[q])%p==0)(tuple((x-1)%(p-1)+1 for x in v))}
        L=newL
        print('p',p,'period',L,'survivors',len(good),sorted(good) if len(good)<=22 else '',flush=True)
    return good
if __name__=='__main__':
    assert not residue_filter([3],True)
    assert not residue_filter([3,5,7,13,19,37],False)
