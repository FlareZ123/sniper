import sympy as S,itertools
t=S.symbols('t:4')

def check(p,name,A):
 Q=lambda v:sum(a*b*b for a,b in zip([3,1,3],v))%p
 dot=lambda u,v:sum(a*b*c for a,b,c in zip([3,1,3],u,v))%p
 add=lambda u,v:tuple((a+b)%p for a,b in zip(u,v))
 sub=lambda u,v:tuple((a-b)%p for a,b in zip(u,v))
 mul=lambda a,v:tuple(a*b%p for b in v)
 assert all(Q(sub(A[i],A[(i+1)%4]))==16%p for i in range(4))
 M=[];U=[];V=[]
 pts=list(itertools.product(range(p),repeat=3))
 for i in range(4):
  e=sub(A[i],A[(i+1)%4]);M.append(mul(pow(2,-1,p),add(A[i],A[(i+1)%4])))
  u=next((v for v in pts if dot(v,e)==0 and Q(v)==12%p),None)
  if u is None:return None
  v=next((v for v in pts if dot(v,e)==0 and Q(v)==12%p and dot(u,v)==0),None)
  if v is None:return None
  U.append(u);V.append(v)
 # basis independent: norm12 nonzero and orthog
 d=[1+x*x for x in t]
 N=[tuple(U[i][j]*(1-t[i]**2)+2*V[i][j]*t[i] for j in range(3)) for i in range(4)]
 DP=lambda u,v:sum(a*b*c for a,b,c in zip([3,1,3],u,v))
 F={}
 for i,j in [(0,1),(1,2),(2,3),(0,3),(0,2),(1,3)]:
  a=sub(M[i],M[j]);g=(Q(a)+8)*d[i]*d[j]+2*DP(a,N[i])*d[j]-2*DP(a,N[j])*d[i]-2*DP(N[i],N[j])
  F[i,j]=S.Poly(g,t[i],t[j],modulus=p).as_expr()
 R=S.Poly(S.resultant(F[0,1],F[1,2],t[1]),t[0],t[2],modulus=p).as_expr();T=S.Poly(S.resultant(F[0,3],F[2,3],t[3]),t[0],t[2],modulus=p).as_expr()
 def calc(diag):
  i,j=diag
  if i==0:rt,st=R,T
  else:
   rt=S.Poly(S.resultant(F[0,1],F[0,3],t[0]),t[1],t[3],modulus=p).as_expr();st=S.Poly(S.resultant(F[1,2],F[2,3],t[2]),t[1],t[3],modulus=p).as_expr()
  # actual degrees in all forms must be nominal in eliminated variable
  if S.degree(F[diag],t[j])!=2 or S.degree(rt,t[j])!=4 or S.degree(st,t[j])!=4:return False, 'degree drop'
  a=S.Poly(S.resultant(F[diag],rt,t[j]),t[i],modulus=p);b=S.Poly(S.resultant(F[diag],st,t[j]),t[i],modulus=p)
  ok=S.gcd(a,b).degree()==0 and (a.degree()==16 or b.degree()==16)
  if ok:
   g,h,c=S.gcdex(a,b);assert c.as_expr()==1
   assert g*a+h*b==S.Poly(1,t[i],modulus=p)
   print('  diag',diag,'A',[int(a.nth(k))%p for k in range(17)],'B',[int(b.nth(k))%p for k in range(17)],flush=True)
   print('  Bezout',[int(g.nth(k))%p for k in range(g.degree()+1)],[int(h.nth(k))%p for k in range(h.degree()+1)],flush=True)
  return ok, (S.gcd(a,b).degree(),a.degree(),b.degree())
 if any(S.degree(f,t[i])!=2 or S.degree(f,t[j])!=2 for (i,j),f in F.items()):return None
 c1=calc((0,2));c2=calc((1,3))
 print(p,name,c1,c2,'A',A,'M',M,'U',U,'V',V,flush=True)
 return c1[0] and c2[0]

assert check(7,'longaxis',[(0,6,2),(2,0,1),(0,6,0),(5,0,1)])
assert check(7,'shortaxis',[(0,1,0),(6,0,2),(0,6,0),(5,0,1)])
