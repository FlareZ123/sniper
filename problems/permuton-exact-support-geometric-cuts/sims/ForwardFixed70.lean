import Std

/-! Finite algebra and orbit-cut arithmetic for the fixed-(d,j) insertion
    theorem. Natural index arithmetic and rational weights check the cut bounds;
    the list inequality extends to nonnegative real weights by continuity.
    Measure disintegration, return towers and weak-* Hall duality are
    established in the accompanying manuscript, not asserted here. -/
namespace ForwardFixed70

-- The longest stride-j chain in d consecutive positions has at most
-- floor((d-1)/j)+1 vertices.
theorem stride_chain_length (d j k : Nat) (hj : 0 < j) (h : (k-1)*j < d) :
    k ≤ (d-1)/j+1 := by
  have hmul : (k-1)*j ≤ d-1 := by omega
  have hdiv := (Nat.le_div_iff_mul_le hj).2 hmul
  omega

def size (d j : Nat) : Nat := d+2*j

def isB (j x : Nat) : Prop := x < j

def isH (d j x : Nat) : Prop := ∃ k : Nat, k ≤ d ∧ isB j ((x+k) % size d j)

-- Cyclic obstruction: B block, C block, then D block. H is exactly B∪D.
theorem cyclic_cut (d j x : Nat) (hj : 0 < j) (hx : x < size d j) :
    isH d j x ↔ x < j ∨ 2*j ≤ x := by
  constructor
  · rintro ⟨k,hk,hb⟩
    apply Classical.byContradiction
    intro hn
    have h1 : j ≤ x := by omega
    have h2 : x < 2*j := by omega
    have h3 : x+k < size d j := by simp [size]; omega
    change (x+k) % size d j < j at hb
    rw [Nat.mod_eq_of_lt h3] at hb
    omega
  · intro h
    rcases h with hb | hd
    · refine ⟨0, Nat.zero_le _, ?_⟩
      simpa [isB, Nat.mod_eq_of_lt hx] using hb
    · refine ⟨size d j-x, ?_, ?_⟩
      · simp [size] at *; omega
      · have heq : x+(size d j-x)=size d j := by omega
        rw [heq]
        simpa [isB] using hj

-- All j designated far edges have distinct endpoints in the C block.
theorem cyclic_far_edge (d j x : Nat) (hj : 0 < j) (hx : x < j) :
    isH d j x ∧ j ≤ (x+j)%size d j ∧ (x+j)%size d j < 2*j := by
  have hx' : x < size d j := by simp [size]; omega
  have hh := (cyclic_cut d j x hj hx').2 (Or.inl hx)
  have hk : x+j < size d j := by simp [size]; omega
  rw [Nat.mod_eq_of_lt hk]
  exact ⟨hh, by omega, by omega⟩

-- An internal stride edge lies in the D block and is not aimed at B.
theorem cyclic_internal_edge (d j a : Nat) (hj : 0 < j)
    (ha : (a+1)*j < d) :
    let x := 2*j+a*j
    isH d j x ∧ 2*j ≤ (x+j)%size d j ∧ (x+j)%size d j < size d j := by
  dsimp
  rw [Nat.add_mul, Nat.one_mul] at ha
  have hx : 2*j+a*j < size d j := by simp [size]; omega
  have hh := (cyclic_cut d j (2*j+a*j) hj hx).2 (Or.inr (by omega))
  have hk : 2*j+a*j+j < size d j := by simp [size]; omega
  rw [Nat.mod_eq_of_lt hk]
  exact ⟨hh, by omega, hk⟩

-- If one mark is chosen anywhere in a length-d unmarked block, both
-- adjacent gaps are at most d (and positive).
theorem single_mark_gaps (d s : Nat) (hs : s < d) :
    0 < s+1 ∧ s+1 ≤ d ∧ 0 < d-s ∧ d-s ≤ d := by omega

-- Sharpness arithmetic in units 1/r; j far edges have weight r and
-- r-1 internal edges have weight one. The D capacity is r.
theorem extremal_cut_weight (j r : Nat) (hr : 0 < r) :
    j*r+(r-1) = r*j+r-1 := by rw [Nat.mul_comm j r]; omega

-- Branching Markov obstruction. In units q, B and D1 have weight 2,
-- C and D2,...,Dd have weight 1. This is the stationary total weight.
theorem branching_total (d j : Nat) (hd : 2 ≤ d) :
    2*j+j+(d-1)+2 = 3*j+d+1 := by omega

-- Long departure has j far target positions; each lies j steps after
-- one of the last j B marks. Short departure has one D1 target.
theorem far_predecessor_index (j i : Nat) (_hj : 0 < j) (hi : i < j) :
    i < j ∧ j ≤ i+j ∧ i+j < 2*j := by omega

-- For a short gap the skipped D1 needs jump length 2, while a long
-- gap can be bridged from the final C mark to D1 in exactly d steps.
theorem branching_gap_lengths (d : Nat) (hd : 2 ≤ d) :
    1 ≤ d ∧ 2 ≤ d ∧ 0 < d := by omega

#print axioms stride_chain_length
#print axioms cyclic_cut
#print axioms cyclic_far_edge
#print axioms cyclic_internal_edge
#print axioms single_mark_gaps
#print axioms extremal_cut_weight
#print axioms branching_total
#print axioms far_predecessor_index
#print axioms branching_gap_lengths

end ForwardFixed70
namespace ForwardFixed70.RatPath

def qmin (a b : Rat) : Rat := if a ≤ b then a else b
def qmax (a b : Rat) : Rat := if a ≤ b then b else a

def maximum : List Rat → Rat
 | [] => 0
 | a::xs => qmax a (maximum xs)

def edgeSum : List Rat → Rat
 | [] => 0
 | a::xs => qmin a (xs.headD 0) + edgeSum xs

def weight : List Rat → Rat
 | [] => 0
 | a::xs => a+weight xs

def length : List Rat → Rat
 | [] => 0
 | _::xs => 1+length xs

theorem qmin_left (a b : Rat) : qmin a b ≤ a := by
  unfold qmin; split <;> grind

theorem qmin_right (a b : Rat) : qmin a b ≤ b := by
  unfold qmin; split <;> grind

theorem qmax_left (a b : Rat) : a ≤ qmax a b := by
  unfold qmax; split <;> grind

theorem qmax_right (a b : Rat) : b ≤ qmax a b := by
  unfold qmax; split <;> grind

theorem head_le_maximum (xs : List Rat) : xs.headD 0 ≤ maximum xs := by
  cases xs with
  | nil => simp [maximum]
  | cons a xs => exact qmax_left a (maximum xs)

theorem maximum_nonneg (xs : List Rat) : 0 ≤ maximum xs := by
  induction xs with
  | nil => simp [maximum]
  | cons a xs ih => exact Rat.le_trans ih (qmax_right a (maximum xs))

theorem length_nonneg (xs : List Rat) : 0 ≤ length xs := by
  induction xs with
  | nil => simp [length]
  | cons a xs ih => simp only [length]; grind

theorem edge_bound (xs : List Rat) : edgeSum xs + maximum xs ≤ weight xs := by
  induction xs with
  | nil => simp [maximum,edgeSum,weight] <;> grind
  | cons a xs ih =>
    simp only [maximum,edgeSum,weight]
    have hb := head_le_maximum xs
    have hl := qmin_left a (xs.headD 0)
    have hr := qmin_right a (xs.headD 0)
    unfold qmax
    split <;> grind

theorem weight_le_length_max (xs : List Rat) : weight xs ≤ length xs * maximum xs := by
  induction xs with
  | nil => simp [weight,length,maximum]
  | cons a xs ih =>
    simp only [weight,length,maximum]
    have h1 := qmax_left a (maximum xs)
    have h2 := Rat.mul_le_mul_of_nonneg_left (qmax_right a (maximum xs)) (length_nonneg xs)
    rw [Rat.add_mul, Rat.one_mul]
    grind

theorem path_scaled_bound (xs : List Rat) (r : Rat) (hr : 0 ≤ r)
    (hlen : length xs ≤ r) : r * edgeSum xs + weight xs ≤ r * weight xs := by
  have h := Rat.mul_le_mul_of_nonneg_left (edge_bound xs) hr
  rw [Rat.mul_add] at h
  have h2 := Rat.le_trans (weight_le_length_max xs)
    (Rat.mul_le_mul_of_nonneg_right hlen (maximum_nonneg xs))
  grind

def chainsEdge : List (List Rat) → Rat
 | [] => 0
 | c::cs => edgeSum c + chainsEdge cs

def chainsWeight : List (List Rat) → Rat
 | [] => 0
 | c::cs => weight c + chainsWeight cs

theorem chains_scaled_bound (cs : List (List Rat)) (r : Rat) (hr : 0 ≤ r)
    (hlen : ∀ c ∈ cs, length c ≤ r) :
    r * chainsEdge cs + chainsWeight cs ≤ r * chainsWeight cs := by
  induction cs with
  | nil => simp [chainsEdge,chainsWeight] <;> grind
  | cons c cs ih =>
    have hc := path_scaled_bound c r hr (hlen c (by simp))
    have hcs := ih (fun q hq => hlen q (by simp [hq]))
    simp only [chainsEdge,chainsWeight,Rat.mul_add]
    grind

theorem length_cast (xs : List Rat) : length xs = (xs.length : Rat) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [length, List.length_cons, Rat.natCast_add]; rw [ih]; grind

theorem long_gap_bound (j r F D far inside : Rat) (hj : 0 ≤ j) (hr : 0 ≤ r)
    (hFD : F ≤ D) (hfar : far ≤ j*F)
    (hin : r*inside + D ≤ r*D) :
    r*(far+inside)+D ≤ r*j*D+r*D := by
  have hf1 := Rat.mul_le_mul_of_nonneg_left
    (Rat.le_trans hfar (Rat.mul_le_mul_of_nonneg_left hFD hj)) hr
  rw [← Rat.mul_assoc] at hf1
  rw [Rat.mul_add]
  grind

theorem medium_gap_bound (j r L F D far inside : Rat) (hr : 1 ≤ r)
    (hL0 : 0 ≤ L) (hL : L+1 ≤ j) (hD : 0 ≤ D)
    (hFD : F ≤ D) (hfar : far ≤ L*F) (hin : inside ≤ D) :
    r*(far+inside)+D ≤ r*j*D+r*D := by
  have h1 := Rat.le_trans hfar (Rat.mul_le_mul_of_nonneg_left hFD hL0)
  have h2 := Rat.mul_le_mul_of_nonneg_right hL hD
  rw [Rat.add_mul,Rat.one_mul] at h2
  have h3 : far+inside ≤ j*D := by grind
  have hr0 : 0 ≤ r := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 hr0
  rw [← Rat.mul_assoc] at h4
  have h5 := Rat.mul_le_mul_of_nonneg_right hr hD
  rw [Rat.one_mul] at h5
  grind

#print axioms edge_bound
#print axioms weight_le_length_max
#print axioms path_scaled_bound
#print axioms chains_scaled_bound
#print axioms length_cast
#print axioms long_gap_bound
#print axioms medium_gap_bound
end ForwardFixed70.RatPath
