"""Exact rank-three matching certificate: 2.Suz on F3^12.
ATLAS 2SuzG1-f3r12B0.g1/g2, each displayed matrix times Z(3)=2.
Requires numpy; all operations are exact integers.
"""
import numpy as np
from math import isqrt
P,D=3,12
N=P**D
A=np.array([[2,1,2,1,0,0,2,2,1,0,1,0],[2,2,1,2,2,2,2,0,1,2,2,0],[0,1,0,1,0,2,2,1,1,0,2,0],[0,0,2,2,2,0,0,2,0,0,0,1],[1,1,1,0,1,0,2,0,0,2,2,1],[1,2,0,0,2,1,0,0,1,2,0,2],[1,1,0,1,1,2,0,1,2,2,1,1],[0,2,1,0,2,2,2,2,1,1,0,0],[0,1,2,1,1,0,0,2,1,1,2,1],[2,0,1,1,1,2,1,2,0,2,1,0],[0,2,1,1,1,1,1,2,0,0,0,2],[1,1,1,2,2,1,0,2,2,0,1,2]],dtype=np.int64)*2%P
B=np.array([[0,0,2,0,0,0,0,0,0,0,0,0],[2,2,1,0,0,0,0,0,0,0,0,0],[1,0,1,0,0,0,0,0,0,0,0,0],[0,0,0,0,2,0,0,0,0,0,0,0],[2,1,2,1,1,0,0,0,0,0,0,0],[0,0,0,0,0,0,2,0,0,0,0,0],[0,0,0,0,0,0,0,0,2,0,0,0],[0,0,0,0,0,0,0,0,0,2,0,0],[0,0,0,0,0,2,0,0,0,0,0,0],[0,0,0,0,0,2,2,1,2,1,0,0],[0,2,2,1,2,1,2,2,0,1,2,0],[0,2,2,1,2,0,1,0,2,0,0,2]],dtype=np.int64)*2%P
Q=65521
assert Q>65520 and all(Q%i for i in range(2,isqrt(Q)+1))
w=next(pow(g,(Q-1)//3,Q) for g in range(2,Q) if pow(g,(Q-1)//3,Q)!=1)
assert w!=1 and pow(w,3,Q)==1

def transform(vec,w):
    arr=vec.astype(np.int64,copy=True)
    w2=w*w%Q
    for stride in (3**i for i in range(D)):
        view=arr.reshape(-1,3,stride)
        a,b,c=(view[:,j,:].copy() for j in range(3))
        view[:,0,:]=(a+b+c)%Q
        view[:,1,:]=(a+w*b+w2*c)%Q
        view[:,2,:]=(a+w2*b+w*c)%Q
    return arr

def convolution(transformed_a,b):
    ans=transform(transformed_a*transform(b,w)%Q,pow(w,-1,Q))
    return ans*pow(N,-1,Q)%Q

def orbit(seed,perms):
    seen=np.zeros(N,dtype=bool);seen[seed]=True
    frontier=np.array([seed])
    while frontier.size:
        frontier=np.unique(np.concatenate([g[frontier] for g in perms]))
        frontier=frontier[~seen[frontier]]
        seen[frontier]=True
    return seen

def main():
    powers=np.array([3**i for i in range(D)],dtype=np.int64)
    vectors=np.arange(N,dtype=np.int64)[:,None]//powers%3
    perms=[((vectors@mat)%3)@powers for mat in (A,B)]
    for perm in perms: assert np.unique(perm).size==N and perm[0]==0
    first=orbit(1,perms)
    t2=int(np.flatnonzero(~first & (np.arange(N)!=0))[0]);second=orbit(t2,perms)
    assert not np.any(first&second) and not first[0] and not second[0]
    assert sorted([int(first.sum()),int(second.sum())])==[65520,465920]
    S=first if first.sum()==65520 else second
    neg=(-vectors%3)@powers
    assert np.array_equal(S,S[neg])
    tS=transform(S,w)
    n,k,lam,mu=N,65520,8559,8010
    counts=convolution(tS,S)
    expected=np.where(S,lam,mu);expected[0]=k
    assert np.array_equal(counts,expected)
    print('orbit sizes',first.sum(),second.sum(),'all',N,'SRG intersection counts exact')
    for e in (1,0):
        t=int(np.flatnonzero(S if e else (~S & (np.arange(N)!=0)))[0])
        St=S[((vectors-vectors[t])%3)@powers]
        X=S&~St;Y=St&~S;X[t]=False;Y[0]=False
        m=k-lam-1 if e else k-mu
        assert X.sum()==Y.sum()==m
        cross=convolution(tS,Y)[X]
        d=int(cross.min());assert cross.max()<=m
        # All quantities exact; shifted spectral criterion, no square roots.
        K=2*k-lam+mu; Bspec=(lam-mu)**2+4*(k-mu)
        slack=K*K*(d+1)*(m-d)-Bspec*(n-d-1)*(n-m+d)
        assert 2*d>=m or slack>0
        # Complement exchanges X,Y; maximum original cross degree gives minimum complement.
        dbar=m-int(cross.max());kb=n-k-1;lb=n-2*k+mu-2;mb=n-2*k+lam
        Kb=2*kb-lb+mb;Bb=(lb-mb)**2+4*(kb-mb)
        slackbar=Kb*Kb*(dbar+1)*(m-dbar)-Bb*(n-dbar-1)*(n-m+dbar)
        assert 2*dbar>=m or slackbar>0
        print('edge',e,'t',t,'m',m,'cross min/max',d,int(cross.max()),'spectral slack',slack,'complement min',dbar)
    print('PASS: both graphs, every pair, full exclusive matching')
if __name__=='__main__':main()
