"""Characteristic-three cubical law construction and rank checks."""
from itertools import product,combinations
from math import comb
import numpy as np
from importlib.machinery import SourceFileLoader
from pathlib import Path
_odd=SourceFileLoader('nearhalf_odd',str(Path(__file__).with_name('nearhalf-odd-laws-agent37.py'))).load_module()
local,mate,direct_rank=_odd.local,_odd.mate,_odd.direct_rank


def basis(h):
    # Pair kernel: symmetric tridiagonal J=(I-super)(I-sub), cyclic over GF(3).
    J=np.eye(h,dtype=np.int64)*2;J[-1,-1]=1
    for i in range(h-1):J[i,i+1]=J[i+1,i]=-1
    T=np.eye(h,dtype=np.int64)
    W=[]
    for _ in range(h):
        # T = Delta_i (P+K) = -Delta_j (P-K), with zero axes.
        U=np.zeros((h+1,h+1),dtype=np.int64);V=U.copy()
        U[1:,1:]=np.cumsum(T,axis=0)%3;V[1:,1:]=-np.cumsum(T,axis=1)%3
        P=(2*(U+V))%3;K=(2*(U-V))%3 # divide by 2
        # G_i=A_i+Delta_i K, G_j=A_j-Delta_j K, with A_i=-Delta P_i.
        # Lower singleton equations determine unary increments.
        pi=V[:,h].copy();pj=U[h,:].copy()
        Pfull=(P+pi[:,None]+pj[None,:])%3
        Gi=np.zeros((h+1,h+1),dtype=np.int64);Gj=Gi.copy()
        Gi[1:,:]=(K[1:,:]-K[:-1,:]-(pi[1:]-pi[:-1])[:,None])%3
        Gj[:,1:]=(-K[:,1:]+K[:,:-1]-(pj[1:]-pj[:-1])[None,:])%3
        Z=np.zeros((2*h+1,2*h+1),dtype=np.int64)
        for x,y in product(range(-h,h+1),repeat=2):
            r,s=abs(x),abs(y);z=int(Pfull[r,s])
            if x<0:z+=int(Gi[r,s]+Pfull[r,s]-Pfull[r-1,s])
            if y<0:z+=int(Gj[r,s]+Pfull[r,s]-Pfull[r,s-1])
            Z[x+h,y+h]=z%3
        W.append(Z);T=(T@J)%3
    return W


def check(h):
    Q=local(h);Z=basis(h)
    n=0
    for rr in product(Q,repeat=2):
        for rows in (rr,tuple(tuple(mate(h,v) for v in x) for x in rr)):
            for z in Z: assert sum(z[x+h,y+h] for x,y in zip(*rows))%3==0,(h,rows,z)
        n+=1
    return n


if __name__=='__main__':
    total=0
    for h in range(1,13):
        n=check(h);total+=n;print('basis local pairs',h,n,flush=True)
    print('total pairs',total,flush=True)
    for h,k in [(h,k) for k,maxh in ((1,12),(2,8),(3,5),(4,3)) for h in range(1,maxh+1)]:
        d=direct_rank(h,k,3);assert d==1+h*comb(k,2),(h,k,d);print('rank',h,k,d,flush=True)
