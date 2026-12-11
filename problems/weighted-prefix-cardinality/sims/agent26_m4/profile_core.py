"""Integer profile branching with conditional convolution capacities.
The profile is a necessary relaxation of literal UD, not an equivalence.
Every exclusion uses an exact integer row or a complete exhaustive split.
"""
from profile_p import *
from fractions import Fraction as F

# Profile F[a,b] includes the fixed B=1 base, and the current lower counts.
def star(n,lo):
 p=np.zeros((H+1,A+1),dtype=np.int64);p[0,0]=1
 fac=[(a,1,n[a]) for a in range(1,6) if n[a]]+[(a,b,k) for (a,b),k in zip(T,lo) if k]
 N=sum(k for a,b,k in fac)
 # Absolute bound even on ambiguous factorizations; G^4 below multiplies
 # by at most binom(H+3,3) possible allocations of H factors.
 assert sum(N**i for i in range(H+1))*math.comb(H+3,3)<2**63
 for b in range(1,H+1):
  for aa,bb,k in fac:
   if bb<=b:p[b,aa:]+=k*p[b-bb,:A+1-aa]
 return p

def prod(x,y):
 z=np.zeros_like(x)
 for b in range(H+1):
  for k in range(b+1):
   z[b]+=np.convolve(x[k],y[b-k])[:A+1]
 return z

def mass_rows(n,pressure):
 scale=10**7;M=[];B=[]
 biases=[(F(p,20),F(20-p,20)) for p in range(2,19)]
 for p in [5,8,10,12,13,14,15,16,17]:
  x=F(p,20);y=1/sum(x**k for k in range(11));biases.append((x,y))
 biases.extend((F(p,d),F(y,10**9)) for (p,d),y in zip([(2,5),(1,2),(11,20),(3,5),(5,8),(2,3),(7,10),(3,4),(4,5)],pressure))
 for x,y in biases:
  fixed=sum(n[a]*x**a*y for a in range(1,6));assert fixed<=1
  M.append([int(scale*x**a*y**b) for a,b in T]);B.append(int(scale*(1-fixed)))
 return np.asarray(M,dtype=np.int64),np.asarray(B,dtype=np.int64)

def get(k,lines,capslines):
 vals=list(map(int,lines[k].split()));cut=vals.index(0);base=vals[:cut];n=[0]*6
 for w in base:
  aa,b=info(w);assert b==1;n[aa]+=1
 c=list(map(int,capslines[k].split()));assert c[0]==k and c[1+len(T)]==0
 counts=c[1:1+len(T)];pressure=c[2+len(T):11+len(T)];assert c[11+len(T)]==0;caps=np.array(c[12+len(T):],dtype=np.int64).reshape(H+1,A+1)
 target=g(J,S)-sum(score(*info(w)) for w in base)
 return tuple(n),caps,counts,pressure,target
