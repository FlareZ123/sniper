import Std

noncomputable section

/-! Literal 4-by-4 counterexample to rational realization of rank two.
The rank-at-most-two predicate is the standard vanishing of every 3-minor;
rank exactly two also requires a nonzero 2-minor (our identity anchor).
The nonexistence of a rational completion is proved over Lean's exact Rat.
The real witness is given in the accompanying proof; the finite quadratic
extension calculation below checks its matrix minors exactly. -/
namespace RankTwoRational88

abbrev Mat4 (K : Type) := Fin 4 → Fin 4 → K

def det3 {K : Type} [Add K] [Sub K] [Mul K] (M : Mat4 K)
    (i j k a b c : Fin 4) : K :=
  M i a * (M j b * M k c - M j c * M k b) -
  M i b * (M j a * M k c - M j c * M k a) +
  M i c * (M j a * M k b - M j b * M k a)

def RankLE2 {K : Type} [Zero K] [Add K] [Sub K] [Mul K] (M : Mat4 K) : Prop :=
  ∀ i j k a b c : Fin 4, det3 M i j k a b c = 0

-- The exact interval matrix has four [-2,2] stars and twelve binary point entries.
def box (i j : Fin 4) : Rat × Rat :=
  if (i = 0 ∧ j = 2) ∨ (i = 1 ∧ j = 3) ∨
     (i = 2 ∧ j = 0) ∨ (i = 3 ∧ j = 1) then (-2,2)
  else if (i = 0 ∧ j = 0) ∨ (i = 0 ∧ j = 3) ∨
          (i = 1 ∧ j = 1) ∨ (i = 1 ∧ j = 2) ∨
          (i = 2 ∧ j = 1) ∨ (i = 2 ∧ j = 3) ∨
          (i = 3 ∧ j = 0) ∨ (i = 3 ∧ j = 2) then (1,1)
  else (0,0)

def InBox (M : Mat4 Rat) : Prop :=
  ∀ i j : Fin 4, (box i j).1 ≤ M i j ∧ M i j ≤ (box i j).2

theorem no_rat_sqrt_five (a : Rat) : a^2 ≠ 5 := by
  intro h
  have hn := congrArg Rat.num h
  simp at hn
  have hn2 : a.num * a.num = 5 := by simpa [Int.pow_succ] using hn
  have hm := congrArg (fun z : Int => z % 3) hn2
  rw [Int.mul_emod] at hm
  have hc : a.num % 3 = 0 ∨ a.num % 3 = 1 ∨ a.num % 3 = 2 := by omega
  rcases hc with h0 | h1 | h2 <;> simp_all

theorem four_star_scalar_obstruction (x y z w : Rat)
    (h1 : x*z = -1) (h2 : x+w = 1) (h3 : y+z = 1)
    (h4 : y*w = -1) : False := by
  have h5 : x+z = 1 := by grind
  have h6 : (2*x-1)^2 = 5 := by grind
  exact no_rat_sqrt_five (2*x-1) h6

theorem no_rational_completion (M : Mat4 Rat) (hM : InBox M) (hR : RankLE2 M) : False := by
  have h00 : M 0 0 = 1 := by have h := hM 0 0; simp [box] at h; grind
  have h01 : M 0 1 = 0 := by have h := hM 0 1; simp [box] at h; grind
  have h03 : M 0 3 = 1 := by have h := hM 0 3; simp [box] at h; grind
  have h10 : M 1 0 = 0 := by have h := hM 1 0; simp [box] at h; grind
  have h11 : M 1 1 = 1 := by have h := hM 1 1; simp [box] at h; grind
  have h12 : M 1 2 = 1 := by have h := hM 1 2; simp [box] at h; grind
  have h21 : M 2 1 = 1 := by have h := hM 2 1; simp [box] at h; grind
  have h22 : M 2 2 = 0 := by have h := hM 2 2; simp [box] at h; grind
  have h23 : M 2 3 = 1 := by have h := hM 2 3; simp [box] at h; grind
  have h30 : M 3 0 = 1 := by have h := hM 3 0; simp [box] at h; grind
  have h32 : M 3 2 = 1 := by have h := hM 3 2; simp [box] at h; grind
  have h33 : M 3 3 = 0 := by have h := hM 3 3; simp [box] at h; grind
  have h1 := hR 0 1 2 0 1 2
  have h2 := hR 0 1 2 0 1 3
  have h3 := hR 0 1 3 0 1 2
  have h4 := hR 0 1 3 0 1 3
  simp [det3,h00,h01,h03,h10,h11,h12,h21,h22,h23,h30,h32,h33] at h1 h2 h3 h4
  apply four_star_scalar_obstruction (M 2 0) (M 3 1) (M 0 2) (M 1 3) <;> grind

-- Exact arithmetic in Z[s]/(s^2-5), represented by (a,b) = a+b*s.
-- All witness entries are doubled, so the real embedding is (a+b*sqrt(5))/2.
abbrev Quad := Int × Int
instance : Zero Quad := ⟨(0,0)⟩
instance : Add Quad := ⟨fun (a,b) (c,d) => (a+c,b+d)⟩
instance : Sub Quad := ⟨fun (a,b) (c,d) => (a-c,b-d)⟩
instance : Mul Quad := ⟨fun (a,b) (c,d) => (a*c+5*b*d,a*d+b*c)⟩

def qp : Quad := (1,1)
def qm : Quad := (1,-1)
def qone : Quad := (2,0)

def witness (i j : Fin 4) : Quad :=
  if (i = 0 ∧ j = 2) ∨ (i = 2 ∧ j = 0) then
    if i = 0 then qm else qp
  else if (i = 1 ∧ j = 3) ∨ (i = 3 ∧ j = 1) then
    if i = 1 then qm else qp
  else if (box i j).1 = 1 then qone else 0

theorem quadratic_product : qp * qm = (-4,0) := by decide

theorem quadratic_sum : qp + qm = qone := by decide

-- The witness has both a 2-by-2 identity anchor and all 3-minors zero.
theorem witness_anchor : witness 0 0 = qone ∧ witness 0 1 = 0 ∧
    witness 1 0 = 0 ∧ witness 1 1 = qone := by decide

-- Four border minors are sufficient for this anchored matrix. All six-index
-- minors are checked below via the factorization identity in exact arithmetic.
def U (i : Fin 4) : Quad × Quad :=
  if i = 0 then (qone,0) else if i = 1 then (0,qone)
  else if i = 2 then (qp,qone) else (qone,qp)
def V (j : Fin 4) : Quad × Quad :=
  if j = 0 then (qone,0) else if j = 1 then (0,qone)
  else if j = 2 then (qm,qone) else (qone,qm)

theorem witness_factor : ∀ i j : Fin 4,
    qone * witness i j = (U i).1*(V j).1+(U i).2*(V j).2 := by decide

-- Finite 3-minors, including repeated indices, have the same polynomial
-- interpretation under the real embedding s -> sqrt(5).
-- Direct decision over 4^6 tuples (no native evaluation/extra axiom).
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem witness_rankLE2 : RankLE2 witness := by
  unfold RankLE2
  decide

#print axioms no_rat_sqrt_five
#print axioms four_star_scalar_obstruction
#print axioms no_rational_completion
#print axioms quadratic_product
#print axioms quadratic_sum
#print axioms witness_anchor
#print axioms witness_factor
#print axioms witness_rankLE2
end RankTwoRational88
