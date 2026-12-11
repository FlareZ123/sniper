import sympy as S,itertools
from ideal_cert17 import certify_membership
from functools import lru_cache
A=[S.Matrix(v) for v in [(-10,0,0),(0,20,10),(10,0,0),(0,-20,10)]]
M=[S.Matrix(v) for v in [(-5,10,5),(5,10,5),(5,-10,5),(-5,-10,5)]]
U=[S.Matrix(v) for v in [(30,0,-10),(-30,0,-10),(-30,8,6),(30,8,6)]]
V=[S.Matrix(v) for v in [(15,-10,15),(-15,-10,15),(15,6,17),(-15,6,17)]]
G=S.diag(1,3,3)
dot=lambda a,b:(a.T*G*b)[0]
t=S.symbols('t:4')
d=[1+x*x for x in t]
N=[U[i]*(1-t[i]**2)+2*V[i]*t[i] for i in range(4)]
@lru_cache(None)
def D(i,j):
 if i>j:return D(j,i)
 if i==j:return 0
 if i<4 and j<4:return dot(A[i]-A[j],A[i]-A[j])
 if i<4:
  j-=4;a=A[i]-M[j]
  return S.expand((dot(a,a)+1200)*d[j]-2*dot(a,N[j]))
 i-=4;j-=4;a=M[i]-M[j]
 return S.expand((dot(a,a)+2400)*d[i]*d[j]+2*dot(a,N[i])*d[j]-2*dot(a,N[j])*d[i]-2*dot(N[i],N[j]))
@lru_cache(None)
def F(i,j):
 k,l=i-4,j-4
 f=S.Poly(D(i,j)-1600*d[k]*d[l],t)
 return f.primitive()[1].as_expr()

def poly(expr,ds):return (S.Poly(expr,t).primitive()[1],tuple(ds))
def unit(i,j):
 ds=[0]*4;ds[i-4]=ds[j-4]=2
 return poly(F(i,j),ds)

def wheel(anchors,allowdeg=True):
 a,b,c,e=anchors
 h=lambda i:1 if i<4 else d[i-4]
 X=D(a,c);Y=D(b,e);H=h(a)*h(c);J=h(b)*h(e)
 # wheel identities scaled by 100: (6400-X)(6400-Y)=10240000
 f=S.expand((6400*H-X)*(6400*J-Y)-10240000*H*J)
 if allowdeg: f=S.expand(X*Y*f)
 ds=[0]*4
 for i in anchors:
  if i>=4:ds[i-4]=4 if allowdeg else 2
 return poly(f,ds)

def gram(anchors):
 h=lambda i:1 if i<4 else d[i-4]
 mat=S.Matrix([[3200*h(i)*h(j)-D(i,j) for j in anchors] for i in anchors]);
 # use direct permutation expansion
 expr=0
 for perm in itertools.permutations(range(4)):
  sig=(-1)**sum(perm[i]>perm[j] for i in range(4) for j in range(i+1,4))
  expr+=sig*S.prod(mat[i,perm[i]] for i in range(4))
 ds=[0]*4
 for i in anchors:
  if i>=4:ds[i-4]=4
 return poly(S.expand(expr),ds)

def cosphere(i):
 mat=[]
 for j in range(4):
  L=(M[j]-A[i])*d[j]+N[j]
  # 2 L dot (E-Ai) = D(Ai,Bj), all denominator-cleared
  mat.append([2*L[0],6*L[1],6*L[2],D(i,4+j)])
 expr=0
 for perm in itertools.permutations(range(4)):
  sig=(-1)**sum(perm[i]>perm[j] for i in range(4) for j in range(i+1,4))
  expr+=sig*S.prod(mat[i][perm[i]] for i in range(4))
 return poly(S.expand(expr),[2]*4)
cases={'cone':[unit(4+i,4+(i+1)%4) for i in range(4)]+[wheel([4,5,6,7])]}
for i in [0,1]:
 P=[4+(i+j)%4 for j in range(4)]
 common=[unit(P[j],P[j+1]) for j in range(3)]
 cases[f'{i}-fan']=common+[unit(P[1],P[3]),wheel([i,P[0],P[1],P[3]])]
 cases[f'{i}-E']=common+[cosphere(i)]+[gram(anchor) for anchor in itertools.combinations([i]+P,4)]


if __name__=='__main__':
 for name,eqns in cases.items():
  p=11 if name.endswith('-E') else 7
  print('CASE',name,'mod',p,flush=True)
  total=[0,0]
  for mask in range(16):
   vs=[v for i,v in enumerate(t) if not (mask>>i)&1]
   ps=[]
   for e,ds in eqns:
    assert all(e.degree(v)<=b for v,b in zip(t,ds))
    terms={tuple(x[i] for i in range(4) if not (mask>>i)&1):c for x,c in e.terms() if all(x[i]==ds[i] for i in range(4) if (mask>>i)&1)}
    if not vs:ps.append(int(terms.get((),0))%p)
    else:ps.append(S.Poly.from_dict(terms,vs,modulus=p))
   if not vs:
    assert any(ps)
    continue
   ts=[S.Integer(1)]
   if mask==0 and name=='0-E':ts=[t[3]**2+1,t[0]-t[3],t[1]-5,t[2]+5]
   if mask==0 and name=='1-E':ts=[t[1]**2+1,t[0]-t[1],t[2]+3,t[3]+3]
   targets=[S.Poly(v,*vs,modulus=p) for v in ts]
   a,b=certify_membership(ps,targets,vs,p)
   total[0]+=a;total[1]+=b
   print(' chart',mask,'verified',a,'critical pairs',b,flush=True)
  print('PASS',name,total,flush=True)
