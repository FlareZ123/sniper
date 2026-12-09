"""Exact symmetric 3-port table for T14 minus one end-cap twin."""
from itertools import product

def bits(x):return tuple((x>>i)&1 for i in range(3))
def ok(b,k,dom):return k>=1+b if dom else b==0 or k==2

def table(dom):
 best={};witness={}
 for p,q,r in product(range(8),repeat=3):
  P,Q,R=map(bits,(p,q,r))
  for a,b,c in product(range(2),range(2),range(3)):
   if not(ok(a,sum(P),dom) and ok(b,sum(Q),dom)):continue
   if c and not ok(1,sum(R),dom):continue
   if c<2 and not ok(0,sum(R),dom):continue
   if not all(ok(Q[i],P[i]+R[i]+b,dom) and ok(R[i],Q[i]+c,dom) for i in range(3)):continue
   w=sum(P)+sum(Q)+sum(R)+a+b+c
   for e in range(8):
    E=bits(e)
    if not all(ok(P[i],a+Q[i]+E[i],dom) for i in range(3)):continue
    key=e,p
    adj=2*w-sum(P)+sum(E)
    if dom:
     assert adj>=15
     if adj==15:
      assert sum(P[i]==E[i]==1 for i in range(3))==1
      assert sum(P[i]==E[i]==0 for i in range(3))==1
    else:assert adj<=15
    if key not in best or (w<best[key] if dom else w>best[key]):
     best[key]=w;witness[key]=(p,q,r,a,b,c)
 return best,witness

if __name__=='__main__':
 C,CW=table(False);D,DW=table(True)
 agg={}
 for e,p in product(range(8),repeat=2):
  i=(e&p).bit_count();j=(p&~e).bit_count();k=(e&~p).bit_count();l=3-i-j-k
  t=C.get((e,p)),D.get((e,p))
  if (i,j,k,l) in agg:assert agg[(i,j,k,l)]==t
  agg[(i,j,k,l)]=t
 for key,v in sorted(agg.items()):print(key,*v)
 print('cycle matching witness',CW[(3,3)])
 assert C[(3,3)]==7
