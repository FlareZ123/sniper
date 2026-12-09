"""Exact-integer diagnostic of arc budgets on piecewise-constant circles.
Requires numpy. No LP floating arithmetic. Default: 10000 seeded d=3,c=3.
"""
import numpy as np
import itertools as it
import time,sys

def patterns(n,r):
    out=set()
    for cuts in range(0,2*r+1,2):
        for c in it.combinations(range(n),cuts):
            c=set(c)
            for s0 in (0,1):
                s=s0; base=[]
                for j in range(n):
                    if j in c:
                        base.append(2);s^=1
                    else:base.append(s)
                same=[j for j in range(n) if base[j]!=2]
                for extra in range(r-cuts//2+1):
                    for v in it.combinations(same,extra):
                        p=list(base)
                        for j in v:p[j]=2
                        out.add(tuple(p))
    a=np.array(sorted(out),dtype=np.int8)
    return a==1,a==2

def support_setup(W,P,normal):
    D=W@normal.T; f,g=P
    M=f@D
    return M+g@np.minimum(0,D),M+g@np.maximum(0,D)

def check_three(Ws,abc,P,den=6,budget=3):
    target=sum(a*w.sum(axis=0) for a,w in zip(abc,Ws))
    Ws=[w*den for w in Ws]
    base=np.concatenate(Ws+[np.eye(3,dtype=np.int64)])
    i,j=np.triu_indices(len(base),1)
    normals=np.cross(base[i],base[j]);normals=normals[np.any(normals!=0,axis=1)]
    normals=normals//np.gcd.reduce(np.abs(normals),axis=1)[:,None]
    first=np.argmax(normals!=0,axis=1)
    normals*=np.sign(normals[np.arange(len(normals)),first])[:,None]
    normals=np.unique(normals,axis=0)
    normals=np.concatenate([np.eye(3,dtype=np.int64),normals])
    tar=target@normals.T
    P1=[support_setup(w,P[len(w),1],normals) for w in Ws]
    def go(L):
        L=sorted(L,key=lambda x:len(x[0]))
        a,b=L[0];c,d=L[1];e,f=L[2]
        for i in range(len(a)):
            lo=tar[:3]-a[i,:3];hi=tar[:3]-b[i,:3]
            mat=np.all(c[:,None,:3]+e[None,:,:3]<=lo,axis=2)&np.all(d[:,None,:3]+f[None,:,:3]>=hi,axis=2)
            ids,jds=np.nonzero(mat)
            if len(ids):
                ok=np.all(c[ids,3:]+e[jds,3:]<=tar[3:]-a[i,3:],axis=1)&np.all(d[ids,3:]+f[jds,3:]>=tar[3:]-b[i,3:],axis=1)
                if ok.any():return True
        return False
    if go(P1):return True
    Pn={(i,r):support_setup(Ws[i],P[len(Ws[i]),r],normals) for i in range(3) for r in range(4)}
    for rs in list(it.permutations((2,1,0)))+list(set(it.permutations((3,0,0)))):
        if go([Pn[i,r] for i,r in enumerate(rs)]):return True
    return False

def check_pair(Ws,abc,P,den=6):
    d=len(Ws[0][0]);target=sum(a*w.sum(axis=0) for a,w in zip(abc,Ws))
    Ws=[w*den for w in Ws]
    base=np.concatenate(Ws+[np.eye(d,dtype=np.int64)])
    if d==2:
        normals=base[:,::-1]*[1,-1]
    else:
        i,j=np.triu_indices(len(base),1)
        normals=np.cross(base[i],base[j])
    normals=normals[np.any(normals!=0,axis=1)]
    normals=np.concatenate([np.eye(d,dtype=np.int64),normals])
    tar=target@normals.T
    L=[[support_setup(w,P[len(w),r],normals) for r in range(d+1)] for w in Ws]
    for r in sorted(range(d+1),key=lambda r:abs(2*r-d)):
        x,y=L[0][r];p,q=L[1][d-r]
        if len(x)>len(p):x,y,p,q=p,q,x,y
        for i in range(len(x)):
            ix=np.flatnonzero(np.all((p[:,:d]<=tar[:d]-x[i,:d])&(q[:,:d]>=tar[:d]-y[i,:d]),axis=1))
            if len(ix):
                ok=np.all((p[ix,d:]<=tar[d:]-x[i,d:])&(q[ix,d:]>=tar[d:]-y[i,d:]),axis=1)
                if ok.any():return True
    return False

if __name__=='__main__':
    seed=int(sys.argv[1]) if len(sys.argv)>1 else 20261203
    trials=int(sys.argv[2]) if len(sys.argv)>2 else 10000
    dim=int(sys.argv[3]) if len(sys.argv)>3 else 3
    c=int(sys.argv[4]) if len(sys.argv)>4 else 3
    assert (dim,c) in [(2,2),(3,2),(3,3)]
    P={(n,r):patterns(n,r) for n in range(3,10) for r in range(dim+1)}
    rng=np.random.default_rng(seed)
    st=time.monotonic()
    for trial in range(trials):
        ns=rng.integers(3,10,c);Ws=[]
        for i,n in enumerate(ns):
            t=trial%7
            if t==0:w=rng.integers(-4,5,(n,dim))
            elif t==1:w=rng.integers(0,8,(n,dim))
            elif t==2:w=np.eye(dim,dtype=np.int64)[rng.integers(0,dim,n)]*rng.integers(1,7,(n,1))
            elif t==3:
                w=rng.integers(-4,5,(n,dim));w[:,i]*=3
            elif t==4:w=np.eye(dim,dtype=np.int64)[rng.integers(0,dim,n)]*rng.integers(-7,8,(n,1))
            elif t==5:
                w=np.eye(dim,dtype=np.int64)[rng.integers(0,dim,n)]*rng.integers(1,100,(n,1));w[:,i]*=3
            else:
                w=rng.integers(-5,6,(n,dim));w[0,i]+=40
            Ws.append(w)
        abc=rng.integers(1,6,c)
        ok=check_three(Ws,abc,P) if c==3 else check_pair(Ws,abc,P)
        if not ok:
            print('COUNTEREXAMPLE',trial,abc.tolist(),[w.tolist() for w in Ws]);break
        if trial%1000==0:print(trial,'seconds',time.monotonic()-st,flush=True)
    else:print('no counterexample',trials,'seconds',time.monotonic()-st,flush=True)
