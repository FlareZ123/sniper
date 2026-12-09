"""Exact overlap-count moments for the 50-column narrow correction class.
Dependencies: Python 3.10+, numpy, sympy. All arrays are int64 at n<=12;
rref and nullspaces are exact rational. No sampling or numerical eigenvalues.
"""
import itertools as it, math, functools as ft
import numpy as np
import sympy as sp

P=(3,3,1,0); S=(3,3,0,1); U=(3,3,0,0)
E=(3,0,1,1); LA=(3,1,1,0); LB=(3,2,1,0); RA=(3,2,0,1); RB=(3,1,0,1); EP=(2,0,1,1)
M1=(3,1,0,0); M2=(3,2,0,0); M3=(2,1,0,0)
ps={k:list(it.permutations(range(k))) for k in (2,3)}
inds={k:{p:i for i,p in enumerate(ps[k])} for k in ps}
def typ(a):
    return inds[len(a)][tuple(sum(y<x for y in a) for x in a)]
@ft.lru_cache(None)
def joint(t1,t2):
    k,ma,la,ra=t1;l,mb,lb,rb=t2
    ans={}
    for r in range(max(k,l),k+l+1):
        for a in it.combinations(range(r),k):
            for b in it.combinations(range(r),l):
                if len(set(a)|set(b))!=r:continue
                forced=set();valid=True
                for t,p in [(t1,a),(t2,b)]:
                    _,m,left,right=t
                    if left:
                        if p[0]!=0:valid=False;break
                        forced.add(0)
                    if right:
                        if p[-1]!=r-1:valid=False;break
                        forced.add(r)
                    for i in range(len(p)-1):
                        if m>>i&1:
                            if p[i+1]!=p[i]+1:valid=False;break
                            forced.add(p[i]+1)
                    if not valid:break
                if not valid:continue
                f=r+1-len(forced)
                arr=ans.setdefault((r,f),np.zeros((math.factorial(k),math.factorial(l)),np.int64))
                for perm in it.permutations(range(r)):
                    arr[typ([perm[i] for i in a]),typ([perm[i] for i in b])]+=720//math.factorial(r)
    return ans
def choices(n,r,f):
    if n<r:return 0
    if f==0:return int(n==r)
    return math.comb(n-r+f-1,f-1)
def mat(n,t1,t2):
    return sum((choices(n,r,f)*a for (r,f),a in joint(t1,t2).items()),start=np.zeros((math.factorial(t1[0]),math.factorial(t2[0])),np.int64))
def single(n,t):
    k,mask,left,right=t
    return choices(n,k,k+1-mask.bit_count()-left-right)*720//math.factorial(k)
groups=[P,S,U,E,LA,LB,RA,RB,EP,M1,M2,M3]
starts=np.cumsum([0]+[math.factorial(t[0]) for t in groups])
C=np.zeros((starts[-1],51),np.int64)
for i in range(50):C[i,i]=1
for j in range(6):C[j,12+j]=-1;C[6+j,12+j]=-1
C[starts[9]+inds[3][(2,1,0)],50]=1
C[starts[9]+inds[3][(2,0,1)],50]=1
C[starts[10]+inds[3][(0,2,1)],50]=1
C[starts[11]+inds[2][(1,0)],50]=1
def moment(n):
    v=np.concatenate([np.full(math.factorial(t[0]),single(n,t),dtype=np.int64) for t in groups])@C
    A=np.zeros((starts[-1],starts[-1]),np.int64)
    for i,t1 in enumerate(groups):
        for j in range(i,len(groups)):
            t2=groups[j]; a=mat(n,t1,t2)
            A[starts[i]:starts[i+1],starts[j]:starts[j+1]]=a
            A[starts[j]:starts[j+1],starts[i]:starts[i+1]]=a.T
    return v,C.T@A@C
def features(w):
    n=len(w); v=np.zeros(51,dtype=np.int64)
    def add(off,*idx):v[off+typ([w[i] for i in idx])]+=1
    add(0,0,1,2);add(6,n-3,n-2,n-1)
    for j in range(1,n-3):add(12,j,j+1,j+2)
    for j in range(1,n-1):add(18,0,j,n-1)
    for j in range(2,n):add(24,0,1,j);add(30,0,j-1,j)
    for j in range(n-2):add(36,j,n-2,n-1);add(42,j,j+1,n-1)
    add(48,0,n-1)
    for i in range(n-1):
        if w[i]>w[i+1]:
            v[50]+=1+sum(w[j]<w[i] for j in range(i+2,n))+sum(w[j]<w[i+1] for j in range(i))
    return v
def null(A):
    R,piv=A.rref(simplify=False)
    free=[j for j in range(A.cols) if j not in piv]
    N=sp.zeros(A.cols,len(free))
    for i,j in enumerate(free):
        N[j,i]=1
        for k,l in enumerate(piv):N[l,i]=-R[k,j]
    return N,piv,free
def main():
    vs=[];As=[]
    for n in range(4,13):
        v,A=moment(n);vs.append(v);As.append(A)
        assert v[50]==720*n*(n-1)//4
        assert 720*A[50,50]-v[50]**2==720**2*n*(n-1)*(2*n+5)//72
        if n<=7:
            W=np.array([features(w) for w in it.permutations(range(n))]);N=len(W)
            assert np.array_equal(v*N,720*W.sum(axis=0))
            assert np.array_equal(A*N,720*(W.T@W))
        print('moment n',n,'ok',flush=True)
    V=np.array(vs);A=np.array(As)
    W=np.array([features(w) for n in (4,5) for w in it.permutations(range(n))])
    rows=[];p=[]
    for r in W[:,:50]:
        r=r.copy()
        for i,s in zip(p,rows):r-=r[i]*s
        if not np.any(r):continue
        k=next(i for i,x in enumerate(r) if abs(x)==1)
        r*=r[k];p.append(k);rows.append(r)
    assert p==[0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30]
    print('rank34 pivots',p)
    assert np.all(V[0,p]%120==0) and np.all((V[1,p]-V[0,p])%120==0)
    B=sp.Matrix(np.stack([V[0,p]//120,(V[1,p]-V[0,p])//120]))
    N,piv,free=null(B)
    assert piv==(0,8) and all(x.q==1 for x in N)
    Ms=A[3:7][:,p][:,:,p];bs=A[3:7][:,p,50]
    D=lambda x,i: sum((-1)**(i-j)*math.comb(i,j)*x[j] for j in range(i+1))
    Q=N.T*sp.Matrix(D(Ms,2))*N;b=N.T*sp.Matrix(D(bs,2))
    assert N.T*sp.Matrix(D(bs,3))==sp.zeros(32,1)
    assert b==sp.Matrix([0,0,0,0,0,0,0,0,0,0,-48,24,-48,-48,-48,0,60,48,36,60,-24,24,72,-48,60,0,-36,24,24,-36,24,-48])
    assert math.gcd(*map(int,b))==12
    K,kp,kf=null(Q);assert len(kp)==15 and all(x.q==1 for x in K)
    J=N*K;Q1=J.T*sp.Matrix(D(Ms,1))*J
    L,lp,lf=null(Q1);assert len(lp)==6
    assert (L.T*J.T*sp.Matrix(Ms[0])*J*L).rank()==11
    print('mean-zero rank32, macro rank15, fluctuation rank6, bounded rank11')
    print('b2=',list(b),'gcd12; macro-norm squared multiple 1/60 if Mahonian')
    # Return exact matrices for subsequent shell enumeration.
    return p,N,Q,b,K,V,A
if __name__=='__main__':main()
