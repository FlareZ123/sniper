"""Edge-type leverage and cut-layer relaxation."""
from fractions import Fraction as F
from itertools import combinations_with_replacement

def extend(rows,obj,const,lo,hi,types,q,h,p,s,P,lower_share,C,BETA,M,RHO,LAM,root_const,X,Y,n,t):
 nv=len(lo)
 def add(d,b,name):rows.append(({i:F(x) for i,x in d.items() if x},F(b),name))
 def eq(d,b,name):add(d,b,name+' +');add({i:-x for i,x in d.items()},-b,name+' -')
 def var(U,L=0):
  nonlocal nv
  i=nv;nv+=1;lo.append(F(L));hi.append(F(U));return i
 sizes=[s,q-s] if s else [q]
 pairs=[]; E={};V={};Z={};res={};ll={};uu={}
 for a,b in combinations_with_replacement(types,2):
  ia,pa,ca=a;ib,pb,cb=b
  if ia==ib and (pa==ca or pb==cb):continue
  if ia!=ib and (ca==0 or cb==0):continue
  R=1-F(1,max(5,pa))-F(1,max(5,pb));x=lower_share(pa);y=lower_share(pb)
  L=(x+y-2*x*y)/(1-x*y)
  # Number of common neighbors for adjacent vertices, within the same shore
  # and globally. Distinct paths of length two have resistance <=2.
  common=max(0,pa+pb-q)
  if ia==ib:common=max(common,pa-ca+pb-cb-sizes[ia])
  # h-1 edge-disjoint alternative paths, each of length <=q-1.
  G=max(F(common,2),F(h-1,q-1))
  U=1/(1+R*G)
  if L>U: # no such edge can exist; exact interval contradiction
   continue
  key=(a,b);pairs.append(key);res[key]=R;ll[key]=L;uu[key]=U
  E[key]=var(q*(q-1)//2);V[key]=var(q-1)
  add({V[key]:1,E[key]:-U},0,f'edge leverage upper {key}')
  add({V[key]:-1,E[key]:L},0,f'edge leverage lower {key}')
  for r in range(h,7):
   # Every cut separating endpoints contains direct edge plus all 2-paths.
   if common>=r:continue
   z=Z[key,r]=var(q-1)
   add({z:1,V[key]:-1},0,f'edge selected {key},{r}')
   if (key,r-1) in Z:add({Z[key,r-1]:1,z:-1},0,f'edge cumulative {key},{r}')
 for a in types:
  ia,pa,ca=a
  for cross,count in ((False,pa-ca),(True,ca)):
   co={E[key]:key.count(a) for key in pairs if a in key and (key[0][0]!=key[1][0])==cross}
   eq({**co,X[a]:-count},0,f'edge degree {a},{cross}')
  # Tree degree =1 at a leaf and >=2 at a nonleaf; <=p at any vertex.
  co={V[key]:key.count(a) for key in pairs if a in key}
  add({**{j:-v for j,v in co.items()},X[a]:2,Y[a]:-1},0,f'tree degree lower {a}')
  add({**co,X[a]:-pa,Y[a]:pa-1},0,f'tree degree upper {a}')
  for r in range(max(h,pa),7):
   co={Z[key,r]:-key.count(a) for key in pairs if a in key and (key,r) in Z}
   add({**co,Y[a]:1},0,f'leaf inclusion {a},{r}')
 eq({v:1 for v in V.values()},q-1,'total tree leverage')
 for r in range(h,7):
  eq({n(r):1,**{v:-1 for (key,rr),v in Z.items() if rr==r}},0,f'layer count {r}')
  cr=C/F(r*(r+1))
  eq({t(r):1,**{v:-cr*res[key] for (key,rr),v in Z.items() if rr==r}},0,f'layer resistance {r}')
 # Chord upper bound for w^2 on its certified interval [L,U].
 direct={0:-1,1:-LAM,**{t(r):1 for r in range(h,7)}}
 for key in pairs:
  R=res[key];L=ll[key];U=uu[key];Q=F(1,2)-F(5,18)*R
  direct[V[key]]=Q*(L+U)+BETA*R
  direct[E[key]]=-Q*L*U
 direct_const=-RHO*q+root_const+M
 # Maximize the smaller of the two independently valid upper bounds.
 lower=lambda co,k:k+sum(x*(lo[j] if x>0 else hi[j]) for j,x in co.items())
 upper=lambda co,k:k+sum(x*(hi[j] if x>0 else lo[j]) for j,x in co.items())
 v=var(min(upper(obj,const),upper(direct,direct_const)),min(lower(obj,const),lower(direct,direct_const)))
 add({v:1,**{j:-x for j,x in obj.items()}},const,'old upper')
 add({v:1,**{j:-x for j,x in direct.items()}},direct_const,'edge upper')
 return rows,{v:F(1)},F(0),lo,hi,types
