"""Exact checks of the four-slot family, not a proof of structural reduction."""
from itertools import product
from second_order_check49 import evaluate, four

PATTERNS=[j for j in product((0,1),repeat=4) if not(j[0] and j[3])]

def score(r,k,s,J,e,a=1):
    q=r-k;M=r+2;m=sum(J);h=(s,k,k,k-s)
    d=tuple(b+u+q*j for b,u,j in zip((1+e[0],2,2,1+e[1]),h,J))
    return (k*q*(M**a-(k+m)**a)+sum(u*(M**a-v**a) for u,v in zip(h,d))
      +q*sum(j*abs(v**a-(k+m)**a) for j,v in zip(J,d))
      +sum(abs(u**a-v**a) for u,v in zip(d,d[1:]))
      +e[0]*(d[0]**a-1)+e[1]*(d[3]**a-1))

def eventual_one(r,D):
    k=(r+1)//3-1
    if D==3:return score(r,k,k//2,(0,1,1,0),(0,0))
    return score(r,k,(k-1)//2,(0,1,0,1),(0,1))

if __name__=='__main__':
    checks=0
    for r in range(3,8):
      for k in range(2,r):
       for s in range(1,k):
        for J in PATTERNS:
         for e in [(0,0),(0,1),(1,1)]:
          n,E,D,H,B=four(r,k,s,*e)
          E += [(v,e[0]+i) for v in B for i,j in enumerate(J) if j]
          for a in [1,2]:
           got,d,I=evaluate(n,E,a);assert got==D
           assert I==score(r,k,s,J,e,a)
           checks+=1
    print('Exact graph score/diameter checks:',checks)
    # Full parameter enumeration on several finite excesses. The structural
    # theorem is eventual and has no explicit r0; tests do not claim r0.
    for r in [20,30,40,50,60,61,62,80,100,101,102]:
      for D,flags in [(3,[(0,0)]),(4,[(0,1)]),(5,[(0,1),(1,1)])]:
       best=max(score(r,k,s,J,e) for k in range(2,r) for s in range(1,k)
                for J in PATTERNS for e in flags)
       assert best==eventual_one(r,D),(r,D,best,eventual_one(r,D))
    print('Full family optimization checks: 33; all match eventual a=1 formula')
