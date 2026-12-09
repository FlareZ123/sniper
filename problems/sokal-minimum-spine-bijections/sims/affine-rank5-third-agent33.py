"""Exact rank-five third band via finite gap-type polynomial certificates."""
from pathlib import Path
src=Path(__file__).with_name('affine-rank34-third-agent33.py').read_text().split('for rr in (3,4):')[0]
exec(src)
from itertools import combinations
rr=5
X=S.symbols('x:6');Y=S.symbols('y:6')
R,*gens=ring((a,z)+X[:rr-1]+Y[:rr-1],QQ)
@lru_cache(None)
def norm_tail(s,U,W,j):
 vals=[gens[0],gens[1],R.from_expr(U[0]+W[0])]+[R.from_expr(U[i+1]-U[i]) for i in range(s-1)]+[R.from_expr(W[i+1]-W[i]) for i in range(s-1)]
 terms=bterms(s,j); maxima=[max(e[k] for e,c0 in terms) for k in range(len(vals))]
 powers=[[R.one]+[v**n for n in range(1,mx+1)] for v,mx in zip(vals,maxima)]
 out=R.zero
 for e,c0 in terms:
  p0=R.ground_new(QQ.convert(c0))
  for k,n in enumerate(e):
   if n:p0*=powers[k][n]
  out+=p0
 return out
def residual_vand(Z,subset,always):
 left=tuple(i for i in range(len(Z)) if i not in subset)
 out=R.one
 for i,j in combinations(left,2):
  if i in always and j in always:continue
  out*=R.from_expr(Z[j]-Z[i])
 return out
@lru_cache(None)
def bd(A,B,q):
 return S.expand(sum(sign(p)*conv_prod([tuple(bb(A[i]+B[j],k) for k in range(q+1)) for i,j in enumerate(p)],q)[q] for p in permutations(range(len(A)))))
def conv_prod(L,n):
 out=[S.S(1)]+[S.S(0)]*n
 for x in L:out=conv(out,x,n)
 return out
bulk(4)
count=0
for n0 in range(4):
 for ic,(gaps,rows) in enumerate(cases(rr,X)):
  for jc,(gaps2,cols) in enumerate(cases(rr,Y)):
   if jc<ic:continue
   I=tuple(sum(gaps[:i]) for i in range(rr));J=tuple(n0+sum(gaps2[:i]) for i in range(rr));ans=R.zero
   alwaysI=set(range(rr))-{i for i,d in rows};alwaysJ=set(range(rr))-{j for j,d in cols}
   for ri,rd in rows:
    for ci,cd in cols:
     delta=rd+cd
     if delta>2:continue
     U=tuple(I[i] for i in range(rr) if i!=ri);W=tuple(J[j] for j in range(rr) if j!=ci)
     vv=residual_vand(I,(ri,),alwaysI)*residual_vand(J,(ci,),alwaysJ)
     for q in range(3-delta):ans+=(-1)**(ri+ci)*R.from_expr(bb(n0+delta,q))*norm_tail(4,U,W,2-delta-q)*vv
   neg=[(m,c0) for m,c0 in ans.items() if c0<0]
   count+=len(ans);print('k1',n0,ic,jc,len(ans),'neg',len(neg),neg[:2],flush=True)
   assert not neg
   norm_tail.cache_clear()
print('Rank 5 k1 count',count,flush=True)
assert count==1092336
def k2cases(first,X,j):
 base=[((3+X[0],1+X[1],1+X[2]),),((2,1+X[1],1+X[2]),),((1,2+X[1],1+X[2]),),((1,1,1+X[2]),)]
 for (g0,) in base:
  gaps=(first,)+g0; Z=tuple(sum(gaps[:i]) for i in range(rr));sel=[]
  for A in combinations(range(rr),2):
   delta=S.expand(sum(Z[i] for i in A)-Z[0]-Z[1])
   if not delta.is_number:
    assert delta.subs({x:0 for x in X})>j,(first,gaps,A,delta)
    continue
   if delta<=j:sel.append((A,int(delta)))
  yield Z,sel
count=0
for n0,f1,f2,j in ((0,1,1,2),(0,1,2,1),(1,1,1,1)):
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
      ans+=(-1)**(sum(A)+sum(B))*R.from_expr(bd(bdA,bdB,q))*norm_tail(3,U,W,j-delta-q)*vv
   neg=[(m,c0) for m,c0 in ans.items() if c0<0]
   count+=len(ans);print('k2',n0,f1,f2,j,ic,jc,len(ans),'neg',len(neg),neg[:2],flush=True)
   assert not neg
   norm_tail.cache_clear()
print('Rank 5 k2 count',count,flush=True)
assert count==28257
