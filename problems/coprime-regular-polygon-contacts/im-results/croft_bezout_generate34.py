"""Generate and exactly recheck integer Bezout polynomial identities.
The generated Lean theorem checks each identity universally in its kernel.
"""
from fractions import Fraction as F
from math import gcd,lcm
from pathlib import Path
import json

base = Path(__file__).resolve().parent
BRIDGE = '/-- Literal multiplicative order, without an assumed cyclotomic-root fact. -/\ndef PrimitiveOrder {R : Type} [CommRing R] (N : Nat) (x : R) : Prop :=\n  x^N=1 ∧ ∀ k : Nat, 0<k → k<N → x^k ≠ 1\n\ntheorem phi40_factor {R : Type} [CommRing R] (x : R) :\n    phi40 x*(x^4+1)=x^20+1 := by\n  unfold phi40\n  grind\n\ntheorem phi60_factor {R : Type} [CommRing R] (x : R) :\n    phi60 x*(x^10+1)*(x^6+1)=(x^30+1)*(x^2+1) := by\n  unfold phi60\n  grind\n\ntheorem phi120_factor {R : Type} [CommRing R] (x : R) :\n    phi120 x*(x^20+1)*(x^12+1)=(x^60+1)*(x^4+1) := by\n  unfold phi120\n  grind\n\nsection PrimitiveRoots\n\nvariable {R : Type} [Field R]\n\nprivate theorem cancel_left_zero (a b : R) (ha : a ≠ 0) (h : a*b=0) : b=0 := by\n  calc\n    b = (a⁻¹*a)*b := by rw [Field.inv_mul_cancel ha,Semiring.one_mul]\n    _ = a⁻¹*(a*b) := Semiring.mul_assoc _ _ _\n    _ = 0 := by rw [h,Semiring.mul_zero]\n\nprivate theorem cancel_right_zero (a b : R) (hb : b ≠ 0) (h : a*b=0) : a=0 := by\n  apply cancel_left_zero b a hb\n  grind\n\nprivate theorem square_one_to_minus_one (a : R) (hs : a*a=1) (ha : a ≠ 1) : a+1=0 := by\n  have hprod : (a-1)*(a+1)=0 := by grind\n  have hn : a-1 ≠ 0 := by grind\n  exact cancel_left_zero (a-1) (a+1) hn hprod\n\nprivate theorem square_of_minus_one (a : R) (h : a+1=0) : a*a=1 := by\n  grind\n\nprivate theorem half_power_sum_zero (x : R) (k : Nat)\n    (h : x^(k+k)=1) (hn : x^k ≠ 1) : x^k+1=0 := by\n  apply square_one_to_minus_one (x^k) _ hn\n  rw [← Semiring.pow_add]\n  exact h\n\nprivate theorem power_sum_nonzero (x : R) (k : Nat)\n    (h : x^(k+k) ≠ 1) : x^k+1 ≠ 0 := by\n  intro hz\n  apply h\n  rw [Semiring.pow_add]\n  exact square_of_minus_one (x^k) hz\n\n/-- The order-40 condition itself implies the displayed polynomial vanishes. -/\ntheorem primitive40_phi (x : R) (hx : PrimitiveOrder 40 x) : phi40 x=0 := by\n  have h40 := hx.1\n  have h20 := hx.2 20 (by decide) (by decide)\n  have h8 := hx.2 8 (by decide) (by decide)\n  have hhalf := half_power_sum_zero x 20 h40 h20\n  have hsmall := power_sum_nonzero x 4 h8\n  have hmul : phi40 x*(x^4+1)=0 := by rw [phi40_factor,hhalf]\n  exact cancel_right_zero (phi40 x) (x^4+1) hsmall hmul\n\ntheorem primitive60_phi (x : R) (hx : PrimitiveOrder 60 x) : phi60 x=0 := by\n  have h60 := hx.1\n  have h30 := hx.2 30 (by decide) (by decide)\n  have h20 := hx.2 20 (by decide) (by decide)\n  have h12 := hx.2 12 (by decide) (by decide)\n  have hhalf := half_power_sum_zero x 30 h60 h30\n  have hsmall1 := power_sum_nonzero x 10 h20\n  have hsmall2 := power_sum_nonzero x 6 h12\n  have hmul : phi60 x*(x^10+1)*(x^6+1)=0 := by\n    rw [phi60_factor,hhalf,Semiring.zero_mul]\n  have hmul1 := cancel_right_zero (phi60 x*(x^10+1)) (x^6+1) hsmall2 hmul\n  exact cancel_right_zero (phi60 x) (x^10+1) hsmall1 hmul1\n\ntheorem primitive120_phi (x : R) (hx : PrimitiveOrder 120 x) : phi120 x=0 := by\n  have h120 := hx.1\n  have h60 := hx.2 60 (by decide) (by decide)\n  have h40 := hx.2 40 (by decide) (by decide)\n  have h24 := hx.2 24 (by decide) (by decide)\n  have hhalf := half_power_sum_zero x 60 h120 h60\n  have hsmall1 := power_sum_nonzero x 20 h40\n  have hsmall2 := power_sum_nonzero x 12 h24\n  have hmul : phi120 x*(x^20+1)*(x^12+1)=0 := by\n    rw [phi120_factor,hhalf,Semiring.zero_mul]\n  have hmul1 := cancel_right_zero (phi120 x*(x^20+1)) (x^12+1) hsmall2 hmul\n  exact cancel_right_zero (phi120 x) (x^20+1) hsmall1 hmul1\n\nvariable [IsCharP R 0]\n\ntheorem primitive40_orientation7_nonzero (x : R) (hx : PrimitiveOrder 40 x) :\n    orientationPolynomial 7 x ≠ 0 :=\n  root_exclusion_40_7 x (primitive40_phi x hx)\n\ntheorem primitive60_orientation5_nonzero (x : R) (hx : PrimitiveOrder 60 x) :\n    orientationPolynomial 5 x ≠ 0 :=\n  root_exclusion_60_5 x (primitive60_phi x hx)\n\ntheorem primitive120_orientation9_nonzero (x : R) (hx : PrimitiveOrder 120 x) :\n    orientationPolynomial 9 x ≠ 0 :=\n  root_exclusion_120_9 x (primitive120_phi x hx)\n\ntheorem primitive120_orientation5_nonzero (x : R) (hx : PrimitiveOrder 120 x) :\n    orientationPolynomial 5 x ≠ 0 :=\n  root_exclusion_120_5 x (primitive120_phi x hx)\n\nend PrimitiveRoots\n'

def clean(a):
 a=list(map(F,a))
 while len(a)>1 and a[-1]==0:a.pop()
 return a

def add(a,b):
 return clean([(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))])
def neg(a):return[-x for x in a]
def sub(a,b):return add(a,neg(b))
def mul(a,b):
 c=[F(0)]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return clean(c)
def divmodp(a,b):
 a=clean(a);b=clean(b);q=[F(0)]*max(1,len(a)-len(b)+1)
 while a!=[0] and len(a)>=len(b):
  k=len(a)-len(b);v=a[-1]/b[-1];q[k]+=v
  a=sub(a,[F(0)]*k+[v*x for x in b])
 return clean(q),a
def egcd(a,b):
 r0,r1=clean(a),clean(b);s0,s1=[F(1)],[F(0)];t0,t1=[F(0)],[F(1)]
 while r1!=[0]:
  q,r=divmodp(r0,r1)
  r0,r1=r1,r;s0,s1=s1,sub(s0,mul(q,s1));t0,t1=t1,sub(t0,mul(q,t1))
 assert len(r0)==1
 s=[x/r0[0] for x in s0];t=[x/r0[0] for x in t0]
 den=lcm(*(x.denominator for x in s+t));s=[int(x*den) for x in s];t=[int(x*den) for x in t]
 assert add(mul(s,a),mul(t,b))==[den]
 return s,t,den

def poly(entries):
 a=[0]*(max(entries)+1)
 for e,c in entries.items():a[e]=c
 return clean(a)
def P(K):
 return poly({2*K+2:K-2,0:-(K-2),2*K:-(K+2),2:K+2,K+3:K,K-1:-K})
phi40=poly({16:1,12:-1,8:1,4:-1,0:1})
phi60=poly({16:1,14:1,10:-1,8:-1,6:-1,2:1,0:1})
phi120=poly({32:1,28:1,20:-1,16:-1,12:-1,4:1,0:1})

def expr(a):
 parts=[]
 for e,v in reversed(list(enumerate(a))):
  if not v:continue
  q=str(abs(int(v)));term=q if e==0 else (('x' if e==1 else f'x^{e}') if abs(v)==1 else f'{q}*'+('x' if e==1 else f'x^{e}'))
  if not parts:parts.append(('-' if v<0 else '')+term)
  else:parts.append((' - ' if v<0 else ' + ')+term)
 return ''.join(parts) or '0'
rows=[]
for order,K,phi in [(40,7,phi40),(60,5,phi60),(120,9,phi120),(120,5,phi120)]:
 s,t,C=egcd(P(K),phi)
 rows.append({'order':order,'K':K,'C':C,'s':s,'t':t,'s_expr':expr(s),'t_expr':expr(t)})
 print(order,K,'constant',C,'digits',len(str(C)),'nonzero coefficients',sum(v!=0 for v in s+t))
(base / 'CroftCyclotomicBezout34.coefficients.json').write_text(json.dumps(rows,indent=2)+'\n')
header='''import Std

/-!
# Four explicit root-exclusion certificates

These universal integer polynomial identities rule out simultaneous zeros of
P_K and the displayed Phi_40/Phi_60/Phi_120 polynomials.  They are genuine
Bezout identities checked by Lean's ordinary kernel, without native_decide.

The explicit primitive-root bridge proves that the relevant exact orders imply
the displayed polynomials vanish, using polynomial factor identities. External:
Mann's reduction, the trigonometric/root-order translation, and analytic
orientation-persistence claims are not formalized here.
-/

namespace CroftCyclotomicBezout34

open Lean.Grind

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def orientationPolynomial {R : Type} [CommRing R] (K : Nat) (x : R) : R :=
  ((OfNat.ofNat K : R)-2)*(x^(2*K+2)-1) - ((OfNat.ofNat K : R)+2)*(x^(2*K)-x^2) +
    (OfNat.ofNat K : R)*(x^(K+3)-x^(K-1))

def phi40 {R : Type} [CommRing R] (x : R) : R :=
  x^16-x^12+x^8-x^4+1

def phi60 {R : Type} [CommRing R] (x : R) : R :=
  x^16+x^14-x^10-x^8-x^6+x^2+1

def phi120 {R : Type} [CommRing R] (x : R) : R :=
  x^32+x^28-x^20-x^16-x^12+x^4+1

'''
code=header
names=[]
for row in rows:
 order,K,C=row['order'],row['K'],row['C'];s,t=row['s_expr'],row['t_expr'];name=f'bezout_{order}_{K}';names.append(name)
 code+=f'''theorem {name} {{R : Type}} [CommRing R] (x : R) :
    ({s})*orientationPolynomial {K} x +
      ({t})*phi{order} x = {C} := by
  unfold orientationPolynomial phi{order}
  grind

'''
code+='''section CharacteristicZero

variable {R : Type} [CommRing R] [IsCharP R 0]

'''
for row in rows:
 order,K=row['order'],row['K'];name=f'root_exclusion_{order}_{K}';names.append(name)
 code+=f'''theorem {name} (x : R) (hphi : phi{order} x=0) :
    orientationPolynomial {K} x ≠ 0 := by
  intro hp
  have h := bezout_{order}_{K} x
  rw [hphi,hp] at h
  grind

'''
code+='end CharacteristicZero\n\n'
code+=BRIDGE+'\n'
names += ['phi40_factor','phi60_factor','phi120_factor','primitive40_phi','primitive60_phi','primitive120_phi','primitive40_orientation7_nonzero','primitive60_orientation5_nonzero','primitive120_orientation9_nonzero','primitive120_orientation5_nonzero']
code+='end CroftCyclotomicBezout34\n\n'
for name in names:code+=f'#print axioms CroftCyclotomicBezout34.{name}\n'
(base / 'CroftCyclotomicBezout34.lean').write_text(code)
