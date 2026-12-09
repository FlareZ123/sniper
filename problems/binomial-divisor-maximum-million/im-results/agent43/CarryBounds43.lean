import Std

namespace CarryBounds43

-- Legendre summand, expressed as the borrow from subtracting k from n.
theorem carry_iff_borrow (n k q : Nat) (hk : k ≤ n) (hq : 0 < q) :
    n / q - k / q - (n-k) / q = if n % q < k % q then 1 else 0 := by
  let b := n-k
  have hn : k+b = n := by omega
  have hd := Nat.add_div (a := k) (b := b) hq
  rw [hn] at hd
  have hm := Nat.add_mod k b q
  rw [hn] at hm
  have ha := Nat.mod_lt k hq
  have hb := Nat.mod_lt b hq
  have hc : k % q + b % q < 2*q := by omega
  by_cases h : q ≤ k%q + b%q
  · have hmod : (k%q + b%q)%q = k%q + b%q - q := by
      rw [Nat.mod_eq_sub_mod h, Nat.mod_eq_of_lt (by omega)]
    rw [hmod] at hm
    simp only [ite_eq_left h] at hd
    have hb' : n%q < k%q := by omega
    simp only [ite_eq_left hb']
    change n/q - k/q - b/q = 1
    omega
  · have hlt : k%q + b%q < q := by omega
    rw [Nat.mod_eq_of_lt hlt] at hm
    simp only [ite_eq_right h] at hd
    have hb' : ¬ n%q < k%q := by omega
    simp only [ite_eq_right hb']
    change n/q - k/q - b/q = 0
    omega

-- Bounds for all residues in a closed interval. Both formulas attain equality.
def lowRem (l u q : Nat) := if l/q = u/q then l%q else 0
def highRem (l u q : Nat) := if l/q = u/q then u%q else q-1

theorem interval_remainder (l u x q : Nat) (hl : l ≤ x) (hu : x ≤ u) (hq : 0 < q) :
    lowRem l u q ≤ x%q ∧ x%q ≤ highRem l u q := by
  unfold lowRem highRem
  split
  · rename_i h
    have h1 := Nat.div_le_div_right (c := q) hl
    have h2 := Nat.div_le_div_right (c := q) hu
    have hx : x/q = l/q := by omega
    have hld := Nat.mod_add_div l q
    have hud := Nat.mod_add_div u q
    have hxd := Nat.mod_add_div x q
    rw [hx] at hxd
    rw [← h] at hud
    omega
  · rename_i h
    have := Nat.mod_lt x hq
    omega

-- The exact pruning implication for the (n,k)-rectangle.
theorem box_carry_upper (l u k v n a q : Nat)
    (hnl : l ≤ n) (hnu : n ≤ u) (hkl : k ≤ a) (hku : a ≤ v)
    (ha : a ≤ n) (hq : 0 < q) :
    n/q - a/q - (n-a)/q ≤ if lowRem l u q < highRem k v q then 1 else 0 := by
  rw [carry_iff_borrow n a q ha hq]
  have hn := (interval_remainder l u n q hnl hnu hq).1
  have hk := (interval_remainder k v a q hkl hku hq).2
  by_cases h : n%q < a%q
  · have hb : lowRem l u q < highRem k v q := by omega
    simp [h,hb]
  · simp [h]

-- Combine exact integer log brackets without real logarithms.
def product : List Nat → Nat
  | [] => 1
  | a::xs => a * product xs

def sum : List Nat → Nat
  | [] => 0
  | a::xs => a + sum xs

theorem product_bracket (xs : List (Nat × Nat)) (Q : Nat)
    (h : ∀ a ∈ xs, a.1^Q ≤ 2^a.2) :
    product (xs.map Prod.fst)^Q ≤ 2^(sum (xs.map Prod.snd)) := by
  induction xs with
  | nil => simp [product,sum]
  | cons a as ih =>
    simp only [List.map_cons,product,sum,Nat.mul_pow,Nat.pow_add]
    have ha := h a (by simp)
    have hb := ih (by intro b hb; exact h b (by simp [hb]))
    exact Nat.mul_le_mul ha hb

theorem product_lower_bracket (xs : List (Nat × Nat)) (Q : Nat)
    (h : ∀ a ∈ xs, 2^a.2 ≤ a.1^Q) :
    2^(sum (xs.map Prod.snd)) ≤ product (xs.map Prod.fst)^Q := by
  induction xs with
  | nil => simp [product,sum]
  | cons a as ih =>
    simp only [List.map_cons,product,sum,Nat.mul_pow,Nat.pow_add]
    exact Nat.mul_le_mul (h a (by simp)) (ih (by intro b hb; exact h b (by simp [hb])))

-- Strict score pruning is safe, including when a bound is not tight.
theorem strict_prune (a b Q U L : Nat) (_hQ : Q ≠ 0)
    (ha : a^Q ≤ 2^U) (hb : 2^L ≤ b^Q) (h : U < L) : a < b := by
  have hh : 2^U < 2^L := by exact Nat.pow_lt_pow_right (by decide) h
  have hlt : a^Q < b^Q := Nat.lt_of_le_of_lt ha (Nat.lt_of_lt_of_le hh hb)
  by_cases hlt' : a < b
  · exact hlt'
  have hnot : b ≤ a := by omega
  have := Nat.pow_le_pow_left hnot Q
  omega

end CarryBounds43
#print axioms CarryBounds43.carry_iff_borrow
#print axioms CarryBounds43.interval_remainder
#print axioms CarryBounds43.box_carry_upper
#print axioms CarryBounds43.product_bracket
#print axioms CarryBounds43.product_lower_bracket
#print axioms CarryBounds43.strict_prune
