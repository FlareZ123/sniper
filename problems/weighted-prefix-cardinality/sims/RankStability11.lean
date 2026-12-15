import Std

namespace RankStability11

/-- The lower endpoint after imposing the parity of the target. -/
def lower (v L1 : Int) : Int := max 0 (v - 2*L1)
def loParity (v L1 : Int) : Int :=
  let l := lower v L1
  if l % 2 = v % 2 then l else l+1

def upper (v L2 : Int) : Int := min L2 v
def hiParity (v L2 : Int) : Int :=
  let h := upper v L2
  if h % 2 = v % 2 then h else h-1

/-- Feasibility of the parity interval. A positive double pool has a native unit. -/
theorem parity_interval (v L1 L2 : Int)
    (hv : 0 ≤ v) (h1 : 0 ≤ L1) (h2 : 0 ≤ L2)
    (hs : v ≤ 2*L1+L2) (hn : 0 < L1 → 1 ≤ L2) :
    let l := lower v L1
    let h := upper v L2
    let lp := loParity v L1
    let hp := hiParity v L2
    0 ≤ l ∧ l ≤ lp ∧ lp ≤ l+1 ∧ lp % 2 = v % 2 ∧
      h-1 ≤ hp ∧ hp ≤ h ∧ hp % 2 = v % 2 ∧ lp ≤ hp := by
  dsimp only
  have hl : lower v L1 = if 0 ≤ v-2*L1 then v-2*L1 else 0 := by
    simp [lower, Int.max_def]
  have hh : upper v L2 = if L2 ≤ v then L2 else v := by
    simp [upper, Int.min_def]
  unfold loParity hiParity
  simp only [hl, hh]
  split <;> split <;> split <;> split <;> omega

/-- Lower-tie nearest feasible parity choice. -/
def pick (n lp hp v : Int) : Int :=
  if n ≤ lp then lp else if hp ≤ n then hp else
    if n % 2 = v % 2 then n else n-1

theorem pick_spec (n l h lp hp v : Int)
    (hl : l ≤ lp) (hl1 : lp ≤ l+1) (hlp : lp % 2 = v % 2)
    (hh1 : h-1 ≤ hp) (hh : hp ≤ h) (hhp : hp % 2 = v % 2)
    (hf : lp ≤ hp) :
    let x := pick n lp hp v
    l ≤ x ∧ x ≤ h ∧ x % 2 = v % 2 ∧
      min n h - 1 ≤ x ∧ x ≤ max n l + 1 ∧
      (n+1 < x → x = lp) := by
  dsimp only
  unfold pick
  have hm1 := Int.min_le_left n h
  have hm2 := Int.min_le_right n h
  have hM1 := Int.le_max_left n l
  have hM2 := Int.le_max_right n l
  split
  · omega
  · split
    · omega
    · split <;> omega

/-- The selected native unit and double counts satisfy the manuscript's
    lower and upper estimates, and excess native-unit selection exhausts doubles. -/
theorem balanced_payment (v L1 L2 n2 : Int)
    (hv : 0 ≤ v) (h1 : 0 ≤ L1) (h2 : 0 ≤ L2) (hn2 : 0 ≤ n2)
    (hs : v ≤ 2*L1+L2) (hn : 0 < L1 → 1 ≤ L2) :
    ∃ a1 a2 : Int,
      0 ≤ a1 ∧ a1 ≤ L1 ∧ 0 ≤ a2 ∧ a2 ≤ L2 ∧ 2*a1+a2=v ∧
      min n2 (min L2 v)-1 ≤ a2 ∧ a2 ≤ max n2 (max 0 (v-2*L1))+1 ∧
      (n2+1 < a2 → a1=L1) := by
  have hp := parity_interval v L1 L2 hv h1 h2 hs hn
  dsimp only at hp
  obtain ⟨hl0, hl, hl1, hlp, hh1, hh, hhp, hf⟩ := hp
  have hc := pick_spec n2 (lower v L1) (upper v L2)
    (loParity v L1) (hiParity v L2) v hl hl1 hlp hh1 hh hhp hf
  dsimp only at hc
  let x := pick n2 (loParity v L1) (hiParity v L2) v
  change lower v L1 ≤ x ∧ x ≤ upper v L2 ∧ x % 2 = v % 2 ∧
      min n2 (upper v L2) - 1 ≤ x ∧ x ≤ max n2 (lower v L1) + 1 ∧
      (n2+1 < x → x = loParity v L1) at hc
  obtain ⟨hxlo,hxhi,hpar,hmin,hmax,hex⟩ := hc
  have hlpos : 0 ≤ lower v L1 := Int.le_max_left _ _
  have hlv : v-2*L1 ≤ lower v L1 := Int.le_max_right _ _
  have hhl : upper v L2 ≤ L2 := Int.min_le_left _ _
  have hhv : upper v L2 ≤ v := Int.min_le_right _ _
  refine ⟨(v-x)/2,x,by omega,by omega,by omega,by omega,by omega,?_,?_,?_⟩
  · exact hmin
  · exact hmax
  · intro hnex
    have he := hex hnex
    have hlpos' : 0 < lower v L1 := by omega
    have hlo : lower v L1 = v-2*L1 := by
      unfold lower at hlpos' ⊢
      rw [Int.max_eq_right (by omega)]
    have hpEq : loParity v L1 = v-2*L1 := by
      unfold loParity
      simp only [hlo]
      split <;> omega
    omega

/-- Exact ordinary weight identity written without fractions. -/
theorem histogram_identity (n0 n1 n2 a0 a1 a2 z high : Int)
    (h : 4*n0+2*n1+n2 = 4*a0+2*a1+a2+z) :
    2*((a0+a1+a2+high)-(n0+n1+n2)) =
      2*(n0-a0)+(a2-n2)+2*high-z := by omega

/-- Rank-one recurrence increment unless the current payment exhausts rank one. -/
theorem rank_one_step (n0 n1 n2 a0 a1 a2 z oldD newD ref1 axisDiff : Int)
    (hn0 : 0 ≤ n0) (ha0 : a0 ≤ 1) (ha2 : a2 ≤ n2+1)
    (href : ref1 ≤ n1) (haxis : axisDiff ≤ 1)
    (h : 4*n0+2*n1+n2 = 4*a0+2*a1+a2+z)
    (hd : newD = oldD+axisDiff+ref1-a1) :
    2*newD ≤ 2*oldD+7+z := by omega

/-- The selected native and high bundles pay the reference rank-two
    target up to five unit coins (one more unit handles the fractional floor). -/
theorem rank_two_paid_floor (W a0 z U L2 a2 ref2 n2 v r : Int)
    (ha0 : 0 ≤ a0 ∧ a0 ≤ 1) (ha2 : 0 ≤ a2) (hU : 0 ≤ U)
    (href : ref2 ≤ n2 ∧ ref2 ≤ W) (hr : r = W-4*a0)
    (hz : z = min U r) (hv : v = r-z)
    (hpick : min n2 (min L2 v)-1 ≤ a2) :
    min ref2 (U+L2)-5 ≤ z+a2 := by
  have hmin := Int.min_le_left ref2 (U+L2)
  have hmin' := Int.min_le_right ref2 (U+L2)
  rw [Int.min_def] at hz
  split at hz
  · simp only [Int.min_def] at hpick
    split at hpick <;> split at hpick <;> omega
  · omega

/-- The low-rank availability comparisons imply an absolute native-rank-two
    payment error. E1,E2 are any nonnegative stock error bounds. -/
theorem rank_two_discrepancy (n0 n1 n2 a0 a2 z v L1 L2 E1 E2 : Int)
    (hn0 : 0 ≤ n0 ∧ n0 ≤ 1) (hn1 : 0 ≤ n1) (hn2 : 0 ≤ n2)
    (ha0 : 0 ≤ a0 ∧ a0 ≤ 1) (hz : 0 ≤ z)
    (he : 0 ≤ E1 ∧ 0 ≤ E2) (h1 : n1-E1 ≤ L1) (h2 : n2-E2 ≤ L2)
    (hv : v = 4*n0+2*n1+n2-4*a0-z)
    (hl : min n2 (min L2 v)-1 ≤ a2)
    (hu : a2 ≤ max n2 (max 0 (v-2*L1))+1) :
    a2-n2 ≤ 5+2*E1 ∧ n2-a2 ≤ 5+E2+z := by
  have hlow : n2-4-E2-z ≤ min n2 (min L2 v) := by
    apply Int.le_min.mpr
    constructor
    · omega
    · exact Int.le_min.mpr ⟨by omega,by omega⟩
  have hhigh : max n2 (max 0 (v-2*L1)) ≤ n2+4+2*E1 := by
    apply Int.max_le.mpr
    constructor
    · omega
    · exact Int.max_le.mpr ⟨by omega,by omega⟩
  omega

/-- If the axis is withheld in a nonsingular mixed state, a rank-one
    root survives. -/
theorem axis_invariant (W L1 a1 a2 z : Int)
    (hW : W < 4) (hL : 2 ≤ L1) (ha2 : 0 ≤ a2)
    (hz : 0 ≤ z) (hpay : W = 2*a1+a2+z) : 1 ≤ L1-a1 := by omega

/-- At a failed high-only step at most three full units of the reset
    tail remain; any fractional unit adds strictly less than one unit. -/
theorem reset_units (W a0 B U z : Int)
    (ha0 : 0 ≤ a0 ∧ a0 ≤ 1) (hB : B < W) (hBU : B ≤ U)
    (hz : z = min U (W-4*a0)) : B-min z B ≤ 3 := by
  rw [Int.min_def] at hz
  rw [Int.min_def]
  split <;> split at hz <;> omega

/-- Absolute Parikh histogram discrepancy: the rank-one deviation is
    controlled by the exact ordinary target identity. -/
def ab (x : Int) : Int := max x (-x)
theorem histogram_variation (n0 n1 n2 a0 a1 a2 z high : Int)
    (hz : 0 ≤ z) (h : 4*n0+2*n1+n2 = 4*a0+2*a1+a2+z) :
    2*(ab (a0-n0)+ab (a1-n1)+ab (a2-n2)+high) ≤
      6*ab (a0-n0)+3*ab (a2-n2)+z+2*high := by
  unfold ab
  simp only [Int.max_def]
  split <;> split <;> split <;> omega

#print axioms parity_interval
#print axioms pick_spec
#print axioms balanced_payment
#print axioms histogram_identity
#print axioms rank_one_step
#print axioms rank_two_paid_floor
#print axioms rank_two_discrepancy
#print axioms axis_invariant
#print axioms reset_units
#print axioms histogram_variation

end RankStability11
