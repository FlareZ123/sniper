"""Standard-library replay of finite phase checker vs literal SP."""
from ctypes import CDLL, POINTER, c_int
from pathlib import Path
from itertools import combinations
from random import Random
lib=CDLL(str(Path(__file__).with_name('libphase.so')))
lib.udphase.argtypes=[POINTER(c_int),c_int,c_int,c_int];lib.udphase.restype=c_int

def enc(w):return int('1'+w.translate(str.maketrans('ab','01')),2)
def words(a,b):
 for pos in combinations(range(a+b),a):
  w=['b']*(a+b)
  for p in pos:w[p]='a'
  yield ''.join(w)
def sp(C):
 seen=set();queue=[]
 def push(u,v):
  if u.startswith(v):r=u[len(v):]
  elif v.startswith(u):r=v[len(u):]
  else:return True
  if not r:return False
  if r not in seen:seen.add(r);queue.append(r)
  return True
 if any(not push(u,v) for u,v in combinations(C,2)):return False
 for r in queue:
  if any(not push(r,u) for u in C):return False
 return True

def masks(m):return [d for d in range(1<<m) if not d&1 and all((d>>k&1)==(d>>(m-k)&1) for k in range(1,m))]
def phase(C,m):
 W=[enc(w) for w in C if 'a' in w];A=(c_int*len(W))(*W)
 return any(lib.udphase(A,len(W),m,D) for D in masks(m))
if __name__=='__main__':
 rng=Random(55);pool=[w for a in range(1,6) for b in range(1,6) for w in words(a,b)];N=0
 for m in range(2,6):
  for t in range(2000):
   C=['b'*m]+rng.sample(pool,rng.randrange(1,15));assert phase(C,m)==sp(C),(m,C);N+=1
 print('phase mask / literal UD equivalence tests',N)
