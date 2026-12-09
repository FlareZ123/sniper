import Std

/-! Independent exact combinatorial checks for the consecutive-pattern
cluster bridge and the paired-copy span refinement. No mathlib. -/
namespace ConsecutiveBridge35

def connectedFrom (k last finish : Nat) : List Nat → Bool
  | [] => decide (last < finish ∧ finish - last < k)
  | a :: as => decide (last < a ∧ a - last < k) && connectedFrom k a finish as

theorem connected_short (k l d : Nat) (xs : List Nat)
    (hs : xs.Pairwise (· < ·)) (hld : l < d) (hshort : d-l < k)
    (hxs : ∀ a ∈ xs, l < a ∧ a < d) : connectedFrom k l d xs = true := by
  induction xs generalizing l with
  | nil => simp [connectedFrom, hld, hshort]
  | cons a as ih =>
    have ha := hxs a (by simp)
    have hpair := List.pairwise_cons.mp hs
    have hb : ∀ b ∈ as, a < b ∧ b < d := fun b hb => ⟨hpair.1 b hb, (hxs b (by simp [hb])).2⟩
    have h1 : a-l < k := by omega
    have h2 : d-a < k := by omega
    simp [connectedFrom, ha.1, h1, ih a hpair.2 ha.2 h2 hb]

theorem connected_bridge (k d s : Nat) (xs : List Nat)
    (hs : xs.Pairwise (· < ·)) (hk : k ≤ d) (hd : d < k+s)
    (hpos : 0 < s) (hxs : ∀ a ∈ xs, s ≤ a ∧ a+s ≤ d) :
    connectedFrom k 0 d xs = !xs.isEmpty := by
  cases xs with
  | nil => simp [connectedFrom]; omega
  | cons a as =>
    have ha := hxs a (by simp)
    have hp := List.pairwise_cons.mp hs
    have ha0 : 0 < a := by omega
    have had : a < d := by omega
    have hak : a < k := by omega
    have hda : d-a < k := by omega
    have hh : ∀ b ∈ as, a < b ∧ b < d := fun b hb => ⟨hp.1 b hb, by have := hxs b (by simp [hb]); omega⟩
    simp [connectedFrom, ha0, hak, connected_short k a d as hp.2 had hda hh]

-- All position subsets, represented as ordered selections.
def choices : List Nat → List (List Nat)
  | [] => [[]]
  | a :: as => choices as ++ (choices as).map (List.cons a)

theorem choice_sublist (xs ys : List Nat) (h : ys ∈ choices xs) : ys.Sublist xs := by
  induction xs generalizing ys with
  | nil => simpa [choices] using h
  | cons a as ih =>
    simp only [choices, List.mem_append, List.mem_map] at h
    rcases h with h | ⟨zs, hz, rfl⟩
    · exact List.Sublist.cons a (ih ys h)
    · exact List.Sublist.cons_cons a (ih zs hz)

theorem sublist_choice (xs ys : List Nat) (h : ys.Sublist xs) : ys ∈ choices xs := by
  induction h with
  | slnil => simp [choices]
  | cons a h ih => simp [choices, ih]
  | cons_cons a h ih =>
    simp only [choices, List.mem_append, List.mem_map]
    exact Or.inr ⟨_, ih, rfl⟩

theorem choices_nodup (xs : List Nat) (hn : xs.Nodup) : (choices xs).Nodup := by
  induction xs with
  | nil => simp [choices]
  | cons a as ih =>
    have hp := List.nodup_cons.mp hn
    have hnd := ih hp.2
    rw [choices, List.nodup_append]
    refine ⟨hnd, ?_, ?_⟩
    · change List.Pairwise (· ≠ ·) ((choices as).map (List.cons a))
      rw [List.pairwise_map]
      exact List.Pairwise.imp (fun hxy h => hxy (List.cons.inj h).2) hnd
    · intro x hx y hy he
      rcases List.mem_map.mp hy with ⟨z, _, rfl⟩
      have ha : a ∈ x := by rw [he]; simp
      exact hp.1 ((choice_sublist as x hx).subset ha)

def weighted (z : Int) (ys : List Nat) : Int := z ^ ys.length

def totalWeight (z : Int) (ls : List (List Nat)) : Int := (ls.map (weighted z)).sum

theorem total_cons_map (z : Int) (a : Nat) (ls : List (List Nat)) :
    totalWeight z (ls.map (List.cons a)) = z * totalWeight z ls := by
  induction ls with
  | nil => simp [totalWeight]
  | cons x xs ih =>
    simp only [totalWeight, List.map_cons, List.sum_cons] at ih ⊢
    simp only [weighted, List.length_cons, Int.pow_succ]
    rw [Int.mul_add, Int.mul_comm z (z ^ x.length)]
    simpa [totalWeight, weighted] using congrArg (fun v => z ^ x.length * z + v) ih

theorem total_choices (t : Int) (xs : List Nat) : totalWeight (t-1) (choices xs) = t ^ xs.length := by
  induction xs with
  | nil => simp [choices, totalWeight, weighted]
  | cons a as ih =>
    have h : totalWeight (t-1) (choices as ++ (choices as).map (List.cons a)) =
        totalWeight (t-1) (choices as) + totalWeight (t-1) ((choices as).map (List.cons a)) := by
      simp [totalWeight]
    rw [choices, h, total_cons_map, ih]
    rw [Int.sub_mul, Int.one_mul]
    simp only [List.length_cons, Int.pow_succ]
    rw [Int.mul_comm t (t ^ as.length)]
    omega

-- There is exactly one empty position selection.
def nonemptyWeight (z : Int) (ls : List (List Nat)) : Int :=
    (ls.map (fun ys => if ys.isEmpty then 0 else weighted z ys)).sum

theorem nonempty_choices (z : Int) (xs : List Nat) :
    nonemptyWeight z (choices xs) = totalWeight z (choices xs) - 1 := by
  induction xs with
  | nil => simp [choices, nonemptyWeight, totalWeight, weighted]
  | cons a as ih =>
    simp only [choices, nonemptyWeight, totalWeight, List.map_append, List.sum_append] at ih ⊢
    have he : ((choices as).map (List.cons a) |>.map (fun ys => if ys.isEmpty then 0 else weighted z ys)).sum =
        ((choices as).map (List.cons a) |>.map (weighted z)).sum := by
      simp [List.map_map, Function.comp_def]
    rw [he, ih]
    omega

def connectedWeight (t : Int) (k d : Nat) (xs : List Nat) : Int :=
  (t-1)^2 * ((choices xs).map (fun ys => if connectedFrom k 0 d ys then weighted (t-1) ys else 0)).sum

theorem bridge_polynomial (t : Int) (k d s : Nat) (xs : List Nat)
    (hs : xs.Pairwise (· < ·)) (hk : k ≤ d) (hd : d < k+s) (hpos : 0 < s)
    (hxs : ∀ a ∈ xs, s ≤ a ∧ a+s ≤ d) :
    connectedWeight t k d xs = (t-1)^2 * (t^xs.length-1) := by
  unfold connectedWeight
  have he : (choices xs).map (fun ys => if connectedFrom k 0 d ys then weighted (t-1) ys else 0) =
      (choices xs).map (fun ys => if ys.isEmpty then 0 else weighted (t-1) ys) := by
    apply List.map_congr_left
    intro ys hy
    have hsub := choice_sublist xs ys hy
    rw [connected_bridge k d s ys (hs.sublist hsub) hk hd hpos (fun a ha => hxs a (hsub.subset ha))]
    cases ys <;> simp
  rw [he]
  change (t-1)^2 * nonemptyWeight (t-1) (choices xs) = _
  rw [nonempty_choices, total_choices]

theorem overlapping_polynomial (t : Int) (k d : Nat) (xs : List Nat)
    (hs : xs.Pairwise (· < ·)) (hd : 0 < d) (hk : d < k)
    (hxs : ∀ a ∈ xs, 0 < a ∧ a < d) :
    connectedWeight t k d xs = (t-1)^2 * t^xs.length := by
  unfold connectedWeight
  have he : (choices xs).map (fun ys => if connectedFrom k 0 d ys then weighted (t-1) ys else 0) =
      (choices xs).map (weighted (t-1)) := by
    apply List.map_congr_left
    intro ys hy
    have hsub := choice_sublist xs ys hy
    have h := connected_short k 0 d ys (hs.sublist hsub) hd (by omega) (fun a ha => hxs a (hsub.subset ha))
    simp [h]
  rw [he]
  change (t-1)^2 * totalWeight (t-1) (choices xs) = _
  rw [total_choices]

-- If the two tied letters have distance k-1, any intermediate window
-- between ones covering the respective ties must contain one of the ties.
theorem crop_intermediate_hits (k p q u v a : Nat)
    (hpq : q+1 = p+k) (hu : u ≤ p ∧ p < u+k)
    (hv : v ≤ q ∧ q < v+k) (ha : u < a ∧ a < v) :
    (a ≤ p ∧ p < a+k) ∨ (a ≤ q ∧ q < a+k) := by omega

-- A full-class prefix and a balanced period cannot coexist. The two
-- premises on `w` encode exactly the class-closure and rank coverage.
theorem no_full_balanced_period (w : Nat → Nat) (k a b : Nat)
    (ha : 0 < a ∧ a < k) (hb : 0 < b ∧ b < k)
    (hfull : ∀ j < k, ∀ i < a, w j = w i → j < a)
    (hcover : ∀ j < k, ∃ i < b, w j = w i)
    (hperiod : w b = w 0) : False := by
  by_cases hab : a < b
  · have := hfull b hb.2 0 ha.1 hperiod
    omega
  · have ⟨i, hi, he⟩ := hcover a ha.2
    have := hfull a ha.2 i (by omega) he
    omega

-- A common interior label is comparable with every vertex of an
-- overlapping pair. Its two neighboring doubled ranks are forbidden.
theorem forbidden_rank (r below : Nat) (tieBelow : Bool)
    (hb : tieBelow = true → r+1 ≤ below)
    (ha : tieBelow = false → below+2 ≤ r) :
    r ≠ below ∧ r ≠ below+1 := by
  cases tieBelow <;> simp_all <;> omega

-- If both shifts 2 and 3 are compatible, comparison signs in a word
-- of length >= 5 are constant. The length here is the sign sequence.
theorem signs_period_two_three (w : Nat → Bool) (n : Nat)
    (hn : 4 ≤ n)
    (h2 : ∀ j, j+2 < n → w (j+2) = w j)
    (h3 : ∀ j, j+3 < n → w (j+3) = w j) :
    ∀ j < n, w j = w 0 := by
  have h1 : w 1 = w 0 := (h2 1 (by omega)).symm.trans (h3 0 (by omega))
  intro j hj
  induction j using Nat.strongRecOn with
  | ind j ih =>
    by_cases h0 : j = 0
    · simp [h0]
    by_cases h' : j = 1
    · simpa [h'] using h1
    have he : j-2+2 = j := by omega
    have hh := h2 (j-2) (by omega)
    rw [he] at hh
    rw [hh, ih (j-2) (by omega) (by omega)]

-- Ordered pairs of marked starts, with prescribed internal span and
-- gaps between pairs. The first pair may be treated separately.
def pairChain (s d prev finish : Nat) : List (Nat × Nat) → Prop
  | [] => prev ≤ finish
  | (a,b)::rest => prev+s ≤ a ∧ a+d ≤ b ∧ pairChain s d b finish rest

theorem pair_chain_span (s d prev finish : Nat) (rs : List (Nat × Nat))
    (h : pairChain s d prev finish rs) : prev+rs.length*(d+s) ≤ finish := by
  induction rs generalizing prev with
  | nil => simpa [pairChain] using h
  | cons ab rest ih =>
    rcases ab with ⟨a,b⟩
    simp only [pairChain] at h
    have ht := ih b h.2.2
    simp only [List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

-- Each paired-copy interval must survive the minimal span d. There
-- are m such intervals, m-1 gaps between them, and (if odd) a last gap.
theorem pair_span_budget (k n r q m eps s d : Nat)
    (hq : q = 2*m+eps) (hn : n = r+q)
    (hms : 1 ≤ m) (hspan : k + m*d + (m-1+eps)*s ≤ n) :
    k + m*(d+s) + eps*s ≤ r + 2*m + eps + s := by
  have hmul : (m-1+eps)*s+s = m*s+eps*s := by
    rw [Nat.add_mul]
    have hm : (m-1)*s+s = m*s := by
      calc
        (m-1)*s+s = (m-1)*s+1*s := by simp
        _ = (m-1+1)*s := by rw [Nat.add_mul]
        _ = m*s := by rw [Nat.sub_add_cancel hms]
    omega
  rw [Nat.mul_add]
  omega

-- In the difficult s=2 case with d>=4, every surviving cluster obeys
-- k+2q <= r+3, after allowing parity.
theorem dense_two_bound (k r q m eps d : Nat)
    (hq : q = 2*m+eps) (he : eps ≤ 1) (hd : 4 ≤ d)
    (hbudget : k + m*d + eps ≤ r+2) :
    k + 2*q ≤ r+3 := by
  have hm := Nat.mul_le_mul_left m hd
  omega

-- Algebra for products of such clusters: summing k+2q <= r+3
-- and using k>=5 means the same inequality holds for any nonempty product.
theorem dense_two_product (k h r q : Nat)
    (hk : 3 ≤ k) (hh : 1 ≤ h) (hb : h*k + 2*q ≤ r+3*h) :
    k+2*q ≤ r+3 := by
  have hp := Nat.mul_le_mul_left (h-1) hk
  have ha : (h-1)*k+k = h*k := by
    rw [← Nat.succ_mul, Nat.succ_eq_add_one]
    congr 1
    omega
  have hc : (h-1)*3+3 = h*3 := by
    rw [← Nat.succ_mul, Nat.succ_eq_add_one]
    congr 1
    omega
  omega

-- At k=4, s=2 and d=3 the same paired-copy budget gives this bound.
theorem dense_four_bound (r q m eps : Nat)
    (hq : q = 2*m+eps) (he : eps ≤ 1)
    (hb : 4+3*m+eps ≤ r+2) : 3*q+3 ≤ 2*r := by omega

theorem dense_four_product (h r q : Nat)
    (hh : 1 ≤ h) (hb : 3*q+3*h ≤ 2*r) : 3*q+3 ≤ 2*r := by omega

theorem dense_two_witness_length (k e q M n : Nat)
    (he : e ≤ 2*k-1+M*(k-1)) (hk : 5 ≤ k)
    (hq : k+2*q ≤ e+3) (hn : n ≤ e+q+M) :
    2*n ≤ 5*k+M*(3*k-1) := by
  have h1 : M*(k-1)+M = M*k := by
    calc
      M*(k-1)+M = M*(k-1)+M*1 := by simp
      _ = M*(k-1+1) := by rw [Nat.mul_add]
      _ = M*k := by congr 1; omega
  have h2 : M*(3*k-1)+M = 3*(M*k) := by
    calc
      M*(3*k-1)+M = M*(3*k-1+1) := by rw [Nat.mul_add, Nat.mul_one]
      _ = M*(3*k) := by congr 1; omega
      _ = 3*(M*k) := by rw [← Nat.mul_assoc, Nat.mul_comm M 3, Nat.mul_assoc]
  omega

theorem dense_four_witness_length (e q M n : Nat)
    (he : e ≤ 5+3*M) (hq : 3*q+3 ≤ 2*e) (hn : n ≤ e+q+M) : n ≤ 7+6*M := by omega

#print axioms connected_short
#print axioms connected_bridge
#print axioms choice_sublist
#print axioms sublist_choice
#print axioms choices_nodup
#print axioms total_choices
#print axioms nonempty_choices
#print axioms bridge_polynomial
#print axioms overlapping_polynomial
#print axioms crop_intermediate_hits
#print axioms no_full_balanced_period
#print axioms forbidden_rank
#print axioms signs_period_two_three
#print axioms pair_chain_span
#print axioms pair_span_budget
#print axioms dense_two_bound
#print axioms dense_two_product
#print axioms dense_four_bound
#print axioms dense_four_product
#print axioms dense_two_witness_length
#print axioms dense_four_witness_length
end ConsecutiveBridge35
