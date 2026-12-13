import Std

/-! Labeled subset enumeration for heterogeneous prism slices.
The two coordinates are capacity sum and cardinality. Duplicate pairs are
retained, so equal capacities at different indices remain distinct choices.
No formal claim about analytic real-rootedness is made in this file. -/
namespace PrismPrefix54
abbrev Ty := Nat × Nat

def plus (x y : Ty) : Ty := (x.1 + y.1, x.2 + y.2)

def types : List Nat → List Ty
  | [] => [(0,0)]
  | c :: cs => let t := types cs; t ++ t.map (plus (c,1))

theorem plus_assoc (x y z : Ty) : plus (plus x y) z = plus x (plus y z) := by
  cases x; cases y; cases z
  simp [plus, Nat.add_assoc]

theorem zero_plus (x : Ty) : plus (0,0) x = x := by
  cases x; simp [plus]


-- Every full subset has a unique labeled prefix/suffix split.
theorem types_append (pre suf : List Nat) :
    types (pre ++ suf) = (types pre).flatMap (fun x => (types suf).map (plus x)) := by
  induction pre with
  | nil => simp [types, show plus (0,0) = id from funext zero_plus]
  | cons c pre ih =>
    simp only [List.cons_append, types, ih, List.flatMap_append, List.flatMap_map,
      List.map_flatMap, List.map_map, Function.comp_def]
    congr 2
    funext a
    congr 1
    funext x
    exact (plus_assoc (c,1) a x).symm

-- If all available capacities are >= b, each selected subset of size q has sum >= b*q.
theorem type_lower (caps : List Nat) (b : Nat)
    (hc : ∀ c ∈ caps, b ≤ c) (x : Ty) (hx : x ∈ types caps) : b*x.2 ≤ x.1 := by
  induction caps generalizing x with
  | nil => simp [types] at hx; subst x; simp
  | cons c cs ih =>
    have hb : b ≤ c := hc c (by simp)
    have hs : ∀ d ∈ cs, b ≤ d := by intro d hd; exact hc d (by simp [hd])
    simp only [types, List.mem_append, List.mem_map] at hx
    rcases hx with hx | ⟨y,hy,rfl⟩
    · exact ih hs x hx
    · have h := ih hs y hy
      simp only [plus, Nat.mul_add, Nat.mul_one]
      omega

-- An empty labeled subset is represented by exactly the zero type.
theorem type_zero_card (caps : List Nat) (x : Ty) (hx : x ∈ types caps) :
    x.2 = 0 → x.1 = 0 := by
  induction caps generalizing x with
  | nil => simp [types] at hx; subst x; simp
  | cons c cs ih =>
    simp only [types, List.mem_append, List.mem_map] at hx
    rcases hx with hx | ⟨y,hy,rfl⟩
    · exact ih x hx
    · simp [plus]

-- Bound the cardinality by the actual number of available indices.
theorem type_card_le (caps : List Nat) (x : Ty) (hx : x ∈ types caps) : x.2 ≤ caps.length := by
  induction caps generalizing x with
  | nil => simp [types] at hx; subst x; simp
  | cons c cs ih =>
    simp only [types, List.mem_append, List.mem_map] at hx
    rcases hx with hx | ⟨y,hy,rfl⟩
    · have h := ih x hx; simp; omega
    · have h := ih y hy; simp [plus]; omega

-- Pascal's binomial coefficients, including zeros above the row.
def binom : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, q+1 => binom n q + binom n (q+1)

theorem card_count (caps : List Nat) (q : Nat) :
    (types caps).countP (fun x => x.2 == q) = binom caps.length q := by
  induction caps generalizing q with
  | nil => cases q <;> simp [types, binom]
  | cons c cs ih =>
    simp only [types, List.countP_append, List.countP_map, Function.comp_def, plus]
    cases q with
    | zero =>
      have hz : (fun x : Ty => (1 + x.2) == 0) = (fun _ => false) := by
        funext x; simp [Nat.add_comm]
      rw [hz, ih]; simp [binom]; cases cs.length <;> rfl
    | succ q =>
      have hs : (fun x : Ty => (1 + x.2) == q+1) = (fun x => x.2 == q) := by
        funext x; simp [Nat.add_comm]
      rw [hs, ih, ih]
      simp [binom, Nat.add_comm]

-- Monotonicity of the sum of an arbitrary finite list of weighted terms.
theorem sum_map_mono {α : Type} (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x ≤ g x) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons]
    exact Int.add_le_add hx ht

theorem sum_map_add {α : Type} (xs : List α) (f g : α → Int) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem sum_flatMap {α β : Type} (xs : List α) (ys : α → List β) (f : β → Int) :
    ((xs.flatMap ys).map f).sum = (xs.map (fun x => ((ys x).map f).sum)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [List.flatMap_cons, List.map_append, List.sum_append, ih]

-- Sum the indicator of one position in an initial segment.
theorem range_indicator (n q : Nat) (f : Int) :
    ((List.range n).map (fun i => if i = q then f else 0)).sum = if q < n then f else 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.map_append, List.sum_append, ih]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Int.add_zero]
    by_cases h : q < n
    · have h' : q < n+1 := by omega
      have h'' : n ≠ q := by omega
      simp [h,h',h'']
    · by_cases he : n = q
      · have h' : q < n+1 := by omega
        simp [he]
      · have h' : ¬ q < n+1 := by omega
        simp [h,he,h']

theorem sum_zero {α : Type} (xs : List α) : (xs.map (fun _ => (0 : Int))).sum = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]

-- Regroup a list sum according to cardinality. This is an equality, not
-- an assumption about the simultaneous realizability of the minimum terms.
theorem sum_by_count (xs : List Ty) (r : Nat) (h : ∀ x ∈ xs, x.2 ≤ r) (f : Nat → Int) :
    (xs.map (fun x => f x.2)).sum =
      ((List.range (r+1)).map (fun q => (Int.ofNat (xs.countP (fun x => x.2 == q))) * f q)).sum := by
  induction xs with
  | nil => simp [sum_zero]
  | cons x xs ih =>
    have hx : x.2 ≤ r := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons, List.countP_cons]
    rw [ht]
    have eq (q : Nat) :
        Int.ofNat (xs.countP (fun y => y.2 == q) + if (x.2 == q) = true then 1 else 0) * f q =
        Int.ofNat (xs.countP (fun y => y.2 == q))*f q + (if q = x.2 then f x.2 else 0) := by
      simp only [Int.ofNat_eq_natCast, Int.natCast_add, Int.add_mul]
      by_cases hq : q = x.2
      · subst q; simp
      · have hq' : x.2 ≠ q := Ne.symm hq
        simp [hq, hq']
    simp only [eq, sum_map_add, range_indicator]
    have hx' : x.2 < r+1 := by omega
    simp [hx', Int.add_comm]

theorem sum_card (caps : List Nat) (f : Nat → Int) :
    ((types caps).map (fun x => f x.2)).sum =
      ((List.range (caps.length+1)).map (fun q => Int.ofNat (binom caps.length q) * f q)).sum := by
  rw [sum_by_count (types caps) caps.length (fun x hx => type_card_le caps x hx) f]
  simp only [card_count]

-- The weight of an unsupported type is exactly zero.
def cut (k : Nat) (L : Ty → Int) (x : Ty) : Int := if x.1 < k then L x else 0

-- The literal finite minimum in (P), computed by folding min from zero.
def tailLo (k : Nat) (L : Ty → Int) (b : Nat) (x : Ty) (q : Nat) : Int :=
  if q = 0 then cut k L x
  else ((List.range (k-(x.1+b*q))).map (fun i => L (x.1+b*q+i,x.2+q))).foldl min 0

theorem fold_min_start (xs : List Int) (z : Int) : xs.foldl min z ≤ z := by
  induction xs generalizing z with
  | nil => simp
  | cons x xs ih =>
    simp only [List.foldl_cons]
    exact Int.le_trans (ih (min z x)) (Int.min_le_left z x)

theorem fold_min_mem (xs : List Int) (z x : Int) (hx : x ∈ xs) : xs.foldl min z ≤ x := by
  induction xs generalizing z with
  | nil => simp at hx
  | cons a xs ih =>
    simp only [List.mem_cons] at hx
    simp only [List.foldl_cons]
    rcases hx with rfl | hx
    · exact Int.le_trans (fold_min_start xs (min z x)) (Int.min_le_right z x)
    · exact ih (min z a) hx

-- For each actual suffix subset the min bound is valid, including the
-- unsupported case and the unique empty suffix subset.
theorem tailLo_le (k : Nat) (L : Ty → Int) (b : Nat) (x y : Ty)
    (hbound : b*y.2 ≤ y.1) (hzero : y.2 = 0 → y.1 = 0) :
    tailLo k L b x y.2 ≤ cut k L (plus x y) := by
  by_cases hq : y.2 = 0
  · have hs := hzero hq
    have hy : y = (0,0) := by cases y; simp_all
    subst y
    simp [tailLo, plus]
  · simp only [tailLo, hq, ite_false, cut, plus]
    by_cases hsum : x.1+y.1 < k
    · simp only [hsum, ite_true]
      have hi : y.1-b*y.2 < k-(x.1+b*y.2) := by omega
      have hm : L (x.1+y.1,x.2+y.2) ∈
          ((List.range (k-(x.1+b*y.2))).map (fun i => L (x.1+b*y.2+i,x.2+y.2))) := by
        apply List.mem_map.mpr
        refine ⟨y.1-b*y.2, List.mem_range.mpr hi, ?_⟩
        congr 1
        congr 1
        omega
      exact fold_min_mem _ 0 _ hm
    · simp only [hsum, ite_false]
      exact fold_min_start _ 0

-- The grouped lower bound, including binomial multiplicities.
def prefBound (k : Nat) (L : Ty → Int) (b r : Nat) (x : Ty) : Int :=
  ((List.range (r+1)).map (fun q => Int.ofNat (binom r q) * tailLo k L b x q)).sum

-- This is (P), expressed as a sum over labeled prefix types. Grouping by
-- equal (sum,cardinality) gives exactly the F_{s,j} factors in the manuscript.
theorem prefix_bound (k : Nat) (L : Ty → Int) (b : Nat) (pre suf : List Nat)
    (h : ∀ c ∈ suf, b ≤ c) :
    ((types pre).map (prefBound k L b suf.length)).sum ≤
      ((types (pre++suf)).map (cut k L)).sum := by
  rw [types_append, sum_flatMap]
  apply sum_map_mono
  intro x hx
  rw [prefBound, ← sum_card suf (tailLo k L b x), List.map_map]
  apply sum_map_mono
  intro y hy
  exact tailLo_le k L b x y (type_lower suf b h y hy) (type_zero_card suf y hy)

-- A supported subset contains at most one coordinate of capacity at least h
-- when 2*h >= k. This makes its suffix contribution exactly affine.
theorem suffix_affine (k h : Nat) (L : Ty → Int) (suf : List Nat) (x : Ty)
    (hh : k ≤ 2*h) (hs : ∀ c ∈ suf, h ≤ c) :
    ((types suf).map (fun y => cut k L (plus x y))).sum =
      cut k L x + (suf.map (fun c => cut k L (plus x (c,1)))).sum := by
  induction suf generalizing x with
  | nil => simp [types, plus]
  | cons c cs ih =>
    have hc : h ≤ c := hs c (by simp)
    have ht : ∀ d ∈ cs, h ≤ d := by intro d hd; exact hs d (by simp [hd])
    simp only [types, List.map_append, List.sum_append, List.map_map, Function.comp_def]
    have eq (y : Ty) : cut k L (plus x (plus (c,1) y)) = cut k L (plus (plus x (c,1)) y) := by rw [plus_assoc]
    simp only [eq, ih _ ht]
    have hz : (cs.map (fun d => cut k L (plus (plus x (c,1)) (d,1)))).sum = 0 := by
      have hm : (cs.map (fun d => cut k L (plus (plus x (c,1)) (d,1)))) = cs.map (fun _ => 0) := by
        apply List.map_congr_left
        intro d hd
        have hd' := ht d hd
        have hk : ¬ (x.1+c+d < k) := by omega
        simp [cut, plus, hk]
      rw [hm, sum_zero]
    rw [hz]
    simp only [List.map_cons, List.sum_cons]
    omega

def evaluate (k : Nat) (L : Ty → Int) (caps : List Nat) : Int :=
  ((types caps).map (cut k L)).sum

def vertexContribution (k : Nat) (L : Ty → Int) (pre : List Nat) (c : Nat) : Int :=
  ((types pre).map (fun x => cut k L (plus x (c,1)))).sum

theorem swap_sum {α β : Type} (xs : List α) (ys : List β) (f : α → β → Int) :
    (xs.map (fun x => (ys.map (f x)).sum)).sum =
      (ys.map (fun y => (xs.map (fun x => f x y)).sum)).sum := by
  induction xs with
  | nil => simp [sum_zero]
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih, sum_map_add]

theorem evaluate_affine (k h : Nat) (L : Ty → Int) (pre suf : List Nat)
    (hh : k ≤ 2*h) (hs : ∀ c ∈ suf, h ≤ c) :
    evaluate k L (pre++suf) = evaluate k L pre +
      (suf.map (vertexContribution k L pre)).sum := by
  simp only [evaluate, types_append, sum_flatMap, List.map_map, Function.comp_def]
  simp only [suffix_affine k h L suf _ hh hs, sum_map_add]
  rw [swap_sum]
  rfl

theorem sum_replicate (n : Nat) (f : Nat → Int) (c : Nat) :
    ((List.replicate n c).map f).sum = Int.ofNat n * f c := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [List.replicate_succ, List.map_cons, List.sum_cons, ih]
    simp only [Int.ofNat_eq_natCast, Int.natCast_succ, Int.add_mul, Int.one_mul]
    omega

theorem sum_const {α : Type} (xs : List α) (c : Int) :
    (xs.map (fun _ => c)).sum = Int.ofNat xs.length * c := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, ih]
    simp only [Int.ofNat_eq_natCast, Int.natCast_succ, Int.add_mul, Int.one_mul]
    omega

theorem sum_mul_left {α : Type} (xs : List α) (c : Int) (f : α → Int) :
    (xs.map (fun x => c*f x)).sum = c*(xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih, Int.mul_add]

theorem sum_pos {α : Type} (xs : List α) (f : α → Int)
    (hn : xs ≠ []) (hp : ∀ x ∈ xs, 0 < f x) : 0 < (xs.map f).sum := by
  cases xs with
  | nil => contradiction
  | cons x xs =>
    have hx := hp x (by simp)
    have ht : 0 ≤ (xs.map f).sum := by
      rw [← sum_zero xs]
      apply sum_map_mono
      intro y hy
      exact Int.le_of_lt (hp y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons]
    omega

-- Exact pure-vertex identity, with multiplicity of the actual high values.
theorem vertex_average (k h : Nat) (L : Ty → Int) (pre suf : List Nat)
    (hh : k ≤ 2*h) (hs : ∀ c ∈ suf, h ≤ c) :
    Int.ofNat suf.length * evaluate k L (pre++suf) =
    (suf.map (fun c => evaluate k L (pre++List.replicate suf.length c))).sum := by
  rw [evaluate_affine k h L pre suf hh hs, Int.mul_add]
  have he : ∀ c ∈ suf, evaluate k L (pre++List.replicate suf.length c) =
      evaluate k L pre + Int.ofNat suf.length * vertexContribution k L pre c := by
    intro c hc
    rw [evaluate_affine k h L pre _ hh]
    · rw [sum_replicate]
    · intro d hd
      have hd' : d=c := List.eq_of_mem_replicate hd
      subst d
      exact hs c hc
  have hm : (suf.map (fun c => evaluate k L (pre++List.replicate suf.length c))) =
      suf.map (fun c => evaluate k L pre + Int.ofNat suf.length * vertexContribution k L pre c) := by
    exact List.map_congr_left he
  rw [hm, sum_map_add, sum_const, sum_mul_left]

-- If each pure high-capacity vertex is strictly positive, every mixed
-- high-capacity profile is strictly positive. No floating-point averaging.
theorem vertex_positive (k h : Nat) (L : Ty → Int) (pre suf : List Nat)
    (hh : k ≤ 2*h) (hs : ∀ c ∈ suf, h ≤ c) (hn : suf ≠ [])
    (hp : ∀ c ∈ suf, 0 < evaluate k L (pre++List.replicate suf.length c)) :
    0 < evaluate k L (pre++suf) := by
  have hpos := sum_pos suf _ hn hp
  rw [← vertex_average k h L pre suf hh hs] at hpos
  by_cases h : 0 < evaluate k L (pre++suf)
  · exact h
  · have hle : evaluate k L (pre++suf) ≤ 0 := by omega
    have hm := Int.mul_le_mul_of_nonneg_left hle (Int.natCast_nonneg suf.length)
    simp [Int.ofNat_eq_natCast] at hm hpos
    omega

#print axioms types_append
#print axioms type_lower
#print axioms card_count
#print axioms sum_card
#print axioms prefix_bound
#print axioms suffix_affine
#print axioms evaluate_affine
#print axioms vertex_average
#print axioms vertex_positive
end PrismPrefix54
