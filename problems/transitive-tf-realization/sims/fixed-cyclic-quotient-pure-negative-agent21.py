"""Exact finite witnesses for the fixed cyclic quotient theorem (requires NumPy)."""
import itertools
import numpy as np

S = [(0,0,5),(0,1,6),(1,1,1),(1,0,6),(0,1,2)]

def refine(M):
    n = len(M)
    colors = np.zeros(n,dtype=int)
    colors[n//2:] = 1
    colors[0] = 2
    steps = []
    M = M.astype(np.int32)
    while True:
        k = colors.max()+1
        sig = np.column_stack([colors, M @ np.eye(k,dtype=np.int32)[colors]])
        _, new = np.unique(sig,axis=0,return_inverse=True)
        steps.append(int(new.max()+1))
        if new.max()==colors.max() or new.max()+1==n:
            return steps
        colors = new

def contains(a,T,mods):
    return np.isin(np.ravel_multi_index(a.transpose(2,0,1),mods),
                   [np.ravel_multi_index(x,mods) for x in T])

def cover(Z):
    return np.block([[np.zeros_like(Z), Z],[Z.T,np.zeros_like(Z)]])

def kernel():
    mods=(2,2,7)
    vals=np.array(list(itertools.product(*(range(m) for m in mods))))
    dif=(vals[None,:,:]-vals[:,None,:])%mods
    M=cover(contains(dif,S,mods))
    steps=refine(M)
    assert steps[-1]==56
    print("kernel",steps)

def witness(m):
    mods=(2*m,2,7)
    V=list(itertools.product(*(range(z) for z in mods)))
    def add(a,b): return tuple((x+y)%z for x,y,z in zip(a,b,mods))
    def neg(a): return tuple(-x%z for x,z in zip(a,mods))
    def alpha(a): return ((1+m)*a[0]%(2*m),a[1],-a[2]%7)
    c=(m,0,0); v=c
    def theta(a): return add(add(alpha(a),v),c)
    def tau(a): return neg(alpha(a))
    def orbit(a,f): return {a,f(a)}
    K={a for a in V if a[0]%m==0}
    S1={(1+m*x,y,z) for x,y,z in S}
    R=S1|{tau(a) for a in S1}|orbit((2,0,0),tau)
    W=K|orbit((1,0,1),theta)
    if m==4: W|=orbit((2,0,1),theta)
    F=set(V)-W
    assert {tau(a) for a in R}==R and {theta(a) for a in F}==F
    D={add(alpha(a),neg(a)) for a in V}
    assert not R&(D|{add(v,a) for a in D})
    vals=np.array(V,dtype=np.int32)
    dif=(vals[None,:,:]-vals[:,None,:])%mods
    sm=(vals[None,:,:]+vals[:,None,:])%mods
    DM=contains(dif,R,mods)
    Z=np.block([[DM,contains(sm,F,mods)],[contains((sm+c)%mods,F,mods),DM]])
    M=cover(Z)
    seen=np.zeros(len(M),bool); seen[0]=True
    while True:
        new=seen|np.any(M[seen],axis=0)
        if new.sum()==seen.sum(): break
        seen=new
    assert seen.sum()==len(M)
    steps=refine(M)
    assert steps[-1]==len(M)
    print(m,len(R),len(W),len(M),steps)

if __name__=="__main__":
    kernel()
    for m in (4,8): witness(m)
