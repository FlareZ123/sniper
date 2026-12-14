"""Exact four fixed polynomial certificates; generate kernel-checkable Lean proofs.
Run from the desired output directory. SymPy 1.14.0.
"""
import sympy as s
from pathlib import Path
x,d,e,t,y,U,V,X,Y=s.symbols('x d e t y U V X Y')
h=d+1+e
u=e/h;v=e/(d+2);w=(e-1)/h;z=(e-2)/(h-1)
A=1+x;B=1+(1+u)*x;C=1+(1+v)*x;D=1+(1+v*(1+w))*x;E=1+(1+v*(1+w)+2*v*w*z)*x
a=s.factor(A*A-C);b=s.factor(B*B-E);c=s.factor(A*B-D)
alpha=s.factor(a*B*B+(h-1)*a*b-h*c*c)
beta=s.factor(-a*B*B+2*h*c*A*B+(h-1)**2*a*b-h*h*c*c)
Pa=s.cancel(alpha*(d+2)**2*h/x)
Pb=s.cancel(beta*(d+2)**2*h/x)
ps=[s.Poly(p,x,d,e).as_expr() for p in (Pa,Pb)]
# polynomial printer with all arithmetic over Int; avoid '^0' etc.
def pp(expr):
 return str(expr).replace('**','^')
def horner_and_proof(poly,vs):
 if not vs:
  a=int(poly)
  assert a>=0,a
  return str(a),'(by decide)'
 v,*rest=vs
 p=s.Poly(poly,v)
 if p.is_zero:return '0','(by decide)'
 terms=[];proofs=[]
 for (i,),a in p.terms():
  p1,h1=horner_and_proof(a,rest)
  if i:
   p1=f'({p1}) * {v}^{i}'
   h1=f'(Int.mul_nonneg {h1} (Int.pow_nonneg h{v}))'
  terms.append(p1);proofs.append(h1)
 exp=terms[0];proof=proofs[0]
 for q,hq in zip(terms[1:],proofs[1:]):
  exp=f'({exp}) + ({q})'
  proof=f'(Int.add_nonneg {proof} {hq})'
 return exp,proof
out=['import Std','namespace TruncatedBox73','set_option maxHeartbeats 0','set_option maxRecDepth 10000']
for i,p in enumerate(ps):
 name=['pa','pb'][i]
 hom=s.Poly(p,x)
 hp=s.expand(sum(coef*X**deg*Y**(2-deg) for (deg,),coef in hom.terms()))
 out.append(f'def {name} (d e X Y : Int) : Int :=\n  {pp(hp)}')
 for tag,subs,vs,args in [('low',{e:d+t,X:(t+1)*V+(t+1+2*d)*U,Y:(d+1)*(U+V)},[U,V,d,t],f'd (d+t) ((t+1)*V+(t+1+2*d)*U) ((d+1)*(U+V))'),('high',{d:e+1+t,X:(2*e+2+t)*U,Y:(e+2+t)*(U+V)},[U,V,e,t],f'(e+1+t) e ((2*e+2+t)*U) ((e+2+t)*(U+V))')]:
  val=s.expand(hp.subs(subs,simultaneous=True));poly=s.Poly(val,*vs)
  assert all(q>=0 for q in poly.coeffs());print(name,tag,'terms',len(poly.terms()))
  assert len(poly.terms())=={('pa','low'):53,('pa','high'):62,('pb','low'):73,('pb','high'):83}[name,tag]
  exp,proof=horner_and_proof(val,vs)
  name2=f'{name}_{tag}'
  bind=' '.join(map(str,vs));hyp=' '.join(f'(h{v} : 0 ≤ {v})' for v in vs)
  out.append(f'theorem {name2} ({bind} : Int) {hyp} :\n    0 ≤ {name} {args} := by\n  have heq : {name} {args} = {exp} := by\n    simp only [{name}]\n    grind\n  rw [heq]\n  exact {proof}\n#print axioms {name2}')
out.append('end TruncatedBox73')
Path('TruncatedBox73.lean').write_text('\n\n'.join(out)+'\n')
