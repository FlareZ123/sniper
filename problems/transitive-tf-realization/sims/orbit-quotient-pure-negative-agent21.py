"""Exact finite checks for dense Haar and orbit-quotient lifting; no search required."""
import itertools
import numpy as np
from scipy.sparse import csr_matrix

def refine(M):
    n=len(M); M=csr_matrix(M,dtype=np.int32)
    colors=np.zeros(n,dtype=int); colors[n//2:]=1; colors[0]=2
    steps=[]
    while True:
        k=colors.max()+1
        sig=np.column_stack([colors,M @ np.eye(k,dtype=np.int32)[colors]])
        _,new=np.unique(sig,axis=0,return_inverse=True)
        steps.append(int(new.max()+1))
        if new.max()==colors.max() or new.max()+1==n: return steps
        colors=new

def haar(mods,S):
    V=np.array(list(itertools.product(*(range(m) for m in mods))))
    diff=(V[None,:,:]-V[:,None,:])%mods
    z=np.isin(np.ravel_multi_index(diff.transpose(2,0,1),mods),
              [np.ravel_multi_index(s,mods) for s in S])
    return refine(np.block([[np.zeros_like(z),z],[z.T,np.zeros_like(z)]]))

E={(0,2),(0,0),(1,1),(2,0)}
assert haar((4,3),E)[-1]==24
assert haar((2,2,3),{(0,0,0),(0,0,1),(0,1,0),(1,0,2)})[-1]==24
X={0,1,2,4}
assert haar((8,),[(x,) for x in X])[-1]==16
mods=(16,8,3)
V=list(itertools.product(*(range(z) for z in mods)))
K=set(itertools.product(range(16),range(3)))
S0={(4*x,q) for x in range(4) for q in range(3) if (x,q) not in E}|{(1,0)}
assert haar((16,3),S0)[-1]==96
S=K-S0
R={(x,y,q) for x,q in S for y in (1,3)}
W=set()
def theta(a):
    x,y,q=a
    return ((1-x)%16,5*y%8,-q%3)
for y in range(8):
    z=5*y%8
    if y>z:continue
    bits=(int(y in X),int(z in X))
    if bits==(0,0):U={(0,1),(1,2)}
    elif bits==(1,1):U={(0,1),(1,2),(0,0),(1,0)}
    elif bits==(0,1):U={(0,0),(1,0),(0,1)}
    else:U={(0,0),(15,0),(0,2)}
    layer={(x,y,q) for x,q in U}
    W|=layer|{theta(a) for a in layer}
F=set(V)-W
assert W=={theta(a) for a in W}
assert R=={(x,3*y%8,q) for x,y,q in R}
assert not any(y in (0,4) for x,y,q in R)
vals=np.array(V,dtype=np.int32)
dif=(vals[None,:,:]-vals[:,None,:])%mods
sm=(vals[None,:,:]+vals[:,None,:])%mods
def contains(a,T):
    return np.isin(np.ravel_multi_index(a.transpose(2,0,1),mods),
                   [np.ravel_multi_index(x,mods) for x in T])
DM=contains(dif,R); FM=contains(sm,F)
Z=np.block([[DM,FM],[FM,DM]])
M=np.block([[np.zeros_like(Z),Z],[Z.T,np.zeros_like(Z)]])
steps=refine(M)
assert steps==[4,38,397,1102,1509,1536],steps
print("Exact 1536-vertex witness",len(S0),len(R),len(W),steps)
