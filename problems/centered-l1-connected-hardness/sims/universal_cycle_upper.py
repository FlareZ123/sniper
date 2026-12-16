from make_cycle_certificates import model,solve
from fractions import Fraction as F
from collections import defaultdict
from math import comb
import json
from pathlib import Path

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c

def polys(P,N,heavy={1,2,4,5}):
 def ab(S):return [sum((S>>i)&1 for i in range(6) if i not in heavy),sum((S>>i)&1 for i in heavy)]
 def cut(S):return sum(((S>>i)&1)!=((S>>((i+1)%6))&1) for i in range(6))
 p,q=ab(P),ab(N);cp,cn=cut(P),cut(N)
 A=mul([2,4],mul(p,q));B=mul([0,1,1],[cp*q[i]+cn*p[i] for i in range(2)])
 R=[A[i]-B[i] for i in range(4)]
 shifted=[sum(R[i]*comb(i,j) for i in range(j,4)) for j in range(4)]
 return R,shifted

def universal():
 pairs=[];certpolys=[]
 for rank,P,N,_ in model(6,F(2),vertices_only=True):
  poly,shifted=polys(P,N)
  if min(shifted)>=0:pairs.append((rank,P,N));certpolys.append(shifted)
 lookup={};w=[];up=defaultdict(list);edges=[]
 for i,(_,P,N) in enumerate(pairs):
  for j in range(i+1,len(pairs)):
   _,Q,R=pairs[j]
   if P&Q==P and N&R==N:flip=0
   elif P&R==P and N&Q==N:flip=1
   else:continue
   lookup[i,j]=len(w);edges.append((i,j));w.append(flip);up[i].append(j)
 rows=[]
 for i in range(len(pairs)):
  for j in up[i]:
   for k in up[j]:
    if (i,k) not in lookup:continue
    a,b,c=lookup[i,j],lookup[j,k],lookup[i,k]
    assert not(w[a]^w[b]^w[c]);rows.append({a:1,b:1,c:-1})
 print('universal',len(pairs),len(edges),len(rows),flush=True)
 lift,cert=solve(rows,w)
 print('index>=2',not lift,'obstruction terms',len(cert['combination']) if not lift else None,flush=True)
 if not lift:
  out={'weights':['1','r','r','1','r','r'],'valid_integer_r_min':1,'upper_bound':'(2*r+1)/(r*(r+1))','vertices':pairs,'polynomials_in_r_minus_1':certpolys,'edges':len(edges),'triangles':len(rows),'obstruction':cert}
  path=Path(__file__).with_name('cycles_4rplus2_upper_certificate.json');path.write_text(json.dumps(out,separators=(',',':'))+'\n');print(path,'bytes',path.stat().st_size,flush=True)

if __name__=='__main__':universal()
