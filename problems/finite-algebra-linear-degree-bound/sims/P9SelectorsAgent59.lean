import Std

/- Abstract certificates for the dimension budget, two-stage span closure and
   triangular interpolation. The matrix structure and central polynomial
   nonidentity are analytic lemmas in the companion manuscript. -/
namespace P9

theorem exponent_budget (k e s : Nat) (he : 0 < e) (hs : 0 < s) :
    k + s + e - 1 ≤ k + e * s := by
  obtain ⟨e, rfl⟩ : ∃ t, e = t + 1 := ⟨e - 1, by omega⟩
  obtain ⟨s, rfl⟩ : ∃ t, s = t + 1 := ⟨s - 1, by omega⟩
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

theorem pow_mono_exp (q a b : Nat) (hq : 0 < q) (hab : a ≤ b) :
    q ^ a ≤ q ^ b := by
  obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le hab
  rw [Nat.pow_add]
  have hc : 0 < q ^ c := Nat.pow_pos hq
  exact Nat.le_mul_of_pos_right _ hc

theorem pow_base_le (a b m : Nat) (h : a ≤ b) : a ^ m ≤ b ^ m := by
  induction m with
  | zero => simp
  | succ m ih =>
    simp only [Nat.pow_succ]
    exact Nat.mul_le_mul ih h

theorem dimension_weight (q k e s d : Nat) (hq : 2 ≤ q)
    (he : 0 < e) (hs : 0 < s) (hd : k + e * s ≤ d) :
    2 ^ (k + s) * q ^ e ≤ 2 * q ^ d := by
  have hks : 0 < k + s := by omega
  obtain ⟨m, hm⟩ : ∃ m, k + s = m + 1 := ⟨k+s-1, by omega⟩
  have hbudget := exponent_budget k e s he hs
  have hme : m + e ≤ d := by omega
  rw [hm, Nat.pow_succ]
  calc
    2 ^ m * 2 * q ^ e = 2 * (2 ^ m * q ^ e) := by ac_rfl
    _ ≤ 2 * (q ^ m * q ^ e) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (pow_base_le _ _ _ hq))
    _ = 2 * q ^ (m+e) := by rw [Nat.pow_add]
    _ ≤ 2 * q ^ d := Nat.mul_le_mul_left _ (pow_mono_exp _ _ _ (by omega) hme)

section ScalarClosure
variable {K V : Type} (z : V) (add mul : V → V → V) (smul : K → V → V)

inductive Span (E : V → Prop) : V → Prop where
  | seed {x} : E x → Span E x
  | zero : Span E z
  | plus {x y} : Span E x → Span E y → Span E (add x y)
  | scale (c : K) {x} : Span E x → Span E (smul c x)

theorem span_left_mul_closed (E : V → Prop)
    (hz : ∀ y, mul z y = z)
    (ha : ∀ x x' y, mul (add x x') y = add (mul x y) (mul x' y))
    (hs : ∀ c x y, mul (smul c x) y = smul c (mul x y))
    (hseed : ∀ x y, E x → Span z add smul E y → Span z add smul E (mul x y))
    {x y} (hx : Span z add smul E x) (hy : Span z add smul E y) :
    Span z add smul E (mul x y) := by
  induction hx with
  | seed h => exact hseed _ _ h hy
  | zero => rw [hz]; exact .zero
  | plus _ _ ih ih' => rw [ha]; exact .plus ih ih'
  | scale c _ ih => rw [hs]; exact .scale c ih

inductive Expr (S : Type) (K V : Type) where
  | leaf : V → Expr S K V
  | zero : Expr S K V
  | plus : Expr S K V → Expr S K V → Expr S K V
  | scale : K → Expr S K V → Expr S K V
  | unary : S → Expr S K V → Expr S K V
  | product : Expr S K V → Expr S K V → Expr S K V

def eval {S : Type} (act : S → V → V) : Expr S K V → V
  | .leaf x => x
  | .zero => z
  | .plus x y => add (eval act x) (eval act y)
  | .scale c x => smul c (eval act x)
  | .unary t x => act t (eval act x)
  | .product x y => mul (eval act x) (eval act y)

def valid {S : Type} (Delta : V → Prop) : Expr S K V → Prop
  | .leaf x => Delta x
  | .zero => True
  | .plus x y | .product x y => valid Delta x ∧ valid Delta y
  | .scale _ x | .unary _ x => valid Delta x

theorem closure_generates {S : Type} (act : S → V → V) (E Delta : V → Prop)
    (hdelta : ∀ x, Delta x → Span z add smul E x)
    (hact : ∀ t x, Span z add smul E x → Span z add smul E (act t x))
    (hmul : ∀ x y, Span z add smul E x → Span z add smul E y → Span z add smul E (mul x y))
    (p : Expr S K V) (hp : valid Delta p) :
    Span z add smul E (eval z add mul smul act p) := by
  induction p with
  | leaf x => exact hdelta x hp
  | zero => exact .zero
  | plus x y ihx ihy => exact .plus (ihx hp.1) (ihy hp.2)
  | scale c x ih => exact .scale c (ih hp)
  | unary t x ih => exact hact t _ (ih hp)
  | product x y ihx ihy => exact hmul _ _ (ihx hp.1) (ihy hp.2)
end ScalarClosure

section Triangular
variable {A : Type} (z : A) (add sub : A → A → A)

theorem triangular_span (U : (Nat → A) → Prop)
    (hz : U (fun _ => z))
    (ha : ∀ f g, U f → U g → U (fun j => add (f j) (g j)))
    (hzz : add z z = z)
    (hzadd : ∀ a, add z a = a)
    (hcancel : ∀ a b, add (sub a b) b = a)
    (bump : ∀ i a, ∃ f, U f ∧ f i = a ∧ ∀ j, i < j → f j = z)
    (n : Nat) (target : Nat → A) :
    ∃ f, U f ∧ (∀ j, j < n → f j = target j) ∧ (∀ j, n ≤ j → f j = z) := by
  induction n generalizing target with
  | zero => exact ⟨fun _ => z, hz, by intro j h; omega, by simp⟩
  | succ n ih =>
    obtain ⟨g, hg, hgn, hgt⟩ := bump n (target n)
    obtain ⟨f, hf, hfm, hft⟩ := ih (fun j => sub (target j) (g j))
    refine ⟨fun j => add (f j) (g j), ha _ _ hf hg, ?_, ?_⟩
    · intro j hj
      change add (f j) (g j) = target j
      by_cases h : j < n
      · rw [hfm j h, hcancel]
      · have : j = n := by omega
        subst j
        rw [hft n (Nat.le_refl _), hgn, hzadd]
    · intro j hj
      change add (f j) (g j) = z
      rw [hft j (by omega), hgt j (by omega), hzz]
end Triangular

#print axioms exponent_budget
#print axioms dimension_weight
#print axioms span_left_mul_closed
#print axioms closure_generates
#print axioms triangular_span
end P9
