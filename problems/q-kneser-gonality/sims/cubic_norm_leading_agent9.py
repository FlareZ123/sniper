"""Exact formal norm identities and degree-eight obstruction for two cubic cores."""
import importlib.util
from pathlib import Path
import sympy as s
p=Path(__file__).with_name("cubic-norm-core-agent9.py")
if not p.exists(): p=Path(__file__).with_name("cubic_norm_core_agent9.py")
spec=importlib.util.spec_from_file_location("core",p)
c=importlib.util.module_from_spec(spec);spec.loader.exec_module(c)
x,y,z=s.symbols("x y z"); vv=[x,y,z]; B=[1,3,9]
A,M,pow=c.A,c.M,c.pow
def field_F(co,a,w):
 a3=pow(a,3);ws=pow(w,3);ws2=pow(w,9)
 return A[A[M[M[co[0]][a3]][w]][M[M[pow(co[1],9)][pow(pow(a,9),3)]][ws]]][A[M[M[co[2]][a3]][ws2]][M[M[co[3]][a3]][ws]]]
def lin(fun,outs,ins):
 return s.Matrix(outs,len(ins),lambda i,j: sum(vv[k]*((fun(b,ins[j])//3**i)%3) for k,b in enumerate(B)))
def mod(f,vars=vv):return s.Poly(f,*vars,modulus=3)
def rank(rows):
 a=[[int(c)%3 for c in r] for r in rows]; n=len(a); k=0
 for j in range(len(a[0])):
  i=next((i for i in range(k,n) if a[i][j]),None)
  if i is None:continue
  a[k],a[i]=a[i],a[k];a[k]=[u*a[k][j]%3 for u in a[k]]
  for i in range(n):
   if i!=k and a[i][j]:
    b=a[i][j];a[i]=[(u-b*v)%3 for u,v in zip(a[i],a[k])]
  k+=1
 return k
L=lin(lambda a,w:M[a][w],3,[1,3]);J=lin(lambda a,w:M[a][w],3,B)[1:,:]
for co,images,l,quad,sub in [
 ([1,6,14,10],[1,3,9],x+z,-(x*x+x*y+x*z+y*z+z*z),-z),
 ([1,9,17,6],[1,6,9],x-y-z,x*x-x*z-y*y+y*z+z*z,y+z)]:
 H={}
 for a,b in zip(co,c.basis):
  f=c.kt({e:M[v][a] for e,v in b.items()},3)
  for e,v in f.items(): H[e]=(H.get(e,0)+v)%3
 assert {e:v for e,v in H.items() if v}==c.ln(c.ll(images),4)
 P=lin(lambda b,w:field_F(co,pow(b,9),w),3,B)
 g=mod(P.det())
 assert g==mod(l*quad) and mod(quad.subs(x,sub),[y,z])!=0
 F=P.subs({x:x**3,y:y**3,z:z**3},simultaneous=True)
 C=J*F.adjugate()*L
 C0=[mod(C[i,j].subs(x,sub),[y,z]) for i in range(2) for j in range(2)]
 rows=[[p.coeff_monomial(y**i*z**(8-i)) for p in C0] for i in range(9)]
 assert rank(rows)==4
 print(co,"formal norm identity, leading factor and restriction rank 4 PASS")
