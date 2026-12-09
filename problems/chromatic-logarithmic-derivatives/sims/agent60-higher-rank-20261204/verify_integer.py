from zero_search import compile_graph
from math import comb,gcd
from fractions import Fraction
import json,sys

def verify(data,a,b):
 E=[tuple(e) for e in data['edges']];ls=data['lengths'];n=max(max(e) for e in E)+1
 G=[set() for _ in range(n)]
 for u,v in E:G[u].add(v);G[v].add(u)
 calc,EE,width,ngate=compile_graph(G);lookup=dict(zip(E,ls));ls=[lookup[e] for e in EE]
 vals=[(0,1,0,0),(1,-a,-1,0),(0,-1,0,0)]
 for ell in ls:
  d=max(0,ell-1);z=[0,0,0]
  for k in range(ell):
   c=comb(ell,k+1);z[0]+=c*a**k*b**(d-k)
   if k:z[1]+=k*c*a**(k-1)*b**(d-k)
   if k>1:z[2]+=k*(k-1)*c*a**(k-2)*b**(d-k)
  vals.append((d,*z))
 for op,l,r in calc.circuit:
  da,x0,x1,x2=vals[l];db,y0,y1,y2=vals[r]
  if op:
   vals.append((da+db,x0*y0,x1*y0+x0*y1,x2*y0+2*x1*y1+x0*y2))
  else:
   d=max(da,db);sc=b**(d-da);tc=b**(d-db)
   vals.append((d,sc*x0+tc*y0,sc*x1+tc*y1,sc*x2+tc*y2))
 d,v0,v1,v2=vals[-1];delta=v0*v2-v1*v1
 result={'a':a,'b':b,'degree_bound':d,'f0':v0,'f1':v1,'f2':v2,'determinant':delta,'positive':delta>0,'curvature':str(Fraction(b*b*delta,v0*v0)),'decimal':float(Fraction(b*b*delta,v0*v0)),'width':width,'gates':ngate}
 return result
if __name__=='__main__':
 data=json.load(open(sys.argv[1]));a,b=map(int,sys.argv[2:4]);print(json.dumps(verify(data,a,b)))
