#!/usr/bin/env python3
"""Agent97: exact rational polynomial certificates closing the E/F loci.
Run with SymPy 1.14.0. No floating point, sampling, or subset enumeration.
"""
import critical_singular_linear_agent97 as m
import sympy as sp
K,w,u,z=m.K,m.w,m.u,m.z
W,U,Z=sp.symbols('w u z')
Q=2*W*W-9*W+13
Q4=2*W*W-11*W+21;Q4s=2*W*W-7*W+21
Q5=2*W*W-13*W+29;Q5s=2*W*W-9*W+33
L=2*W**3+3*W**2-54*W+73
N=2*W**8-11*W**7-27*W**6+285*W**5-519*W**4-69*W**3+739*W**2-877*W+1053
L2=2*W**3-9*W**2+12*W-73

def express(x): return x.as_expr() if hasattr(x,'as_expr') else sp.sympify(x)
def monic(x): return sp.Poly(express(x),W).monic().as_expr()
def factorlist(x): return sp.factor_list(express(x))
def checkunits(x,allowed=(),extra=()):
 c,fs=factorlist(x)
 assert c != 0
 assert all(p<17 for p in sp.factorint(abs(int(sp.numer(c))))) and all(p<17 for p in sp.factorint(abs(int(sp.denom(c))))), (c,x)
 units=set(monic(q) for q in allowed)|set(monic(q) for q in extra)
 for q,k in fs: assert monic(q) in units,(q,x)
def unitratio(x,allowed,extra=()):
 n,d=sp.fraction(sp.cancel(express(x)));checkunits(n,allowed,extra);checkunits(d,allowed,extra)
def units(locus,bmin=5):
 if locus=='E':
  b=(1+2*W-W*W)/2;a=b+W;wminus=[1,2,3,5]
 else:
  b=(16-W*W-3*W)/6;a=b+W;wminus=[1,2,4,5,7,8]
 n=a+b
 return [W]+[W-i for i in wminus]+[W+i for i in range(1,9)]+[a+i for i in range(-5,6)]+[b+i for i in range(1-bmin,7)]+[n+i for i in range(-9,1)]

def Einit(t):
 m.b=(1+2*w-w*w)/2;m.a=m.b+w;a,b=m.a,m.b
 B2=b*(b*b-1)*t*t/6-b*(b-1)*w*w*t*t/2
 C=[[K.zero,K.zero],[K.zero,b*w*t,B2+u],[K.one]]
 for j in (1,2):unitratio(m.solve(j,C)[3],units('E'))
 assert C[0][2]==a*(a*a-1)*t*t/6
 assert not any(m.equations(2,range(2),C))
 return C
def Efull(t):
 C=Einit(t);unitratio(m.solve(3,C)[3],units('E'),[Q]);assert not any(m.equations(3,range(3),C));return C
def affine(r,extra):
 n,d=sp.fraction(sp.cancel(express(r)/U));unitratio(d,units('E'),extra)
 c,fs=sp.factor_list(n);found=[f for f,k in fs if f.has(U)]
 assert len(found)==1 and sp.degree(found[0],U)==1 and dict(fs)[found[0]]==1
 f=found[0];unitratio(n/f,units('E'),extra);return sp.Poly(f,U).all_coeffs()
def Eone():
 for P4,P5,extra,A,B in [([0,1,2],[0,1,2],[Q,Q4,Q5],L,N),([1,2,3],[0,1,2],[Q,Q4s,Q5],L,N),([0,1,2],[1,2,3],[Q,Q4,Q5s],L,L2)]:
  C=Efull(1);unitratio(m.solve(4,C,P4)[3],units('E'),extra)
  r4=m.equations(4,[i for i in range(4) if i not in P4],C)[0]
  unitratio(m.solve(5,C,P5)[3],units('E'),extra)
  r5,r6=m.equations(5,[i for i in range(5) if i not in P5],C)
  p,q=affine(r4,extra);r,s=affine(r5,extra);t,v=affine(r6,extra)
  unitratio((p*s-q*r)/A,units('E'),extra)
  unitratio((p*v-q*t)/B,units('E'),extra)
  if P4==[1,2,3]: polys=[Q4,A,B];bound=sp.gcd(sp.resultant(Q4,A,W),sp.resultant(Q4,B,W))
  elif P5==[1,2,3]: polys=[Q5,A,B];bound=sp.gcd(sp.resultant(Q5,A,W),sp.resultant(Q5,B,W))
  else: polys=[A,B];bound=sp.resultant(A,B,W)
  primes=sorted(sp.factorint(abs(int(bound))))
  print('E1',P4,P5,'exception primes',primes,flush=True)
  for p0 in primes:
   if p0<17:continue
   for w0 in range(3,p0):
    b0=((1+2*w0-w0*w0)*pow(2,-1,p0))%p0
    assert not (b0>=5 and 2*b0+w0<=p0-1 and all(int(f.subs(W,w0))%p0==0 for f in polys)),(p0,w0,b0)
 assert abs(sp.resultant(Q4,Q5,W))==72
 assert sp.expand(Q4s-Q4)==4*W and sp.expand(Q5s-Q5)==4*(W+1)
 print('E nonzero centroid closed',flush=True)
def Ezero():
 C=Efull(0);M,r,s=m.matrix(4,C);D=m.det([M[i]+[r[i]] for i in range(4)])
 unitratio(D/(u*u*(3*w-7)),units('E'),[Q])
 assert Q4.subs(W,sp.Rational(7,3))==sp.Rational(56,9)
 assert Q.subs(W,sp.Rational(7,3))==sp.Rational(26,9)
 for side in s:C[side].pop()
 unitratio(m.solve(4,C)[3],units('E'),[Q4])
 for side in range(3):C[side].append(K.zero)
 assert not any(m.equations(5,range(5),C))
 M,r,s=m.matrix(6,C);D=m.det([M[i]+[r[i]] for i in range(4)])
 D=sp.factor(express(D).subs(W,sp.Rational(7,3))/U**3)
 assert D==-sp.Rational(310565443503744,1506841189)
 primes=sorted(set(sp.factorint(abs(int(sp.numer(D)))))|set(sp.factorint(abs(int(sp.denom(D))))))
 for p in primes:
  if p<17:continue
  w0=7*pow(3,-1,p)%p;b0=pow(9,-1,p)
  assert not (w0>=3 and b0>=5 and 2*b0+w0<=p-1),(p,w0,b0)
 print('E zero centroid closed',flush=True)
def Finit(t,free=True):
 m.b=(16-w*w-3*w)/6;m.a=m.b+w;a,b=m.a,m.b
 A2=a*(a*a-1)*t*t/6;B2=b*(b*b-1)*t*t/6-b*(b-1)*w*w*t*t/2
 C=[[K.zero,K.zero,A2+(u if free else 0),z],[K.zero,b*w*t]+([] if free else [B2]),[K.one]]
 unitratio(m.solve(1,C)[3],units('F'))
 if free:unitratio(m.solve(2,C)[3],units('F'),[Q])
 else:unitratio(m.solve(2,C)[3],units('F'));assert not any(m.equations(2,range(2),C))
 unitratio(m.solve(3,C)[3],units('F'))
 return C
def Ffree():
 C=Finit(1);unitratio(m.equations(3,[2],C)[0]/u,units('F'),[Q])
 C=Finit(0);assert not any(m.equations(3,range(3),C))
 unitratio(m.solve(4,C)[3],units('F'))
 unitratio(m.equations(4,[3],C)[0]/(u*u),units('F'),[Q])
 print('F-only forces weight2 model',flush=True)
def Ffinish():
 C=Finit(1,False);assert not any(m.equations(3,range(3),C))
 unitratio(m.solve(4,C)[3],units('F'))
 unitratio(m.equations(4,[3],C)[0]/z,units('F'))
 C=Finit(0,False);assert not any(m.equations(3,range(3),C))
 for j in (4,5):
  for side in range(3):C[side].append(K.zero)
  assert not any(m.equations(j,range(j),C))
 C5=[x[:] for x in C]
 unitratio(m.solve(6,C)[3],units('F',6));unitratio(m.equations(6,[3],C)[0]/(z*z),units('F',6))
 # b=5: actual rows 1..5 and only A6,f6, substitute b=5 via Qb.
 C=C5;C[0].append(K.zero);C[2].append(K.zero);rows=list(range(1,6))
 M=[[m.W(6,s,6,0),w+5-2*s] for s in rows];r=[-x for x in m.equations(6,rows,C)];d=m.det(M[:2]);Qb=W*W+3*W+14
 def mod(x):
  n,d=sp.fraction(sp.cancel(express(x)));return sp.rem(sp.rem(n,Qb,W)*sp.invert(sp.rem(d,Qb,W),Qb,W),Qb,W)
 assert sp.expand(mod(d)+6*mod(m.a-2))==0
 for k,side in enumerate((0,2)):
  Y=[x[:] for x in M[:2]]
  for i in range(2):Y[i][k]=r[i]
  C[side][6]=m.det(Y)/d
 assert sp.expand(mod(m.equations(6,[3],C)[0])-27*Z**2*(3*W-41)/128)==0
 assert sp.resultant(Qb,3*W-41,W)==2176
 for p in sp.factorint(2176):
  if p<17:continue
  assert not any((w0*w0+3*w0+14)%p==0 and (3*w0-41)%p==0 for w0 in range(3,p-10))
 print('F continuation closed',flush=True)
def joint():
 for t in (1,0):
  C=Einit(t);C[0].append(z);unitratio(m.solve(3,C)[3],units('E'))
  r=m.equations(3,[2],C)[0]
  if t:
   P=-W**8+19*W**7-139*W**6+475*W**5-681*W**4+53*W**3+515*W**2-19*W-30
   qz=12*W**5-78*W**4+174*W**3-102*W**2-78*W
   assert sp.rem(qz,Q,W)==0
   unitratio(express(r)/(U*P+Z*qz),units('E'))
   bound=abs(int(sp.resultant(P,Q,W)));print('joint primes',sp.factorint(bound))
   for p in sp.factorint(bound):
    if p<17:continue
    for w0 in range(3,p):
     b0=(1+2*w0-w0*w0)*pow(2,-1,p)%p
     assert not (b0>=5 and 2*b0+w0<=p-1 and int(Q.subs(W,w0))%p==0 and int(P.subs(W,w0))%p==0)
  else:
   M,r,s=m.matrix(4,C);D=m.det([M[i]+[r[i]] for i in range(4)])
   unitratio(D/(u*u*(3*w-7)),units('E'))
   assert Q.subs(W,sp.Rational(7,3))==sp.Rational(26,9)
 print('joint locus forces weight2 model',flush=True)
if __name__=='__main__':
 Eone();Ezero();Ffree();Ffinish();joint();print('PASS all singular loci in full subthreshold range')
