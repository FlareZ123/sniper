import Std
namespace FivePlaneDegree63
open Lean.Grind

/-- The coefficient matrix of D, aD, bD, abD, C, aC for
 a=T, b=(T+1)^2, D=a-b, C=b(1+a) is unimodular over Z.
 The following inverse-kernel certificate works in every characteristic. -/
theorem coeff_basis {K : Type} [CommRing K] (u v w h j k : K)
    (r0 : -u-w+j=0)
    (r1 : -u-v-3*w-h+3*j+k=0)
    (r2 : -u-v-4*w-3*h+3*j+3*k=0)
    (r3 : -v-3*w-4*h+j+3*k=0)
    (r4 : -w-3*h+k=0)
    (r5 : -h=0) :
    u=0 ∧ v=0 ∧ w=0 ∧ h=0 ∧ j=0 ∧ k=0 := by grind

/-- An explicit integral inverse for that coefficient matrix. -/
theorem coeff_inverse {K : Type} [CommRing K] (r0 r1 r2 r3 r4 r5 : K) :
    let u := -2*r0+r1-r3+2*r4-3*r5
    let v := -r0+r2-2*r3+3*r4-4*r5
    let w := -r1+r2-2*r4+4*r5
    let h := -r5
    let j := -r0+r2-r3+r5
    let k := -r1+r2-r4+r5
    (-u-w+j=r0 ∧ -u-v-3*w-h+3*j+k=r1 ∧
    -u-v-4*w-3*h+3*j+3*k=r2 ∧ -v-3*w-4*h+j+3*k=r3 ∧
    -w-3*h+k=r4 ∧ -h=r5) := by dsimp; grind

/-- The six coefficient polynomials, with degrees at most five. -/
theorem polynomial_expansions {K : Type} [CommRing K] (a : K) :
    let b := (a+1)*(a+1)
    let D := a-b
    let C := b*(1+a)
    D = -a*a-a-1 ∧ a*D = -a*a*a-a*a-a ∧
    b*D = -a^4-3*a^3-4*a^2-3*a-1 ∧
    a*b*D = -a^5-3*a^4-4*a^3-3*a^2-a ∧
    C = a^3+3*a^2+3*a+1 ∧
    a*C = a^4+3*a^3+3*a^2+a := by dsimp; grind

/-- Formal derivative of the five restricted Plucker equations.  The tangent
 at each of the five points is only the corresponding radial line. -/
theorem transversality {K : Type} [Field K] (i : Fin 5) (A B C D : K) :
    let x : K := if i=0 ∨ i=4 then 1 else 0
    let y : K := if i=1 then 1 else if i=4 then -1 else 0
    let z : K := if i=2 ∨ i=4 then 1 else 0
    let t : K := if i=3 ∨ i=4 then 1 else 0
    (A-D)*y+(x-t)*B=0 → (A-D)*z+(x-t)*C=0 →
    D*(x-z)+t*(A-C)=0 → C*(t+y)+z*(D+B)=0 →
    D*(z+y)+t*(C+B)=0 →
    ∃ r : K, A=r*x ∧ B=r*y ∧ C=r*z ∧ D=r*t := by
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
  rcases hi with rfl|rfl|rfl|rfl|rfl <;> simp <;> grind

/-- Base-p polynomial-basis encoding of the seven small fields. -/
def basePrime (q : Nat) : Nat := if q = 4 || q = 8 then 2 else if q = 9 then 3 else q

def digit (p a i : Nat) : Nat := (a / p^i) % p

def add (q a b : Nat) : Nat :=
  let p := basePrime q
  if q = 4 || q = 8 || q = 9 then
    (digit p a 0 + digit p b 0)%p + p*((digit p a 1 + digit p b 1)%p) +
      (if q=8 then 4*((digit p a 2 + digit p b 2)%p) else 0)
  else (a+b)%q

def neg (q a : Nat) : Nat :=
  let p := basePrime q
  if q = 4 || q = 8 || q = 9 then
    (p-digit p a 0)%p + p*((p-digit p a 1)%p) +
      (if q=8 then 4*((p-digit p a 2)%p) else 0)
  else (q-a)%q

def sub (q a b : Nat) : Nat := add q a (neg q b)

/-- Products in F_p[T]/(T^2+T+1), F_2[T]/(T^3+T+1), or
 F_3[T]/(T^2+1), respectively. For prime q use modular multiplication. -/
def mul (q a b : Nat) : Nat :=
  let p := basePrime q
  if q = 4 || q = 8 || q = 9 then
    let a0 := digit p a 0
    let a1 := digit p a 1
    let a2 := digit p a 2
    let b0 := digit p b 0
    let b1 := digit p b 1
    let b2 := digit p b 2
    let c0 := a0*b0
    let c1 := a0*b1+a1*b0
    let c2 := a0*b2+a1*b1+a2*b0
    let c3 := a1*b2+a2*b1
    let c4 := a2*b2
    if q=4 then (c0+c2)%2 + 2*((c1+c2)%2)
    else if q=8 then (c0+c3)%2 + 2*((c1+c3+c4)%2) + 4*((c2+c4)%2)
    else (c0+9-c2)%3 + 3*(c1%3)
  else (a*b)%q

def intElt (q : Nat) (a : Int) : Nat := (a % Int.ofNat (basePrime q)).toNat

/-- Horner in the coefficient field. -/
def eval (q : Nat) (coeff : List Nat) (a : Nat) : Nat :=
  coeff.reverse.foldl (fun r c => add q (mul q r a) c) 0

/-- Horner in the quotient by T^2+bT+a. -/
def rem2 (q : Nat) (coeff : List Nat) (a b : Nat) : Nat × Nat :=
  coeff.reverse.foldl (fun (r,s) c =>
    (sub q c (mul q a s),sub q r (mul q b s))) (0,0)

def noSmallFactor (q : Nat) (coeff : List Nat) : Bool :=
  (List.range q).all (fun a => eval q coeff a != 0) &&
  (List.range q).all (fun a => (List.range q).all (fun b => rem2 q coeff a b != (0,0)))

/-- Explicit preimage of a coefficient vector under the unimodular map,
 using the same six coordinates as coeff_inverse. -/
def inverseVec (q : Nat) (r : Array Nat) : Array Nat :=
  let mat : Array (Array Int) := #[#[-2,1,0,-1,2,-3],#[-1,0,1,-2,3,-4],
    #[0,-1,1,0,-2,4],#[0,0,0,0,0,-1],#[-1,0,1,-1,0,1],#[0,-1,1,0,-1,1]]
  mat.map (fun row => (List.range 6).foldl (fun s i => add q s (mul q (intElt q row[i]!) r[i]!)) 0)

/-- A point of the affine chart of P(W+Fw0) outside P(W) is uniquely given
 by x,y,z,t. True means not all five Plucker quadrics vanish. -/
def pointOK (q : Nat) (u : Array Nat) (x y z t : Nat) : Bool :=
  let p12 := sub q x t
  let p13 := u[0]!
  let p14 := sub q u[2]! t
  let p15 := add q u[4]! z
  let p23 := u[1]!
  let p24 := sub q u[3]! t
  let p25 := add q u[5]! t
  let p34 := y
  let p35 := z
  let p45 := t
  let Q := fun a b c d e g => add q (sub q (mul q a b) (mul q c d)) (mul q e g)
  Q p12 p34 p13 p24 p14 p23 != 0 ||
  Q p12 p35 p13 p25 p15 p23 != 0 ||
  Q p12 p45 p14 p25 p15 p24 != 0 ||
  Q p13 p45 p14 p35 p15 p34 != 0 ||
  Q p23 p45 p24 p35 p25 p34 != 0

def fiberOK (q : Nat) (u : Array Nat) : Bool :=
  (List.range q).all (fun x => (List.range q).all (fun y =>
    (List.range q).all (fun z => (List.range q).all (fun t => pointOK q u x y z t))))

def witnessOK (q : Nat) (c : Array Nat) : Bool :=
  noSmallFactor q c.toList && fiberOK q (inverseVec q c)

/-- The finite check covers every tuple, not a sampled subset. -/
theorem fiber_complete (q : Nat) (u : Array Nat) (h : fiberOK q u = true)
    (x y z t : Fin q) : pointOK q u x.val y.val z.val t.val = true := by
  unfold fiberOK at h
  have h1 := (List.all_eq_true.mp h) x.val (List.mem_range.mpr x.isLt)
  have h2 := (List.all_eq_true.mp h1) y.val (List.mem_range.mpr y.isLt)
  have h3 := (List.all_eq_true.mp h2) z.val (List.mem_range.mpr z.isLt)
  exact (List.all_eq_true.mp h3) t.val (List.mem_range.mpr t.isLt)

/-- The checked polynomial has no root and no monic quadratic divisor. -/
theorem factor_complete (q : Nat) (c : List Nat) (h : noSmallFactor q c = true)
    (a b : Fin q) : (eval q c a.val != 0) = true ∧
        (rem2 q c a.val b.val != (0,0)) = true := by
  unfold noSmallFactor at h
  rw [Bool.and_eq_true] at h
  exact ⟨List.all_eq_true.mp h.1 a.val (List.mem_range.mpr a.isLt),
    List.all_eq_true.mp (List.all_eq_true.mp h.2 a.val (List.mem_range.mpr a.isLt))
      b.val (List.mem_range.mpr b.isLt)⟩

/-- Defining polynomials for the three nonprime coefficient fields have no
 roots over their prime fields. Degrees two and three suffice. -/
theorem base_fields :
    (List.range 2).all (fun a => eval 2 [1,1,1] a != 0) = true ∧
    (List.range 2).all (fun a => eval 2 [1,1,0,1] a != 0) = true ∧
    (List.range 3).all (fun a => eval 3 [1,0,1] a != 0) = true := by decide +kernel

set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem witnesses :
    witnessOK 2 #[1,0,1,0,0,1] = true ∧
    witnessOK 3 #[1,0,0,2,1,1] = true ∧
    witnessOK 4 #[1,0,1,0,0,1] = true ∧
    witnessOK 5 #[1,0,2,1,3,1] = true ∧
    witnessOK 7 #[1,1,4,2,4,1] = true ∧
    witnessOK 8 #[1,0,1,0,0,1] = true ∧
    witnessOK 9 #[4,2,1,3,0,1] = true := by decide +kernel

#print axioms coeff_basis
#print axioms coeff_inverse
#print axioms polynomial_expansions
#print axioms transversality
#print axioms fiber_complete
#print axioms factor_complete
#print axioms base_fields
#print axioms witnesses
end FivePlaneDegree63
