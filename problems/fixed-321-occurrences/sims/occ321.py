"""Bounded-defect arc scan for exact 321 occurrence generating functions.
Variable z is C(x); x=(z-1)/z**2. No external dependencies.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product, permutations, combinations
from math import comb
import time,sys
EMPTY=-1

def add(p,q,scale=1):
 for e,c in q.items():
  p[e]=p.get(e,0)+scale*c
  if not p[e]:del p[e]
 return p

def mul(p,q):
 t=defaultdict(int)
 for e,c in p.items():
  for f,d in q.items():t[e+f]+=c*d
 return {e:c for e,c in t.items() if c}

@lru_cache(None)
def zp(k,shift=0):
 return {i+shift:comb(k,i)*(-1)**(k-i) for i in range(k+1)}
@lru_cache(None)
def Xpow(k):return zp(k,-2*k)
@lru_cache(None)
def green(a,b):
 p=dict(zp(a+b,1))
 for m in range(1,min(a,b)+1):add(p,zp(a+b-2*m,2))
 return p

def advance(Q):return tuple(v+1 if v>=0 else v for v in Q)
def open_options(Q):
 yield Q+(EMPTY,)
 if Q:yield Q+(0,)

def close_options(Q):
 for i,d in enumerate(Q):
  if d<0 and i==0:yield Q[1:],0
  elif d>=0 and i>0:yield Q[:i]+Q[i+1:],i*(i+d)

def active(A,B):return any(v>=0 for Q in (A,B) for v in Q)
def allowed(A,B,c,R):
 if len(A)!=len(B):raise AssertionError((A,B))
 if A and (A[0]>=0 or B[0]>=0):return False
 return c+sum(v+2 for Q in (A,B) for v in Q if v>=0)<=R

def moves(A,B):
 h=len(A);assert len(B)==h
 AA=advance(A);BB=advance(B)
 # upward step
 for U,L in product(open_options(AA),open_options(BB)):yield U,L,0,False
 if h:
  # down and horizontal steps (both closures, or closure then opening)
  for (U,c),(L,d) in product(close_options(AA),close_options(BB)):yield U,L,c+d,False
  for U,c in close_options(AA):
   for UU in open_options(U):yield UU,BB,c,False
  for L,c in close_options(BB):
   for LL in open_options(L):yield AA,LL,c,False
 # fixed point
 yield AA,BB,h*h,True

def clusters(R,progress=False):
 """K[c][a,b,length] counts minimal overlapping-interval clusters."""
 K=[Counter() for _ in range(R+1)]
 for a in range(1,R+1):
  Q=(EMPTY,)*a;states={(Q,Q,0):1}
  for l in range(1,R+1):
   nexts=defaultdict(int)
   for (A,B,c),mult in states.items():
    prev=active(A,B)
    for U,L,d,fixed in moves(A,B):
     cc=c+d;now=active(U,L)
     if not (prev or now or (fixed and d>0)):continue
     if not allowed(U,L,cc,R):continue
     if not now:
      assert cc>0 and l<=cc and len(U)>0
      K[cc][a,len(U),l]+=mult
     else:nexts[U,L,cc]+=mult
   states=nexts
   if progress:print('a',a,'l',l,'states',len(states),'clusters',sum(len(k) for k in K),flush=True)
   if not states:break
 return K

def polynomials(R,K=None):
 if K is None:K=clusters(R)
 A=[defaultdict(dict) for _ in range(R+1)]
 for j in range(1,R+1):
  for (b,c,l),mult in K[j].items():add(A[j][b,c],Xpow(l),mult)
 T=[[green(a,0) for a in range(R+1)]]
 for r in range(1,R+1):
  V=[{} for _ in range(R+1)]
  W=defaultdict(dict)
  for j in range(1,r+1):
   for (b,c),p in A[j].items():add(W[b],mul(p,T[r-j][c]))
  for a in range(R+1):
   for b,p in W.items():add(V[a],mul(green(a,b),p))
  T.append(V)
 return [T[r][0] for r in range(R+1)]

def gb(n,k):return 0 if k<0 else comb(n,k) if n>=0 else (-1)**k*comb(k-n-1,k)
def coefC(d,n):
 if not n:return 1
 z=d*gb(2*n+d-1,n-1);assert z%n==0
 return z//n

def coef(p,n):return sum(c*coefC(d,n) for d,c in p.items())

def test(P,nmax=8):
 R=len(P)-1
 for n in range(nmax+1):
  h=Counter(sum(p[i]>p[j]>p[k] for i,j,k in combinations(range(n),3)) for p in permutations(range(n)))
  assert all(coef(P[r],n)==h[r] for r in range(R+1)),(n,[coef(p,n) for p in P],[h[r] for r in range(R+1)])
  print('n',n,'counts',[h[r] for r in range(R+1)],flush=True)

if __name__=='__main__':
 R=int(sys.argv[1]) if len(sys.argv)>1 else 6
 t=time.time();K=clusters(R,'--progress' in sys.argv);print('cluster counts computed',round(time.time()-t,2),flush=True)
 for r in range(1,R+1):print('r',r,'K terms',len(K[r]),'multiplicity',sum(K[r].values()),flush=True)
 P=polynomials(R,K)
 for r,p in enumerate(P):
  print('r',r,'exponents',min(p),max(p),'edge coefficients',p[min(p)],p[max(p)],'expected',1-r,2*r+1,'first counts',[coef(p,n) for n in range(3,10)],flush=True)
 if '--test' in sys.argv:test(P)
