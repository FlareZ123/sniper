# Exploratory floating-point test only; not a certificate.
import numpy as np
rng=np.random.default_rng(42)
mx=0;mb=None;mc=0;mbc=None
for _ in range(50):
    n=200000; x=rng.normal(size=(n,4,3));x/=np.linalg.norm(x,axis=2,keepdims=True)
    v=x.sum(1); m=np.linalg.norm(v,axis=1)<=2
    x=x[m]; v=v[m];t=rng.uniform(size=len(v));w=t[:,None]*v/2;z=x-w[:,None,:];u=z/np.linalg.norm(z,axis=2,keepdims=True);d=v-u.sum(1);den=4*np.sum(d*w,axis=1);ratio=np.sum(d*d,axis=1)/den
    M=np.concatenate([x.transpose(0,2,1),np.ones((len(x),1,4))],axis=1)
    a=np.linalg.solve(M,np.tile([0,0,0,1.],(len(x),1))[...,None])[...,0]
    mask=np.min(a,axis=1)>=0
    i=np.argmax(ratio)
    if ratio[i]>mx:mx=ratio[i];mb=(x[i],t[i],a[i])
    if np.any(mask):
        i=np.argmax(np.where(mask,ratio,-1))
        if ratio[i]>mc:mc=ratio[i];mbc=(x[i],t[i],a[i])
print('all norm-bounded',mx,mb)
print('positive barycentric',mc,mbc)
