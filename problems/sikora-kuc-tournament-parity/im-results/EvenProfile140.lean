import Std

namespace EvenProfile140

variable {V : Type}

def rowProduct (s : V → V → Rat) (u : List V) (y : V) : Rat :=
  (u.map (fun x => s x y)).prod

def switch (s : V → V → Rat) (sigma : V → Rat) (x y : V) : Rat :=
  sigma x * sigma y * s x y

theorem switched_product (s : V → V → Rat) (sigma : V → Rat) (u : List V) (y : V) :
    rowProduct (switch s sigma) u y =
      (u.map sigma).prod * sigma y ^ u.length * rowProduct s u y := by
  induction u with
  | nil => simp [rowProduct, Rat.pow_zero]
  | cons x u ih =>
    simp only [rowProduct, switch, List.map_cons, List.prod_cons, List.length_cons]
    change sigma x * sigma y * s x y * rowProduct (switch s sigma) u y = _
    rw [ih, Rat.pow_succ]
    unfold rowProduct
    have leftComm (a b c : Rat) : a * (b * c) = b * (a * c) := by
      rw [← Rat.mul_assoc, Rat.mul_comm a b, Rat.mul_assoc]
    simp only [Rat.mul_assoc, Rat.mul_comm, leftComm]

theorem sign_pow_even (a : Rat) (ha : a = 1 ∨ a = -1) (k : Nat) (hk : k % 2 = 0) :
    a ^ k = 1 := by
  have h : ∀ n : Nat, a ^ (2*n) = 1 := by
    intro n
    induction n with
    | zero => simp [Rat.pow_zero]
    | succ n ih =>
      have hn : 2 * (n + 1) = 2*n + 1 + 1 := by omega
      rw [hn, Rat.pow_succ, Rat.pow_succ, ih, Rat.one_mul]
      rcases ha with ha | ha <;> simp [ha, Rat.mul_neg]
  have he : k = 2*(k/2) := by omega
  conv => lhs; rw [he]
  exact h _

theorem even_switch (s : V → V → Rat) (sigma : V → Rat) (u : List V) (y : V)
    (hy : sigma y = 1 ∨ sigma y = -1) (hu : u.length % 2 = 0) :
    rowProduct (switch s sigma) u y = (u.map sigma).prod * rowProduct s u y := by
  rw [switched_product, sign_pow_even _ hy _ hu, Rat.mul_one]

def paritySign (k : Nat) : Int := if k % 2 = 0 then 1 else -1

theorem even_odd_projector (k l : Nat) :
    (1 + paritySign k) * (1 - paritySign l) =
      if k % 2 = 0 ∧ l % 2 = 1 then 4 else 0 := by
  have hl : l % 2 = 0 ∨ l % 2 = 1 := by omega
  by_cases hk : k % 2 = 0 <;> rcases hl with hl | hl <;>
    simp [paritySign, hk, hl]

-- Signed Bernoulli expansion: multiplying by the parity of the chosen
-- subset changes the sign of every chosen-coordinate contribution.
def signedBern (theta a : V → Rat) : List V → Rat
  | [] => 1
  | y :: ys => (1 - theta y) * signedBern theta a ys -
                   theta y * a y * signedBern theta a ys

theorem signed_bern_factor (theta a : V → Rat) (vs : List V) :
    signedBern theta a vs = (vs.map (fun y => 1 - theta y - theta y*a y)).prod := by
  induction vs with
  | nil => rfl
  | cons y ys ih =>
    simp only [signedBern, List.map_cons, List.prod_cons]
    simp only [Rat.sub_eq_add_neg, ← Rat.neg_mul, ← Rat.add_mul]
    rw [ih]
    simp only [Rat.sub_eq_add_neg, ← Rat.neg_mul]

theorem signed_factor_even (theta a : Rat) (h : a = 0 ∨ a = 1) :
    1 - theta - theta*a = if a = 0 then 1-theta else 1-(1+1)*theta := by
  rcases h with h | h <;> subst a
  · simp [Rat.mul_zero, Rat.sub_eq_add_neg, Rat.neg_zero, Rat.add_zero]
  · simp only [Rat.mul_one, Rat.add_mul, Rat.sub_eq_add_neg, Rat.neg_add, Rat.add_assoc]
    simp [Rat.one_mul, show (1 : Rat) ≠ 0 by decide]

#print axioms even_switch
#print axioms even_odd_projector
#print axioms signed_bern_factor
#print axioms signed_factor_even
end EvenProfile140
