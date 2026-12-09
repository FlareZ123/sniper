"""Exact ports, base-four approximation, determinants and inverse identities.
The manuscript proves the unbounded spectral and crossover estimates analytically.
"""
import sympy as sp
from random import Random
E=[(0,3),(0,5),(1,2),(1,4),(1,6),(2,4),(2,6),(3,5),(3,6),(4,5),(4,6),(5,6)]
PLUS=[(0,1),(0,4),(1,4),(2,4),(2,5),(2,6),(3,4),(3,5)]
def matrix(n,edges):
 B=sp.eye(n)
 for i,j in edges:B[i,j]=B[j,i]=2
 return B
B=matrix(7,E);K=B.inv();o=sp.ones(7,1)
v=lambda I:sp.Matrix([int(i in I) for i in range(7)])
ports=[((1,3,4),(1,3,4,5)),((1,6),(1,3,4,5)),((1,),(1,3,4,5)),((1,2,3,4),(1,3,4,5)),((0,4,6),(0,3,4,6)),((0,3),(1,3,4,5))]
bs=[-1,6,-5,-6,-7,-8]
for A,(u,w) in enumerate(ports,1):
 u,w=v(u),v(w);assert (u.dot(K*u),o.dot(K*u),w.dot(K*w),u.dot(K*w),o.dot(K*w))==(-A,bs[A-1],0,-1,0)
seed=v((2,4,5,6));assert seed.dot(K*seed)==0 and o.dot(K*seed)==4 and B.det()==1 and 7-o.dot(K*o)==16
C=matrix(7,PLUS);assert C.det()==1 and 7-o.dot(C.inv()*o)==8
C5=matrix(5,[(i,(i+1)%5) for i in range(5)]);assert C5.det()==125 and 5-sp.ones(5,1).dot(C5.inv()*sp.ones(5,1))==4
h=4;t=16
for _ in range(3): t+=16+4*h*h-4*h;h*=2
assert h==32 and t==1296

def D(h,A):return 16+4*A*h*h+4*bs[A-1]*h

def choose(T):
 assert T%8==0 and T>=t+D(h,1)
 hs=[];lo=[t];hi=[t]
 while hi[-1]<T:
  x=h<<len(hs);hs.append(x);lo.append(lo[-1]+D(x,1));hi.append(hi[-1]+D(x,6))
 k=len(hs);assert lo[k]<=T
 ds=[];x=T
 for j in range(k-1,0,-1):
  for A in range(1,7):
   y=x-D(hs[j],A)
   if lo[j]<=y<=hi[j]:ds.append(A);x=y;break
  else:raise AssertionError((T,j,x))
 A=max(A for A in range(1,7) if t+D(h,A)<=x);ds.append(A);x-=t+D(h,A);assert 0<=x<=4992 and x%8==0
 ds=ds[::-1];assert t+sum(D(h<<j,A) for j,A in enumerate(ds))+x==T
 return ds,x

def target(n):
 cycle=(n%8==5);T=n-5 if cycle else 8*((n+3)//8)
 ds,res=choose(T);m=7*(4+len(ds)+res//8)+5*cycle
 assert m<n
 delta=n-1-T-4*cycle
 expect=0 if n%4==1 else 2 if n%4==3 else 1 if n%8 in (0,2) else 3
 assert abs(delta)==expect
 return ds,res,cycle,m

for n in range(10000,30000):target(n)
for k in range(4,101):
 for m in range(8):target(10**k+m)
print('all-order digit checks:',20000+97*8)

def exact_chain(ds):
 G=B;Z=K;w=seed;h=4;t=16;outs=[K*seed];ins=[None];alph=[0]
 for A in ds:
  u,vo=map(v,ports[A-1]);z=Z*w;b=K*u;alpha=-A
  G=G.row_join(2*w*u.T).col_join((2*u*w.T).row_join(B))
  Z=(Z+4*alpha*z*z.T).row_join(-2*z*b.T).col_join((-2*b*z.T).row_join(K))
  w=sp.zeros(len(w),1).col_join(vo)
  t+=D(h,A);h*=2;outs.append(K*vo);ins.append(b);alph.append(alpha)
  assert Z*G==sp.eye(G.rows)
  assert w.dot(Z*w)==0 and sp.ones(G.rows,1).dot(Z*w)==h
  assert G.rows-sp.ones(G.rows,1).dot(Z*sp.ones(G.rows,1))==t
 # Check the displayed block expansion, then the rank-one completion algebra.
 L=len(outs);gamma=sum(alph[j]*4**(j+1) for j in range(1,L))
 V=sp.Matrix.vstack(*[a*sp.Rational(1,2**(j+1)) for j,a in enumerate(outs)])
 W=sp.Matrix.vstack(sp.zeros(7,1),*[2**(j+1)*(-ins[j]-sum(alph[q]*sp.Rational(4)**(q-j) for q in range(1,j+1))*outs[j]) for j in range(1,L)])
 E0=Z-gamma*V*V.T-V*W.T-W*V.T
 for i in range(L):
  for j in range(i+1,L):
   assert E0[7*i:7*i+7,7*j:7*j+7]==-W[7*i:7*i+7,:]*V[7*j:7*j+7,:].T
 assert Z==gamma*(V+W/gamma)*(V+W/gamma).T+E0-W*W.T/gamma

rng=Random(41)
for ds in [[1],[1,1,1],[1,2,3,4,5,6],[6]*8]+[[rng.randrange(1,7) for _ in range(7)] for _ in range(4)]:exact_chain(ds)
print('exact inverse and rank-one expansion: 8 chains passed')
