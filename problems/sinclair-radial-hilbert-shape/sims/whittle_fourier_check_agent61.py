#!/usr/bin/env python3
from whittle_fourier_agent61 import *
def full(q,r,vs,mod=False):
    F,ws,lv,hs,cover,trans=flat_data(q,r,vs);n=len(vs)
    layers=[[i for i,t in enumerate(lv) if t==r-k] for k in range(r+1)]
    loc=[{h:j for j,h in enumerate(rr)} for rr in layers];Basis=ModBasis if mod else ExactBasis;dtype=np.int64 if mod else object
    def run(radial):
        old=np.array([[1]],dtype=dtype);h=[1]
        for k in range(1,r+1):
            rr=layers[k];B=Basis(len(rr));rad=np.zeros((len(old),len(rr)),dtype=dtype)
            for e in range(n):
                X=np.zeros_like(rad)
                for i,H in enumerate(rr):
                    h1=cover[H][e]
                    if h1>=0:X[:,i]=old[:,loc[k-1][h1]]
                if radial:rad+=X
                B.addmat(X)
                if len(B)==len(rr):break
            if radial and len(B)<len(rr):
                for i,H in enumerate(rr):
                    den=n-hs[H].bit_count();rad[:,i]*=pow(den,-1,P) if mod else Q(1,den)
                B.addmat(rad)
            old=B.array();h.append(len(B))
        return h
    return run(False),run(True)

def lifted(q,vs):return [1]+[q*v+a for v in vs for a in range(q)]
if __name__=='__main__':
    rng=random.Random(610);cases=[]
    for q,r in [(2,2),(2,3),(3,2),(3,3)]:
        for n in range(r,min(r+3,(q**r-1)//(q-1))+1):cases.append((q,r,randomv(q,r,n,rng)))
    for q,r,vs in cases:
        a,b=profiles(q,r,vs,False);x,y=full(q,r+1,lifted(q,vs),False);assert (a,b)==(x,y),(q,r,vs,a,b,x,y)
        print('PASS',q,r,vs,a,b,flush=True)
    print('PASS',len(cases),'exact Fourier/full-profile comparisons')
