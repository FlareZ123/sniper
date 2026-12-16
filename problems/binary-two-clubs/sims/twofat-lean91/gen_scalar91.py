#!/usr/bin/env python3
"""Generate ordinary Lean kernel proofs for both scalar quotient computations."""
from pathlib import Path
from functools import lru_cache
import sys

def polybits(es):return sum(1<<i for i in es)
def divmod2(a,b):
 assert b
 q=0
 while a and a.bit_length()>=b.bit_length():
  k=a.bit_length()-b.bit_length();q^=1<<k;a^=b<<k
 return q,a
def mul2(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1;a<<=1
 return c
class GF:
 def __init__(self,mod):self.mod=mod
 def mul(self,a,b):return divmod2(mul2(a,b),self.mod)[1]
 def pow(self,a,n):
  b=1
  while n:
   if n&1:b=self.mul(a,b)
   a=self.mul(a,a);n>>=1
  return b
 def inv(self,a):
  u,v=self.mod,a;z,w=0,1
  while v:
   q,r=divmod2(u,v);u,v=v,r;z,w=w,z^mul2(q,w)
  assert u==1,('not unit',a,u)
  ans=divmod2(z,self.mod)[1];assert self.mul(a,ans)==1
  return ans
 def div(self,a,b):return self.mul(a,self.inv(b))

def exprbits(p,t='t'):
 return '+'.join('1' if i==0 else t if i==1 else f'{t}^{i}' for i in range(p.bit_length()) if (p>>i)&1) or '0'

class Gen:
 def __init__(self,mod,tag):
  self.K=GF(mod);self.mod=mod;self.tag=tag;self.names={};self.ops={};self.seq=0;self.eseq=0
  self.lines=['import SymDet91','open Lean.Grind','namespace TwoFat91',f'namespace {tag}','variable {F : Type} [Field F] [IsCharP F 2]','set_option maxHeartbeats 0','set_option maxRecDepth 10000','set_option linter.unusedSimpArgs false','set_option linter.unusedSectionVars false','set_option linter.unusedVariables false',
   'theorem addCongr {x y u v : F} (hx : x = y) (hu : u = v) : x+u = y+v := by cases hx; cases hu; rfl',
   'theorem mulCongr {x y u v : F} (hx : x = y) (hu : u = v) : x*u = y*v := by cases hx; cases hu; rfl']
  self.P=self.name(mod);self.hp=f'(hp : {self.P} t = 0)'
 def name(self,p):
  if p not in self.names:
   n=f'u{p}';self.names[p]=n;self.lines.append(f'def {n} (t : F) : F := {exprbits(p)}')
  return self.names[p]
 def u(self,p):return self.name(p)+' t'
 def op(self,a,b,sign):
  key=(a,b,sign)
  if key in self.ops:return self.ops[key]
  if sign=='+':q=0;c=a^b
  else:q,c=divmod2(mul2(a,b),self.mod)
  na,nb,nc=map(self.name,[a,b,c]);tag=f'op{self.seq}';self.seq+=1
  if q==0:
   unfold=' '.join(dict.fromkeys([na,nb,nc]))
   proof=f'  unfold {unfold}\n  grind (ringSteps := 1000000)'
  else:
   nq=self.name(q);unfold=' '.join(dict.fromkeys([na,nb,nc,self.P,nq]))
   proof=f'  have h : {nc} t + {self.P} t * {nq} t = {na} t {sign} {nb} t := by\n    unfold {unfold}\n    grind (ringSteps := 1000000)\n  calc\n    _ = {nc} t + {self.P} t * {nq} t := by rw [hp]; grind\n    _ = _ := h'
  self.lines.append(f'theorem {tag} (t : F) {self.hp} : {nc} t = {na} t {sign} {nb} t := by\n'+proof)
  self.ops[key]=(c,tag);return c,tag
 def lit(self,p,e=None):
  u=self.u(p)
  if e is None:e=u
  return E(self,p,e,f'(show {u} = {e} from rfl)')
 def bop(self,a,b,sign):
  if not isinstance(b,E):b=self.lit(b,str(b))
  p,op=self.op(a.p,b.p,sign);e=f'({a.e} {sign} {b.e})';tag=f'expr{self.eseq}';self.eseq+=1
  congr='addCongr' if sign=='+' else 'mulCongr'
  self.lines.append(f'theorem {tag} (t : F) {self.hp} : {self.u(p)} = {e} := by\n  calc\n    _ = {self.u(a.p)} {sign} {self.u(b.p)} := {op} t hp\n    _ = _ := {congr} ({a.pr}) ({b.pr})')
  return E(self,p,e,f'{tag} t hp')
 def fix(self,a,e,tag=None,unfold=None):
  if tag is None:tag=f'expr{self.eseq}';self.eseq+=1
  if unfold=='cross':proof='by simp [cross]'
  elif unfold:proof=f'by first | rfl | (unfold {unfold}; grind)'
  else:proof='by first | rfl | grind'
  self.lines.append(f'theorem {tag} (t : F) {self.hp} : {self.u(a.p)} = {e} := by\n  calc\n    {self.u(a.p)} = {a.e} := {a.pr}\n    _ = _ := {proof}')
  return E(self,a.p,e,f'{tag} t hp')
 def equal(self,a,b,tag):
  assert a.p==b.p,(tag,a.p,b.p)
  self.lines.append(f'theorem {tag} (t : F) {self.hp} : {a.e} = {b.e} := ({a.pr}).symm.trans ({b.pr})')
 def unit(self,a,tag):
  inv=self.lit(self.K.inv(a.p));self.equal(a*inv,self.lit(1,'1'),tag);return inv
 def write(self,path):
  self.lines += [f'end {self.tag}','end TwoFat91'];Path(path).write_text('\n'.join(self.lines)+'\n');print(self.tag,'ops',len(self.ops),'exprs',self.eseq,'size',Path(path).stat().st_size)
class E:
 def __init__(self,g,p,e,pr):self.g=g;self.p=p;self.e=e;self.pr=pr
 def __add__(self,b):return self.g.bop(self,b,'+')
 def __mul__(self,b):return self.g.bop(self,b,'*')
 def __pow__(self,n):
  if n==0:return self.g.lit(1,'1')
  if n==1:return self
  q=self**(n//2);out=q*q
  if n%2:out=out*self
  return self.g.fix(out,f'({self.e})^{n}')

def common(g,l,s,d):
 r=g.fix(d+s**2,f'r {s.e} {d.e}','check_r','r')
 z=g.fix(r+l*s,f'({d.e}+({s.e})^2+{l.e}*{s.e})','check_z','r');c=l+s
 lead=lambda i:f'leads {l.e} {s.e} {d.e} {i}'
 h=[g.fix(g.lit(1,'1'),lead(0),'check_h0','leads'),g.fix(g.lit(0,'0'),lead(1),'check_h1','leads'),g.fix(g.lit(0,'0'),lead(2),'check_h2','leads'),g.fix(g.lit(1,'1'),lead(3),'check_h3','leads'),g.fix(g.lit(0,'0'),lead(4),'check_h4','leads')]
 for i in range(5,32):h.append(g.fix(l*h[i-2]+h[i-3]+z*h[i-4]+c*h[i-5],lead(i),f'check_h{i}','leads'))
 return r,h

def determinant(g,r,s,f,G,k,x):
 @lru_cache(None)
 def B(i,j):
  if i>=2:z=r*B(i-1,j)+s*B(i-2,j)
  elif j>=2:z=f*B(i,j-1)+G*B(i,j-2)
  else:z={(0,0):g.lit(0,'0'),(0,1):f,(1,0):r,(1,1):k}[i,j]
  return g.fix(z,f'cross {r.e} {s.e} {f.e} {G.e} {k.e} {i} {j}',f'check_cross{i}_{j}','cross')
 def C(i,j):return B(i,0)*B(0,j)+B(i,j)
 terms=[s**2*x*B(5,0),B(7,3),s**4*B(2,1),x*B(6,0),s**2*B(3,0),s**2*x*C(2,1),G*B(4,2),G*B(4,1),B(4,1),B(4,0),s*B(2,2),x*B(3,0),s*x*B(1,2),x**2*B(2,0),G**2*B(1,1),G*C(1,1),B(1,2),B(1,0),x*B(0,3),x*B(0,2),x*B(0,1)]
 out=terms[0]
 for term in terms[1:]:out=out+term
 out=g.fix(out,f'symDet {r.e} {s.e} {f.e} {G.e} {k.e} {x.e}','check_symDet','symDet')
 g.equal(out,g.lit(0,'0'),'det_zero')

# Parenthesize every application so Lean parses field parameters correctly.
# E.lit uses a parenthesized expression for nontrivial fields.
old=Gen.lit
def lit(self,p,e=None):
 return old(self,p,e if e is not None else f'({self.u(p)})')
Gen.lit=lit
# Parenthesize names of abstract recurrence expressions in their uses.
oldfix=Gen.fix
def fix(self,a,e,tag=None,unfold=None):
 return oldfix(self,a,f'({e})',tag,unfold)
Gen.fix=fix

m=polybits([30,27,24,21,18,12,9,6,0]);g=Gen(m,'Nonzero91');l=g.lit(polybits([28,25,19,10]));s=g.lit(2,'t');d=g.lit(polybits([26,23,17,8,5,2]));r,h=common(g,l,s,d)
G=h[9];k=h[13];fn=h[11]+r*k;f=g.lit(g.K.div(fn.p,s.p));g.equal(s*f,fn,'f_eq');g.unit(G,'g_unit');g.unit(f,'f_unit');g.unit(h[31],'h31_unit');g.equal(h[19]+f*h[25],g.lit(0,'0'),'j_zero');x=g.lit(g.K.div(h[25].p,f.p));g.equal(f*x,h[25],'x_eq');determinant(g,r,s,f,G,k,x);g.write(str(Path(sys.argv[1] if len(sys.argv)>1 else '.')/'ScalarNonzero91.lean'))
m=polybits([15,6,0]);g=Gen(m,'Zero91');l=g.lit(2,'t');s=g.lit(0,'0');d=g.lit(g.K.inv(2));r,h=common(g,l,s,d);g.equal(l*d,g.lit(1,'1'),'d_inverse');f=g.fix(l**3+g.lit(1,'1'),'t^3+1','f_value');g.unit(f,'f_unit');g.unit(h[31],'h31_unit');x=g.lit(g.K.div(h[25].p,f.p));g.equal(f*x,h[25],'x_eq');g.equal(r**5*x,h[21],'y_eq');determinant(g,r,s,f,h[9],h[13],x);g.write(str(Path(sys.argv[1] if len(sys.argv)>1 else '.')/'ScalarZero91.lean'))
