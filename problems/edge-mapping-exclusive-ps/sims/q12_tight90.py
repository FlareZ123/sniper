"""Additional necessary tight-charge and label-symmetry clauses for closed
q12 one-path projections. Every label permutation preserves the indicated
actual path/cycle components, so the lex leader can be chosen in the host.
"""
from itertools import combinations, product, permutations

def strengthen(q,y,R,D,odd,P,cyc,mixedsets,Res,F,Tag,zeros):
 V=R+(y,);T=q.T;Z=-T
 for v in R:
  vs=tuple(a for a in V if a!=v);ts=[Tag(i,a,v) for i in vs for a in vs if i!=a];zv=[zeros[i,v] for i in vs]
  # Equality in the charge gives exact zero requirement at every vertex.
  d=q.thresholds(ts,7)
  for k in (1,2):q.exact(zv,2-k,q.conj(D[v],d[2*k],-d[2*k+1]))
  for k in (1,2,3):q.exact(zv,3-k,q.conj(-D[v],odd[v],d[2*k],-d[2*k+1]))
  q.exact(zv,0,q.conj(-D[v],-odd[v]))
 q.exact([zeros[i,y] for i in R],0)
 # Common saturated residual leaves of mutually residual unit rows
 # are actual images of their shared mutual edge (A90 q7 bridge).
 for a,b in combinations(R,2):
  mu=q.conj(Res(a,b),Res(b,a))
  for v in R:
   if v not in (a,b):q.add(-mu,D[v],-Res(a,v),-Res(b,v),F(a,b,v))
 # A61/A7 clean-unit high-source mark; all marked recipients saturated.
 marks={}
 for i in R:
  elig=q.conj(D[i],*[-q.conj(D[j],Res(i,j)) for j in V if j!=i]);ms=[]
  for v in R:
   if v==i:continue
   m=q.v(('mark',i,v));marks[i,v]=m;ms.append(m);q.add(-m,elig);q.add(-m,-D[v]);q.add(-m,Res(i,v));high=[]
   for a in V:
    if a in (i,v):continue
    outs=[q.conj(Res(i,b),F(i,a,b)) for b in V if b not in (i,a)]
    high.append(q.conj(Tag(i,a,v),q.thresholds(outs,2)[2]))
   q.min(high,2,m)
  q.exact(ms,1,elig)
 for v in R:q.max([m for (i,w),m in marks.items() if w==v],1)
 # Label orbit: path reversal, pure-cycle rotations, mixed-cycle rotations
 # and interchange of the two full mixed cycles. Do not reflect cycles.
 seq=[D[v] for v in R]+[odd[v] for v in R]
 for rev,cr,order,rot in product((False,True),range(max(1,len(cyc))),tuple(permutations(range(len(mixedsets)))),product(range(5),repeat=len(mixedsets))):
  pi={v:v for v in R}
  if rev:pi.update(zip(P,reversed(P)))
  if cyc:pi.update({v:cyc[(i+cr)%len(cyc)] for i,v in enumerate(cyc)})
  for j,U in enumerate(mixedsets):pi.update({v:mixedsets[order[j]][(i+rot[j])%5] for i,v in enumerate(U)})
  if any(pi[v]!=v for v in R):q.lex(seq,[D[pi[v]] for v in R]+[odd[pi[v]] for v in R])
 return q
