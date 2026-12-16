import Std
open List
namespace WeightedCoreTags4

abbrev W := List Bool

def pref (u v : W) : Prop := ∃ t, v = u ++ t
def inc (u v : W) : Prop := ¬ pref u v ∧ ¬ pref v u
def wt (u : W) : Nat := 2 ^ u.count true

theorem weight_append (u v : W) : wt (u ++ v) = wt u * wt v := by
  simp [wt, List.count_append, Nat.pow_add]

theorem inc_extend (u v x y : W) (h : inc u v) : inc (u ++ x) (v ++ y) := by
  constructor
  · intro ⟨t,ht⟩
    have hh : u ++ (x ++ t) = v ++ y := by simpa [List.append_assoc] using ht.symm
    rcases List.append_eq_append_iff.mp hh with h' | h'
    · obtain ⟨z,hz,_⟩ := h'
      exact h.1 ⟨z,hz⟩
    · obtain ⟨z,hz,_⟩ := h'
      exact h.2 ⟨z,hz⟩
  · intro ⟨t,ht⟩
    have hh : v ++ (y ++ t) = u ++ x := by simpa [List.append_assoc] using ht.symm
    rcases List.append_eq_append_iff.mp hh with h' | h'
    · obtain ⟨z,hz,_⟩ := h'
      exact h.2 ⟨z,hz⟩
    · obtain ⟨z,hz,_⟩ := h'
      exact h.1 ⟨z,hz⟩

theorem inc_prepend (p u v : W) (h : inc u v) : inc (p ++ u) (p ++ v) := by
  constructor
  · intro ⟨t,ht⟩
    exact h.1 ⟨t, by simpa [List.append_assoc] using ht⟩
  · intro ⟨t,ht⟩
    exact h.2 ⟨t, by simpa [List.append_assoc] using ht⟩

theorem cons_cancel_pref (c : Bool) (u v : W) : pref (c :: u) (c :: v) ↔ pref u v := by
  simp [pref]

theorem head_diff (x y : Bool) (u v : W) (h : x ≠ y) : inc (x :: u) (y :: v) := by
  constructor <;> intro ⟨t,ht⟩
  · exact h (List.cons.inj ht.symm).1
  · exact h (List.cons.inj ht).1

/-- The antichain formed by unary runs terminated with the opposite symbol. -/
def stop (x : Bool) (n : Nat) : W := List.replicate n x ++ [!x]

theorem stop_succ (x : Bool) (n : Nat) : stop x (n+1) = x :: stop x n := by
  simp [stop, List.replicate_succ]

theorem stop_inc (x : Bool) (m n : Nat) (h : m ≠ n) : inc (stop x m) (stop x n) := by
  induction m generalizing n with
  | zero =>
    cases n with
    | zero => exact False.elim (h rfl)
    | succ n =>
      rw [stop_succ]
      change inc [!x] (x :: stop x n)
      exact head_diff _ _ _ _ (by cases x <;> decide)
  | succ m ih =>
    cases n with
    | zero =>
      rw [stop_succ]
      change inc (x :: stop x m) [!x]
      exact head_diff _ _ _ _ (by cases x <;> decide)
    | succ n =>
      rw [stop_succ, stop_succ]
      exact inc_prepend [x] _ _ (ih n (by omega))

inductive Branch where | late | early | middle deriving DecidableEq

def hdr : Branch → W
  | .late => [true,true]
  | .early => [false]
  | .middle => [true,false]

def tlen (j : Branch) (k : Nat) : Nat := match j with
  | .early => k+1
  | _ => k

def tag (j : Branch) (k : Nat) : W := hdr j ++ stop true (tlen j k)

theorem headers_inc (i j : Branch) (h : i ≠ j) : inc (hdr i) (hdr j) := by
  cases i <;> cases j
  all_goals first
    | exact False.elim (h rfl)
    | exact head_diff _ _ _ _ (by decide)
    | exact inc_prepend [true] _ _ (head_diff _ _ _ _ (by decide))

theorem tag_inc (i j : Branch) (k l : Nat) (h : i ≠ j ∨ k ≠ l) : inc (tag i k) (tag j l) := by
  by_cases hij : i = j
  · subst j
    have hkl : k ≠ l := h.resolve_left (by simp)
    apply inc_prepend
    apply stop_inc
    cases i <;> simp [tlen] <;> omega
  · exact inc_extend _ _ _ _ (headers_inc i j hij)

theorem tag_length (j : Branch) (k : Nat) : (tag j k).length = k+3 := by
  cases j <;> simp [tag, hdr, stop, tlen] <;> omega

theorem tag_count_late (k : Nat) : (tag .late k).count true = k+2 := by
  simp [tag,hdr,stop,tlen,List.count_append] <;> omega

theorem tag_count_early (k : Nat) : (tag .early k).count true = k+1 := by
  simp [tag,hdr,stop,tlen,List.count_append]

theorem tag_count_middle (k : Nat) : (tag .middle k).count true = k+1 := by
  simp [tag,hdr,stop,tlen,List.count_append] <;> omega

theorem three_tag_mass (k : Nat) : wt (tag .late k) + wt (tag .early k) + wt (tag .middle k) = 2^(k+3) := by
  simp only [wt, tag_count_late, tag_count_early, tag_count_middle]
  rw [Nat.pow_add 2 k 2, Nat.pow_add 2 k 1, Nat.pow_add 2 k 3]
  rw [← Nat.mul_add, ← Nat.mul_add]

/-- In a y-branch after any fixed header, the same tag mass is multiplied by
    that header's weight.  The family is literal prefix-incomparable. -/
theorem prefixed_three_mass (p : W) (k : Nat) :
    wt (p ++ tag .late k) + wt (p ++ tag .early k) + wt (p ++ tag .middle k) = wt p * 2^(k+3) := by
  simp only [weight_append]
  rw [← Nat.mul_add, ← Nat.mul_add, three_tag_mass]

theorem sum_weight_inflate (ts : List W) (p z : W) :
    ((ts.map (fun t => wt (p ++ t ++ z))).sum) = wt p * wt z * (ts.map wt).sum := by
  induction ts with
  | nil => simp
  | cons t ts ih =>
    simp only [List.map_cons,List.sum_cons,ih,Nat.mul_add]
    rw [weight_append, weight_append]
    rw [Nat.mul_assoc (wt p) (wt t) (wt z), Nat.mul_comm (wt t) (wt z), ← Nat.mul_assoc]

theorem inflated_mass (ts : List W) (p z u : W) (hm : (ts.map wt).sum = wt u) :
    ((ts.map (fun t => wt (p ++ t ++ z))).sum) = wt (p ++ u ++ z) := by
  rw [sum_weight_inflate, hm, weight_append, weight_append]
  rw [Nat.mul_assoc (wt p) (wt z) (wt u), Nat.mul_comm (wt z) (wt u), ← Nat.mul_assoc]

theorem inflate_lengths (ts : List W) (p z u : W) (h : ∀ t ∈ ts, t.length = u.length) :
    ∀ v ∈ ts.map (fun t => p ++ t ++ z), v.length = (p ++ u ++ z).length := by
  intro v hv
  obtain ⟨t,ht,rfl⟩ := List.mem_map.mp hv
  simp only [List.length_append, h t ht]

/-- Distinct initial x-run lengths separate regardless of tag or suffix. -/
def run (x : Bool) (n : Nat) (z : W) : W := List.replicate n x ++ ((!x) :: z)

theorem run_succ (x : Bool) (n : Nat) (z : W) : run x (n+1) z = x :: run x n z := by
  simp [run,List.replicate_succ]

theorem run_inc (x : Bool) (m n : Nat) (u v : W) (h : m ≠ n) : inc (run x m u) (run x n v) := by
  induction m generalizing n with
  | zero =>
    cases n with
    | zero => exact False.elim (h rfl)
    | succ n =>
      rw [run_succ]
      exact head_diff _ _ _ _ (by cases x <;> decide)
  | succ m ih =>
    cases n with
    | zero =>
      rw [run_succ]
      exact head_diff _ _ _ _ (by cases x <;> decide)
    | succ n =>
      rw [run_succ,run_succ]
      exact inc_prepend [x] _ _ (ih n (by omega))

theorem marker_inc (x : Bool) (m n : Nat) (u : W) (h : n < m) :
    inc (List.replicate m x) (run x n u) := by
  induction n generalizing m with
  | zero =>
    cases m with
    | zero => omega
    | succ m =>
      rw [List.replicate_succ]
      exact head_diff _ _ _ _ (by cases x <;> decide)
  | succ n ih =>
    cases m with
    | zero => omega
    | succ m =>
      rw [List.replicate_succ,run_succ]
      exact inc_prepend [x] _ _ (ih m (by omega))

/-- Simple numerical stock inequality for four tags per rank at unit density. -/
theorem four_per_rank (k : Nat) : 8*(k+1) ≤ (k+4)*(k+3) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show (k+1+4)*(k+1+3) = (k+4)*(k+3) + 2*k + 8 by simp only [Nat.add_mul,Nat.mul_add]; omega]
    omega

theorem four_density (q k : Nat) (hq : 0 < q) :
    8*q*(k+1) ≤ (4*q+1+k)*(4*q+k) := by
  have hq2 : q ≤ q*q := by
    have h := Nat.mul_le_mul_right q (show 1 ≤ q by omega)
    simpa using h
  have h1 : (4*q+1+k)*(4*q+k) = (4*q)*(4*q) + (4*q)*k + k*(4*q) + k*k + 4*q+k := by
    simp only [Nat.add_mul,Nat.mul_add,Nat.one_mul]
    omega
  have h2 : (4*q)*(4*q) = 16*(q*q) := by
    change (4*q)*(4*q) = (4*4)*(q*q)
    ac_rfl
  have h3 : (4*q)*k = 4*(q*k) := by ac_rfl
  have h4 : k*(4*q) = 4*(q*k) := by ac_rfl
  have h5 : 8*q*k = 8*(q*k) := by ac_rfl
  rw [h1,h2,h3,h4,Nat.mul_add,Nat.mul_one,h5]
  omega

#print axioms weight_append
#print axioms inc_extend
#print axioms stop_inc
#print axioms headers_inc
#print axioms tag_inc
#print axioms tag_length
#print axioms three_tag_mass
#print axioms prefixed_three_mass
#print axioms sum_weight_inflate
#print axioms inflated_mass
#print axioms inflate_lengths
#print axioms run_inc
#print axioms marker_inc
#print axioms four_per_rank
#print axioms four_density
end WeightedCoreTags4
