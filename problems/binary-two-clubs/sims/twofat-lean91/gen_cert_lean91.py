"""Generate ordinary kernel proof from explicit GF(2) identities.
Uses independent XOR arithmetic and splits long products for kernel efficiency.
"""
import json,sys
from pathlib import Path
from functools import reduce
from operator import xor
Z=frozenset(); O=frozenset({(0,0,0)})
def plus(*ps):return reduce(xor,ps,Z)
def times(a,b):
 c=set()
 for m in a:
  for n in b:
   t=tuple(x+y for x,y in zip(m,n))
   if t in c:c.remove(t)
   else:c.add(t)
 return frozenset(c)
def powp(a,n):
 b=O
 while n:
  if n&1:b=times(a,b)
  a=times(a,a);n>>=1
 return b

def poly(p):return '['+','.join('('+','.join(map(str,m))+')' for m in sorted(p))+']'
def unpack(p):return frozenset(map(tuple,p))
base=Path(__file__).with_name('TwoFatReflect91.lean').read_text().rsplit('end TwoFat91',1)[0]
base += '\ntheorem addCongr {x y u v : F} (hx : x = y) (hu : u = v) : x+u = y+v := by cases hx; cases hu; rfl\ntheorem mulCongr {x y u v : F} (hx : x = y) (hu : u = v) : x*u = y*v := by cases hx; cases hu; rfl\ntheorem mulZero (x y : F) (hy : y=0) : x*y=0 := by grind\ntheorem addZero (x y : F) (hx : x=0) (hy : y=0) : x+y=0 := by grind\n'
lines=[base,'set_option maxHeartbeats 0','set_option maxRecDepth 100000','set_option linter.unusedSimpArgs false','set_option linter.unusedSectionVars false']
L,S,D=map(lambda m:frozenset({m}),[(1,0,0),(0,1,0),(0,0,1)])
names={Z:'pzero',O:'pone',L:'pl',S:'ps',D:'pd'}
lemmas={}; seq=0
# Bound number of monomial pairs in a direct multiplication kernel reduction.
# We split more aggressively for long lists because proof normalization is not memoized.
MAX_PAIRS=int(sys.argv[3]) if len(sys.argv)>3 else 250

def name(p):
 if p not in names:
  n=f'b{len(names)}';names[p]=n;lines.append(f'def {n} : Poly := {poly(p)}')
 return names[p]
def ev(p):return 'peval l s d '+name(p)
def calc_add(a,b):
 global seq
 c=plus(a,b);key=('add',a,b)
 if key not in lemmas:
  na,nb,nc=map(name,[a,b,c]);tag=f'op{seq}';seq+=1;lemmas[key]=tag
  lines.append(f'theorem {tag} (l s d : F) : {ev(c)} = {ev(a)} + {ev(b)} := by\n  have he : {nc} = padd {na} {nb} := by decide\n  exact (congrArg (peval l s d) he).trans (eval_add l s d {na} {nb})')
 return c,lemmas[key]
def calc_mul(a,b):
 global seq
 c=times(a,b);key=('mul',a,b)
 if key in lemmas:return c,lemmas[key]
 # left operand is split into contiguous sorted chunks, preserving exact concatenation.
 if len(a)>len(b):
  _,tag0=calc_mul(b,a)
  tag=f'op{seq}';seq+=1;lemmas[key]=tag
  lines.append(f'theorem {tag} (l s d : F) : {ev(c)} = {ev(a)} * {ev(b)} := by\n  calc\n    _ = {ev(b)} * {ev(a)} := {tag0} l s d\n    _ = _ := by grind')
 elif len(a)*len(b)<=MAX_PAIRS or len(a)<=1:
  na,nb,nc=map(name,[a,b,c]);tag=f'op{seq}';seq+=1;lemmas[key]=tag
  lines.append(f'theorem {tag} (l s d : F) : {ev(c)} = {ev(a)} * {ev(b)} := by\n  have he : {nc} = pmul {na} {nb} := by decide\n  exact (congrArg (peval l s d) he).trans (eval_mul l s d {na} {nb})')
 else:
  p=sorted(a);k=len(p)//2;a1=frozenset(p[:k]);a2=frozenset(p[k:]);c1,t1=calc_mul(a1,b);c2,t2=calc_mul(a2,b);_,t3=calc_add(c1,c2)
  na,n1,n2=map(name,[a,a1,a2]);tag=f'op{seq}';seq+=1;lemmas[key]=tag
  lines.append(f'theorem {tag} (l s d : F) : {ev(c)} = {ev(a)} * {ev(b)} := by\n  have he : {na} = {n1} ++ {n2} := by decide\n  calc\n    _ = {ev(c1)} + {ev(c2)} := {t3} l s d\n    _ = {ev(a1)} * {ev(b)} + {ev(a2)} * {ev(b)} := addCongr ({t1} l s d) ({t2} l s d)\n    _ = ({ev(a1)} + {ev(a2)}) * {ev(b)} := by grind\n    _ = _ := mulCongr ((congrArg (peval l s d) he).trans (eval_append l s d {n1} {n2})).symm rfl')
 return c,tag
# Expr object stores exact polynomial and proof to a field expression, using a local proof DAG.
class Expr:
 def __init__(self,p,e,proof):self.p=p;self.e=e;self.proof=proof
 def __add__(self,o):
  o=convert(o);p,t=calc_add(self.p,o.p)
  return Expr(p,f'({self.e}+{o.e})',f'by rw [{t} l s d, {self.proof}, {o.proof}]')
 def __mul__(self,o):
  o=convert(o);p,t=calc_mul(self.p,o.p)
  return Expr(p,f'({self.e}*{o.e})',f'by rw [{t} l s d, {self.proof}, {o.proof}]')
 def __pow__(self,n):
  if n==0:return convert(1)
  if n==1:return self
  q=self**(n//2);out=q*q
  if n%2:out=out*self
  return out

def convert(x):
 if isinstance(x,Expr):return x
 assert x in [0,1]
 return Expr(Z if x==0 else O,str(x),f'eval_{"zero" if x==0 else "one"} l s d')
# Name an expression proof as a theorem; use a proof term instead of inlining it into rw.
# Recursive proof expressions in rw must be wrapped with a type annotation, so instead
# each operation immediately creates a theorem for the expression value.
exprseq=0
def bop(a,b,op):
 global exprseq
 b=convert(b);p,t=(calc_add if op=='+' else calc_mul)(a.p,b.p)
 e=f'({a.e} {op} {b.e})';congr="addCongr" if op=="+" else "mulCongr";tag=f'expr{exprseq}';exprseq+=1
 # Use calc instead of rw, avoiding accidental rewriting of a duplicate subterm.
 lines.append(f'theorem {tag} (l s d : F) : {ev(p)} = {e} := by\n  calc\n    _ = {ev(a.p)} {op} {ev(b.p)} := {t} l s d\n    _ = _ := {congr} ({a.proof}) ({b.proof})')
 return Expr(p,e,f'{tag} l s d')
Expr.__add__=lambda a,b:bop(a,b,'+')
Expr.__mul__=lambda a,b:bop(a,b,'*')
# Simplify a field expression by definitional equality or a tiny ring identity.
def fix(a,e,tag,unfold=''):
 lines.append(f'theorem {tag} (l s d : F) : {ev(a.p)} = {e} := by\n  calc\n    _ = {a.e} := {a.proof}\n    _ = _ := by first | rfl | (unfold {unfold}; grind)')
 return Expr(a.p,e,f'{tag} l s d')
l=Expr(L,'l','eval_pl l s d');s=Expr(S,'s','eval_ps l s d');d=Expr(D,'d','eval_pd l s d');one=convert(1);zero=convert(0)
r=fix(d+s**2,'r s d','eval_rr','r')
z=fix(r+l*s,'(d+s^2+l*s)','eval_zz','r');c=l+s
h=[fix(one,'leads l s d 0','eval_h0','leads'),fix(zero,'leads l s d 1','eval_h1','leads'),fix(zero,'leads l s d 2','eval_h2','leads'),fix(one,'leads l s d 3','eval_h3','leads'),fix(zero,'leads l s d 4','eval_h4','leads')]
for i in range(5,32):
 h.append(fix(l*h[i-2]+h[i-3]+z*h[i-4]+c*h[i-5],f'leads l s d {i}',f'eval_h{i}','leads'))
H,K,G=h[11],h[13],h[9];Fn=fix(H+r*K,'fn l s d','eval_ff','fn')
C0=fix(K**2*s+r*Fn*K+Fn**2+r**2*G*s,'C l s d','eval_CC','C')
D0=fix((one+s**3+G+s*r+(r**2+s)*K+h[15])*s+(one+r*s)*Fn,'D l s d','eval_DD','D')
U=r**4+r**2*s+s**2;M=h[17];R=h[25];Jn=fix(s*h[19]+Fn*R,'jn l s d','eval_jj','jn')
L0=fix(Fn*h[21]*s*G+U*(r*R*s**2*G+K*Jn*s)+r**3*Fn*Jn*s,'L l s d','eval_LL','L')
Q0=fix(R**2*s**2*G+Fn*Jn*R+Jn**2+Fn**2*M*G,'Q l s d','eval_QQ','Q')
baseps=[C0.p,D0.p,L0.p,Q0.p]
j=json.load(open(sys.argv[1] if len(sys.argv)>1 else '/tmp/twofat91-cert.json'));nodes=j['nodes'];limit=int(sys.argv[2]) if len(sys.argv)>2 else len(nodes)
nodeps=[];steps=[]
for i,(p,uses) in enumerate(nodes[:limit]):
 p=unpack(p);nodeps.append(p);name(p)
 if not uses:
  assert p in baseps;steps.append(None);continue
 # Check each product and addition separately, then generate a small algebraic zero proof.
 curr=Z;proddata=[]
 for a,q in uses:
  assert a<i;q=unpack(q);pq,mt=calc_mul(q,nodeps[a]);curr,at=calc_add(curr,pq);proddata.append((a,q,pq,mt,curr,at))
 assert curr==p
 tag=f'step{i}';args=' '.join(f'(h{a} : {ev(nodeps[a])} = 0)' for a,q in uses)
 lines.append(f'theorem {tag} (l s d : F) {args} : {ev(p)} = 0 := by')
 for k,(a,q,pq,mt,curr,at) in enumerate(proddata):
  lines.append(f'  have prod{k} : {ev(pq)} = 0 := ({mt} l s d).trans (mulZero _ _ h{a})')
  prev='eval_zero l s d' if k==0 else f'sum{k-1}'
  lines.append(f'  have sum{k} : {ev(curr)} = 0 := ({at} l s d).trans (addZero _ _ ({prev}) prod{k})')
 lines.append(f'  exact sum{len(proddata)-1}');steps.append(tag)
if limit==len(nodes):
 goals=['s^32+s^29+s^26+s^23+s^20+s^14+s^11+s^8+s^2=0','d*s^2+s^28+s^25+s^19+s^10+s^7+s^4=0','l*s^2+s^30+s^27+s^21+s^12=0']
 for k,(i,goal) in enumerate(zip(j['targets'],goals)):
  lines.append(f'private theorem target{k} (l s d : F) (hz : {ev(nodeps[i])}=0) : {goal} := by\n  simp [{name(nodeps[i])},peval,meval] at hz\n  grind (ringSteps := 1000000)')
 lines.append('theorem elimin (l s d : F) (hC : C l s d = 0) (hD : D l s d = 0) (hL : L l s d = 0) (hQ : Q l s d = 0) :\n (s^32+s^29+s^26+s^23+s^20+s^14+s^11+s^8+s^2=0) ∧ (d*s^2+s^28+s^25+s^19+s^10+s^7+s^4=0) ∧ (l*s^2+s^30+s^27+s^21+s^12=0) := by')
 for i,(p,uses) in enumerate(nodes):
  if not uses:
   j0=baseps.index(nodeps[i]);suffix=['CC','DD','LL','QQ'][j0];cn=['C','D','L','Q'][j0]
   lines.append(f'  have h{i} : {ev(nodeps[i])} = 0 := by rw [eval_{suffix} l s d]; exact h{cn}')
  else:lines.append(f'  have h{i} := step{i} l s d '+' '.join('h'+str(a) for a,q in uses))
 lines.append('  exact ⟨'+','.join(f'target{k} l s d h{i}' for k,i in enumerate(j['targets']))+'⟩')
 lines.append('#print axioms elimin')
lines.append('end TwoFat91')
Path(sys.argv[4] if len(sys.argv)>4 else 'TwoFatSplit91.lean').write_text('\n'.join(lines)+'\n')
print('polynomials',len(names),'ops',len(lemmas),'exprs',exprseq,'size',Path(sys.argv[4] if len(sys.argv)>4 else 'TwoFatSplit91.lean').stat().st_size)
