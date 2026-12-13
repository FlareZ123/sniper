import Std

/- Finite algebraic core of the product-profile moment comparison. -/
namespace ProfileBias140

variable {V : Type}

def profile (s : V → V → Rat) (r : V → Nat) (vs : List V) (y : V) : Rat :=
  (vs.map (fun x => s x y ^ r x)).prod

def oddProfile (s : V → V → Rat) (r : V → Nat) (vs : List V) (y : V) : Rat :=
  (vs.map (fun x => if r x % 2 = 0 then 1 else s x y)).prod

theorem sign_pow (a : Rat) (ha : a = 1 ∨ a = -1) (n : Nat) :
    a ^ n = if n % 2 = 0 then 1 else a := by
  induction n with
  | zero => simp [Rat.pow_zero]
  | succ n ih =>
    rw [Rat.pow_succ, ih]
    by_cases h : n % 2 = 0
    · have h' : (n + 1) % 2 ≠ 0 := by omega
      simp [h, h', Rat.one_mul]
    · have h' : (n + 1) % 2 = 0 := by omega
      simp only [h, ite_false, h', ite_true]
      rcases ha with ha | ha
      · rw [ha, Rat.one_mul]
      · rw [ha, Rat.neg_mul, Rat.mul_neg, Rat.one_mul, Rat.neg_neg]

theorem zero_pow_pos (n : Nat) (h : n > 0) : (0 : Rat) ^ n = 0 := by
  cases n with
  | zero => omega
  | succ n => rw [Rat.pow_succ, Rat.mul_zero]

theorem prod_map_one (vs : List V) (f : V → Rat)
    (h : ∀ x ∈ vs, f x = 1) : (vs.map f).prod = 1 := by
  induction vs with
  | nil => rfl
  | cons x xs ih =>
    rw [List.map_cons, List.prod_cons, h x (by simp)]
    rw [ih (fun y hy => h y (by simp [hy])), Rat.one_mul]

theorem prod_map_zero (vs : List V) (f : V → Rat) (y : V)
    (hy : y ∈ vs) (hz : f y = 0) : (vs.map f).prod = 0 := by
  induction vs with
  | nil => simp at hy
  | cons x xs ih =>
    rw [List.mem_cons] at hy
    rw [List.map_cons, List.prod_cons]
    rcases hy with hy | hy
    · subst x
      rw [hz, Rat.zero_mul]
    · rw [ih hy, Rat.mul_zero]

theorem profile_active_zero (s : V → V → Rat) (r : V → Nat) (vs : List V)
    (y : V) (hy : y ∈ vs) (hdiag : s y y = 0) (hr : r y > 0) :
    profile s r vs y = 0 := by
  unfold profile
  apply prod_map_zero vs (fun x => s x y ^ r x) y hy
  rw [hdiag, zero_pow_pos (r y) hr]

theorem profile_reduce_inactive (s : V → V → Rat) (r : V → Nat) (vs : List V)
    (y : V) (hr : r y = 0)
    (hoff : ∀ x, x ≠ y → s x y = 1 ∨ s x y = -1) :
    profile s r vs y = oddProfile s r vs y := by
  unfold profile oddProfile
  congr 1
  apply List.map_congr_left
  intro x hx
  by_cases hxy : x = y
  · subst x
    simp [hr, Rat.pow_zero]
  · exact sign_pow (s x y) (hoff x hxy) (r x)

theorem profile_reduce (s : V → V → Rat) (r : V → Nat) (vs : List V)
    (y : V) (hy : y ∈ vs) (hdiag : s y y = 0)
    (hoff : ∀ x, x ≠ y → s x y = 1 ∨ s x y = -1)
    (h : r y = 0 ∨ r y % 2 ≠ 0) :
    profile s r vs y = oddProfile s r vs y := by
  rcases h with h | h
  · exact profile_reduce_inactive s r vs y h hoff
  · rw [profile_active_zero s r vs y hy hdiag (by omega)]
    unfold oddProfile
    symm
    apply prod_map_zero vs (fun x => if r x % 2 = 0 then 1 else s x y) y hy
    simp [h, hdiag]

theorem profile_even (s : V → V → Rat) (r : V → Nat) (vs : List V)
    (y : V) (hy : y ∈ vs) (hdiag : s y y = 0)
    (hoff : ∀ x, x ≠ y → s x y = 1 ∨ s x y = -1)
    (hev : ∀ x ∈ vs, r x % 2 = 0) :
    profile s r vs y = if r y = 0 then 1 else 0 := by
  by_cases hr : r y = 0
  · rw [if_pos hr, profile_reduce_inactive s r vs y hr hoff]
    unfold oddProfile
    apply prod_map_one
    intro x hx
    simp [hev x hx]
  · rw [if_neg hr, profile_active_zero s r vs y hy hdiag (by omega)]

-- The actual independent two-choice sum, recursively expanded over all vertices.
def bernSum (theta a : V → Rat) : List V → Rat
  | [] => 1
  | y :: ys => (1 - theta y) * bernSum theta a ys +
                    (theta y * a y) * bernSum theta a ys

theorem bern_factor (theta a : V → Rat) (vs : List V) :
    bernSum theta a vs = (vs.map (fun y => 1 - theta y + theta y * a y)).prod := by
  induction vs with
  | nil => rfl
  | cons y ys ih =>
    simp only [bernSum, List.map_cons, List.prod_cons]
    rw [← Rat.add_mul, ih]

theorem even_moment (s : V → V → Rat) (r : V → Nat) (vs : List V)
    (theta : V → Rat) (hdiag : ∀ y, s y y = 0)
    (hoff : ∀ x y, x ≠ y → s x y = 1 ∨ s x y = -1)
    (hev : ∀ x ∈ vs, r x % 2 = 0) :
    bernSum theta (profile s r vs) vs =
      (vs.map (fun y => if r y = 0 then 1 else 1 - theta y)).prod := by
  rw [bern_factor]
  congr 1
  apply List.map_congr_left
  intro y hy
  rw [profile_even s r vs y hy (hdiag y) (fun x hx => hoff x y hx) hev]
  by_cases hr : r y = 0
  · simp [hr, Rat.mul_one, Rat.sub_add_cancel]
  · simp [hr, Rat.mul_zero, Rat.add_zero]

#print axioms sign_pow
#print axioms profile_reduce
#print axioms profile_even
#print axioms bern_factor
#print axioms even_moment
end ProfileBias140
