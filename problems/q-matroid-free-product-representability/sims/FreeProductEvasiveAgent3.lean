import Std

namespace FreeProductEvasiveAgent3

/-- The subspaces of the source q-system, together with the rational preimages
    of K-hyperplanes.  The hypotheses are exactly the elementary dimension facts
    verified in the accompanying proof for a block extension of uniform factors. -/
structure HyperplaneData (S H : Type) where
  k1 : Nat
  k2 : Nat
  positive : 0 < k1 + k2
  dim : S → Nat
  topDim : S → Nat
  projDim : S → Nat
  sub : S → S → Prop
  slice : H → S
  containsTop : H → Prop
  dimFormula : ∀ A, dim A = topDim A + projDim A
  dimMono : ∀ A B, sub A B → dim A ≤ dim B
  topMono : ∀ A B, sub A B → topDim A ≤ topDim B
  projMono : ∀ A B, sub A B → projDim A ≤ projDim B
  subspaceChoice : ∀ A d, d ≤ dim A → ∃ B, sub B A ∧ dim B = d
  upperUniform : ∀ h, ¬ containsTop h → topDim (slice h) < k1
  lowerUniform : ∀ h, containsTop h → projDim (slice h) < k2

namespace HyperplaneData
variable {S H : Type} (D : HyperplaneData S H)

/-- Corollary 82's condition for a *full basis*. -/
def sourceBasis (A : S) : Prop :=
  D.dim A = D.k1 + D.k2 ∧ D.topDim A ≤ D.k1

/-- All source bases span the ambient K-space, expressed by hyperplane incidence. -/
def allBasesSpan : Prop :=
  ∀ A, D.sourceBasis A → ∀ h, ¬ D.sub A (D.slice h)

/-- Definitions 80–81 with h=k-1 and exceptional subspace the top block. -/
def evasive : Prop :=
  ∀ h, ¬ D.containsTop h → D.dim (D.slice h) ≤ D.k1 + D.k2 - 1

/-- Full logical core of the answer to EJC 32(3) P3.52 §6 question 3.
    No unproved generic-rank or finite-size hypothesis is introduced. -/
theorem evasive_iff_all_bases_span : D.evasive ↔ D.allBasesSpan := by
  constructor
  · intro hE A hA h hsub
    rcases hA with ⟨hd, ht⟩
    by_cases hT : D.containsTop h
    · have hP := D.lowerUniform h hT
      have hm := D.projMono A (D.slice h) hsub
      have hF := D.dimFormula A
      omega
    · have hdim := hE h hT
      have hm := D.dimMono A (D.slice h) hsub
      have hp := D.positive
      omega
  · intro hAll h hT
    by_cases hgood : D.dim (D.slice h) ≤ D.k1 + D.k2 - 1
    · exact hgood
    · exfalso
      have hp := D.positive
      have hle : D.k1 + D.k2 ≤ D.dim (D.slice h) := by omega
      obtain ⟨A,hsub,hd⟩ := D.subspaceChoice (D.slice h) (D.k1+D.k2) hle
      have htop := D.upperUniform h hT
      have hm := D.topMono A (D.slice h) hsub
      have hB : D.sourceBasis A := ⟨hd, by omega⟩
      exact hAll A hB h hsub

#print axioms evasive_iff_all_bases_span
end HyperplaneData

/-- The general free-product rank formula on a hyperplane preimage. -/
def freeRank (k1 r1 m r2 : Nat) : Nat := r2 + r1 + min (k1-r1) (m-r2)

theorem freeRank_eq_min {k1 r1 m r2 : Nat} (h1 : r1 ≤ k1) (h2 : r2 ≤ m) :
    freeRank k1 r1 m r2 = min (k1+r2) (r1+m) := by
  simp only [freeRank]
  omega

/-- Precisely when a hyperplane preimage has less than full free-product rank. -/
theorem general_hyperplane_test {k1 k2 r1 m r2 : Nat}
    (h1 : r1 ≤ k1) (h2 : r2 ≤ m) (h3 : r2 ≤ k2) :
    freeRank k1 r1 m r2 < k1+k2 ↔ r2 < k2 ∨ r1+m < k1+k2 := by
  rw [freeRank_eq_min h1 h2]
  omega

#print axioms freeRank_eq_min
#print axioms general_hyperplane_test

/-! Concrete F_16 = F_2[a]/(a^4+a+1), with binary polynomial coefficients.
    The field operations below are fully finite; field-law and witness checks use
    kernel `decide`, never `native_decide`. -/
abbrev F16 := BitVec 4

def add16 (x y : F16) : F16 := x ^^^ y

def xtime (x : F16) : F16 :=
  (x <<< 1) ^^^ (if x.getLsbD 3 then 3 else 0)

def mul16 (x y : F16) : F16 :=
  add16 (add16 (if y.getLsbD 0 then x else 0)
    (if y.getLsbD 1 then xtime x else 0))
    (add16 (if y.getLsbD 2 then xtime (xtime x) else 0)
      (if y.getLsbD 3 then xtime (xtime (xtime x)) else 0))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem add16_laws :
    (∀ x y : F16, add16 x y = add16 y x) ∧
    (∀ x y z : F16, add16 (add16 x y) z = add16 x (add16 y z)) ∧
    (∀ x : F16, add16 x 0 = x ∧ add16 x x = 0) := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem mul16_laws :
    (∀ x y : F16, mul16 x y = mul16 y x) ∧
    (∀ x y z : F16, mul16 (mul16 x y) z = mul16 x (mul16 y z)) ∧
    (∀ x : F16, mul16 x 1 = x ∧ mul16 x 0 = 0) ∧
    (∀ x y z : F16, mul16 x (add16 y z) = add16 (mul16 x y) (mul16 x z)) ∧
    (∀ x : F16, x ≠ 0 → ∃ y : F16, mul16 x y = 1) := by decide

abbrev Vec3 := F16 × F16 × F16

def addVec (u v : Vec3) : Vec3 :=
  (add16 u.1 v.1, add16 u.2.1 v.2.1, add16 u.2.2 v.2.2)

def zeroVec : Vec3 := (0,0,0)

/-- Rows of the witness matrix are [1,a,0,a^3,0], [0,0,1,a,0], [0,0,0,0,1]. -/
def cols : Fin 5 → Vec3
  | 0 => (1,0,0)
  | 1 => (2,0,0)
  | 2 => (0,1,0)
  | 3 => (8,2,0)
  | 4 => (0,0,1)

def sumMask (u : BitVec 5) : Vec3 :=
  (List.finRange 5).foldl (fun s i => addVec s (if u.getLsbD i.val then cols i else zeroVec)) zeroVec

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
/-- The five columns are F_2-independent, hence define a 5-dimensional q-system. -/
theorem independentCols : ∀ x y : BitVec 5, sumMask x = sumMask y → x = y := by decide

/-- Top block intersection has exactly the four vectors from the first two columns. -/
theorem topIntersection : ∀ x : BitVec 5,
    ((sumMask x).2.1 = 0 ∧ (sumMask x).2.2 = 0) ↔ x.toNat < 4 := by decide

/-- A non-top-containing hyperplane normalizes to row (1,b,c).
    First two row values are 1,a. It is impossible for both b and a^3+a*b
    to lie in their F_2-span. Thus row rank is at least 3, so hyperplane weight ≤2. -/
def inW (x : F16) : Bool := x.toNat < 4

theorem noBadBeta : ∀ b : F16, ¬ (inW b = true ∧ inW (add16 8 (mul16 2 b)) = true) := by decide

def dot (b c : F16) (u : Vec3) : F16 :=
  add16 u.1 (add16 (mul16 b u.2.1) (mul16 c u.2.2))

/-- Direct exhaustive verification of every one of the 16^2 normalized
    nonexceptional hyperplanes. Count their literal q-system intersection vectors. -/
def weightCount (b c : F16) : Nat :=
  ((List.finRange 32).filter (fun u => dot b c (sumMask (BitVec.ofNat 5 u.val)) == 0)).length

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem allNonTopWeights : ∀ b c : F16, weightCount b c ≤ 4 := by decide

/-- The distinguished rational 3-space (columns 1,3,4) has intersection dimension
    one with the top, yet is K-dependent: all three third coordinates vanish. -/
theorem badBasisLiteral :
    (cols 0).2.2 = 0 ∧ (cols 2).2.2 = 0 ∧ (cols 3).2.2 = 0 ∧
    (cols 0).1 = 1 ∧ (cols 2).2.1 = 1 ∧ (cols 4).2.2 = 1 := by decide

#print axioms add16_laws
#print axioms mul16_laws
#print axioms independentCols
#print axioms topIntersection
#print axioms noBadBeta
#print axioms allNonTopWeights
#print axioms badBasisLiteral
end FreeProductEvasiveAgent3
