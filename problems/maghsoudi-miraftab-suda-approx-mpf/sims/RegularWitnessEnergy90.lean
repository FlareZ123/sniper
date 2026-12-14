import Std

namespace RegularWitnessEnergy90

/-- Integer jumps have nonnegative excess over their signed linear cost. -/
theorem jump_excess_nonneg (x : Int) : 0 ≤ x*x-x := by
  by_cases h : x ≤ 0
  · have a := Int.mul_nonneg (show 0 ≤ -x by omega) (show 0 ≤ -x by omega)
    simp only [Int.neg_mul, Int.mul_neg, Int.neg_neg] at a
    omega
  · have hx : 0 ≤ x-1 := by omega
    have a := Int.mul_nonneg (show 0 ≤ x by omega) hx
    rw [Int.mul_sub, Int.mul_one] at a
    exact a

theorem jump_excess_zero (x : Int) (h : x*x-x=0) : x=0 ∨ x=1 := by
  have hz : x*(x-1)=0 := by simpa [Int.mul_sub] using h
  rcases Int.mul_eq_zero.mp hz with h0 | h1
  · exact Or.inl h0
  · exact Or.inr (by omega)

def isum (l : List Int) : Int := l.sum

theorem sum_nonneg (l : List Int) (h : ∀ x ∈ l, 0 ≤ x) : 0 ≤ isum l := by
  induction l with
  | nil => simp [isum]
  | cons x l ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [isum, List.sum_cons] at ht ⊢
    omega

theorem all_zero_of_sum_zero (l : List Int) (h : ∀ x ∈ l, 0 ≤ x)
    (hz : isum l = 0) : ∀ x ∈ l, x = 0 := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have hx := h x (by simp)
    have ht := sum_nonneg l (fun y hy => h y (by simp [hy]))
    simp only [isum, List.sum_cons] at hz
    have hzero : isum l = 0 := by unfold isum at ht ⊢; omega
    have hxzero : x = 0 := by unfold isum at ht; omega
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact hxzero
    · exact ih (fun y hy => h y (by simp [hy])) hzero y hy

/-- The arithmetic saturation. `p,q` count opposite oriented witnesses,
`delta>0` is endpoint voltage gap, and `r` is the nonnegative remainder
of the integer witness-edge energy decomposition. -/
theorem witness_saturation (p q delta r : Int)
    (hq : 0 ≤ q) (hd : 0 < delta) (hr : 0 ≤ r)
    (h : (p-q)*delta = (p+q)*delta+r) : q=0 ∧ r=0 := by
  have hqd := Int.mul_nonneg hq (Int.le_of_lt hd)
  simp only [Int.sub_mul, Int.add_mul] at h
  have hzero : q*delta=0 := by omega
  rcases Int.mul_eq_zero.mp hzero with hq0 | hd0
  · exact ⟨hq0, by omega⟩
  · omega

/-- All witness jumps are in {0,1}, and every other edge has zero jump. -/
theorem zero_excess_all (witnessJumps otherJumps : List Int)
    (h : isum (witnessJumps.map (fun x => x*x-x)) +
      isum (otherJumps.map (fun x => x*x)) = 0) :
    (∀ x ∈ witnessJumps, x=0 ∨ x=1) ∧ (∀ x ∈ otherJumps, x=0) := by
  have hw : ∀ x ∈ witnessJumps.map (fun x => x*x-x), 0 ≤ x := by
    intro x hx
    obtain ⟨y, _, rfl⟩ := List.mem_map.mp hx
    exact jump_excess_nonneg y
  have ho : ∀ x ∈ otherJumps.map (fun x => x*x), 0 ≤ x := by
    intro x hx
    obtain ⟨y, _, rfl⟩ := List.mem_map.mp hx
    by_cases hy : 0 ≤ y
    · exact Int.mul_nonneg hy hy
    · have a := Int.mul_nonneg (show 0 ≤ -y by omega) (show 0 ≤ -y by omega)
      simpa only [Int.neg_mul, Int.mul_neg, Int.neg_neg] using a
  have hw0 : isum (witnessJumps.map (fun x => x*x-x)) = 0 := by
    have a := sum_nonneg _ hw
    have b := sum_nonneg _ ho
    omega
  have ho0 : isum (otherJumps.map (fun x => x*x)) = 0 := by omega
  constructor
  · intro x hx
    exact jump_excess_zero x (all_zero_of_sum_zero _ hw hw0 _ (List.mem_map.mpr ⟨x,hx,rfl⟩))
  · intro x hx
    have hz := all_zero_of_sum_zero _ ho ho0 _ (List.mem_map.mpr ⟨x,hx,rfl⟩)
    rcases Int.mul_eq_zero.mp hz with h | h <;> exact h

/-- At each interior witness harmonicity says the two jumps are equal. -/
theorem harmonic_witness_two (r s delta : Int)
    (_hr : r=0 ∨ r=1) (hs : s=0 ∨ s=1)
    (hbal : r=s) (hgap : r+s=delta) (hd : 0<delta) :
    r=1 ∧ s=1 ∧ delta=2 := by omega

/-- When all edges at the high endpoint are red and all at the low
endpoint blue, regularity turns the degree gap into the union degree. -/
theorem saturated_endpoints (d bHigh bLow delta : Int)
    (hhigh : bHigh=d) (hlow : bLow=0) (hgap : bHigh-bLow=delta)
    (hdelta : delta=2) : d=2 := by omega

#print axioms jump_excess_nonneg
#print axioms jump_excess_zero
#print axioms witness_saturation
#print axioms zero_excess_all
#print axioms harmonic_witness_two
#print axioms saturated_endpoints

end RegularWitnessEnergy90
