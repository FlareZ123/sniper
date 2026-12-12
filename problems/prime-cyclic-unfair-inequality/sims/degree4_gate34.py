#!/usr/bin/env python3
import sys,math,itertools,warnings
import sympy as sp
from sympy.utilities.exceptions import SymPyDeprecationWarning
warnings.filterwarnings('ignore',category=SymPyDeprecationWarning)
from degree4_norm34 import norms
from rational_sparse_gate34 import crt
T=sp.symbols('t')

def powmod(a,k,g,p):
 r=sp.Poly(1,T,modulus=p)
 while k:
  if k&1:r=(r*a).rem(g)
  a=(a*a).rem(g);k//=2
 return r
def irreducible(g,p):
 d=g.degree();t=sp.Poly(T,T,modulus=p)
 for l in sp.factorint(d):
  if (powmod(t,p**(d//l),g,p)-t).gcd(g).degree():return False
 return (powmod(t,p**d,g,p)-t).rem(g).is_zero
def lift(q,p,e,G,H):
 F=sp.Poly(T**q-1,T,domain=sp.ZZ)
 gp=G;hp=H;inv=sp.invert(hp,gp)
 G=sp.Poly(G.as_expr(),T,domain=sp.ZZ);H=sp.Poly(H.as_expr(),T,domain=sp.ZZ)
 m=p
 for k in range(1,e):
  E=F-G*H;assert all(int(a)%m==0 for a in E.all_coeffs())
  Ep=sp.Poly.from_dict({(i,):int(a)//m for (i,),a in E.terms()},T,modulus=p)
  U=(Ep*inv).rem(gp);V=(Ep-U*hp).exquo(gp)
  assert U.degree()<gp.degree() and V.degree()<hp.degree()
  G+=sp.Poly(U.as_expr(),T,domain=sp.ZZ)*m;H+=sp.Poly(V.as_expr(),T,domain=sp.ZZ)*m
  m*=p
  assert all(int(a)%m==0 for a in (F-G*H).all_coeffs())
 assert G.degree()==4 and G.LC()==1
 return [int(G.nth(i))%m for i in range(5)]
def ratio(q,mode,p,e):
 F=sp.Poly(T**q-1,T,modulus=p);fs=sp.factor_list(F)[1]
 assert all(k==1 and g.LC()==1 and irreducible(g,p) for g,k in fs)
 assert math.prod((g for g,k in fs),start=sp.Poly(1,T,modulus=p))==F
 fs=[g for g,k in fs if g.degree()<=4]
 out=set()
 for k in range(1,min(4,len(fs))+1):
  for gs in itertools.combinations(fs,k):
   if sum(g.degree() for g in gs)!=4:continue
   G=math.prod(gs,start=sp.Poly(1,T,modulus=p))
   if G.nth(mode)%p:continue
   H=F.exquo(G);v=lift(q,p,e,G,H)
   if v[mode]:continue
   assert math.gcd(v[0],p)==1
   out.add(tuple(v))
 return sorted(out)
def gate(q,mode):
 bs,nn,bad,ws=norms(q,mode)
 print('# q',q,'mode',mode,'norms',nn,'bounds',bs,flush=True)
 gates=[(1,(0,0,0,0,0))]
 for p,e in sorted(bs.items()):
  new=[]
  for k in range(1,e+1):
   rs=ratio(q,mode,p,k)
   print('# p',p,'e',k,'ratios',len(rs),flush=True)
   new.extend((p**k,v) for v in rs)
  gates += [(m*n,tuple(crt(a,m,b,n) for a,b in zip(u,v))) for m,u in gates for n,v in new]
 good=[]
 for m,u in gates:
  if m<4 or any(u[i]==0 for i in range(5) if i!=mode):continue
  assert u[-1]==1 and u[mode]==0
  good.append((m,u))
 print('# classes',len(gates)-1,'nonzero classes',len(good),'max K',max([m for m,u in good] or [0]),flush=True)
 for m,u in sorted(good):print(q,mode,m,*u)
if __name__=='__main__':
 for q in map(int,sys.argv[1:] or [11,13]):
  for mode in [3,2]:gate(q,mode)
