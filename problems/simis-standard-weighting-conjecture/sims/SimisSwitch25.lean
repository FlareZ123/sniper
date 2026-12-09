import Std

/-! Independent all-power packing core for the two-defect construction.
The resource predicate C u v may describe membership in J^u K^v of a
fixed monomial. It need not factor over variables. -/
namespace SimisSwitch25

abbrev Cost := Nat → Nat → Prop

def Antitone (C : Cost) : Prop :=
  ∀ u v u' v', u' ≤ u → v' ≤ v → C u v → C u' v'

def Pack (C : Cost) (a b d e k : Nat) : Prop :=
  ∃ p q u v : Nat,
    p + q + u + v = k ∧ q + v ≤ a ∧ p + v ≤ b ∧
    q + u ≤ d ∧ p + u ≤ e ∧ C u v

def umin (a b k : Nat) : Nat := k - (a+b)
def vmin (d e k : Nat) : Nat := k - (d+e)

def Cuts (C : Cost) (a b d e k : Nat) : Prop :=
  k ≤ b+d ∧ k ≤ a+e ∧ C (umin a b k) (vmin d e k)

/-- The two forced deficits cannot both be positive. -/
theorem exclusive_deficits (a b d e k : Nat)
    (h₁ : k ≤ b+d) (h₂ : k ≤ a+e) :
    umin a b k = 0 ∨ vmin d e k = 0 := by
  unfold umin vmin
  omega

/-- Necessity follows from outer capacities and monotonicity of the
resource predicate, with no numerical assumption on resource dimensions. -/
theorem pack_to_cuts (C : Cost) (hC : Antitone C) (a b d e k : Nat) :
    Pack C a b d e k → Cuts C a b d e k := by
  rintro ⟨p,q,u,v,hk,ha,hb,hd,he,hres⟩
  refine ⟨by omega, by omega, ?_⟩
  apply hC u v (umin a b k) (vmin d e k) _ _ hres
  · unfold umin; omega
  · unfold vmin; omega

/-- Independent constructive proof: choose the whole deficient side's
capacities when one deficit is positive, otherwise use only free cells. -/
theorem cuts_to_pack (C : Cost) (a b d e k : Nat) :
    Cuts C a b d e k → Pack C a b d e k := by
  rintro ⟨hbd,hae,hres⟩
  by_cases hab : a+b < k
  · have hv : vmin d e k = 0 := by unfold vmin; omega
    have hu : umin a b k = k-(a+b) := rfl
    refine ⟨b,a,k-(a+b),0,?_,?_,?_,?_,?_,?_⟩ <;> try omega
    simpa [hu,hv] using hres
  · by_cases hde : d+e < k
    · have hu : umin a b k = 0 := by unfold umin; omega
      have hv : vmin d e k = k-(d+e) := rfl
      refine ⟨e,d,0,k-(d+e),?_,?_,?_,?_,?_,?_⟩ <;> try omega
      simpa [hu,hv] using hres
    · have hu : umin a b k = 0 := by unfold umin; omega
      have hv : vmin d e k = 0 := by unfold vmin; omega
      let p := min k (min b e)
      have hp : p ≤ k ∧ p ≤ b ∧ p ≤ e := by dsimp [p]; omega
      have hq : k-p ≤ a ∧ k-p ≤ d := by dsimp [p]; omega
      refine ⟨p,k-p,0,0,?_,?_,?_,?_,?_,?_⟩ <;> try omega
      simpa [hu,hv] using hres

theorem packing_iff (C : Cost) (hC : Antitone C) (a b d e k : Nat) :
    Pack C a b d e k ↔ Cuts C a b d e k :=
  ⟨pack_to_cuts C hC a b d e k, cuts_to_pack C a b d e k⟩

/-- Testing a pure J or K slice exactly recovers that cost. -/
theorem recover_left (C : Cost) (hC : Antitone C) (k : Nat) :
    Pack C 0 0 k k k ↔ C k 0 := by
  rw [packing_iff C hC]
  simp [Cuts, umin, vmin, Nat.le_add_right]

theorem recover_right (C : Cost) (hC : Antitone C) (k : Nat) :
    Pack C k k 0 0 k ↔ C 0 k := by
  rw [packing_iff C hC]
  simp [Cuts, umin, vmin, Nat.le_add_right]

/-- Forced deficits scale exactly under positive monomial powers. -/
theorem scale_deficits (a b d e k t : Nat) :
    umin (t*a) (t*b) (t*k) = t*umin a b k ∧
    vmin (t*d) (t*e) (t*k) = t*vmin d e k := by
  simp [umin, vmin, ← Nat.mul_add, Nat.mul_sub_left_distrib]

/-- Literal coefficientwise capacity version for arbitrarily many shared
variables and possibly zero exponents in either coefficient monomial. -/
def MonCost {n : Nat} (r s w : Fin n → Nat) (u v : Nat) : Prop :=
  ∀ i, r i * u + s i * v ≤ w i

theorem mon_cost_antitone {n : Nat} (r s w : Fin n → Nat) : Antitone (MonCost r s w) := by
  intro u v u' v' hu hv h i
  exact Nat.le_trans (Nat.add_le_add (Nat.mul_le_mul_left _ hu) (Nat.mul_le_mul_left _ hv)) (h i)

theorem multivariable_packing {n : Nat} (r s w : Fin n → Nat) (a b d e k : Nat) :
    Pack (MonCost r s w) a b d e k ↔
    k ≤ b+d ∧ k ≤ a+e ∧
    (∀ i, r i * umin a b k ≤ w i) ∧
    (∀ i, s i * vmin d e k ≤ w i) := by
  rw [packing_iff _ (mon_cost_antitone r s w)]
  constructor
  · rintro ⟨hbd,hae,hcost⟩
    refine ⟨hbd,hae,?_,?_⟩
    · intro i; exact Nat.le_trans (Nat.le_add_right _ _) (hcost i)
    · intro i; exact Nat.le_trans (Nat.le_add_left _ _) (hcost i)
  · rintro ⟨hbd,hae,hr,hs⟩
    refine ⟨hbd,hae,?_⟩
    intro i
    rcases exclusive_deficits a b d e k hbd hae with hu | hv
    · simpa [hu] using hs i
    · simpa [hv] using hr i

#print axioms exclusive_deficits
#print axioms packing_iff
#print axioms recover_left
#print axioms recover_right
#print axioms scale_deficits
#print axioms multivariable_packing
end SimisSwitch25
