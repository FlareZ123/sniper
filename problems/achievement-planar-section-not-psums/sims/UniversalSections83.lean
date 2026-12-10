import Std

/-! Independent exact combinatorial and rational proof kernel for the
universal compact-section construction. The real infinite-series,
binary-expansion and compactness bridges are supplied analytically. -/
namespace UniversalSections83

def bit (b : Bool) : Nat := if b then 1 else 0

def selectedFlow (z : List Bool → Bool) : Prop :=
  ∀ v, bit (z v) = bit (z (false :: v)) + bit (z (true :: v))

def nextNode (z : List Bool → Bool) (v : List Bool) : List Bool :=
  if z (false :: v) then false :: v else true :: v

def pathNode (z : List Bool → Bool) : Nat → List Bool
| 0 => []
| n+1 => nextNode z (pathNode z n)

theorem bit_true (b : Bool) : bit b = 1 ↔ b = true := by cases b <;> decide

theorem child_parent (z : List Bool → Bool) (h : selectedFlow z)
    (v : List Bool) (b : Bool) (hb : z (b::v) = true) : z v = true := by
  have he := h v
  cases b <;> cases hv : z v <;> simp [bit, hv, hb] at he ⊢ <;> omega

theorem selected_child_unique (z : List Bool → Bool) (h : selectedFlow z)
    (v : List Bool) (hv : z v = true) :
    z (nextNode z v) = true ∧ ∀ b : Bool, z (b::v) = true → b::v = nextNode z v := by
  have he := h v
  cases h0 : z (false::v) <;> cases h1 : z (true::v) <;>
    simp [bit,hv,h0,h1] at he <;>
    simp [nextNode,h0,h1] <;> intro b hb <;> cases b <;> simp [h0,h1] at hb ⊢

theorem path_length (z : List Bool → Bool) (n : Nat) : (pathNode z n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [pathNode,nextNode]; split <;> simp [ih]

theorem path_selected (z : List Bool → Bool) (h : selectedFlow z)
    (hr : z [] = true) (n : Nat) : z (pathNode z n) = true := by
  induction n with
  | zero => exact hr
  | succ n ih => exact (selected_child_unique z h _ ih).1

theorem selected_word (z : List Bool → Bool) (h : selectedFlow z)
    (v : List Bool) (hv : z v = true) : z [] = true ∧ v = pathNode z v.length := by
  induction v with
  | nil => exact ⟨hv,rfl⟩
  | cons b v ih =>
    have hp := child_parent z h v b hv
    obtain ⟨hr,he⟩ := ih hp
    refine ⟨hr,?_⟩
    have hc := (selected_child_unique z h v hp).2 b hv
    rw [List.length_cons,pathNode,← he]
    exact hc

theorem root_zero_all_zero (z : List Bool → Bool) (h : selectedFlow z)
    (hr : z [] = false) : ∀ v, z v = false := by
  intro v
  cases hv : z v
  · rfl
  · have hh := (selected_word z h v hv).1; simp [hr] at hh

theorem root_one_unique_at_level (z : List Bool → Bool) (h : selectedFlow z)
    (hr : z [] = true) (n : Nat) :
    ∃ v, v.length = n ∧ z v = true ∧
      ∀ u, u.length = n → z u = true → u = v := by
  refine ⟨pathNode z n,path_length z n,path_selected z h hr n,?_⟩
  intro u hu hzu
  rw [← hu]; exact (selected_word z h u hzu).2

-- A pruned binary-revPrefix tree is represented by allowed reversed words.
def allowedSelection (T : List Bool → Prop) (z : List Bool → Bool) : Prop :=
  ∀ v, z v = true → T v

theorem flow_gives_allowed_path (T : List Bool → Prop) (z : List Bool → Bool)
    (hf : selectedFlow z) (ha : allowedSelection T z) (hr : z [] = true) :
    ∀ n, T (pathNode z n) := fun n => ha _ (path_selected z hf hr n)

-- Conversely, every infinite binary path gives a valid flow, and exactly
-- the corresponding reversed revPrefix at each length is selected.
def revPrefix (a : Nat → Bool) : Nat → List Bool
| 0 => []
| n+1 => a n :: revPrefix a n

def pathFlow (a : Nat → Bool) (v : List Bool) : Bool := decide (v = revPrefix a v.length)

theorem prefix_length (a : Nat → Bool) (n : Nat) : (revPrefix a n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [revPrefix,ih]

theorem pathFlow_valid (a : Nat → Bool) : selectedFlow (pathFlow a) := by
  intro v
  simp only [pathFlow,List.length_cons,revPrefix,List.cons.injEq,bit]
  cases hb : a v.length <;>
    simp only [Bool.false_eq_true, Bool.true_eq_false, true_and,false_and,
      decide_false,ite_false,Nat.zero_add,Nat.add_zero] <;> rfl


theorem pathFlow_root (a : Nat → Bool) : pathFlow a [] = true := rfl

theorem pathFlow_allowed (T : List Bool → Prop) (a : Nat → Bool)
    (ha : ∀ n, T (revPrefix a n)) : allowedSelection T (pathFlow a) := by
  intro v hv
  have he : v = revPrefix a v.length := of_decide_eq_true hv
  rw [he]; exact ha _

-- Recover global digits by finite counts over all words of a given depth.
def words : Nat → List (List Bool)
| 0 => [[]]
| n+1 => (words n).map (fun v => false::v) ++ (words n).map (fun v => true::v)

theorem words_member (v : List Bool) (n : Nat) : v ∈ words n ↔ v.length = n := by
  induction n generalizing v with
  | zero => simp [words]
  | succ n ih =>
    cases v with
    | nil => simp [words]
    | cons b v => cases b <;> simp [words,ih]

-- Total and right-child counts; these are precisely finite linear rows.
def countSelected (z : List Bool → Bool) (vs : List (List Bool)) : Nat :=
  (vs.map (fun v => bit (z v))).sum

def rightCount (z : List Bool → Bool) (n : Nat) : Nat :=
  countSelected z ((words n).map (fun v => true::v))

theorem count_map_split (z : List Bool → Bool) (hf : selectedFlow z)
    (vs : List (List Bool)) :
    countSelected z (vs.map (fun v => false::v)) + countSelected z (vs.map (fun v => true::v)) = countSelected z vs := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    have he := hf v
    simp [countSelected] at ih ⊢
    omega

theorem count_level (z : List Bool → Bool) (hf : selectedFlow z) (n : Nat) :
    countSelected z (words n) = bit (z []) := by
  induction n with
  | zero => simp [words,countSelected]
  | succ n ih =>
    rw [words]
    have he : countSelected z ((words n).map (fun v => false::v) ++ (words n).map (fun v => true::v)) =
      countSelected z ((words n).map (fun v => false::v)) + countSelected z ((words n).map (fun v => true::v)) := by simp [countSelected]
    rw [he,count_map_split z hf,ih]

theorem count_zero (z : List Bool → Bool) (vs : List (List Bool))
    (h : ∀ v, v ∈ vs → z v = false) : countSelected z vs = 0 := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    have hv := h v (by simp)
    have ht := ih (fun u hu => h u (by simp [hu]))
    simp [countSelected,bit,hv] at ht ⊢
    exact ht

theorem count_positive (z : List Bool → Bool) (vs : List (List Bool))
    (v : List Bool) (hv : v ∈ vs) (hz : z v = true) : 1 ≤ countSelected z vs := by
  induction vs with
  | nil => simp at hv
  | cons u us ih =>
    rcases List.mem_cons.mp hv with he | ht
    · subst u; simp [countSelected,bit,hz]
    · have h' := ih ht
      simp [countSelected] at h' ⊢; omega

theorem rightCount_le_root (z : List Bool → Bool) (hf : selectedFlow z) (n : Nat) :
    rightCount z n ≤ bit (z []) := by
  have h := count_map_split z hf (words n)
  rw [count_level z hf n] at h
  unfold rightCount; omega

theorem rightCount_exact (z : List Bool → Bool) (hf : selectedFlow z) (n : Nat) :
    rightCount z n = bit (z (true::pathNode z n)) := by
  cases hr : z []
  · have hall := root_zero_all_zero z hf hr
    rw [hall (true::pathNode z n)]
    have h := rightCount_le_root z hf n
    simp [hr,bit] at h ⊢; exact h
  · have hle := rightCount_le_root z hf n
    rw [hr] at hle; simp [bit] at hle
    cases hv : z (true::pathNode z n)
    · have hzero : ∀ v, v ∈ (words n).map (fun w => true::w) → z v = false := by
        intro v hm
        obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hm
        cases hsel : z (true::w)
        · rfl
        · have hp := child_parent z hf w true hsel
          have he := (selected_word z hf w hp).2
          rw [(words_member w n).1 hw] at he
          rw [he] at hsel; simp [hv] at hsel
      simp [rightCount,bit,count_zero z _ hzero]
    · have hm : true::pathNode z n ∈ (words n).map (fun w => true::w) :=
        List.mem_map.mpr ⟨pathNode z n,(words_member _ _).2 (path_length z n),rfl⟩
      have hp := count_positive z _ _ hm hv
      unfold rightCount at hle ⊢
      simp [bit]; omega

-- The digit equation b_n = number of selected right children at level n+1.
def digitEquations (z : List Bool → Bool) (b : Nat → Bool) : Prop :=
  ∀ n, bit (b n) = rightCount z n

theorem digit_path_consistent (z : List Bool → Bool) (b : Nat → Bool)
    (hf : selectedFlow z) (hd : digitEquations z b) (hr : z [] = true) (n : Nat) :
    pathNode z (n+1) = b n :: pathNode z n := by
  have he := hd n
  rw [rightCount_exact z hf] at he
  have hsel := path_selected z hf hr n
  have hflow := hf (pathNode z n)
  cases hb : b n <;> cases h0 : z (false::pathNode z n) <;> cases h1 : z (true::pathNode z n) <;>
    simp [bit,hb,h0,h1,hsel] at he hflow <;> simp [pathNode,nextNode,h0]

theorem digits_zero (z : List Bool → Bool) (b : Nat → Bool)
    (hf : selectedFlow z) (hd : digitEquations z b) (hr : z [] = false) : ∀ n, b n = false := by
  intro n
  have he := hd n
  rw [rightCount_exact z hf,root_zero_all_zero z hf hr _] at he
  cases hb : b n <;> simp [hb,bit] at he ⊢

theorem digit_path_prefix (z : List Bool → Bool) (b : Nat → Bool)
    (hf : selectedFlow z) (hd : digitEquations z b) (hr : z [] = true) (n : Nat) :
    pathNode z n = revPrefix b n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [digit_path_consistent z b hf hd hr,revPrefix,ih]

theorem pathFlow_digits (a : Nat → Bool) : digitEquations (pathFlow a) a := by
  intro n
  have hf := pathFlow_valid a
  rw [rightCount_exact (pathFlow a) hf]
  have hsel : pathFlow a (revPrefix a n) = true := by simp [pathFlow,prefix_length]
  have hnode := (selected_word (pathFlow a) hf _ hsel).2
  rw [prefix_length] at hnode
  rw [← hnode]
  simp [pathFlow,prefix_length,revPrefix]

-- Exact equivalence of the countable finite Boolean constraint system
-- to an allowed path (or the root-off all-zero branch).
theorem universal_constraint_equiv (T : List Bool → Prop) (b : Nat → Bool) :
    (∃ z, selectedFlow z ∧ allowedSelection T z ∧ digitEquations z b ∧ z [] = true) ↔
    ∀ n, T (revPrefix b n) := by
  constructor
  · rintro ⟨z,hf,ha,hd,hr⟩ n
    rw [← digit_path_prefix z b hf hd hr n]
    exact flow_gives_allowed_path T z hf ha hr n
  · intro h
    exact ⟨pathFlow b,pathFlow_valid b,pathFlow_allowed T b h,pathFlow_digits b,pathFlow_root b⟩

-- Rapid rational row weights, accommodating unbounded finite row sizes.
def weight (B : Nat → Rat) : Nat → Rat
| 0 => 1/(4*B 0)
| n+1 => weight B n/(4*B (n+1))

theorem positive_div (x y : Rat) (hx : 0 < x) (hy : 0 < y) : 0 < x/y := by
  have hn : y ≠ 0 := by grind
  have he := @Rat.div_mul_cancel x y hn
  by_cases h : 0 < x/y
  · exact h
  · have hle : x/y ≤ 0 := by grind
    have hm := Rat.mul_le_mul_of_nonneg_right hle (Rat.le_of_lt hy)
    grind

theorem weight_pos (B : Nat → Rat) (hB : ∀ n, 1 ≤ B n) (n : Nat) : 0 < weight B n := by
  induction n with
  | zero =>
    change 0 < (1:Rat)/(4*B 0)
    exact positive_div _ _ (by grind) (by have := hB 0; grind)
  | succ n ih =>
    change 0 < weight B n/(4*B (n+1))
    exact positive_div _ _ ih (by have := hB (n+1); grind)

theorem weight_step_exact (B : Nat → Rat) (hB : ∀ n, 1 ≤ B n) (n : Nat) :
    4 * (weight B (n+1) * B (n+1)) = weight B n := by
  have hn : (4*B (n+1)) ≠ 0 := by have := hB (n+1); grind
  have he := @Rat.div_mul_cancel (weight B n) (4*B (n+1)) hn
  change 4 * (weight B n / (4*B (n+1)) * B (n+1)) = weight B n
  grind

theorem weight_decay (B : Nat → Rat) (hB : ∀ n, 1 ≤ B n) (n : Nat) :
    4*weight B (n+1) ≤ weight B n := by
  have hp := weight_pos B hB (n+1)
  have he := weight_step_exact B hB n
  have hb := Rat.mul_le_mul_of_nonneg_left (hB (n+1)) (Rat.le_of_lt hp)
  grind

theorem weighted_step_bound (B : Nat → Rat) (hB : ∀ n, 1 ≤ B n) (n : Nat) :
    3*(weight B (n+1) * B (n+1)) ≤ weight B n - weight B (n+1) := by
  have he := weight_step_exact B hB n
  have hd := weight_decay B hB n
  grind

-- A tail after row m, including exactly k subsequent rows.
def tail (c w : Nat → Rat) (m : Nat) : Nat → Rat
| 0 => 0
| k+1 => tail c w m k + w (m+k+1) * c (m+k+1)

theorem tail_bound (B : Nat → Rat) (hB : ∀ n, 1 ≤ B n) (m k : Nat) :
    3 * tail B (weight B) m k ≤ weight B m - weight B (m+k) := by
  induction k with
  | zero => simp [tail]; grind
  | succ k ih =>
    have hs := weighted_step_bound B hB (m+k)
    simp only [tail, Nat.add_succ]
    grind

theorem tail_signed_bound (B c : Nat → Rat) (hB : ∀ n, 1 ≤ B n)
    (hc : ∀ n, -B n ≤ c n ∧ c n ≤ B n) (m k : Nat) :
    -tail B (weight B) m k ≤ tail c (weight B) m k ∧
      tail c (weight B) m k ≤ tail B (weight B) m k := by
  induction k with
  | zero => simp [tail]
  | succ k ih =>
    have hp := Rat.le_of_lt (weight_pos B hB (m+k+1))
    have hl := Rat.mul_le_mul_of_nonneg_left (hc (m+k+1)).1 hp
    have hu := Rat.mul_le_mul_of_nonneg_left (hc (m+k+1)).2 hp
    simp only [tail]
    constructor <;> grind

theorem tail_strict_dominance (B c : Nat → Rat) (hB : ∀ n, 1 ≤ B n)
    (hc : ∀ n, -B n ≤ c n ∧ c n ≤ B n) (m k : Nat) :
    -weight B m / 3 ≤ tail c (weight B) m k ∧
      tail c (weight B) m k ≤ weight B m / 3 := by
  have hs := tail_signed_bound B c hB hc m k
  have hb := tail_bound B hB m k
  have hp := weight_pos B hB (m+k)
  constructor <;> grind

-- For integer-valued residuals, any nonzero value is at least unit size.
-- The rational statement below explicitly carries that discreteness condition.
theorem first_nonzero_dominates (B c : Nat → Rat) (hB : ∀ n, 1 ≤ B n)
    (hc : ∀ n, -B n ≤ c n ∧ c n ≤ B n) (m k : Nat)
    (hn : c m ≤ -1 ∨ 1 ≤ c m) :
    weight B m * c m + tail c (weight B) m k ≤ -(2/3)*weight B m ∨
    (2/3)*weight B m ≤ weight B m * c m + tail c (weight B) m k := by
  have ht := tail_strict_dominance B c hB hc m k
  have hp := Rat.le_of_lt (weight_pos B hB m)
  rcases hn with h | h
  · have hm := Rat.mul_le_mul_of_nonneg_left h hp
    left; grind
  · have hm := Rat.mul_le_mul_of_nonneg_left h hp
    right; grind

-- Prefix sums of the encoded equations, with n entries.
def rowSum (c w : Nat → Rat) : Nat → Rat
| 0 => 0
| n+1 => rowSum c w n + w n*c n

theorem rowSum_split (c w : Nat → Rat) (m k : Nat) :
    rowSum c w (m+k+1) = rowSum c w m + w m*c m + tail c w m k := by
  induction k with
  | zero => simp [rowSum,tail]; grind
  | succ k ih =>
    change rowSum c w (m+k+1) + w (m+k+1)*c (m+k+1) =
      rowSum c w m + w m*c m + (tail c w m k + w (m+k+1)*c (m+k+1))
    rw [ih]
    grind

theorem zero_prefix (c w : Nat → Rat) (m : Nat) (h : ∀ i, i < m → c i = 0) :
    rowSum c w m = 0 := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [rowSum,ih (fun i hi => h i (by omega)),h m (by omega)]
    grind

-- Pure rational convergence criterion, equivalent to convergence to zero
-- after embedding the sequence of partial sums into the reals.
def convergesZero (s : Nat → Rat) : Prop :=
  ∀ ε : Rat, 0 < ε → ∃ N, ∀ n, N ≤ n → -ε < s n ∧ s n < ε

theorem all_rows_zero (B c : Nat → Rat) (hB : ∀ n, 1 ≤ B n)
    (hc : ∀ n, -B n ≤ c n ∧ c n ≤ B n)
    (hd : ∀ n, c n = 0 ∨ c n ≤ -1 ∨ 1 ≤ c n)
    (hz : convergesZero (rowSum c (weight B))) : ∀ m, c m = 0 := by
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    rcases hd m with h | h
    · exact h
    · have hp := weight_pos B hB m
      have heps : 0 < weight B m / 2 := by grind
      obtain ⟨N,hN⟩ := hz (weight B m/2) heps
      have hh := hN (m+N+1) (by omega)
      have hdom := first_nonzero_dominates B c hB hc m N h
      rw [rowSum_split,zero_prefix c (weight B) m ih] at hh
      rcases hdom with hbad | hbad <;> grind

-- A converse: every satisfied row has zero encoded partial sums.
theorem rows_zero_converges (B c : Nat → Rat) (h : ∀ m, c m = 0) :
    convergesZero (rowSum c (weight B)) := by
  intro ε he
  refine ⟨0,fun n _ => ?_⟩
  rw [zero_prefix c (weight B) n (fun i _ => h i)]
  grind

theorem row_encoding_equiv (B c : Nat → Rat) (hB : ∀ n, 1 ≤ B n)
    (hc : ∀ n, -B n ≤ c n ∧ c n ≤ B n)
    (hd : ∀ n, c n = 0 ∨ c n ≤ -1 ∨ 1 ≤ c n) :
    convergesZero (rowSum c (weight B)) ↔ ∀ m, c m = 0 :=
  ⟨all_rows_zero B c hB hc hd,rows_zero_converges B c⟩

#print axioms child_parent
#print axioms selected_child_unique
#print axioms selected_word
#print axioms root_zero_all_zero
#print axioms root_one_unique_at_level
#print axioms pathFlow_valid
#print axioms pathFlow_allowed
#print axioms words_member
#print axioms count_map_split
#print axioms count_level
#print axioms rightCount_exact
#print axioms digit_path_consistent
#print axioms digits_zero
#print axioms digit_path_prefix
#print axioms pathFlow_digits
#print axioms universal_constraint_equiv
#print axioms weight_pos
#print axioms weight_step_exact
#print axioms weight_decay
#print axioms weighted_step_bound
#print axioms tail_bound
#print axioms tail_signed_bound
#print axioms tail_strict_dominance
#print axioms first_nonzero_dominates
#print axioms rowSum_split
#print axioms zero_prefix
#print axioms all_rows_zero
#print axioms row_encoding_equiv
end UniversalSections83
