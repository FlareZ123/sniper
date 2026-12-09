import Std

namespace SubdivisionRounding93

-- Total downward variation of the integral slopes along a nonempty path.
def loss (s : Int) : List Int → Int
  | [] => 0
  | t :: ts => max 0 (s - t) + loss t ts

def lastSlope (s : Int) : List Int → Int
  | [] => s
  | t :: ts => lastSlope t ts

theorem loss_nonneg (s : Int) (xs : List Int) : 0 ≤ loss s xs := by
  induction xs generalizing s with
  | nil => simp [loss]
  | cons t ts ih =>
    simp only [loss]
    have h := ih t
    have h' : 0 ≤ max 0 (s-t) := Int.le_max_left _ _
    omega

theorem lower_slope (s : Int) (xs : List Int) (x : Int)
    (hx : x ∈ s :: xs) : s - loss s xs ≤ x := by
  induction xs generalizing s x with
  | nil => simp_all [loss]
  | cons t ts ih =>
    simp only [List.mem_cons] at hx
    rcases hx with hEq | hx
    · have h := loss_nonneg s (t::ts)
      omega
    · have ht : x ∈ t :: ts := by simpa only [List.mem_cons] using hx
      have h := ih t x ht
      have h' : s-t ≤ max 0 (s-t) := Int.le_max_right _ _
      simp only [loss]
      omega

theorem upper_slope (s : Int) (xs : List Int) (x : Int)
    (hx : x ∈ s :: xs) : x ≤ lastSlope s xs + loss s xs := by
  induction xs generalizing s x with
  | nil => simp_all [loss, lastSlope]
  | cons t ts ih =>
    simp only [List.mem_cons] at hx
    have h' : s-t ≤ max 0 (s-t) := Int.le_max_right _ _
    have hn : 0 ≤ max 0 (s-t) := Int.le_max_left _ _
    simp only [lastSlope, loss]
    rcases hx with hEq | hx
    · have h := ih t t (by simp : t ∈ t::ts)
      omega
    · have ht : x ∈ t :: ts := by simpa only [List.mem_cons] using hx
      have h := ih t x ht
      omega

theorem sum_lower (xs : List Int) (c : Int) (h : ∀ x ∈ xs, c ≤ x) :
    c * (xs.length : Int) ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons t ts ih =>
    have ht := h t (by simp)
    have hts : ∀ x ∈ ts, c ≤ x := by
      intro x hx
      exact h x (by simp [hx])
    have hh := ih hts
    simp only [List.length_cons, Int.natCast_succ, Int.mul_add, Int.mul_one, List.sum_cons]
    omega

theorem sum_upper (xs : List Int) (c : Int) (h : ∀ x ∈ xs, x ≤ c) :
    xs.sum ≤ c * (xs.length : Int) := by
  induction xs with
  | nil => simp
  | cons t ts ih =>
    have ht := h t (by simp)
    have hts : ∀ x ∈ ts, x ≤ c := by
      intro x hx
      exact h x (by simp [hx])
    have hh := ih hts
    simp only [List.length_cons, Int.natCast_succ, Int.mul_add, Int.mul_one, List.sum_cons]
    omega

-- c = ceil(delta / path length). The two hypotheses on sum state exactly this.
theorem path_rounding (s : Int) (xs : List Int) (c I : Int)
    (hI0 : 0 ≤ I) (hI1 : I ≤ 1) (hLoss : loss s xs ≤ I)
    (hHi : (s::xs).sum ≤ c * ((s::xs).length : Int))
    (hLo : (c-1) * ((s::xs).length : Int) < (s::xs).sum) :
    s ≤ c ∧ -lastSlope s xs ≤ -c + I := by
  constructor
  · by_cases hn : s ≤ c
    · exact hn
    have hs : c+1 ≤ s := by omega
    have htail : ∀ x ∈ xs, c ≤ x := by
      intro x hx
      have h := lower_slope s xs x (by simp [hx])
      omega
    have hh := sum_lower xs c htail
    simp only [List.sum_cons, List.length_cons, Int.natCast_succ, Int.mul_add, Int.mul_one] at hHi
    omega
  · by_cases hn : -lastSlope s xs ≤ -c + I
    · exact hn
    have ht : lastSlope s xs + I ≤ c-1 := by omega
    have hAll : ∀ x ∈ s::xs, x ≤ c-1 := by
      intro x hx
      have h := upper_slope s xs x hx
      omega
    have hh := sum_upper (s::xs) (c-1) hAll
    omega

-- The special high-cut case: equal endpoint potentials, c = 0.
theorem no_gain_equal_endpoints (s : Int) (xs : List Int)
    (hLoss : loss s xs ≤ 1) (hSum : (s::xs).sum = 0) :
    s ≤ 0 := by
  have hL : 0 < ((s::xs).length : Int) := by simp
  have h := path_rounding s xs 0 1 (by decide) (by decide) hLoss
    (by simp [hSum]) (by simp [hSum])
  exact h.1

-- Interior data in path order: one chip count for each adjacent slope pair.
def validInterior (s : Int) : List Int → List Int → Prop
  | [], [] => True
  | t :: ts, d :: ds => 0 ≤ d ∧ 0 ≤ d + t - s ∧ validInterior t ts ds
  | _, _ => False

theorem loss_le_chips (s : Int) (xs chips : List Int)
    (h : validInterior s xs chips) : loss s xs ≤ chips.sum := by
  induction xs generalizing s chips with
  | nil =>
    cases chips with
    | nil => simp [loss]
    | cons d ds => simp [validInterior] at h
  | cons t ts ih =>
    cases chips with
    | nil => simp [validInterior] at h
    | cons d ds =>
      simp only [validInterior] at h
      have hh := ih t ds h.2.2
      have hm : max 0 (s-t) ≤ d := by
        rw [Int.max_def]
        split <;> omega
      simp only [loss, List.sum_cons]
      omega

def ceilDiv (delta len : Int) : Int := -((-delta) / len)

theorem ceilDiv_spec (delta len : Int) (hl : 0 < len) :
    (ceilDiv delta len - 1) * len < delta ∧ delta ≤ ceilDiv delta len * len := by
  have h0 := Int.emod_nonneg (-delta) (by omega : len ≠ 0)
  have h1 := Int.emod_lt_of_pos (-delta) hl
  have h2 := Int.emod_add_mul_ediv (-delta) len
  unfold ceilDiv
  simp only [Int.sub_mul, Int.neg_mul, Int.one_mul] 
  rw [Int.mul_comm ((-delta) / len) len]
  omega

theorem integral_path_rounding (s : Int) (xs chips : List Int)
    (h : validInterior s xs chips) (h0 : 0 ≤ chips.sum) (h1 : chips.sum ≤ 1) :
    let c := ceilDiv (s::xs).sum ((s::xs).length : Int)
    s ≤ c ∧ -lastSlope s xs ≤ -c + chips.sum := by
  dsimp
  have hl : 0 < ((s::xs).length : Int) := by simp
  have hc := ceilDiv_spec (s::xs).sum ((s::xs).length : Int) hl
  exact path_rounding s xs _ _ h0 h1 (loss_le_chips s xs chips h) hc.2 hc.1

-- A general same-signed cut contribution bound: if each directed boundary edge
-- crosses an integer level set, its positive contribution is at least one.
theorem cut_cardinality_bound (crossing : List Int) (degree : Int)
    (hcross : ∀ x ∈ crossing, 1 ≤ x) (hdeg : crossing.sum ≤ degree) :
    (crossing.length : Int) ≤ degree := by
  have h := sum_lower crossing 1 hcross
  simp only [Int.one_mul] at h
  omega

-- Number of edges separating t fresh vertices of a quasi-banana attachment.
-- The algebraic factorization is supplied explicitly to make the ring identity
-- auditable in core Lean (no Mathlib required).
theorem attachment_cut_bound (k t : Int) (ht : 1 ≤ t) (hk : t ≤ k) :
    k ≤ t * (k + 1 - t) := by
  have hp := Int.mul_nonneg (show 0 ≤ t-1 by omega) (show 0 ≤ k-t by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.one_mul, Int.mul_one] at hp ⊢
  omega

-- Firing the interval between two interior chips moves their positions i,j
-- outward. The bounded squared-position potential strictly increases.
theorem normalization_energy (i j : Int) (h : i ≤ j) :
    i*i + j*j < (i-1)*(i-1) + (j+1)*(j+1) := by
  simp only [Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
    Int.one_mul, Int.mul_one]
  omega

#print axioms path_rounding
#print axioms no_gain_equal_endpoints
#print axioms loss_le_chips
#print axioms ceilDiv_spec
#print axioms integral_path_rounding
#print axioms cut_cardinality_bound
#print axioms attachment_cut_bound
#print axioms normalization_energy

end SubdivisionRounding93
