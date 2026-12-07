import Std

namespace SaturatedBurning11

/-- The sum of `len` consecutive departure weights, starting at index `lo`. -/
def cost (w : Nat → Nat) (lo : Nat) : Nat → Nat
  | 0 => 0
  | len + 1 => w lo + cost w (lo+1) len

theorem cost_ge (w : Nat → Nat) (positive : ∀ i, 1 ≤ w i)
    (lo len : Nat) : len ≤ cost w lo len := by
  induction len generalizing lo with
  | zero => simp [cost]
  | succ len ih =>
    rw [cost]
    have hp := positive lo
    have ht := ih (lo+1)
    omega

theorem tight_cost_forces_unit (w : Nat → Nat) (positive : ∀ i, 1 ≤ w i)
    (lo len : Nat) (h : cost w lo len ≤ len) :
    ∀ j, lo ≤ j → j < lo+len → w j = 1 := by
  induction len generalizing lo with
  | zero => omega
  | succ len ih =>
    intro j hl hr
    rw [cost] at h
    have hp := positive lo
    have ht := cost_ge w positive (lo+1) len
    by_cases hj : j = lo
    · subst j; omega
    · have htail : cost w (lo+1) len ≤ len := by omega
      exact ih (lo+1) htail j (by omega) (by omega)

theorem unit_cost (w : Nat → Nat) (lo len : Nat)
    (h : ∀ j, lo ≤ j → j < lo+len → w j = 1) : cost w lo len = len := by
  induction len generalizing lo with
  | zero => simp [cost]
  | succ len ih =>
    rw [cost, h lo (by omega) (by omega), ih (lo+1)]
    · omega
    · intro j hl hr
      exact h j (by omega) (by omega)

/-- A ball reaching both extremes of its full ordinary interval has light interior. -/
theorem full_ball_interior (w : Nat → Nat) (positive : ∀ i, 1 ≤ w i)
    (lo r : Nat) (left : cost w (lo+1) r ≤ r)
    (right : cost w (lo+r) r ≤ r) :
    ∀ j, lo < j → j < lo+2*r → w j = 1 := by
  intro j hj hk
  by_cases hm : j ≤ lo+r
  · exact tight_cost_forces_unit w positive (lo+1) r left j (by omega) (by omega)
  · exact tight_cost_forces_unit w positive (lo+r) r right j (by omega) (by omega)

/-- Conversely the full ordinary interval is attainable if its interior is light. -/
theorem full_ball_endpoints (w : Nat → Nat) (lo r : Nat)
    (h : ∀ j, lo < j → j < lo+2*r → w j = 1) :
    cost w (lo+1) r = r ∧ cost w (lo+r) r = r := by
  constructor
  · apply unit_cost
    intro j hj hk
    exact h j (by omega) (by omega)
  · apply unit_cost
    intro j hj hk
    exact h j (by omega) (by omega)

/-- Adjacent heavy vertices cannot both lie in a tight odd-length tile. -/
theorem adjacent_heavies_force_cut (w : Nat → Nat) (positive : ∀ i, 1 ≤ w i)
    (lo r h : Nat) (left : cost w (lo+1) r ≤ r)
    (right : cost w (lo+r) r ≤ r) (ha : 1 < w h) (hb : 1 < w (h+1)) :
    ¬ (lo ≤ h ∧ h+1 ≤ lo+2*r) := by
  intro hh
  have hinter := full_ball_interior w positive lo r left right
  by_cases hlt : lo < h
  · have := hinter h hlt (by omega)
    omega
  · have := hinter (h+1) (by omega) (by omega)
    omega

theorem aligned_sum_le (pairs : List (Nat × Nat))
    (h : ∀ p ∈ pairs, p.1 ≤ p.2) :
    (pairs.map Prod.fst).sum ≤ (pairs.map Prod.snd).sum := by
  induction pairs with
  | nil => simp
  | cons p ps ih =>
    have hp : p.1 ≤ p.2 := h p (by simp)
    have ht := ih (by
      intro q hq
      exact h q (by simp [hq]))
    simp only [List.map_cons, List.sum_cons]
    omega

/-- Any finite path cover at total capacity saturation has no individual deficit. -/
theorem saturation (pairs : List (Nat × Nat))
    (h : ∀ p ∈ pairs, p.1 ≤ p.2)
    (hs : (pairs.map Prod.snd).sum ≤ (pairs.map Prod.fst).sum) :
    ∀ p ∈ pairs, p.1 = p.2 := by
  induction pairs with
  | nil => simp
  | cons p ps ih =>
    have hp : p.1 ≤ p.2 := h p (by simp)
    have ht : ∀ q ∈ ps, q.1 ≤ q.2 := by
      intro q hq
      exact h q (by simp [hq])
    have sum_le := aligned_sum_le ps ht
    simp only [List.map_cons, List.sum_cons] at hs
    have eqp : p.1 = p.2 := by omega
    have eqtail : (ps.map Prod.snd).sum ≤ (ps.map Prod.fst).sum := by omega
    intro q hq
    simp only [List.mem_cons] at hq
    rcases hq with he | htq
    · subst q; exact eqp
    · exact ih ht eqtail q htq

/-- Sum of the B odd capacities. -/
def oddCapacity : Nat → Nat
  | 0 => 0
  | b+1 => oddCapacity b + (2*b+1)

theorem odd_capacity_square (b : Nat) : oddCapacity b = b*b := by
  induction b with
  | zero => rfl
  | succ b ih => simp [oddCapacity, ih, Nat.add_mul, Nat.mul_add]; omega

/-- Above the old maximum length, no padded slot can enter a core block. -/
theorem padded_slot_excluded (m r len : Nat) (hr : m ≤ r) (hl : len ≤ 2*m-1) :
    2*r+1 > len := by omega


/-- Count heavy departures in a consecutive segment. -/
def heavyCount (heavy : Nat → Bool) (lo : Nat) : Nat → Nat
  | 0 => 0
  | len+1 => (if heavy lo then 1 else 0) + heavyCount heavy (lo+1) len

def binaryWeight (a d : Nat) (heavy : Nat → Bool) (i : Nat) : Nat :=
  a + if heavy i then d else 0

theorem binary_cost (a d : Nat) (heavy : Nat → Bool) (lo len : Nat) :
    cost (binaryWeight a d heavy) lo len = a*len + d*heavyCount heavy lo len := by
  induction len generalizing lo with
  | zero => simp [cost, heavyCount]
  | succ len ih =>
    rw [cost, heavyCount, binaryWeight, ih (lo+1), Nat.mul_succ, Nat.mul_add]
    cases h : heavy lo <;> simp [h] <;> omega

theorem arm_tolerance (a d k s : Nat) (hd : 0 < d)
    (heavy : Nat → Bool) (lo : Nat)
    (h : cost (binaryWeight a d heavy) lo k ≤ a*k+s) :
    heavyCount heavy lo k ≤ s/d := by
  rw [binary_cost] at h
  apply (Nat.le_div_iff_mul_le hd).2
  rw [Nat.mul_comm]
  omega

theorem tolerance_sufficient (a d k s : Nat) (hd : 0 < d)
    (heavy : Nat → Bool) (lo : Nat) (h : heavyCount heavy lo k ≤ s/d) :
    cost (binaryWeight a d heavy) lo k ≤ a*k+s := by
  rw [binary_cost]
  have hh := (Nat.le_div_iff_mul_le hd).1 h
  rw [Nat.mul_comm] at hh
  omega

theorem heavy_append (heavy : Nat → Bool) (lo x y : Nat) :
    heavyCount heavy lo (x+y) = heavyCount heavy lo x + heavyCount heavy (lo+x) y := by
  induction x generalizing lo with
  | zero => simp [heavyCount]
  | succ x ih =>
    rw [show x+1+y = (x+y)+1 by omega, heavyCount, heavyCount, ih (lo+1)]
    have he : lo+1+x = lo+(x+1) := by omega
    rw [he]
    omega

theorem all_heavy_count (heavy : Nat → Bool) (lo len : Nat)
    (h : ∀ i, lo ≤ i → i < lo+len → heavy i = true) :
    heavyCount heavy lo len = len := by
  induction len generalizing lo with
  | zero => simp [heavyCount]
  | succ len ih =>
    rw [heavyCount, h lo (by omega) (by omega), ih (lo+1)]
    · simp; omega
    · intro i hi hj
      exact h i (by omega) (by omega)

theorem heavy_subsegment_ge (heavy : Nat → Bool) (lo len start u : Nat)
    (hs : lo ≤ start) (he : start+u ≤ lo+len)
    (h : ∀ i, start ≤ i → i < start+u → heavy i = true) :
    u ≤ heavyCount heavy lo len := by
  let x := start-lo
  let y := lo+len-(start+u)
  have hx : lo+x = start := by dsimp [x]; omega
  have hlen : len = x+(u+y) := by dsimp [x,y]; omega
  rw [hlen, heavy_append, hx, heavy_append, all_heavy_count heavy start u h]
  omega

/-- A non-heavy-capable tile starting in a heavy run contains at most t+1
    consecutive heavy vertices at its left end. -/
theorem left_endpoint_run_bound (heavy : Nat → Bool) (lo k t ell : Nat)
    (hkt : t < k) (hcount : heavyCount heavy (lo+1) k ≤ t)
    (h : ∀ i, lo ≤ i → i < lo+ell → heavy i = true) : ell ≤ t+1 := by
  by_cases hn : ell ≤ t+1
  · exact hn
  · have hseg : t+1 ≤ heavyCount heavy (lo+1) k := by
      apply heavy_subsegment_ge heavy (lo+1) k (lo+1) (t+1) (by omega) (by omega)
      intro i hi hj
      exact h i (by omega) (by omega)
    omega

/-- The reflected endpoint bound, for a heavy suffix including the right endpoint. -/
theorem right_endpoint_run_bound (heavy : Nat → Bool) (lo k t ell : Nat)
    (hkt : t < k) (hell : ell ≤ 2*k+1)
    (hcount : heavyCount heavy (lo+k) k ≤ t)
    (h : ∀ i, lo+2*k+1-ell ≤ i → i < lo+2*k+1 → heavy i = true) :
    ell ≤ t+1 := by
  by_cases hn : ell ≤ t+1
  · exact hn
  · let start := lo+2*k-(t+1)
    have hs : lo+k ≤ start := by dsimp [start]; omega
    have he : start+(t+1) ≤ lo+k+k := by dsimp [start]; omega
    have hseg := heavy_subsegment_ge heavy (lo+k) k start (t+1) hs he (by
      intro i hi hj
      apply h i
      · dsimp [start] at hi; omega
      · dsimp [start] at hj; omega)
    omega

/-- Every strictly internal run in a tight tile has at most 2t heavy vertices. -/
theorem interior_run_bound (heavy : Nat → Bool) (lo k t start ell : Nat)
    (hk : 0 < k) (hleft : heavyCount heavy (lo+1) k ≤ t)
    (hright : heavyCount heavy (lo+k) k ≤ t)
    (hs : lo+1 ≤ start) (he : start+ell ≤ lo+2*k)
    (h : ∀ i, start ≤ i → i < start+ell → heavy i = true) : ell ≤ 2*t := by
  have hseg := heavy_subsegment_ge heavy (lo+1) (2*k-1) start ell hs (by omega) h
  have hdecomp : 2*k-1 = (k-1)+k := by omega
  rw [hdecomp, heavy_append, show lo+1+(k-1)=lo+k by omega] at hseg
  have hbound : heavyCount heavy (lo+1) (k-1) ≤ heavyCount heavy (lo+1) k := by
    have hh := heavy_append heavy (lo+1) (k-1) 1
    have heq : (k-1)+1 = k := by omega
    rw [heq] at hh
    omega
  omega

/-- The prefix equality forces every heavy-capable slot to be wholly used
    and fixes the number of heavy vertices in the crossing tile. -/
theorem prefix_budget_tight (s h used cross : Nat)
    (hu : used ≤ s) (hc : cross ≤ h) (hs : s+h ≤ used+cross) :
    used=s ∧ cross=h := by omega

theorem same_level_split (t x y : Nat) (hx : x ≤ t+1) (hy : y ≤ t+1)
    (hs : x+y=2*(t+1)) : x=t+1 ∧ y=t+1 := by omega

theorem lower_level_split (t x y : Nat) (hx : x ≤ t+1) (hy : y ≤ t)
    (hs : x+y=2*t+1) : x=t+1 ∧ y=t := by omega

#print axioms cost_ge
#print axioms tight_cost_forces_unit
#print axioms unit_cost
#print axioms full_ball_interior
#print axioms full_ball_endpoints
#print axioms adjacent_heavies_force_cut
#print axioms aligned_sum_le
#print axioms saturation
#print axioms odd_capacity_square
#print axioms padded_slot_excluded
#print axioms binary_cost
#print axioms arm_tolerance
#print axioms tolerance_sufficient
#print axioms heavy_append
#print axioms all_heavy_count
#print axioms heavy_subsegment_ge
#print axioms left_endpoint_run_bound
#print axioms right_endpoint_run_bound
#print axioms interior_run_bound
#print axioms prefix_budget_tight
#print axioms same_level_split
#print axioms lower_level_split

end SaturatedBurning11
