"""Exact Taylor data for the remaining affine charts, at both square roots of -1."""
from dome_five_cert17 import S,t,cases
for i in [0,1]:
 fs=[e.as_expr() for e,_ in cases[f'{i}-E']]
 a=[S.I,5,-5,S.I] if i==0 else [S.I,S.I,-3,-3]
 vals=[S.expand(f.subs(dict(zip(t,a)))) for f in fs]
 J=S.Matrix([[S.expand(S.diff(f,x).subs(dict(zip(t,a)))) for x in t] for f in fs])
 def pair(z):
  z=S.expand(z)
  r,s=S.re(z),S.im(z)
  assert r.is_Integer and s.is_Integer
  return int(r)%11,int(s)%11
 assert all(pair(z)==(0,0) for z in vals)
 JJ=[[pair(z) for z in row] for row in J.tolist()]
 c=[pair(x/11) for x in vals]
 if i==0:
  assert JJ[0]==[(0,1),(3,5),(0,0),(0,0)]
  assert JJ[1]==[(0,0),(9,0),(9,0),(0,0)]
  assert JJ[2]==[(0,0),(0,0),(8,5),(0,1)]
  assert JJ[5]==[(0,0),(6,0),(0,0),(0,0)]
  assert JJ[6]==[(0,0),(0,0),(10,0),(0,0)]
  assert (c[1],c[5],c[6])==((9,0),(8,2),(5,7))
 else:
  assert all(x==0 for x in vals)
  assert JJ[0]==[(0,0),(0,8),(1,0),(0,0)]
  assert JJ[2]==[(0,8),(0,0),(0,0),(1,0)]
  assert JJ[5]==[(0,0),(0,0),(8,0),(0,0)]
  assert JJ[6]==[(0,0),(0,0),(0,0),(8,0)]
 print('PASS lift',i,'residuals',c,'Jacobian',JJ)
