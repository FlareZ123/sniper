import Std

/-! Independent finite rank certificate for Agent11's graded-companion
inverse theorem. Matrix entries use the exponential/determinant formula
for wedge raising coefficients, not the author's path DP. Only minors
of P_j v0 and Q_j v0 are needed. The exterior-algebra identity linking
this exact computation to the operators is proved in the review. -/
namespace GradedInverseReview7

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def insertions (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y::ys => (x::y::ys)::(insertions x ys).map (fun zs => y::zs)

def perms : List Nat → List (List Nat)
  | [] => [[]]
  | x::xs => (perms xs).flatMap (insertions x)

def inversions : List Nat → Nat
  | [] => 0
  | x::xs => (xs.filter (fun y => decide (y<x))).length+inversions xs

def sgn (n : Nat) : Int := if n%2=0 then 1 else -1

/-- Coefficient of raising power L^(sum b-sum a), by a signed
multinomial determinant. The lists a,b are increasing wedge indices. -/
def raiseCoeff (a b : List Nat) : Int :=
  if b.sum<a.sum then 0 else
    ((perms a).map fun c =>
      let pairs := List.zip b c
      if pairs.all (fun z => decide (z.2≤z.1)) then
        sgn (inversions c) * Int.ofNat
          (fac (b.sum-a.sum) / (pairs.map (fun z => fac (z.1-z.2))).prod)
      else 0).sum

def choose : List Nat → Nat → List (List Nat)
  | _, 0 => [[]]
  | [], _+1 => []
  | x::xs, k+1 => ((choose xs k).map (fun a => x::a)) ++ choose xs (k+1)

def ins (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y::ys => if x≤y then x::y::ys else y::ins x ys

/-- Literal coefficient pair (P_j v0,Q_j v0) at wedge b. For an
intermediate wedge z the wrap R_j replaces the last index m-1 by m-j;
each z determines its unique possible raising exponent i. -/
def entry (m h j : Nat) (b : List Nat) : Int × Int :=
  let a := List.range h
  let P := ((choose (List.range m) h).map fun z =>
    let pre := z.take (h-1)
    if z.getLast? = some (m-1) ∧ m-j ∉ pre then
      sgn ((pre.filter (fun x => decide (m-j<x))).length) *
        raiseCoeff a z * raiseCoeff (ins (m-j) pre) b
    else 0).sum
  (P, raiseCoeff a b)

def minor (x y : Int×Int) : Nat := (x.1*y.2-x.2*y.1).natAbs

def gcdMinors : List (Int×Int) → Nat
  | [] => 0
  | x::xs => xs.foldl (fun g y => Nat.gcd g (minor x y)) (gcdMinors xs)

theorem cert_7_3_6 :
  gcdMinors ([[0,4,6],[1,3,6]].map (entry 7 3 6)) = 26754 := by decide

theorem cert_8_3_8 :
  gcdMinors ([[0,4,7],[0,5,6],[1,3,7]].map (entry 8 3 8)) = 3264 := by decide

theorem cert_9_3_8 :
  gcdMinors ([[0,6,8],[1,5,8],[1,6,7],[2,4,8],[3,5,6]].map (entry 9 3 8)) = 191862 := by decide

theorem cert_8_4_6 :
  gcdMinors ([[0,4,6,7],[1,3,6,7],[1,4,5,7]].map (entry 8 4 6)) = 565488 := by decide

theorem cert_8_4_8 :
  gcdMinors ([[0,2,6,7],[0,3,5,7],[0,4,5,6],[1,2,5,7]].map (entry 8 4 8)) = 14688 := by decide

theorem factorizations :
    26754 = 2*3*7^3*13 ∧
    3264 = 2^6*3*17 ∧
    191862 = 2*3^3*11*17*19 ∧
    565488 = 2^4*3^3*7*11*17 ∧
    14688 = 2^5*3^3*17 := by decide

/-- Independent multiplicity test for the degree-eight polynomial in
F17: g=X^8+u X^6+2u^2 X^4+4u^3 X^2+b. The order of vanishing
at x is the first nonzero Hasse/Taylor coefficient. -/
def taylorMon (n j x : Nat) : Nat :=
  if j≤n then (fac n/(fac j*fac (n-j)))*x^(n-j) else 0

def hasse (u b x j : Nat) : Nat :=
  (taylorMon 8 j x + u*taylorMon 6 j x +
    2*u*u*taylorMon 4 j x + 4*u*u*u*taylorMon 2 j x +
    b*taylorMon 0 j x)%17

def multiplicity (u b x : Nat) : Nat :=
  ((List.range 9).takeWhile (fun j => hasse u b x j==0)).length

def splits (u b : Fin 17) : Prop :=
  ((List.range 17).map (multiplicity u.val b.val)).sum = 8

instance (u b : Fin 17) : Decidable (splits u b) := by unfold splits; infer_instance

/-- Complete splitting classification, including all repeated-root
polynomials, not just squarefree candidates. -/
theorem split_classification :
  ∀ u b : Fin 17, splits u b ↔
    (u=0 ∧ (b=0 ∨ b=1 ∨ b=16)) ∨
    (u.val ∈ [1,2,4,8,9,13,15,16] ∧ b.val=(9*u.val^4)%17) := by decide

theorem square_membership :
  ∀ u : Fin 17, (u.val ∈ [1,2,4,8,9,13,15,16]) ↔
    ∃ t : Fin 17, t≠0 ∧ t*t=u := by decide

/-- The coefficient expansion for the centered AP family with parameter
u=t^2, using exact mod-17 elementary symmetric coefficients. -/
theorem ap_coefficients :
  ∀ u : Fin 17, (1+9+8+15 : Fin 17)*u = 16*u ∧
    (1*9+1*8+1*15+9*8+9*15+8*15 : Fin 17)*u*u=2*u*u ∧
    (1*9*8+1*9*15+1*8*15+9*8*15 : Fin 17)*u*u*u=13*u*u*u ∧
    (1*9*8*15 : Fin 17)*u*u*u*u=9*u*u*u*u := by decide

def qr (x : Fin 17) : Prop :=
  x=1 ∨ x=2 ∨ x=4 ∨ x=8 ∨ x=9 ∨ x=13 ∨ x=15 ∨ x=16
instance (x : Fin 17) : Decidable (qr x) := by unfold qr; infer_instance

def tripleOccurs (s : Fin 17) : Prop :=
  ∃ x y z : Fin 17, qr x ∧ qr y ∧ qr z ∧ x≠y ∧ x≠z ∧ y≠z ∧ x+y+z=s
instance (s : Fin 17) : Decidable (tripleOccurs s) := by unfold tripleOccurs; infer_instance

theorem qr_image : ∀ s : Fin 17, tripleOccurs s ↔ s≠0 := by decide

def qrAP (a d : Fin 17) : Prop :=
  d≠0 ∧ ∀ x : Fin 17, qr x ↔ ∃ i : Fin 8,
    a + (⟨i.val, by omega⟩ : Fin 17)*d=x
instance (a d : Fin 17) : Decidable (qrAP a d) := by unfold qrAP; infer_instance

theorem qr_not_AP : ¬∃ a d : Fin 17, qrAP a d := by decide

def determinant (mat : List (List Int)) : Int :=
  ((perms (List.range mat.length)).map fun p =>
    sgn (inversions p) *
      ((List.zip mat p).map (fun z => (z.1[z.2]?).getD 0)).prod).sum

def relMatrix : List (List Int) :=
  [[1,1,-1,0,0,-1,0],[0,1,0,-1,-1,0,0],[1,-1,0,0,0,0,-1],
   [1,-1,1,-1,0,-1,0],[1,0,0,1,-1,-1,0],[0,0,0,0,1,-1,-1],
   [0,-1,0,0,-1,0,1]]

theorem rel_determinants :
    determinant relMatrix = 17 ∧
    determinant ((relMatrix.take 6).map (fun row => row.take 6))=1 := by decide

#print axioms cert_7_3_6
#print axioms cert_8_3_8
#print axioms cert_9_3_8
#print axioms cert_8_4_6
#print axioms cert_8_4_8
#print axioms factorizations
#print axioms split_classification
#print axioms square_membership
#print axioms ap_coefficients
#print axioms qr_image
#print axioms qr_not_AP
#print axioms rel_determinants
end GradedInverseReview7
