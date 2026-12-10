import profile6 as P
from profile6 import C,turan
import argparse,sys
class Model(P.Model):
 def __init__(self,n,r,q):
  super().__init__(n,r,q);q=self.q;m=self.m;N=self.N;sk=self.sk
  def add(b,*terms):self.add(tuple(sum(c*v[i] for c,v in terms) for i in range(N)),b)
  for s in range(2,r):
   for j in range(n-s+2):
    a=s*(2*j+1)-n;b=j*(j+1);c=s*s-1
    add(-a*C(r,s)+b*C(r,s-1)+c*C(r,s+1),(a,self.co(s)),(-b,self.co(s-1)),(-c,self.co(s+1)))
  for k in range(r):
   cap=min(q,r-k)
   def link(s):return tuple(C(h,k)*int(t==s) for t,h in sk)
   for s in range(2,cap+1):
    for j in range(m-s+2):
     a=s*(2*j+1)-m;b=j*(j+1);c=s*s-1
     add(0,(a,link(s)),(-b,link(s-1)),(-c,link(s+1)))
  self.rows=list(dict.fromkeys(self.rows))
 def fix_edges(self,e):
  v=self.cl(2);self.add(v,e);self.add(tuple(-x for x in v),-e)
  if e==turan(self.m,self.q,2):
   for s in range(3,self.q+1):
    z=turan(self.m,self.q,s);v=self.cl(s);self.add(v,z);self.add(tuple(-x for x in v),-z)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('r',type=int);p.add_argument('q',type=int);p.add_argument('--edges',type=int);p.add_argument('--maxnodes',type=int,default=30000);a=p.parse_args();M=Model(a.n,a.r,a.q)
 if a.edges is not None:M.fix_edges(a.edges)
 print('model7',M.N,len(M.rows),len(M.groups),flush=True);sys.exit(not P.solve(M,a.maxnodes))
