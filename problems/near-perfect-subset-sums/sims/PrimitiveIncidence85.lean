import Std
namespace PrimitiveIncidence85

-- All sums are indexed, not sets of distinct quotient values.
def sumN (n : Nat) (f : Nat → Int) : Int :=
  match n with
  | 0 => 0
  | k+1 => sumN k f + f k

theorem sumN_congr (n : Nat) (f g : Nat → Int)
    (h : ∀ i < n, f i = g i) : sumN n f = sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumN, sumN, ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumN_add (n : Nat) (f g : Nat → Int) :
    sumN n (fun i => f i + g i) = sumN n f + sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih]; omega

theorem sumN_mul (n : Nat) (a : Int) (f : Nat → Int) :
    sumN n (fun i => a * f i) = a * sumN n f := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih, Int.mul_add]

theorem sumN_zero (n : Nat) : sumN n (fun _ => 0) = 0 := by
  induction n <;> simp [sumN, *]

theorem sumN_swap (n m : Nat) (f : Nat → Nat → Int) :
    sumN n (fun i => sumN m (f i)) = sumN m (fun j => sumN n (fun i => f i j)) := by
  induction n with
  | zero => simp [sumN, sumN_zero]
  | succ n ih =>
    rw [sumN, ih, ← sumN_add]
    rfl

theorem sumN_mod_congr (n : Nat) (M : Int) (f g : Nat → Int)
    (h : ∀ i < n, f i % M = g i % M) : sumN n f % M = sumN n g % M := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumN]
    rw [Int.add_emod, Int.add_emod (sumN n g), ih (fun i hi => h i (by omega)), h n (by omega)]

-- Integral anti-lift on a free involution, with no division by 2.
def halfCoeff (iota : Nat → Nat) (w : Nat → Int) (i : Nat) : Int :=
  if i < iota i then w i else 0

theorem anti_lift (iota : Nat → Nat) (w : Nat → Int)
    (hi : ∀ i, iota (iota i) = i) (ha : ∀ i, w (iota i) = -w i) :
    ∀ i, halfCoeff iota w i - halfCoeff iota w (iota i) = w i := by
  intro i
  unfold halfCoeff
  rw [hi i]
  rcases Nat.lt_trichotomy i (iota i) with h | h | h
  · simp [h, show ¬ iota i < i by omega]
  · have hz : w i = 0 := by have h' := ha i; rw [← h] at h'; omega
    rw [if_neg (show ¬ i < iota i by omega), if_neg (show ¬ iota i < i by omega), hz]
    decide
  · simp only [if_neg (show ¬ i < iota i by omega), if_pos h, ha i]; omega

-- Any integral projection commuting with reflection transfers the half-lift.
theorem projected_anti_lift (iota : Nat → Nat) (w : Nat → Int)
    (P : (Nat → Int) → (Nat → Int))
    (hi : ∀ i, iota (iota i) = i) (ha : ∀ i, w (iota i) = -w i)
    (hsub : ∀ f g, P (fun i => f i - g i) = fun i => P f i - P g i)
    (hcomm : ∀ f, P (fun i => f (iota i)) = fun i => P f (iota i))
    (hfix : P w = w) :
    ∃ u : Nat → Int, u = P (halfCoeff iota w) ∧ ∀ i, u i - u (iota i) = w i := by
  refine ⟨P (halfCoeff iota w), rfl, ?_⟩
  have he : (fun i => halfCoeff iota w i - halfCoeff iota w (iota i)) = w :=
    funext (anti_lift iota w hi ha)
  have hp := congrArg P he
  rw [hsub, hcomm, hfix] at hp
  intro i
  exact congrFun hp i

-- Generic full-group coordinate transport.  D is an integer incidence matrix;
-- affine coset totals are expressed modulo an arbitrary cyclic coordinate M.
-- kappa = |kernel| times the coordinate of a lift of 1, hence kappa*d=0 mod M.
theorem row_transport (d : Nat) (M gamma kappa C : Int)
    (D : Nat → Nat → Int) (v w S : Nat → Int)
    (hrows : ∀ x < d, sumN d (fun y => v y * D y x) = gamma * w x)
    (hv : sumN d v = 0)
    (hm : ∃ t : Int, sumN d (fun y => v y * (y : Int)) = t * (d : Int))
    (haff : ∀ y < d, sumN d (fun x => D y x * S x) % M = (kappa * (y : Int) + C) % M)
    (hk : (kappa * (d : Int)) % M = 0) :
    (gamma * sumN d (fun x => w x * S x)) % M = 0 := by
  have he : sumN d (fun y => v y * sumN d (fun x => D y x * S x)) =
      gamma * sumN d (fun x => w x * S x) := by
    calc
      _ = sumN d (fun y => sumN d (fun x => v y * (D y x * S x))) := by
        apply sumN_congr
        intro y _
        rw [sumN_mul]
      _ = sumN d (fun x => sumN d (fun y => v y * (D y x * S x))) := sumN_swap _ _ _
      _ = sumN d (fun x => S x * sumN d (fun y => v y * D y x)) := by
        apply sumN_congr
        intro x _
        rw [← sumN_mul]
        apply sumN_congr
        intro y _
        ac_rfl
      _ = gamma * sumN d (fun x => w x * S x) := by
        rw [← sumN_mul]
        apply sumN_congr
        intro x hx
        rw [hrows x hx]
        ac_rfl
  rw [← he]
  have heq : sumN d (fun y => v y * sumN d (fun x => D y x * S x)) % M =
      sumN d (fun y => v y * (kappa * (y : Int) + C)) % M := by
    apply sumN_mod_congr
    intro y hy
    rw [Int.mul_emod, Int.mul_emod (v y) (kappa * (y : Int) + C), haff y hy]
  rw [heq]
  have hex : sumN d (fun y => v y * (kappa * (y : Int) + C)) =
      kappa * sumN d (fun y => v y * (y : Int)) + C * sumN d v := by
    rw [← sumN_mul, ← sumN_mul, ← sumN_add]
    apply sumN_congr
    intro y _
    rw [Int.mul_add]
    congr 1 <;> ac_rfl
  obtain ⟨t, ht⟩ := hm
  rw [hex, hv, ht, Int.mul_zero, Int.add_zero]
  have he' : kappa * (t * (d : Int)) = t * (kappa * (d : Int)) := by ac_rfl
  rw [he', Int.mul_emod, hk, Int.mul_zero, Int.zero_emod]

-- If M is odd, the scaled equality by 2 is a literal equality modulo M.
theorem cancel_two_odd (M x : Int) (hodd : M % 2 = 1) (h : (2*x)%M = 0) : x%M = 0 := by
  have hm : M = 2*(M/2)+1 := by omega
  have he : x = M*x - (M/2)*(2*x) := by
    conv => lhs; rw [← Int.one_mul x]
    have he' : (M-(M/2)*2)*x = 1*x := by
      congr 1
      omega
    rw [← he', Int.sub_mul, Int.mul_assoc]
  rw [he, Int.sub_emod, Int.mul_emod M x, Int.emod_self, Int.zero_mul, Int.zero_emod,
    Int.mul_emod (M/2) (2*x), h, Int.mul_zero, Int.zero_emod, Int.sub_zero, Int.zero_emod]

-- At least two of three parity bits agree. If all odd coordinates agree,
-- at least two of the three full tuples agree, including the C2 coordinate.
theorem three_to_two (b0 b1 b2 : Bool) (x0 x1 x2 M : Nat → Int)
    (hodd : ∀ i, M i % 2 = 1)
    (h1 : ∀ i, (2*(x1 i-x0 i)) % M i = 0)
    (h2 : ∀ i, (2*(x2 i-x0 i)) % M i = 0) :
    (b0 = b1 ∧ ∀ i, x0 i % M i = x1 i % M i) ∨
    (b0 = b2 ∧ ∀ i, x0 i % M i = x2 i % M i) ∨
    (b1 = b2 ∧ ∀ i, x1 i % M i = x2 i % M i) := by
  have he1 : ∀ i, x0 i % M i = x1 i % M i := by
    intro i
    symm
    exact (Int.emod_eq_emod_iff_emod_sub_eq_zero).mpr (cancel_two_odd _ _ (hodd i) (h1 i))
  have he2 : ∀ i, x0 i % M i = x2 i % M i := by
    intro i
    symm
    exact (Int.emod_eq_emod_iff_emod_sub_eq_zero).mpr (cancel_two_odd _ _ (hodd i) (h2 i))
  by_cases h01 : b0 = b1
  · exact Or.inl ⟨h01, he1⟩
  by_cases h02 : b0 = b2
  · exact Or.inr (Or.inl ⟨h02, he2⟩)
  · have h12 : b1 = b2 := by cases b0 <;> cases b1 <;> cases b2 <;> simp_all
    exact Or.inr (Or.inr ⟨h12, fun i => (he1 i).symm.trans (he2 i)⟩)

#print axioms anti_lift
#print axioms projected_anti_lift
#print axioms row_transport
#print axioms cancel_two_odd
#print axioms three_to_two
end PrimitiveIncidence85
