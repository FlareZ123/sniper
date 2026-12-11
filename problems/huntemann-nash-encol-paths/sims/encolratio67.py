"""Numerical PF variance and exact alternating-count checks for distance games."""
from itertools import product
import numpy as np
import scipy.linalg as la
from collections import defaultdict

def automaton(S,D):
    S,D=set(S),set(D);k=max(S|D|{1})
    def ok(w):
        return all(not(w[i] and w[j] and (j-i in (S if w[i]==w[j] else D))) for i in range(len(w)) for j in range(i+1,len(w)))
    states=[w for w in product(range(3),repeat=k) if ok(w)]
    index={w:i for i,w in enumerate(states)}
    edges=[]
    for i,w in enumerate(states):
        for c in range(3):
            if ok(w+(c,)):
                edges.append((i,index[(w+(c,))[1:]], (0,1,-1)[c]))
    return len(states),index[(0,)*k],edges

def variance(N,edges):
    A=np.zeros((N,N));M=np.zeros((N,N));B=np.zeros((N,N))
    for i,j,d in edges:A[i,j]+=1;M[i,j]+=d;B[i,j]+=d*d
    eig,vl,vr=la.eig(A,left=True,right=True)
    t=np.argmax(eig.real);l=vl[:,t].real;r=vr[:,t].real;lam=eig[t].real
    r*=np.sign(r[0]);l*=np.sign(l[0]);pi=l*r/(l@r)
    P=A*r[None,:]/r[:,None]/lam; W=M*r[None,:]/r[:,None]/lam
    m=W.sum(axis=1)
    h=la.solve(np.eye(N)-P+np.ones((N,1))*pi[None,:],m)
    assert abs(pi@m)<1e-10
    sig2=sum(pi[i]*r[j]/r[i]/lam*(d+h[j]-h[i])**2 for i,j,d in edges)
    assert sig2>0
    return lam,sig2

def ratios(N,start,edges,lengths):
    dist=[defaultdict(int) for _ in range(N)];dist[start][0]=1
    out=[]
    for n in range(1,max(lengths)+1):
        nxt=[defaultdict(int) for _ in range(N)]
        for i,j,d in edges:
            for k,v in dist[i].items():nxt[j][k+d]+=v
        dist=nxt
        if n in lengths:
            balanced=sum(sum(d.get(c,0) for c in (-1,0,1)) for d in dist)
            total=sum(sum(d.values()) for d in dist)
            out.append((n,balanced/total))
    return out

def main():
    for name,S,D in [('Col',{1},set()),('EnCol2',{1,2},set()),('EnCol3',{1,2,3},set()),('Snort',set(),{1}),('EnSnort2',set(),{1,2}),('Cis',{1},{1}),('Cis2',{2},{2}),('mixed',{1,3},{2})]:
        N,start,edges=automaton(S,D);lam,sig2=variance(N,edges)
        constant=3/np.sqrt(2*np.pi*sig2)
        r=ratios(N,start,edges,[30,60,120,240])
        scaled=[(n,v*np.sqrt(n)) for n,v in r]
        print(name,'states',N,'lambda',lam,'sigma2',sig2,'constant',constant,'scaled',scaled,flush=True)
        assert abs(scaled[-1][1]/constant-1)<0.10
if __name__=='__main__':main()
