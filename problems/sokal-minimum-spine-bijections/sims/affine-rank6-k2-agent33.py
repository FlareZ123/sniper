"""Exact rank-six size-two third-band boundary certificate."""
from pathlib import Path
exec(Path(__file__).with_name('affine-rank5-third-agent33.py').read_text().split('bulk(4)')[0])
rr=6
R,*gens=ring((a,z)+X[:rr-1]+Y[:rr-1],QQ)
def k2cases(first,X,j):
 base=[((3+X[0],1+X[1],1+X[2]),),((2,1+X[1],1+X[2]),),((1,2+X[1],1+X[2]),),((1,1,1+X[2]),)]
 for (g0,) in base:
  gaps=(first,)+g0+(1+X[3],);Z=tuple(sum(gaps[:i]) for i in range(rr));sel=[]
  for A in combinations(range(rr),2):
   delta=S.expand(sum(Z[i] for i in A)-Z[0]-Z[1])
   if not delta.is_number:
    assert delta.subs({x:0 for x in X})>j,(first,gaps,A,delta)
    continue
   if delta<=j:sel.append((A,int(delta)))
  yield Z,sel
count=0
for n0,f1,f2,j in ((0,1,1,2),(0,1,2,2),(1,1,1,2),(0,1,3,1),(0,2,2,1),(1,1,2,1),(2,1,1,1)):
 for ic,(I,rows) in enumerate(k2cases(f1,X,j)):
  for jc,(J0,cols) in enumerate(k2cases(f2,Y,j)):
   if f1==f2 and jc<ic:continue
   J=tuple(n0+t for t in J0);ans=R.zero
   alwaysI=set(range(rr))-set(i for A,d0 in rows for i in A);alwaysJ=set(range(rr))-set(i for A,d0 in cols for i in A)
   for A,rd in rows:
    for B,cd in cols:
     delta=rd+cd
     if delta>j:continue
     U=tuple(I[i] for i in range(rr) if i not in A);W=tuple(J[i] for i in range(rr) if i not in B)
     vv=residual_vand(I,A,alwaysI)*residual_vand(J,B,alwaysJ)
     bdA=tuple(int(I[i]) for i in A);bdB=tuple(int(J[i]) for i in B)
     for q in range(j-delta+1):
      ans+=(-1)**(sum(A)+sum(B))*R.from_expr(bd(bdA,bdB,q))*norm_tail(4,U,W,j-delta-q)*vv
   neg=[(m,c0) for m,c0 in ans.items() if c0<0]
   count+=len(ans);print('k2',n0,f1,f2,j,ic,jc,len(ans),'neg',len(neg),neg[:2],flush=True)
   assert not neg
   norm_tail.cache_clear()
print('Rank 6 k2 count',count,flush=True)
assert count==1279760
