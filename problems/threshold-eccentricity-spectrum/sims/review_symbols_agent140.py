#!/usr/bin/env python3
"""Independent exact core-polynomial test for A89's min-rule symbol theorem."""
from math import comb
def add(*ps):
 a=[0]*max(map(len,ps))
 for p in ps:
  for i,v in enumerate(p): a[i]+=v
 return a
def scale(p,k):return [k*v for v in p]
def shift(p):return [0]+p
def core(word):
 p=[1];q=[0]
 for b in word:
  w=2*b;op,oq=p,q
  p=add(shift(op),scale(oq,-w*w))
  q=add(op,shift(oq),scale(oq,2*w))
 return p,q
def border(p,q,t):return add(shift(p),scale(p,1-t),scale(q,-t))
def tc(p,k,x):return sum(a*comb(i,k)*x**(i-k) for i,a in enumerate(p) if i>=k)
def order(p,x):
 for k in range(len(p)):
  if tc(p,k,x):return k
 return len(p)
def runs(w):
 out=[]
 for b in w:
  if not out or out[-1][0]!=b:out.append([b,1])
  else:out[-1][1]+=1
 return out
def main():
 count=0;exc=0
 for q in range(2,14):
  for mask in range(1<<(q-2)):
   w=(0,)+tuple((mask>>i)&1 for i in range(q-2))+(1,)
   rr=runs(w);r=len(rr)//2;S=w.count(0);D=w.count(1)
   s0,d0,df=rr[0][1],rr[1][1],rr[-1][1];delta=int(s0==1)
   R=(d0+1 if delta else (s0-1)*d0)
   for i in range(2,len(rr),2):R*=rr[i][1]*rr[i+1][1]
   P,Q=core(w);k=D-r+delta
   assert order(P,-2)==k
   assert tc(P,k,-2)==(-2)**S*2**(r-delta)*R
   assert order(P,0)==S-r
   for t in (1,2,3,4,5,8):
    B=border(P,Q,t);eps=int((t,df) in ((3,3),(4,2)))
    assert order(B,0)==S-r+eps,(w,t,'0')
    assert order(B,-2)==k,(w,t,'-2')
    assert tc(B,0,-1)*(-1)**(S+1)>0,(w,t,'sign')
    assert 2*tc(B,k,-2)==-(t+2)*tc(P,k,-2),(w,t,'endpoint')
    count+=1;exc+=eps
 print('PASS',count,'literal P/Q/B exact cases q<=13; exceptional cases',exc)
if __name__=='__main__':main()
