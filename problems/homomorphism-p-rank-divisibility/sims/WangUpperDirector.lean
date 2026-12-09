import Std

/-! Core checks for the rank-bounded upper-valuation dichotomy.
The group-theoretic bridges (Sylow, orbit-stabilizer, central transfer,
maximal p'-quotient and product hom counts) are proved in the manuscript.
These declarations check conjugation/centralization and the numerical
obstruction, including the literal D6 -> D8 presentation count. -/
namespace WangUpperDirector

structure Ops (A : Type) where
  one : A
  mul : A → A → A
  inv : A → A
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  right_one : ∀ a, mul a one = a
  left_one : ∀ a, mul one a = a
  right_inv : ∀ a, mul a (inv a) = one
  left_inv : ∀ a, mul (inv a) a = one

theorem conjugate_fixed_iff_commutes {A : Type} (G : Ops A) (a b : A) :
    G.mul (G.mul a b) (G.inv a) = b ↔ G.mul a b = G.mul b a := by
  constructor
  · intro h
    have h' := congrArg (fun x => G.mul x a) h
    rw [G.assoc, G.left_inv, G.right_one] at h'
    exact h'
  · intro h
    rw [h, G.assoc, G.right_inv, G.right_one]

theorem fixed_inner_hom_iff {A B : Type} (G : Ops A) (H : Ops B)
    (f : A → B) (P : A → Prop)
    (hm : ∀ a b, f (G.mul a b) = H.mul (f a) (f b))
    (hi : ∀ a, f (G.inv a) = H.inv (f a)) :
    (∀ a, P a → ∀ b, f (G.mul (G.mul a b) (G.inv a)) = f b) ↔
    (∀ a, P a → ∀ b, H.mul (f a) (f b) = H.mul (f b) (f a)) := by
  constructor
  · intro h a ha b
    apply (conjugate_fixed_iff_commutes H (f a) (f b)).mp
    have hf := h a ha b
    rw [hm, hm, hi] at hf
    exact hf
  · intro h a ha b
    rw [hm, hm, hi]
    exact (conjugate_fixed_iff_commutes H (f a) (f b)).mpr (h a ha b)

-- Orbit sizes 1 or multiples of p give this normal form.
theorem orbit_count_reduction (p fixed other total : Nat)
    (h : total = fixed + p * other) : total % p = fixed % p := by
  rw [h, Nat.add_mod, Nat.mul_mod]
  simp

-- The two source and target congruences combine without any positivity premise.
theorem two_sided_reduction (p total reducedSource reducedBoth : Nat)
    (hs : total % p = reducedSource % p)
    (ht : reducedSource % p = reducedBoth % p) :
    total % p = reducedBoth % p := hs.trans ht

theorem power_amplification (p h k : Nat) (hd : p ∣ h) : p ^ k ∣ h ^ k := by
  obtain ⟨m, hm⟩ := hd
  exact ⟨m ^ k, by rw [hm, Nat.mul_pow]⟩

-- Exact logical upper-bound dichotomy under a rank-one amplification map.
-- `bounded` means all counts are not divisible by p^(C*rank+1), the
-- integer-valuation formulation of a uniform nonnegative linear bound.
theorem upper_bound_iff_all_units {T : Type} (p : Nat)
    (rank count : T → Nat)
    (amp : ∀ x : T, p ∣ count x → ∀ k : Nat,
      ∃ y : T, rank y = 1 ∧ p ^ k ∣ count y) :
    (∃ C : Nat, ∀ x : T, ¬ p ^ (C * rank x + 1) ∣ count x) ↔
    (∀ x : T, ¬ p ∣ count x) := by
  constructor
  · intro hb x hx
    obtain ⟨C, hC⟩ := hb
    obtain ⟨y, hr, hy⟩ := amp x hx (C + 1)
    apply hC y
    simpa [hr] using hy
  · intro hu
    refine ⟨0, ?_⟩
    intro x
    simpa using hu x

-- Polynomial Taylor identity over Nat, with an explicit nonnegative remainder.
def derivPow (x n : Nat) : Nat := n * x ^ (n-1)

theorem derivPow_succ (x n : Nat) :
    derivPow x (n+1) = x^n + x * derivPow x n := by
  cases n with
  | zero => simp [derivPow]
  | succ n =>
    simp [derivPow, Nat.pow_succ]
    grind

theorem pow_taylor (x y n : Nat) :
    ∃ r : Nat, (x+y)^n = x^n + y * derivPow x n + y^2*r := by
  induction n with
  | zero => exact ⟨0, by simp [derivPow]⟩
  | succ n ih =>
    obtain ⟨r, hr⟩ := ih
    refine ⟨derivPow x n + r * (x+y), ?_⟩
    rw [Nat.pow_succ, hr, derivPow_succ, Nat.pow_succ]
    grind

def polyEval (terms : List (Nat × Nat)) (x : Nat) : Nat :=
  (terms.map (fun t => t.1 * x ^ t.2)).sum

def polyDeriv (terms : List (Nat × Nat)) (x : Nat) : Nat :=
  (terms.map (fun t => t.1 * derivPow x t.2)).sum

theorem poly_taylor (terms : List (Nat × Nat)) (x y : Nat) :
    ∃ r : Nat, polyEval terms (x+y) =
      polyEval terms x + y * polyDeriv terms x + y^2*r := by
  induction terms with
  | nil => exact ⟨0, by simp [polyEval, polyDeriv]⟩
  | cons t ts ih =>
    obtain ⟨r, hr⟩ := pow_taylor x y t.2
    obtain ⟨s, hs⟩ := ih
    refine ⟨t.1*r+s, ?_⟩
    simp only [polyEval, polyDeriv, List.map_cons, List.sum_cons] at *
    rw [hr, hs]
    grind

-- If x is already a root modulo p^a and the derivative is a p-unit,
-- at least one of x and x+p^a has valuation exactly a. No primality
-- is needed for this part. The unique lifting root uses the prime
-- field inverse in the manuscript.
theorem exact_valuation_lift (terms : List (Nat × Nat)) (p a x : Nat)
    (hp : 0 < p) (ha : 1 ≤ a) (hroot : p^a ∣ polyEval terms x)
    (hderiv : ¬ p ∣ polyDeriv terms x) :
    ∃ y : Nat, (y=x ∨ y=x+p^a) ∧
      p^a ∣ polyEval terms y ∧ ¬ p^(a+1) ∣ polyEval terms y := by
  by_cases h : p^(a+1) ∣ polyEval terms x
  · obtain ⟨r, hr⟩ := poly_taylor terms x (p^a)
    have hpdiv : p^(a+1) ∣ (p^a)^2 * r := by
      rw [← Nat.pow_mul]
      exact Nat.dvd_trans (Nat.pow_dvd_pow p (by omega)) (Nat.dvd_mul_right _ _)
    have hpart : ¬ p^(a+1) ∣ p^a * polyDeriv terms x := by
      intro hd
      rw [Nat.pow_succ] at hd
      exact hderiv (Nat.dvd_of_mul_dvd_mul_left (Nat.pow_pos hp) hd)
    have hsmall : p^a ∣ p^(a+1) := Nat.pow_dvd_pow p (by omega)
    refine ⟨x+p^a, Or.inr rfl, ?_, ?_⟩
    · rw [hr]
      exact Nat.dvd_add (Nat.dvd_add hroot (Nat.dvd_mul_right _ _))
        (Nat.dvd_trans hsmall hpdiv)
    · rw [hr]
      intro hd
      have hd' := (Nat.dvd_add_iff_left hpdiv).mpr hd
      exact hpart ((Nat.dvd_add_iff_right h).mpr hd')
  · exact ⟨x, Or.inl rfl, hroot, h⟩

-- An exact lifting digit chosen in the prime field produces a root at
-- the next level. This theorem checks the polynomial Taylor bridge.
theorem root_lift_from_digit (terms : List (Nat × Nat)) (p a x t c : Nat)
    (ha : 1 ≤ a) (hc : polyEval terms x = p^a*c)
    (hdigit : p ∣ c+t*polyDeriv terms x) :
    p^(a+1) ∣ polyEval terms (x+t*p^a) := by
  obtain ⟨r, hr⟩ := poly_taylor terms x (t*p^a)
  rw [hr, hc]
  have hmain : p^(a+1) ∣ p^a*c + (t*p^a)*polyDeriv terms x := by
    have heq : p^a*c + (t*p^a)*polyDeriv terms x =
        p^a*(c+t*polyDeriv terms x) := by grind
    rw [heq, Nat.pow_succ]
    exact Nat.mul_dvd_mul_left _ hdigit
  have hrem : p^(a+1) ∣ (t*p^a)^2*r := by
    have heq : (t*p^a)^2*r = p^(a*2)*(t^2*r) := by
      rw [Nat.mul_pow, Nat.pow_mul]
      grind
    rw [heq]
    exact Nat.dvd_trans (Nat.pow_dvd_pow p (by omega)) (Nat.dvd_mul_right _ _)
  exact Nat.dvd_add hmain hrem

-- Concrete admissible perfect-source example G=A5 × A7, p=7.
-- Induced characters from Sylow 2- and 3-subgroups of A5 give
-- 3 copies of dimension 15 and 2 copies of dimension 20.
theorem perfect_example_dimension : 3*15 + 2*20 = 85 ∧ 85 % (7*6) = 1 := by decide

theorem perfect_example_exact_valuation :
    7 ∣ (1+120*181^85) ∧ ¬ 7^2 ∣ (1+120*181^85) := by decide

-- D_(2n) elements are rotations (a,0) and reflections (a,1), a<n.
abbrev Dih := Nat × Bool

def mulD (n : Nat) (x y : Dih) : Dih :=
  ((x.1 + (if x.2 then n - y.1 else y.1)) % n, x.2 != y.2)

def powD (n : Nat) (x : Dih) : Nat → Dih
  | 0 => (0,false)
  | k+1 => mulD n (powD n x k) x

def elemsD (n : Nat) : List Dih :=
  (List.range n).flatMap (fun a => [(a,false),(a,true)])

def presentationPairs (sourceN targetN : Nat) : List (Dih × Dih) :=
  (elemsD targetN).flatMap (fun x => (elemsD targetN).filterMap (fun y =>
    if powD targetN x sourceN == (0,false) &&
       powD targetN y 2 == (0,false) &&
       mulD targetN (mulD targetN y x) y == powD targetN x (sourceN-1)
    then some (x,y) else none))

theorem s3_to_d8_literal_count : (presentationPairs 3 4).length = 6 := by decide

theorem s3_to_d8_images : presentationPairs 3 4 =
    [((0,false),(0,false)), ((0,false),(0,true)), ((0,false),(1,true)),
     ((0,false),(2,false)), ((0,false),(2,true)), ((0,false),(3,true))] := by decide

theorem count_six_exact_three : 3 ∣ 6 ∧ ¬ 3^2 ∣ 6 := by decide

theorem six_power_exact_three (k : Nat) : 6 ^ k = 3 ^ k * 2 ^ k := by
  rw [← Nat.mul_pow]

#print axioms conjugate_fixed_iff_commutes
#print axioms fixed_inner_hom_iff
#print axioms orbit_count_reduction
#print axioms two_sided_reduction
#print axioms power_amplification
#print axioms upper_bound_iff_all_units
#print axioms derivPow_succ
#print axioms pow_taylor
#print axioms poly_taylor
#print axioms exact_valuation_lift
#print axioms root_lift_from_digit
#print axioms perfect_example_dimension
#print axioms perfect_example_exact_valuation
#print axioms s3_to_d8_literal_count
#print axioms s3_to_d8_images
#print axioms count_six_exact_three
#print axioms six_power_exact_three
end WangUpperDirector
