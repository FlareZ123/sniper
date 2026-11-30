"""Exact rooted Haar checks for the small mixed kernels used by the rank theorem."""
import itertools
import numpy as np
def check(mods,S):
    v=np.array(list(itertools.product(*(range(m) for m in mods))))
    diff=(v[None,:,:]-v[:,None,:])%mods
    z=np.isin(np.ravel_multi_index(diff.transpose(2,0,1),mods),
              [np.ravel_multi_index(s,mods) for s in S])
    assert 3*len(S)<=len(v)
    M=np.block([[np.zeros_like(z),z],[z.T,np.zeros_like(z)]]).astype(np.int32)
    n=len(M);c=np.zeros(n,dtype=int);c[n//2:]=1;c[0]=2
    while True:
        k=c.max()+1
        sig=np.column_stack([c,M@np.eye(k,dtype=np.int32)[c]])
        _,d=np.unique(sig,axis=0,return_inverse=True)
        if d.max()+1==n:break
        assert d.max()>c.max()
        c=d
    print(mods,len(S),n)
cases=[
((2,5),[(1,2),(0,1),(0,0)]),
((2,7),[(0,3),(1,4),(0,0),(0,4)]),
((2,3,3),[(0,0,1),(0,2,0),(0,0,2),(0,2,1),(1,1,0),(1,0,2)]),
((4,3),[(2,2),(3,2),(1,1),(1,2)]),
((4,5),[(1,3),(2,3),(1,0),(0,3),(3,4),(2,4)]),
((4,7),[(1,0),(2,4),(1,1),(0,1),(0,3),(1,3),(0,0)]),
((4,3,3),[(2,0,2),(2,2,2),(3,2,0),(1,2,0),(3,0,0),(3,0,1),(0,0,1)]),
((2,2,3),[(1,0,0),(1,1,0),(0,1,2),(1,1,1)]),
((2,2,5),[(1,0,3),(0,0,3),(0,1,1),(1,1,0),(0,1,4),(0,0,1)]),
((2,2,7),[(1,0,4),(0,1,6),(0,1,1),(1,1,0),(0,0,3),(1,0,1),(1,0,0)]),
((2,2,3,3),[(1,1,1,1),(1,0,0,1),(1,1,0,0),(1,1,2,0),(0,0,0,2),(1,1,2,2),(0,0,0,1)])]
for mods,S in cases:check(mods,S)
