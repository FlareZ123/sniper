import Std

namespace TailEnvelope23

def rankWeight (r a : Nat) : Nat := if r ≤ a then 2^a else 0
def tail (xs : List Nat) (r : Nat) : Nat := (xs.map (rankWeight r)).sum
def expand (xs : List Nat) : List Nat := xs.flatMap fun a => [a,a+1]

theorem rankWeight_child (r a : Nat) :
    rankWeight r (a+1) = 2 * rankWeight (r-1) a := by
  cases r with
  | zero => simp [rankWeight, Nat.pow_succ, Nat.mul_comm]
  | succ r =>
    simp only [Nat.succ_sub_one, rankWeight, Nat.succ_le_succ_iff]
    split <;> simp [Nat.pow_succ, Nat.mul_comm, *]

theorem tail_expand (xs : List Nat) (r : Nat) :
    tail (expand xs) r = tail xs r + 2 * tail xs (r-1) := by
  induction xs with
  | nil => simp [tail, expand]
  | cons a xs ih =>
    simp only [expand, List.flatMap_cons, List.map_append, List.map_cons,
      List.map_nil, List.sum_append, List.sum_cons, List.sum_nil, Nat.add_zero,
      tail] at *
    rw [rankWeight_child, ih]
    omega

theorem tail_le_total (xs : List Nat) (r : Nat) : tail xs r ≤ tail xs 0 := by
  induction xs with
  | nil => simp [tail]
  | cons a xs ih =>
    simp only [tail, List.map_cons, List.sum_cons] at *
    have h : rankWeight r a ≤ rankWeight 0 a := by
      simp only [rankWeight, Nat.zero_le, ite_true]
      split
      · exact Nat.le_refl _
      · exact Nat.zero_le _
    omega

theorem tail_append (xs ys : List Nat) (r : Nat) :
    tail (xs ++ ys) r = tail xs r + tail ys r := by
  simp [tail, List.sum_append]

def envelope (R : Nat → Nat) : Nat → Nat → Nat
  | 0, r => if r = 0 then 1 else 0
  | k+1, r => min (R (k+1)) (envelope R k r + 2 * envelope R k (r-1))

theorem step_dominates (u v : Nat → Nat) (R : Nat)
    (h : ∀ r, u r ≤ v r) (next : Nat → Nat)
    (mass : ∀ r, next r ≤ R)
    (stock : ∀ r, next r ≤ u r + 2 * u (r-1)) :
    ∀ r, next r ≤ min R (v r + 2 * v (r-1)) := by
  intro r
  have h1 := h r
  have h2 := h (r-1)
  have h3 := mass r
  have h4 := stock r
  omega

theorem all_depth_dominance (R : Nat → Nat) (actual : Nat → Nat → Nat)
    (base : ∀ r, actual 0 r ≤ if r = 0 then 1 else 0)
    (mass : ∀ k r, actual (k+1) r ≤ R (k+1))
    (stock : ∀ k r, actual (k+1) r ≤ actual k r + 2 * actual k (r-1)) :
    ∀ k r, actual k r ≤ envelope R k r := by
  intro k
  induction k with
  | zero => simpa [envelope] using base
  | succ k ih =>
    intro r
    exact step_dominates (actual k) (envelope R k) (R (k+1)) ih
      (actual (k+1)) (mass k) (stock k) r

theorem tail_deficit_lower_bound (target high low capacity count maxCoin : Nat)
    (h : high ≤ capacity) (l : low ≤ count * maxCoin)
    (t : target ≤ high + low) : target ≤ capacity + count * maxCoin := by
  omega

-- A finite multiset whose lower denominations cover the next coin minus one
-- realizes every integer up to its total stock.
inductive Reach : List Nat → Nat → Prop where
  | nil : Reach [] 0
  | skip : Reach xs t → Reach (c::xs) t
  | take : Reach xs t → Reach (c::xs) (c+t)

theorem extend_coverage (xs : List Nat) (c : Nat)
    (h : ∀ t, t ≤ xs.sum → Reach xs t) (gap : c ≤ xs.sum + 1) :
    ∀ t, t ≤ (c::xs).sum → Reach (c::xs) t := by
  intro t ht
  by_cases hh : t ≤ xs.sum
  · exact Reach.skip (h t hh)
  · have hc : c ≤ t := by omega
    have hb : t-c ≤ xs.sum := by simp at ht; omega
    have hr := Reach.take (c := c) (h (t-c) hb)
    simpa [Nat.add_comm c, Nat.sub_add_cancel hc] using hr

theorem count_le_of_exact_weight (count m base weight : Nat)
    (positive : 0 < base) (lo : count * base ≤ weight)
    (eq : weight = m * base) : count ≤ m := by
  rw [eq] at lo
  exact Nat.le_of_mul_le_mul_right lo positive

#print axioms tail_expand
#print axioms tail_le_total
#print axioms tail_append
#print axioms all_depth_dominance
#print axioms tail_deficit_lower_bound
#print axioms extend_coverage
#print axioms count_le_of_exact_weight
end TailEnvelope23
