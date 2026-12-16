import Std

namespace GapAbsorption25

-- The arithmetic core is formulated over exact rationals. The manuscript
-- uses its real counterparts and proves the measure and convergence bridges.

def step (q : Rat) (m : Nat) : Rat := (m : Rat) * q

def blockDigits : List Nat := [0,2,3,4,5,6,7,9]

def subsetSums : List Nat → List Nat
  | [] => [0]
  | a :: as => subsetSums as ++ (subsetSums as).map (fun x => a + x)

theorem block_digits_exact (d : Nat) :
    d ∈ subsetSums [2,3,4] ↔ d ∈ blockDigits := by
  simp [subsetSums,blockDigits]
  omega

theorem central_digits (k : Nat) (hk : k ≤ 5) :
    k+2 ∈ subsetSums [2,3,4] := by
  rw [block_digits_exact]
  simp [blockDigits]
  omega

-- Perturbing one dyadic term above its dyadic base creates a tiny gap.
theorem singleton_gap (p e E : Rat) (_hp : 0 < p) (he : 0 < e)
    (hE : 0 ≤ E) (hsmall : E ≤ e/15) :
    0 < (p+e)-(p+E) ∧ (p+e)-(p+E) ≤ e := by grind

-- For the 4,3,2 block with unperturbed ratio 2/11, its tail is 2p+9E.
-- These bounds give a positive principal gap exactly at the smallest term,
-- no gaps at the first two terms, and enough central digit span to fill
-- every interval in the central-choice construction.
theorem triple_block (p e E : Rat) (hp : 0 < p) (he : 0 < e)
    (hE : 0 ≤ E) (hsmall : E ≤ e/15) (heps : e ≤ p/9) :
    let q := p+e
    let R := 2*p+9*E
    (0 < 2*q-R ∧ 2*q-R ≤ 2*e) ∧
    3*q ≤ 2*q+R ∧ 4*q ≤ 5*q+R ∧ q ≤ (5/9)*R := by
  dsimp
  grind

-- Cross-block strict decreasing order, for either concrete base.
theorem order_dyadic (p e en : Rat) (hp : 0 < p) (he : 0 ≤ e)
    (hen : en ≤ p/18) : p/2+en < p+e := by grind

theorem order_triple (p e en : Rat) (hp : 0 < p) (he : 0 ≤ e)
    (hen : en ≤ (2/11)*p/9) : 4*((2/11)*p+en) < 2*(p+e) := by grind

-- At an arbitrary threshold t, if the smaller-term tail R fails to reach
-- t, and t is no greater than the next excluded atom a, the deficit is
-- bounded by the positive principal gap a-R. This is not a test only at
-- atom locations.
theorem threshold_deficit (t a R g : Rat) (ht : t ≤ a)
    (hR : R < t) (hg : a-R ≤ g) :
    0 < t-R ∧ t-R ≤ g := by grind

-- Counted large atoms in a summable series: N atoms of size at least t
-- have total at least N*t. A recursive finite-list version.
theorem counted_mass (t : Rat) (l : List Rat)
    (h : ∀ a ∈ l, t ≤ a) : (l.length : Rat)*t ≤ l.sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun b hb => h b (by simp [hb]))
    simp only [List.length_cons,List.sum_cons,Rat.natCast_add,Rat.natCast_ofNat]
    grind

-- Each step may use 0 or the atom a; the residual interval closes exactly
-- whenever its length covers a. No rational approximation of z is used.
theorem interval_step (a R z : Rat) (_ha : 0 ≤ a) (hR : a ≤ R)
    (hz : 0 ≤ z ∧ z ≤ a+R) :
    (0 ≤ z ∧ z ≤ R) ∨ (0 ≤ z-a ∧ z-a ≤ R) := by grind

-- Arbitrary finite hulls; the real manuscript passes to an infinite
-- subsequence of compatible prefix choices by compactness.
def Slow : List Rat → Rat → Prop
  | [], R => 0 ≤ R
  | a :: l, R => 0 ≤ a ∧ a ≤ l.sum+R ∧ Slow l R

def PrefixFits : List Rat → Rat → Rat → Prop
  | [], R, z => 0 ≤ z ∧ z ≤ R
  | a :: l, R, z => PrefixFits l R z ∨ PrefixFits l R (z-a)

theorem slow_nonneg (l : List Rat) (R : Rat) (h : Slow l R) : 0 ≤ l.sum+R := by
  induction l with
  | nil => simpa [Slow,Rat.zero_add] using h
  | cons a l ih =>
    have hh := ih h.2.2
    simp only [List.sum_cons]
    have ha := h.1
    grind

theorem finite_hull_cover (l : List Rat) (R z : Rat)
    (h : Slow l R) (hz : 0 ≤ z ∧ z ≤ l.sum+R) : PrefixFits l R z := by
  induction l generalizing z with
  | nil => simpa [PrefixFits,Rat.zero_add] using hz
  | cons a l ih =>
    have hs : z ≤ a+(l.sum+R) := by simpa [Rat.add_assoc] using hz.2
    rcases interval_step a (l.sum+R) z h.1 h.2.1 ⟨hz.1,hs⟩ with h0|h1
    · exact Or.inl (ih z h.2.2 h0)
    · exact Or.inr (ih (z-a) h.2.2 h1)

-- If the B-tail covers every possible A-threshold deficit, both kinds
-- of atoms satisfy the merged slow-convergence inequality. The count
-- to measure lower bound is the analytic finite-union argument.
theorem merged_threshold (t RA RB : Rat) (hB : 0 ≤ RB)
    (cover : RA < t → t-RA ≤ RB) : t ≤ RA+RB := by grind

-- Explicit exponent gap: 64^n dominates 8^n times an arbitrary constant.
-- This is the numerical margin that beats any other finite total mass.
theorem pow_ge_succ (n : Nat) : n+1 ≤ 8^n := by
  induction n with
  | zero => decide
  | succ n ih => rw [Nat.pow_succ]; omega

theorem exponent_gap (M n : Nat) (hn : M ≤ n) :
    (M+1)*8^n ≤ 64^n := by
  have h := pow_ge_succ n
  have hM : M+1 ≤ 8^n := by omega
  have hmul := Nat.mul_le_mul_right (8^n) hM
  have he : 8^n*8^n=64^n := by rw [← Nat.mul_pow]
  rwa [he] at hmul

theorem exponent_margin (M K n : Nat) (hn : M+K+2 ≤ n) :
    M*8^n+K+1 < 64^n := by
  have h := exponent_gap (M+K+2) n hn
  have he : (M+K+2+1)*8^n = M*8^n+(K+3)*8^n := by
    rw [← Nat.add_mul]
    congr 1
  rw [he] at h
  have hp := pow_ge_succ n
  have hh : K+3 ≤ (K+3)*8^n := by
    have hh' : 1 ≤ 8^n := by omega
    simpa using Nat.mul_le_mul_left (K+3) hh'
  omega

end GapAbsorption25

#print axioms GapAbsorption25.block_digits_exact
#print axioms GapAbsorption25.central_digits
#print axioms GapAbsorption25.singleton_gap
#print axioms GapAbsorption25.triple_block
#print axioms GapAbsorption25.order_dyadic
#print axioms GapAbsorption25.order_triple
#print axioms GapAbsorption25.threshold_deficit
#print axioms GapAbsorption25.counted_mass
#print axioms GapAbsorption25.interval_step
#print axioms GapAbsorption25.slow_nonneg
#print axioms GapAbsorption25.finite_hull_cover
#print axioms GapAbsorption25.merged_threshold
#print axioms GapAbsorption25.pow_ge_succ
#print axioms GapAbsorption25.exponent_gap
#print axioms GapAbsorption25.exponent_margin
