import Std

/-! Independent formal counting kernel for the finite-codimension witness-union method.
    No Mathlib; all parameters below are unrestricted. -/
namespace VatterUnion145

def sels : List α → List (List α)
  | [] => [[]]
  | a :: as => sels as ++ (sels as).map (List.cons a)

def signed (l : List α) : Int := (-1) ^ l.length

theorem sum_neg (l : List α) (w : α → Int) :
    (l.map (fun x => -w x)).sum = -(l.map w).sum := by
  induction l with
  | nil => simp
  | cons a as ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem signed_cons (a : α) (l : List α) : signed (a :: l) = - signed l := by
  simp [signed, Int.pow_succ]

theorem alternating_subsets (l : List α) :
    ((sels l).map signed).sum = if l.isEmpty then 1 else 0 := by
  cases l with
  | nil => simp [sels, signed]
  | cons a as =>
    simp only [sels, List.map_append, List.sum_append, List.map_map, Function.comp_def,
      signed_cons, sum_neg, List.isEmpty_cons, Bool.false_eq_true, ite_false]
    omega

theorem sum_add (l : List α) (f g : α → Int) :
    (l.map (fun a => f a + g a)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a as ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem sum_zero (l : List α) : (l.map (fun _ => (0 : Int))).sum = 0 := by
  induction l <;> simp_all

theorem sum_empty_weight (l : List α) :
    ((sels l).map (fun xs => if xs.isEmpty then (1 : Int) else 0)).sum = 1 := by
  induction l with
  | nil => rfl
  | cons a as ih =>
    simp only [sels, List.map_append, List.sum_append, List.map_map, Function.comp_def,
      List.isEmpty_cons, Bool.false_eq_true, ite_false, sum_zero, Int.add_zero, ih]

def nonemptyWeight (xs : List α) : Int := if xs.isEmpty then 0 else -signed xs

/-- Inclusion-exclusion for a finite indexed list of the events satisfied by an object.
    Duplicated values do not hurt: choices are indexed by list positions. -/
theorem nonempty_union_indicator (l : List α) :
    ((sels l).map nonemptyWeight).sum = if l.isEmpty then 0 else 1 := by
  have hw : ∀ xs : List α, nonemptyWeight xs =
      (if xs.isEmpty then (1 : Int) else 0) + (-signed xs) := by
    intro xs; cases xs <;> simp [nonemptyWeight, signed]
  have he : (sels l).map nonemptyWeight =
      (sels l).map (fun xs => (if xs.isEmpty then (1 : Int) else 0) + (-signed xs)) := by
    apply List.map_congr_left; intro a _; exact hw a
  rw [he, sum_add, sum_empty_weight, sum_neg, alternating_subsets]
  cases l <;> simp

/-- The contribution of a single item grouped into a duplicate-free list of keys. -/
theorem unique_key_weight [DecidableEq κ] (keys : List κ) (k : κ) (w : Int)
    (hnd : keys.Nodup) :
    (keys.map (fun j => if k = j then w else 0)).sum = if k ∈ keys then w else 0 := by
  induction keys with
  | nil => simp
  | cons a as ih =>
    have h := List.nodup_cons.mp hnd
    simp only [List.map_cons, List.sum_cons, List.mem_cons]
    rw [ih h.2]
    by_cases hka : k = a
    · subst k; simp [h.1]
    · simp [hka]

/-- Exact regrouping by union type, or any finite key. -/
theorem partition_sum [DecidableEq κ] (keys : List κ) (items : List α)
    (key : α → κ) (w : α → Int) (hnd : keys.Nodup)
    (hc : ∀ a ∈ items, key a ∈ keys) :
    (keys.map (fun k => ((items.filter (fun a => decide (key a = k))).map w).sum)).sum =
      (items.map w).sum := by
  induction items with
  | nil => simp [sum_zero]
  | cons a as ih =>
    have ha := hc a (by simp)
    have hs : ∀ b ∈ as, key b ∈ keys := by
      intro b hb; exact hc b (by simp [hb])
    have he : (keys.map (fun k => (((a :: as).filter (fun b => decide (key b = k))).map w).sum)) =
        keys.map (fun k => (if key a = k then w a else 0) +
          ((as.filter (fun b => decide (key b = k))).map w).sum) := by
      apply List.map_congr_left
      intro k _
      by_cases h : key a = k <;> simp [h]
    rw [he, sum_add, unique_key_weight keys (key a) (w a) hnd, ite_eq_left ha, ih hs]
    rfl

/-- Rank subtraction and insertion profile: an r-point witness lies within r of an anchor. -/
theorem local_coordinate (e j dx r : Int) (hj : 0 ≤ j) (hjr : j ≤ r)
    (hd : 0 ≤ dx) (hdr : dx ≤ r) : -r ≤ (e-j+dx)-e ∧ (e-j+dx)-e ≤ r := by omega

theorem local_cell (e v j h dx dy r : Int)
    (hj : 0 ≤ j ∧ j ≤ r) (hh : 0 ≤ h ∧ h ≤ r)
    (hdx : 0 ≤ dx ∧ dx ≤ r) (hdy : 0 ≤ dy ∧ dy ≤ r) :
    (-r ≤ (e-j+dx)-e ∧ (e-j+dx)-e ≤ r) ∧
    (-r ≤ (v-h+dy)-v ∧ (v-h+dy)-v ≤ r) := by omega

/-- Translating the box condition for a connected forbidden-edge component. -/
theorem translated_interval (t δ lower upper : Int) :
    (lower ≤ t+δ ∧ t+δ ≤ upper) ↔ (lower-δ ≤ t ∧ t ≤ upper-δ) := by omega

theorem translated_intersection (t δ1 δ2 l1 l2 u1 u2 : Int) :
    (l1 ≤ t+δ1 ∧ t+δ1 ≤ u1) ∧ (l2 ≤ t+δ2 ∧ t+δ2 ≤ u2) ↔
    max (l1-δ1) (l2-δ2) ≤ t ∧ t ≤ min (u1-δ1) (u2-δ2) := by
  simp only [Int.max_le, Int.le_min]; omega

/-- Difference constraints propagate offsets along the two kinds of forbidden edge. -/
theorem forbidden_offset (r c ε t δ : Int) (hr : r = t+δ) (hc : c-r = ε) :
    c = t+(δ+ε) := by omega

theorem pinned_translation (t δ p : Int) : t+δ = p ↔ t = p-δ := by omega

/-- Both localization and lift costs give the fourth-term error threshold. -/
theorem witness_union_exponent (k u : Nat) (hu : 4 ≤ u) (huk : u ≤ k) :
    u+2*(k-u) ≤ 2*k-4 := by omega

theorem pair_overlap_exponent (k : Nat) (hk : 3 ≤ k) :
    2+2*(k-3) = 2*k-4 := by omega

theorem single_pair_error (k : Nat) (hk : 3 ≤ k) :
    1+2*(k-2)-1 = 2*k-4 := by omega

theorem single_triple_error (k : Nat) (hk : 4 ≤ k) :
    3+2*(k-3)-1 = 2*k-4 := by omega

/-- Cycle-defect 2 terms have k distinct incidence pairs except common transpositions. -/
theorem incidence_linear_term (k : Int) : (2*k-2)-2*k = -2 := by omega

theorem repeated_incidence_linear_term (k : Int) : (2*k-2)-2*(k-1) = 0 := by omega

/-- A_k fourth-order numerator after the h=1,2,3 cycle-defect contributions. -/
theorem fourth_numerator (k s1 n2 n3 : Int) :
    (2*k+2)*s1 - 2*(n2-s1) + n3 = (2*k+4)*s1 - 2*n2 + n3 := by
  grind

/-- The k=3 specialization has the predicted fourth coefficient 16. -/
theorem cubic_fourth : (2*3+4)*(3 : Int) - 2*(3*3+2*2) + (2*3*2) = 16 := by decide

/-- Unpinned connected components of the forbidden path are integer intervals. -/
def max0 : List Int → Int
  | [] => 0
  | a :: as => max a (max0 as)

theorem max0_le (xs : List Int) (t : Int) :
    max0 xs ≤ t ↔ 0 ≤ t ∧ ∀ x ∈ xs, x ≤ t := by
  induction xs with
  | nil => simp [max0]
  | cons a as ih =>
    simp only [max0, Int.max_le, ih, List.mem_cons]
    constructor
    · rintro ⟨ha,h0,hs⟩
      exact ⟨h0, fun x hx => hx.elim (fun h => h ▸ ha) (hs x)⟩
    · rintro ⟨h0,h⟩
      exact ⟨h a (Or.inl rfl), h0, fun x hx => h x (Or.inr hx)⟩

theorem component_interval (xs : List (Int × Int)) (t m : Int) :
    (0 ≤ t ∧ t ≤ m ∧ ∀ p ∈ xs, 0 ≤ t+p.1 ∧ t+p.1 ≤ m-p.2) ↔
    max0 (xs.map (fun p => -p.1)) ≤ t ∧
      t ≤ m - max0 (xs.map (fun p => p.1+p.2)) := by
  constructor
  · rintro ⟨ht,hm,hp⟩
    have hl : max0 (xs.map (fun p => -p.1)) ≤ t := by
      apply (max0_le _ _).mpr; refine ⟨ht, ?_⟩
      intro x hx
      obtain ⟨p,hp',rfl⟩ := List.mem_map.mp hx
      have := hp p hp'; omega
    have hu : max0 (xs.map (fun p => p.1+p.2)) ≤ m-t := by
      apply (max0_le _ _).mpr; refine ⟨by omega, ?_⟩
      intro x hx
      obtain ⟨p,hp',rfl⟩ := List.mem_map.mp hx
      have := hp p hp'; omega
    exact ⟨hl, by omega⟩
  · rintro ⟨hl,hu⟩
    have ht := (max0_le _ _).mp hl
    have h' : max0 (xs.map (fun p => p.1+p.2)) ≤ m-t := by omega
    have hm := (max0_le _ _).mp h'
    refine ⟨ht.1, by omega, ?_⟩
    intro p hp
    have h1 := ht.2 (-p.1) (List.mem_map.mpr ⟨p,hp,rfl⟩)
    have h2 := hm.2 (p.1+p.2) (List.mem_map.mpr ⟨p,hp,rfl⟩)
    omega

theorem affine_interval_length (m l u : Int)
    (h : l+u ≤ m) : max 0 ((m-u)-l+1) = m+1-l-u := by omega

theorem h2_full_fifth (k : Int) :
    (2*k-2)*(2*k-3)-4*k*(2*k-4)+4*k*(k-1) = 2*(k+3) := by grind

theorem h2_repeated_fifth (k : Int) :
    (2*k-2)*(2*k-3)-4*(k-1)*(2*k-4)+4*(k-1)*(k-2) = 2*(k-1) := by grind

theorem fifth_numerator (k a n2 n3 j3 n4 : Int) :
    a - 2*(k-2)*a + (k+3)*(n2-a)+(k-1)*a - 3*(n3-j3)-j3+n4 =
    (1-2*k)*a+(k+3)*n2-3*n3+2*j3+n4 := by grind

theorem cubic_fifth : (1-2*3)*(3 : Int)+(3+3)*13-3*12+2*12+4 = 55 := by decide

theorem lift_second_error_pair (k : Nat) (hk : 4 ≤ k) :
    1+2*(k-2)-2 = 2*k-5 := by omega

theorem lift_second_error_triple (k : Nat) (hk : 4 ≤ k) :
    3+2*(k-3)-2 = 2*k-5 := by omega

theorem lift_first_error_quad (k : Nat) (hk : 5 ≤ k) :
    4+2*(k-4)-1 = 2*k-5 := by omega

theorem discard_large_union (k u : Nat) (hu : 5 ≤ u) (huk : u ≤ k) :
    u+2*(k-u) ≤ 2*k-5 := by omega

#print axioms alternating_subsets
#print axioms nonempty_union_indicator
#print axioms unique_key_weight
#print axioms partition_sum
#print axioms local_coordinate
#print axioms local_cell
#print axioms translated_interval
#print axioms translated_intersection
#print axioms forbidden_offset
#print axioms pinned_translation
#print axioms witness_union_exponent
#print axioms pair_overlap_exponent
#print axioms single_pair_error
#print axioms single_triple_error
#print axioms incidence_linear_term
#print axioms repeated_incidence_linear_term
#print axioms fourth_numerator
#print axioms cubic_fourth

#print axioms max0_le
#print axioms component_interval
#print axioms affine_interval_length
#print axioms h2_full_fifth
#print axioms h2_repeated_fifth
#print axioms fifth_numerator
#print axioms cubic_fifth
#print axioms lift_second_error_pair
#print axioms lift_second_error_triple
#print axioms lift_first_error_quad
#print axioms discard_large_union

end VatterUnion145
