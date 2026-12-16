import Lean

namespace HighBand81

-- All quantities integral: two modes with the same base and same
-- reduced rational center, in the same lifted frequency cell.
-- Their integer-part difference is strictly less than m^2/L.
theorem translate_cell_span (L d m a k j z k' : Int)
    (hL : 0 < L) (hd : 0 < d) (hm : 0 < m)
    (hkk : k <= k')
    (hlo : j*(d*m*m) <= L*(a*(m*m-1)-k'*d-z*(d*m*m)))
    (hhi : L*(a*(m*m-1)-k*d-z*(d*m*m)) < (j+1)*(d*m*m)) :
    L*(k'-k) < m*m := by
  have hh : L*((k'-k)*d) < d*m*m := by
    rw [Int.mul_sub, Int.mul_sub] at hlo hhi
    rw [Int.add_mul, Int.one_mul] at hhi
    have hh0 : L*(k'*d)-L*(k*d) < d*m*m := by omega
    rw [Int.sub_mul, Int.mul_sub]
    exact hh0
  have hcancel : (L*(k'-k))*d < (m*m)*d := by
    calc
      (L*(k'-k))*d = L*((k'-k)*d) := by ac_rfl
      _ < d*m*m := hh
      _ = (m*m)*d := by ac_rfl
  exact Int.lt_of_mul_lt_mul_right hcancel (by omega)

-- The denominator of a reduced center must be small for a bad high
-- band: |a|>D*d and |a|<V imply D*d<V.
theorem bad_denominator (D d a V : Int) (ha : D*d < a) (hv : a < V) : D*d < V := by
  omega

-- Cross-multiplied separation of two different circular rational centers.
theorem circular_numerator (a b c d z : Int) (h : a*d-b*c-z*b*d ≠ 0) :
    1 <= a*d-b*c-z*b*d ∨ 1 <= -(a*d-b*c-z*b*d) := by omega

-- If d,d' are at most T, their product is at most T^2.
theorem denominator_product (d d' T : Nat) (h : d <= T) (h' : d' <= T) :
    d*d' <= T*T := Nat.mul_le_mul h h'

-- For a signed or complex coefficient, absolute mass is bounded by the
-- per-mode cap times occupancy. This is the finite integer analogue.
def energy (xs : List Nat) : Nat := (xs.map (fun x => x*x)).sum

theorem occupancy_energy (xs : List Nat) (U : Nat) (h : forall x, x ∈ xs -> x <= U) :
    energy xs <= U * xs.sum := by
  induction xs with
  | nil => simp [energy]
  | cons x xs ih =>
    have hx : x <= U := h x (by simp)
    have hxs : forall y, y ∈ xs -> y <= U := by
      intro y hy
      exact h y (by simp [hy])
    have hx2 : x*x <= U*x := Nat.mul_le_mul_right x hx
    have ht := ih hxs
    simp only [energy, List.map_cons, List.sum_cons, Nat.mul_add] at *
    omega

-- If at most one mode is contributed by each of K integer positions,
-- a sorted list of positions spans at least its length minus one.
theorem ordered_span (xs : List Int) (lo hi : Int)
    (hs : xs.Pairwise (fun a b => a < b))
    (h : forall x, x ∈ xs -> lo <= x ∧ x <= hi) :
    (xs.length : Int) <= max 0 (hi-lo+1) := by
  induction xs generalizing lo hi with
  | nil => simp; omega
  | cons x xs ih =>
    have hx := h x (by simp)
    have hpair := List.pairwise_cons.mp hs
    have htail : forall y, y ∈ xs -> x+1 <= y ∧ y <= hi := by
      intro y hy
      have hyx := hpair.1 y hy
      have hyhi := (h y (by simp [hy])).2
      omega
    have hb := ih (x+1) hi hpair.2 htail
    simp only [List.length_cons]
    omega

#print axioms translate_cell_span
#print axioms bad_denominator
#print axioms circular_numerator
#print axioms denominator_product
#print axioms occupancy_energy
#print axioms ordered_span

end HighBand81
