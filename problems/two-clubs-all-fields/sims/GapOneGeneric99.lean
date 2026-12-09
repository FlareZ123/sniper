import Lean
open Lean.Grind

/-! Kernel-checked algebra/counting core and concrete degree-four-independent
    generator examples. The companion manuscript proves polynomial UFD,
    Grassmann incidence, Bezout, trace/coset and finite-field bridges. -/
namespace GapOneGeneric99

-- The exact cubic coefficient identity used when two independent multiples
-- of z are quadratic expressions. In coordinates x,y,w, x*Q-y*P=0
-- forces P=x*L and Q=y*L. Here independence is the actual coefficient
-- vanishing assumption over the scalar field, not over the extension itself.
theorem cubicDivisionCore {F : Type} [Field F]
    (p00 p01 p02 p11 p12 p22 q00 q01 q02 q11 q12 q22 : F)
    (h0 : q00=0) (h1 : q01-p00=0) (h2 : q02=0)
    (h3 : q11-p01=0) (h4 : q12-p02=0) (h5 : q22=0)
    (h6 : -p11=0) (h7 : -p12=0) (h8 : -p22=0) :
    p11=0 ∧ p12=0 ∧ p22=0 ∧ q00=0 ∧ q02=0 ∧ q22=0 ∧
      q01=p00 ∧ q11=p01 ∧ q12=p02 := by grind

-- Literal evaluation equality for the preceding coefficient equations.
theorem cubicExpansion {K : Type} [Field K]
    (x y w p00 p01 p02 p11 p12 p22 q00 q01 q02 q11 q12 q22 : K) :
    x*(q00*x^2+q01*x*y+q02*x*w+q11*y^2+q12*y*w+q22*w^2) -
      y*(p00*x^2+p01*x*y+p02*x*w+p11*y^2+p12*y*w+p22*w^2) =
      q00*x^3 + (q01-p00)*x^2*y + q02*x^2*w + (q11-p01)*x*y^2 +
      (q12-p02)*x*y*w + q22*x*w^2 - p11*y^3 - p12*y^2*w - p22*y*w^2 := by grind

-- A quadratic in two variables which vanishes on the three projective
-- points (1,0),(0,1),(1,-1) is zero, in every characteristic.
theorem threePlaneCore {F : Type} [Field F] (a b c : F)
    (h0 : a=0) (h1 : c=0) (h2 : a-b+c=0) : a=0 ∧ b=0 ∧ c=0 := by grind

-- The nonzero alternating form on a three-space has a radical vector
-- (b,-c,a); this calculation includes characteristic two.
theorem alternatingRadical {F : Type} [Field F] (a b c x y z : F) :
    a*(b*y-(-c)*x) + c*(b*z-a*x) + b*((-c)*z-a*y)=0 := by grind

-- Finite counting, with actual injections between finite ordinal types.
theorem finInjectionBound {a b : Nat} (f : Fin a → Fin b)
    (hf : Function.Injective f) : a ≤ b := by
  have hn : (List.map f (List.finRange a)).Nodup := by
    exact List.Pairwise.map f (fun x y h e => h (hf e)) (List.nodup_finRange a)
  have hs : List.map f (List.finRange a) ⊆ List.finRange b := by
    intro x hx
    exact List.mem_finRange x
  have h := List.Nodup.length_le_of_subset hn hs
  simpa using h

theorem linearMultiplierCount (q : Nat) (hq : 2≤q)
    (f : Fin (q*q+q) → Fin (q+1)) (hf : Function.Injective f) : False := by
  have h := finInjectionBound f hf
  have hq2 : 4≤q*q := by
    have h1 := Nat.mul_le_mul_right q hq
    have h2 := Nat.mul_le_mul_left 2 hq
    omega
  omega

theorem quadraticBasepointCount (q : Nat) (hq : 2≤q)
    (f : Fin (q*q+q-1) → Fin 4) (hf : Function.Injective f) : False := by
  have h := finInjectionBound f hf
  have hq2 : 4≤q*q := by
    have h1 := Nat.mul_le_mul_right q hq
    have h2 := Nat.mul_le_mul_left 2 hq
    omega
  omega

-- Packed polynomial arithmetic over the prime field. A degree-n monic
-- modulus is encoded in base p, including its leading coefficient.
def digit (p a i : Nat) : Nat := (a / p^i) % p

def addP (p n a b : Nat) : Nat :=
  if p=2 then a ^^^ b else
  (List.range n).foldl (fun s i => s + ((digit p a i + digit p b i)%p)*p^i) 0

def subP (p n a b : Nat) : Nat :=
  if p=2 then a ^^^ b else
  (List.range n).foldl (fun s i => s + ((digit p a i + p - digit p b i)%p)*p^i) 0

def scaleP (p n a c : Nat) : Nat :=
  if c=0 then 0 else if c=1 then a else
  (List.range n).foldl (fun s i => s + ((digit p a i*c)%p)*p^i) 0

def timesX (p n modulus a : Nat) : Nat :=
  let a' := a*p
  let pn := p^n
  let lead := a'/pn
  subP p n (a'%pn) (scaleP p n (modulus%pn) lead)

def mulP (p n modulus a b : Nat) : Nat :=
  ((List.range n).foldl (fun (acc,x) i =>
    (addP p n acc (scaleP p n x (digit p b i)), timesX p n modulus x)) (0,a)).1

def powP (p n modulus : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 1
  | fuel+1, a, k =>
    if k=0 then 1 else
    let z := powP p n modulus fuel (mulP p n modulus a a) (k/2)
    if k%2=1 then mulP p n modulus a z else z

def monomials (p n modulus a b : Nat) : List Nat :=
  (List.range 5).flatMap (fun i => (List.range (5-i)).map (fun j =>
    mulP p n modulus (powP p n modulus 8 a i) (powP p n modulus 8 b j)))

-- A direct left inverse certificate: all 15 (or 30) columns have explicitly
-- supplied linear functionals with Kronecker-delta pairings. No exhaustive
-- rank search is assumed. The analytic bridge is ordinary linear algebra.
def dotP (p n a b : Nat) : Nat :=
  (List.range n).foldl (fun s i => (s + digit p a i * digit p b i)%p) 0

def dualCheck (p n : Nat) (cols dual : List Nat) : Bool :=
  cols.length==dual.length &&
  (List.range cols.length).all (fun i => (List.range cols.length).all (fun j =>
    dotP p n dual[i]! cols[j]! == (if i==j then 1 else 0)))

-- Rabin irreducibility inputs: X^(p^n)=X modulo the monic f, and a
-- multiplicative inverse of each X^(p^(n/r))-X modulo f for prime r|n.
-- The supplied exponents are small enough that the 64-bit fuel is exact.
def rabinCheck (p n modulus : Nat) (factors : List Nat) : Bool :=
  powP p n modulus 64 p (p^n) == p &&
  factors.all (fun r =>
    let t := subP p n (powP p n modulus 64 p (p^(n/r))) p
    mulP p n modulus t (powP p n modulus 64 t (p^n-2)) == 1)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem binary15 :
    rabinCheck 2 15 32771 [3,5] = true ∧
    dualCheck 2 15 (monomials 2 15 32771 2 320)
      [1,96,4096,4032,1376,4098,160,8192,4064,13668,320,16384,28616,2016,17744] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem binary16 :
    rabinCheck 2 16 83337 [2] = true ∧
    dualCheck 2 16 (monomials 2 16 83337 2 32)
      [16897,544,17408,32768,512,2,64,2560,16384,516,16512,4096,16904,17152,528] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ternary15 :
    rabinCheck 3 15 14348918 [3,5] = true ∧
    dualCheck 3 15 (monomials 3 15 14348918 3 19683)
      [1594324,19683,4860,9565938,6561,3,72171,8019,1594323,3188655,177147,4374,2457,5314410,13932] = true := by decide

def quarticCols : List Nat :=
  let c := monomials 2 30 1073741827 2 64
  c ++ c.map (mulP 2 30 1073741827 559537994)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem quaternary15 :
    rabinCheck 2 30 1073741827 [2,3,5] = true ∧
    mulP 2 30 1073741827 559537994 559537994 = (559537994 ^^^ 1) ∧
    dualCheck 2 30 quarticCols
      [811600897,617614400,382867488,507873312,995101696,204704802,76645536,912466976,983075840,47287332,108039424,519228448,686982184,738427424,1046643760,921765920,672303104,12683296,652411904,604210176,774897664,707922944,775031840,74516512,348192768,810617856,8519712,973147168,820052992,876677120] = true := by decide

#print axioms binary15
#print axioms binary16
#print axioms ternary15
#print axioms quaternary15

#print axioms cubicDivisionCore
#print axioms cubicExpansion
#print axioms threePlaneCore
#print axioms alternatingRadical
#print axioms finInjectionBound
#print axioms linearMultiplierCount
#print axioms quadraticBasepointCount
end GapOneGeneric99
