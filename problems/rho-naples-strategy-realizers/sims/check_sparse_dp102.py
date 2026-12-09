from itertools import product
from functools import lru_cache
from math import comb

def count_sparse(m,rho):
    n=len(rho); js=[i for i,r in enumerate(rho) if r]; k=len(js)
    L=tuple(b-a-1 for a,b in zip([-1]+js,js+[n]))
    total=0
    for A in product(range(1,m+1),repeat=k):
      for H in product(*(range(a+1) for a in A)):
        B=tuple(h if h>=max(1,a-rho[j]) else a for a,h,j in zip(A,H,js))
        for V in product(*(range(-h,j+1-h) for h,j in zip(H,js))):
          def allowed(t,C):
            d=-t
            for s in range(k):
                d+=C[s]
                if t<=A[s] and (d<V[s] or (t<H[s] and d==V[s]) or (t==H[s] and d!=V[s])): return False
                d+=int(B[s]<=t)
            return d+C[-1]>=n-m
          if not allowed(0,(0,)*(k+1)): continue
          @lru_cache(None)
          def step(t,C):
            if t==m: return int(C==L)
            ans=0
            for D in product(*(range(c,l+1) for c,l in zip(C,L))):
              if allowed(t+1,D):
                w=1
                for c,d,l in zip(C,D,L): w*=comb(l-c,d-c)
                ans+=w*step(t+1,D)
            return ans
          total+=step(0,(0,)*(k+1))
    return total

def literal(m,a,r):
    free=set(range(1,m+1))
    for x,b in zip(a,r):
      p=next((v for v in range(x,max(1,x-b)-1,-1) if v in free),None)
      if p is None: p=next((v for v in range(x+1,m+1) if v in free),None)
      if p is None: return False
      free.remove(p)
    return True
if __name__=='__main__':
  cases=0
  for m in range(1,6):
    for n in range(1,m+1):
      for rho in product(*(range(i) for i in range(1,n+1))):
        if sum(r>0 for r in rho)>2:continue
        actual=sum(literal(m,a,rho) for a in product(range(1,m+1),repeat=n))
        c=count_sparse(m,rho)
        assert c==actual,(m,rho,c,actual)
        cases+=1
      print(m,n,cases,flush=True)
