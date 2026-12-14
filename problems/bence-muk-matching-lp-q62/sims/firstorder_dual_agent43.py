"""Sparse projected FISTA dual discovery. All final claims use exact_bound."""
import numpy as np,time
from averaged_block_agent43 import exact_bound
def firstorder(M,b,W,s,margin=0.0001,iterations=3000,seconds=180,logevery=100,dtype=np.float64):
    n=len(W);sgn=np.ones(n);sgn[:s]=-1;star=(sgn<0).astype(np.int64)
    tight=np.flatnonzero(b-M@star==0)
    Q=M[tight].astype(dtype).multiply((sgn/W).astype(dtype)[None,:]).tocsr()
    scale=np.asarray(abs(Q).max(axis=1).toarray()).ravel();assert np.min(scale)>0
    B=Q.multiply(1/scale[:,None]).tocsr();del Q
    Bt=B.T.tocsr();C=abs(B);rowmass=np.asarray(C.sum(axis=0)).ravel();L=C@rowmass;del C
    L=np.maximum(L,1e-12);inv=1/L
    d=(sgn+margin).astype(dtype);y=np.zeros(B.shape[0],dtype=dtype);v=y.copy();t=1.;best=float('inf');besty=y.copy();start=time.monotonic()
    for i in range(iterations+1):
        r=np.maximum(d-Bt@v,0);loss=float(r@r)/2
        if i%logevery==0 or np.max(r)<margin/4 or time.monotonic()-start>seconds:
            rz=np.maximum(d-Bt@y,0);lz=float(rz@rz)/2
            if lz<best:best=lz;besty=y.copy()
            print('FO',i,'loss',lz,'max',float(np.max(rz)),'best',best,'sec',round(time.monotonic()-start,1),flush=True)
            if np.max(rz)<margin/2:
                yy=np.zeros(len(b));yy[tight]=y/scale
                for D in (1000,10000,100000,1000000,10000000,100000000):
                    if np.max(yy)*D>2**62:break
                    z=np.rint(yy*D).astype(np.int64);cost,ok=exact_bound(M,b,W,z,D,s)
                    if ok:return (D,z),None
            if time.monotonic()-start>seconds:break
        if i==iterations:break
        new=np.maximum(v+inv*(B@r),0)
        tt=(1+(1+4*t*t)**.5)/2
        if (v-new)@(new-y)>0:tt=1.;v=new
        else:v=new+((t-1)/tt)*(new-y)
        y=new;t=tt
    yy=np.zeros(len(b));yy[tight]=besty/scale
    D=10**8;z=np.rint(yy*D).astype(np.int64);cost,ok=exact_bound(M,b,W,z,D,s)
    if ok:return (D,z),None
    r=np.maximum(d-Bt@besty,0);direction=sgn*r/W
    scale2=max(np.max(abs(direction)),1e-30);X=star+direction/scale2
    print('FO residual cut seed obj',float(W@X),'max tight violation',float(np.max(M[tight]@X-b[tight])),flush=True)
    return None,np.clip(X,0,1)
