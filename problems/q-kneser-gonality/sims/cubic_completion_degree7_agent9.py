"""Exact degree-eight and degree-seven checks for all remaining skew pencils."""
from pathlib import Path
D=Path(__file__).parent
from cubic_completion_screen_agent9 import results, rational_results
import itertools,numpy as np
P=D/"cubic-norm-core-agent9.py"
if not P.exists(): P=D/"cubic_norm_core_agent9.py"
exec(P.read_text().split("for t in range(1,q):")[0])
B=[1,3,9]
def dig(x):return [(x//3**i)%3 for i in range(3)]
def enc(v):return sum(int(x)%3*3**i for i,x in enumerate(v))
def sm(xs):
 r=0
 for x in xs:r=A[r][int(x)]
 return r
def prod(*xs):
 r=1
 for x in xs:r=M[r][int(x)]
 return r
def neg(x):return M[2][int(x)]
def inv(x):return pow(int(x),25)
def matmul(U,V):return [[sm(prod(U[i][k],V[k][j]) for k in range(len(V))) for j in range(len(V[0]))] for i in range(len(U))]
def rank(U,return_inv=False):
 U=[list(map(int,r)) for r in U];n=len(U);m=len(U[0]);r=0
 if return_inv:assert n==m;U=[x+[int(i==j) for j in range(n)] for i,x in enumerate(U)]
 for j in range(m):
  k=next((k for k in range(r,n) if U[k][j]),None)
  if k is None:continue
  U[r],U[k]=U[k],U[r];c=inv(U[r][j]);U[r]=[prod(c,x) for x in U[r]]
  for k in range(n):
   if k!=r and U[k][j]:
    c=neg(U[k][j]);U[k]=[A[x][prod(c,y)] for x,y in zip(U[k],U[r])]
  r+=1
 if return_inv:assert r==n;return [x[n:] for x in U]
 return r
# Polynomial operations in three variables over F27.
zero=(0,0,0)
def pa(f,g):
 r=dict(f)
 for e,c in g.items():r[e]=A[r.get(e,0)][c]
 return {e:c for e,c in r.items() if c}
def ps(f,c):return {e:prod(c,a) for e,a in f.items() if prod(c,a)}
def pm(f,g):
 r={}
 for e,a in f.items():
  for d,b in g.items():
   v=tuple(i+j for i,j in zip(e,d));r[v]=A[r.get(v,0)][prod(a,b)]
 return {e:c for e,c in r.items() if c}
def lin(v):return {tuple(int(j==i) for j in range(3)):int(c) for i,c in enumerate(v) if c}
def det(U):
 r={}
 for p in itertools.permutations(range(3)):
  sign=1 if sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))%2==0 else 2
  r=pa(r,ps(pm(pm(U[0][p[0]],U[1][p[1]]),U[2][p[2]]),sign))
 return r
def adj(U):
 out=[]
 for i in range(3):
  row=[]
  for j in range(3):
   rr=[k for k in range(3) if k!=j];cc=[k for k in range(3) if k!=i]
   r=pa(pm(U[rr[0]][cc[0]],U[rr[1]][cc[1]]),ps(pm(U[rr[0]][cc[1]],U[rr[1]][cc[0]]),2))
   row.append(ps(r,1 if (i+j)%2==0 else 2))
  out.append(row)
 return out
def pmat(U,V):return [[pa_many(pm(U[i][k],V[k][j]) for k in range(len(V))) for j in range(len(V[0]))] for i in range(len(U))]
def pa_many(xs):
 r={}
 for x in xs:r=pa(r,x)
 return r
from itertools import product
from collections import Counter
mon3=[(i,j,3-i-j) for i in range(4) for j in range(4-i)]
normforms={}
for v in product(range(27),repeat=3):
 if not any(v) or next(c for c in v if c)!=1 or all(c<3 for c in v):continue
 f=pm(pm(lin(v),lin([pow(c,3) for c in v])),lin([pow(c,9) for c in v]));assert all(c<3 for c in f.values())
 u=tuple(f.get(e,0) for e in mon3);s=next(c for c in u if c);normforms[tuple(s*c%3 for c in u)]=v
assert len(normforms)==248
W=np.array([np.column_stack([dig(M[b][w]) for w in B]) for b in B])
norm_results={}
for first in [6,9,20]:
 data=results[first];cnt=Counter();keep=[]
 for id in np.flatnonzero(data['kind']==3):
  g=data['g'][id];v=tuple(map(int,g*next(c for c in g if c)%3));r0=normforms[v];r1=[pow(c,3) for c in r0];r2=[pow(c,9) for c in r0]
  normrank=rank([r0,r1,r2]);assert normrank in [2,3]
  if normrank==2:
   # Conjugate lines distinct, so first two independent; add a coordinate basis row.
   last=next([int(i==j) for i in range(3)] for j in range(3) if rank([r0,r1,[int(i==j) for i in range(3)]])==3)
  else:last=r2
  I=rank([r0,r1,last],True);mat=data['mat'][id]
  U=[]
  for i in range(3):
   U.append([])
   for j in range(3):
    cc=[sm(prod(mat[k,i,j],pow(I[k][l],3)) for k in range(3)) for l in range(3)]
    U[-1].append({tuple(3*int(t==l) for t in range(3)):c for l,c in enumerate(cc) if c})
  Wp=[[lin([sm(prod(W[k,i,j],I[k][l]) for k in range(3)) for l in range(3)]) for j in range(3)] for i in range(3)]
  C=pmat(pmat(Wp[1:],adj(U)),[r[:2] for r in Wp]);rows=[]
  allowed=range(3,6) if normrank==3 else range(6,9)
  for k in range(9):
   if k in allowed:continue
   vals=[C[i][j].get((0,k,8-k),0) for i in range(2) for j in range(2)];rows.extend([[dig(c)[m] for c in vals] for m in range(3)])
  rr=rank(rows);cnt[(normrank,rr)]+=1
  if rr<4 and any(all(sum(x*y for x,y in zip(row,b))%3==0 for row in rows) for b in product(range(3),repeat=4) if (b[0]*b[3]-b[1]*b[2])%3):
   keep.append(id);print('survivor',first,'normrank',normrank,'rank',rr,'coeff',data['coeffs'][id].tolist())
 print('first',first,'counts',cnt,'survivors',len(keep),flush=True)
 assert len(keep)=={6:0,9:2,20:8}[first]
 norm_results[first]={key:data[key][keep] for key in data}
for first in [9,20]:
 for idx,coeff in enumerate(norm_results[first]['coeffs']):
  mat=norm_results[first]['mat'][idx]
  g=norm_results[first]['g'][idx];v=tuple(map(int,g*next(c for c in g if c)%3));r0=normforms[v];r1=[pow(c,3) for c in r0];r2=[pow(c,9) for c in r0];I=rank([r0,r1,r2],True)
  Mco=[[[sm(prod(mat[k,i,j],pow(I[k][l],3)) for k in range(3)) for j in range(3)] for i in range(3)] for l in range(3)]
  us=[];vs=[]
  for X in Mco:
   assert rank(X)==1
   i,j=next((i,j) for i in range(3) for j in range(3) if X[i][j]);us.append([X[k][j] for k in range(3)]);vs.append([prod(inv(X[i][j]),X[i][k]) for k in range(3)])
  Ui=rank(list(map(list,zip(*us))),True);Vi=rank(vs,True)
  W=np.array([np.column_stack([dig(M[b][w]) for w in B]) for b in B])
  Wp=[[lin([sm(prod(W[k,i,j],I[k][l]) for k in range(3)) for l in range(3)]) for j in range(3)] for i in range(3)]
  Lm=[r[:2] for r in Wp];J=Wp[1:]
  UiP=[[{zero:c} if c else {} for c in r] for r in Ui];ViP=[[{zero:c} if c else {} for c in r] for r in Vi]
  Pm=pmat(UiP,Lm);Wm=pmat(J,ViP)
  Q=[[[pm(Pm[i][k],Wm[l][j]) for k in range(2) for l in range(2)] for j in range(3)] for i in range(3)]
  # Diagonal restriction, coefficient rows expanded F27 -> F3.
  rows=[]
  for i in range(3):
   for ex in itertools.product(range(3),repeat=3):
    if sum(ex)!=2 or ex[i]:continue
    vals=[p.get(ex,0) for p in Q[i][i]]
    rows.extend([[dig(c)[m] for c in vals] for m in range(3)])
  assert rank(rows)==4
  print('coeff',coeff.tolist(),'diag rank',rank(rows))
  equations=[]
  pairs=list(itertools.combinations_with_replacement(range(4),2))
  for i,j in itertools.combinations(range(3),2):
   prods=[[pm(Q[i][j][k],Q[j][i][l]) for l in range(4)] for k in range(4)]
   for ex in itertools.product(range(5),repeat=3):
    if sum(ex)!=4 or ex[i]>=3 or ex[j]>=3:continue
    vals=[sm([prods[k][l].get(ex,0),prods[l][k].get(ex,0)]) if k!=l else prods[k][k].get(ex,0) for k,l in pairs]
    equations.extend([[dig(c)[m] for c in vals] for m in range(3)])
  assert rank(equations)==10
  print('quadratic coefficient rank 10 PASS')
import sympy as s
import itertools as it
x,y,z=s.symbols('x y z'); vv=[x,y,z]
mon={n:[(i,j,n-i-j) for i in range(n+1) for j in range(n-i+1)] for n in range(10)}
def pol(f):return s.Poly(f,*vv,modulus=3)
def coeff(f,n):return [int(pol(f).coeff_monomial(e))%3 for e in mon[n]]
def rref(U):
 U=np.array(U,dtype=int)%3;n,m=U.shape;r=0;piv=[]
 for j in range(m):
  cand=np.flatnonzero(U[r:,j]);
  if not len(cand):continue
  k=r+cand[0];U[[r,k]]=U[[k,r]];U[r]=U[r]*U[r,j]%3
  for k in range(n):
   if k!=r and U[k,j]:U[k]=(U[k]-U[k,j]*U[r])%3
  piv.append(j);r+=1
 return r,piv,U
def null(U):
 r,piv,R=rref(U);m=R.shape[1];free=[i for i in range(m) if i not in piv];out=np.zeros((len(free),m),dtype=int)
 for i,j in enumerate(free):out[i,j]=1;out[i,piv]=-R[:r,j]%3
 return out
L=s.Matrix([[x,2*z],[y,x+z],[z,y]]);J=s.Matrix([[y,x+z,y+2*z],[z,y,x+z]])
l=x-y+z
def mixed2(A,B):return sum((1 if sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))%2==0 else -1)*sum(A[k,p[k]]*B[(k+1)%3,p[(k+1)%3]]*B[(k+2)%3,p[(k+2)%3]] for k in range(3)) for p in it.permutations(range(3)))
for first in [6,9,20]:
 data=results[first] if first!=20 else rational_results
 ids=np.flatnonzero(data['kind']==4) if first!=20 else range(len(data['kind']))
 for id in ids:
  mat=data['mat'][id];g=sum(int(c)*x**a*y**b*z**d for (a,b,d),c in zip(mon[3],data['g'][id]));E=data['E'][id]
  P=s.Matrix(3,3,lambda i,j:sum(int(mat[k,i,j])*vv[k] for k in range(3)));assert pol(P.det())==pol(g)
  F=P.subs({v:v**3 for v in vv},simultaneous=True)
  Q=np.array([coeff(g*g*x**a*y**b*z**c,8) for a,b,c in mon[2]],dtype=int).T
  r,piv,R=rref(np.concatenate((Q,E),axis=1));assert piv[:6]==list(range(6))
  if r==10:continue
  assert r==9
  rows=R[6:9,6:]
  b=next(b for b in it.product(range(3),repeat=4) if (b[0]*b[3]-b[1]*b[2])%3 and not (rows@b%3).any())
  Bi=s.Matrix(2,2,b).T;Q2=L*Bi*J;const=pol(mixed2(F,Q2)).as_expr()
  A=F.adjugate();cols=[]
  for i,j in it.product(range(3),range(2)):
   W=s.zeros(3,2);W[i,j]=1;cols.append(coeff(s.trace(A*W*J),7))
  for i,j in it.product(range(2),range(3)):
   W=s.zeros(2,3);W[i,j]=1;cols.append(coeff(s.trace(A*L*W),7))
  for a,b,c in mon[4]:cols.append(coeff(g*x**a*y**b*z**c,7))
  X=np.array(cols).T;Y=np.array(coeff(const,7))[:,None]
  r1=rref(X)[0];r2=rref(np.concatenate((X,Y),axis=1))[0];assert r2==r1+1
  print('shared cubic',first,data['coeffs'][id].tolist(),'ranks',r1,r2,'PASS')
data=rational_results
for id in range(len(data['kind'])):
 mat=data['mat'][id];g=sum(int(c)*x**a*y**b*z**c0 for (a,b,c0),c in zip(mon[3],data['g'][id]));E=data['E'][id]
 P=s.Matrix(3,3,lambda i,j:sum(int(mat[k,i,j])*vv[k] for k in range(3)));assert pol(P.det())==pol(g)
 F=P.subs({v:v**3 for v in vv},simultaneous=True);h,rem=pol(g).div(pol(l));assert rem.is_zero;h=h.as_expr();H6=pol(h**3).as_expr()
 # f8 in span of l^3 * arbitrary quintic plus l^2 H6; retrieve kernel and a coefficient A.
 basis8=[l**3*x**a*y**b*z**c for a,b,c in mon[5]]+[l**2*H6];D8=np.array([coeff(f,8) for f in basis8]).T;n=D8.shape[1];rr,piv,R=rref(np.column_stack((D8,E)));assert piv[:n]==list(range(n));rows=R[n:rr,n:];V=null(rows);assert V.shape==(2,4)
 def fromb(b):return s.Matrix(2,2,list(map(int,b))).T
 def quadratic(b):
  Q2=L*fromb(b)*J;fb8=pol(s.trace(F.adjugate()*Q2)).as_expr()
  assert not ((np.array(coeff(fb8,8))-E@b)%3).any()
  coeff8=R[:n,n:]@b%3;assert not ((D8@coeff8-np.array(coeff(fb8,8)))%3).any()
  A=int(coeff8[-1]);h5=sum(int(c)*x**a*y**b*z**d for c,(a,b,d) in zip(coeff8[:-1],mon[5]))
  return np.array(coeff(mixed2(F,Q2)-A*l*l*h5,7),dtype=int)
 # Subtract A l^2 h5; project against allowed l^3 h4 + B l H6 and arbitrary Schur linear term.
 A=F.adjugate();cols=[]
 for i,j in it.product(range(3),range(2)):
  W=s.zeros(3,2);W[i,j]=1;cols.append(coeff(s.trace(A*W*J),7))
 for i,j in it.product(range(2),range(3)):
  W=s.zeros(2,3);W[i,j]=1;cols.append(coeff(s.trace(A*L*W),7))
 for a,b,c in mon[4]:cols.append(coeff(l**3*x**a*y**b*z**c,7))
 cols.append(coeff(l*H6,7));X=np.array(cols,dtype=int).T
 # Projected coefficients s^2,st,t^2.
 a=quadratic(V[0]);c=quadratic(V[1]);b=(quadratic((V[0]+V[1])%3)-a-c)%3;Z=np.column_stack((a,b,c))
 Y=null(X.T)@Z%3;r,piv,R7=rref(Y);assert (r==3) or (r==2 and R7[:r].tolist()==[[1,0,0],[0,1,1]])
 print('separate cubic',id,'degree7 rank',r,'rows',R7[:r].tolist(),'PASS')
print("All 59049 representative skew pencils excluded PASS")
