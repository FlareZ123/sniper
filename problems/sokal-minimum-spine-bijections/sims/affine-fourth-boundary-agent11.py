"""Exact lower boundary certificates for the fourth-highest root band."""
from pathlib import Path
from hashlib import sha1
def pinned(name,sha):
 b=Path(__file__).with_name(name).read_bytes()
 assert sha1(b"blob "+str(len(b)).encode()+b"\0"+b).hexdigest()==sha,name
 return b.decode()
f=pinned('affine-third-all-agent11.py','9a2fe63602274fd452bb690736b511b6e576dcb6')
pinned('affine-third-agent33.py','0e9545837ec97fbef5056646917953c328b89b90')
exec(f.split('counts=[]')[0])
# Shifted, unique non-leading boundary prefix k=1, n0=s.
sc=[]
for expr in single:
 expr=S.cancel(expr);p=mapper((a,z,k,t,r,c),(a,z,w,v),(a,z,S.S(1),4+w,4+w,6+w+v))(expr)
 assert all(co>=0 for co in p.values());sc.append(len(p))
assert sc==[60,60,225],sc
print('Shifted relative-order-two comparisons',sc,flush=True)
exec(f[f.index('# Both unit cuts:'):f.index('cases=[(-1,5+u,w)')])
assert both(-2,S.S(1),4+w)==1350
print('Shifted both-unit comparisons 1350 PASS',flush=True)
expr=S.cancel(lam**3*(R1+z-(2*r-1)*U))
p=mapper((a,z,k,t,r,c),(a,z,w,v),(a,z,S.S(1),5+w,4+w,7+w+v))(expr)
assert len(p)==45 and all(co>=0 for co in p.values())
print('Shifted relative-order-one comparisons 45 PASS',flush=True)
# E_k=E+1, gaps >=2; E_k=E+2, arbitrary gaps; s>=4.
for j,expr in [(1,S.cancel(lam**6*(F0-r*(r+1)*U*(U+3*a+z)))),(2,S.cancel(lam**3*(R1+k*z-(2*r-1)*U)))]:
 cases=[];base=-j-1;cross=6-j if j==1 else 4
 for d in range(base,cross+1):
  cases.extend([(d,S.S(1),max(0,2-d)+w),(d,S.S(2),max(0,-d)+w),(d,3+u,w)])
 cases.append((cross+1+h,1+u,w))
 count=0
 for d,kk,tt in cases:
  ss=2*kk+tt+d;mm=2*kk+tt+(2 if j==1 else 0) if isinstance(d,int) else ss-(3 if j==1 else 4)
  p=mapper((a,z,k,t,r,c),(a,z,u,w,v,h),(a,z,kk,tt,ss,mm+v))(expr)
  assert all(co>=0 for co in p.values()),(j,d,kk,tt)
  count+=len(p)
 assert count=={1:11205,2:1650}[j]
 print('Nonminimizing prefix',j,count,'PASS',flush=True)
# Small shifted ranks: exact signed prefix sum, one consecutive list.
f2=pinned('affine-rank34-third-agent33.py','60b09cad11245b4783fc6dcdc8376c19d13a84e5')
exec(f2.split('for rr in (3,4):')[0])
for rr in (3,4):
 s=rr-1;bulk(s); count=0
 R,*gens=ring((a,z)+Y[:rr-1],QQ)
 @lru_cache(None)
 def tail_coeff(s,U,W,j):
  vals=[gens[0],gens[1],R.from_expr(U[0]+W[0])]+[R.from_expr(U[i+1]-U[i]) for i in range(s-1)]+[R.from_expr(W[i+1]-W[i]) for i in range(s-1)]
  terms=bterms(s,j); maxima=[max(e[k] for e,c0 in terms) for k in range(len(vals))]
  powers=[[R.one]+[v**n for n in range(1,mx+1)] for v,mx in zip(vals,maxima)]
  out=R.zero
  for e,c0 in terms:
   p0=R.ground_new(QQ.convert(c0))
   for k,n in enumerate(e):
    if n:p0*=powers[k][n]
   out+=p0
  for Z in (U,W):
   for i in range(s):
    for k in range(i+1,s):out*=R.from_expr(Z[k]-Z[i])
  return out
 for n0 in (rr-1,rr):
  d=rr+1-n0
  for jc,(gaps2,cols) in enumerate(cases(rr,Y)):
   I=list(range(rr));J=[n0+sum(gaps2[:i]) for i in range(rr)];ans=R.zero
   for ri in range(d+1):
    for ci,cd in cols:
     delta=ri+cd
     if delta>d:continue
     U=tuple(I[i] for i in range(rr) if i!=ri);W=tuple(J[j] for j in range(rr) if j!=ci)
     for q in range(d-delta+1):ans+=(-1)**(ri+ci)*R.from_expr(bb(n0+delta,q))*tail_coeff(s,U,W,d-delta-q)
   assert all(c0>=0 for c0 in ans.values()),(rr,n0,jc)
   count+=len(ans)
 assert count=={3:306,4:2322}[rr]
 print('Small shifted rank',rr,count,'PASS',flush=True)
