"""Exact all-difference checks for ternary Golay cocode/dual and binary octads."""
import itertools as it
import numpy as np
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import maximum_bipartite_matching

def polyrem(f,g,p):
 f=list(f)
 for i in range(len(f)-1,len(g)-2,-1):
  a=f[i]%p
  for j,b in enumerate(g): f[i-len(g)+1+j]=(f[i-len(g)+1+j]-a*b)%p
 return f[:len(g)-1]

def check_pair(A,t,full=True):
 n=len(A); S=A[0]; T=A[t]
 X=np.flatnonzero(S&~T);Y=np.flatnonzero(T&~S)
 X=X[X!=t];Y=Y[Y!=0];assert len(X)==len(Y)
 H=A[np.ix_(X,Y)]
 if full: assert H.sum(1).min(initial=len(Y))>0 if len(X) else True
 l=H.any(axis=1);r=H.any(axis=0)
 if full: assert l.all() and r.all()
 assert l.sum()==r.sum()
 match=maximum_bipartite_matching(csr_matrix(H[l][:,r]),perm_type='column')
 assert len(match)==l.sum() and (match>=0).all() and len(set(match))==len(match)
 assert H[l][:,r][np.arange(len(match)),match].all()
 return len(match),len(X)-len(match)

def graph_check(A,k,lam,mu,full=True,complement_bound=False):
 n=len(A);assert np.array_equal(A,A.T) and not A.diagonal().any()
 assert (A.sum(1)==k).all()
 row0=A[0];counts=A.astype(np.int64)@row0.astype(np.int64)
 assert np.array_equal(counts,np.where(np.arange(n)==0,k,np.where(row0,lam,mu)))
 if complement_bound:
  for e in (0,1):
   m=k-lam-1 if e else k-mu
   assert 2*(m-mu+e)>=m
  print(n,k,"complement Hall from degree bound")
 for G in ([A] if complement_bound else [A,~A&~np.eye(n,dtype=bool)]):
  stats={True:[0,0,0],False:[0,0,0]}
  for t in range(1,n):
   a,b=check_pair(G,t,full=False)
   if full: assert b==0
   stats[bool(G[0,t])][0]+=1;stats[bool(G[0,t])][1]+=a;stats[bool(G[0,t])][2]+=b
  print(n,int(G[0].sum()),stats)

def ternary():
 p=3;n=243;D=5
 g=next([*c,1] for c in it.product(range(p),repeat=D) if c[0] and not any(polyrem([2]+[0]*10+[1],[*c,1],p)))
 print('ternary cyclic generator',g)
 # each nonzero codeword generated from g and coefficients of degree <=5
 words=np.array([np.convolve(g,a)%3 for a in it.product(range(3),repeat=6)])
 w=(words!=0).sum(1);assert w.min()==0 and sorted(w)[1]==5
 powers=3**np.arange(D,dtype=np.int64)
 V=np.arange(n)[:,None]//powers%3
 S=np.zeros(n,dtype=bool)
 for i in range(11):
  h=np.array(polyrem([0]*i+[1]+[0]*(10-i),g,3));S[h@powers]=S[(-h%3)@powers]=True
 assert S.sum()==22 and not S[0]
 diff=((V[:,None,:]-V[None,:,:])%3)@powers
 graph_check(S[diff],22,1,2,full=True)
 # character eigenvalues: 1 for dot product zero, conjugate roots pair to -1.
 zero=(V@V[S].T%3==0).sum(1)
 twice_eigen=3*zero-22
 Dset=twice_eigen==-10
 assert Dset.sum()==110 and set(twice_eigen)=={44,8,-10}
 graph_check(Dset[diff],110,37,60,full=True)

def binary():
 g=sum(1<<i for i in [0,1,5,6,7,9,11]);words=[]
 for a in range(4096):
  word=0
  for i in range(12):
   if a>>i&1:word^=g<<i
  word|=(word.bit_count()%2)<<23
  words.append(word)
 assert len(set(words))==4096 and min(w.bit_count() for w in words if w)==8
 allones=(1<<24)-1;assert allones in words
 # Quotient by allones: choose representatives with 24th bit zero.
 reps=np.array(sorted(w for w in words if w>>23==0),dtype=np.int64)
 assert len(reps)==2048 and reps[0]==0
 S=np.array([w.bit_count() in (8,16) for w in map(int,reps)])
 assert S.sum()==759
 # code is linear; XOR representatives remains a representative.
 index={int(w):i for i,w in enumerate(reps)}
 # Fast direct adjacency based on membership in octad or complement.
 wt=np.zeros(1<<23,dtype=np.uint8)
 for i in range(1,24):
  size=min(1<<i,len(wt));half=size//2
  wt[half:size]=wt[:half]+1
 diff=reps[:,None]^reps[None,:]
 A=(wt[diff]==8)|(wt[diff]==16)
 assert np.array_equal(A[0],S)
 graph_check(A,759,310,264,full=True)
if __name__=='__main__':
 ternary();binary()
