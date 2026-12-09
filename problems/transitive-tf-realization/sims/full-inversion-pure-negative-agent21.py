"""Exact full-inversion witnesses, two quotient cases. Requires NumPy."""
import itertools
import numpy as np

def refine(M):
    n=len(M); colors=np.zeros(n,dtype=int); colors[n//2:]=1; colors[0]=2
    M=M.astype(np.int32); steps=[]
    while True:
        k=colors.max()+1
        sig=np.column_stack([colors,M @ np.eye(k,dtype=np.int32)[colors]])
        _,new=np.unique(sig,axis=0,return_inverse=True)
        steps.append(int(new.max()+1))
        if new.max()==colors.max() or new.max()+1==n: return steps
        colors=new

def test(kind):
    if kind=="common":
        mods=(4,4,3); c=v=(0,0,0)
        S=[(1,3,1),(0,0,0),(0,3,2),(0,2,1)]
        R={(1+2*x,y,z) for x,y,z in S}
        W={(0,0,1),(0,0,2),(1,0,1),(3,0,2),(1,0,0),(3,0,0)}
    else:
        mods=(8,2,3); c=(0,1,0); v=(1,0,0)
        S=[(0,2),(0,0),(1,1),(2,0)]
        R={(2*x,1,z) for x,z in S}
        W0={(0,0,0),(2,0,0),(0,0,1)}
        W1={(1,0,0),(3,0,0),(5,0,0),(1,0,1)}
        W=W0|W1
        W|={tuple((u+w-x)%m for u,w,x,m in zip(v,c,a,mods)) for a in W0|W1}
    V=list(itertools.product(*(range(z) for z in mods)))
    F=set(V)-W
    D={tuple(-2*x%m for x,m in zip(a,mods)) for a in V}
    D|={tuple((x+y)%m for x,y,m in zip(a,v,mods)) for a in D.copy()}
    assert not R&D
    assert W=={tuple((u+w-x)%m for u,w,x,m in zip(v,c,a,mods)) for a in W}
    vals=np.array(V,dtype=np.int32)
    dif=(vals[None,:,:]-vals[:,None,:])%mods
    sm=(vals[None,:,:]+vals[:,None,:])%mods
    def contains(a,T):
        return np.isin(np.ravel_multi_index(a.transpose(2,0,1),mods),
                       [np.ravel_multi_index(x,mods) for x in T])
    DM=contains(dif,R)
    Z=np.block([[DM,contains(sm,F)],[contains((sm+c)%mods,F),DM]])
    M=np.block([[np.zeros_like(Z),Z],[Z.T,np.zeros_like(Z)]])
    steps=refine(M)
    assert steps[-1]==len(M)
    print(kind,len(R),len(W),len(M),steps)

if __name__=="__main__":
    for kind in ("common","independent"): test(kind)
