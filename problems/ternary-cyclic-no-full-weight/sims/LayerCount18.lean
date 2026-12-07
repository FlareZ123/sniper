import Std

namespace LayerCount

def squares (l : List Nat) : Nat := (l.map fun x => x*x).sum

def positiveCount (l : List Nat) : Nat := (l.filter (fun x => x != 0)).length

theorem pair_bound (a b : Nat) : 2*a*b ≤ a*a+b*b := by
  rcases Nat.le_total a b with h | h
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc]
    rw [Nat.mul_comm k a]
    omega
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc]
    rw [Nat.mul_comm k b]
    omega

theorem mixed_bound (a : Nat) (l : List Nat) :
    2*a*l.sum ≤ l.length*(a*a)+squares l := by
  induction l with
  | nil => simp [squares]
  | cons b l ih =>
    have hb := pair_bound a b
    simp only [List.sum_cons, List.length_cons, squares, List.map_cons,
      Nat.mul_add, Nat.add_mul] at *
    omega

theorem cauchy_all (l : List Nat) :
    l.sum*l.sum ≤ l.length*squares l := by
  induction l with
  | nil => simp [squares]
  | cons a l ih =>
    have hm := mixed_bound a l
    simp only [squares, List.map_cons, List.sum_cons, List.length_cons,
      Nat.mul_add, Nat.add_mul, Nat.one_mul] at *
    rw [Nat.mul_comm l.sum a] at *
    rw [Nat.mul_assoc 2 a l.sum] at hm
    omega

theorem sum_filter (l : List Nat) : (l.filter (fun x => x != 0)).sum = l.sum := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    by_cases h : a = 0
    · subst a; simp [ih]
    · simp [h, ih]

theorem squares_filter (l : List Nat) :
    squares (l.filter (fun x => x != 0)) = squares l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    by_cases h : a = 0
    · subst a; simp [squares, squares] at *; exact ih
    · simpa [squares, h] using congrArg (fun n => a*a+n) ih

theorem cauchy_positive (l : List Nat) :
    l.sum*l.sum ≤ positiveCount l*squares l := by
  have h := cauchy_all (l.filter (fun x => x != 0))
  rw [sum_filter, squares_filter] at h
  exact h

theorem ceil_bound (l : List Nat) (h : 0 < squares l) :
    (l.sum*l.sum+squares l-1)/squares l ≤ positiveCount l := by
  apply (Nat.div_le_iff_le_mul h).mpr
  have hc := cauchy_positive l
  omega

#print axioms pair_bound
#print axioms mixed_bound
#print axioms cauchy_all
#print axioms sum_filter
#print axioms squares_filter
#print axioms cauchy_positive
#print axioms ceil_bound
end LayerCount

namespace LayerCount

-- Explicit enumeration of all bit masks. The two branches are disjoint.
def masks : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (masks n).map (false :: ·) ++ (masks n).map (true :: ·)

def wt : List Bool → Nat
  | [] => 0
  | a::as => (if a then 1 else 0)+wt as

def contained : List Bool → List Bool → Bool
  | [], [] => true
  | a::as, b::bs => (!a || b) && contained as bs
  | _, _ => false

def unionMask : List Bool → List Bool → List Bool
  | [], _ => []
  | _, [] => []
  | a::as, b::bs => (a || b) :: unionMask as bs

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

def supCount (m : List Bool) (k : Nat) : Nat :=
  (masks m.length).countP (fun s => contained m s && wt s == k)

theorem weight_le_length (m : List Bool) : wt m ≤ m.length := by
  induction m with
  | nil => simp [wt]
  | cons a m ih => cases a <;> simp [wt] <;> omega

theorem count_zero (m : List Bool) : supCount m 0 = if wt m = 0 then 1 else 0 := by
  induction m with
  | nil => rfl
  | cons a m ih =>
    cases a <;> simp [supCount, masks, contained, wt, List.countP_append,
      List.countP_map, Function.comp_def, Nat.add_comm] at *
    · simpa [ih] using ih

theorem count_succ_true (m : List Bool) (k : Nat) :
    supCount (true::m) (k+1) = supCount m k := by
  simp [supCount, masks, contained, wt, List.countP_append,
      List.countP_map, Function.comp_def, Nat.add_comm]

theorem count_succ_false (m : List Bool) (k : Nat) :
    supCount (false::m) (k+1) = supCount m (k+1) + supCount m k := by
  simp [supCount, masks, contained, wt, List.countP_append,
      List.countP_map, Function.comp_def, Nat.add_comm]

theorem supCount_choose (m : List Bool) (k : Nat) :
    supCount m k = if wt m ≤ k then choose (m.length-wt m) (k-wt m) else 0 := by
  induction m generalizing k with
  | nil => cases k <;> rfl
  | cons a m ih =>
    cases k with
    | zero =>
      rw [count_zero]
      by_cases h : wt (a::m) = 0
      · simp [h, choose]
      · have : ¬ wt (a::m) ≤ 0 := by omega
        simp [h, this]
    | succ k =>
      have hw := weight_le_length m
      cases a with
      | true =>
        rw [count_succ_true, ih]
        simp only [wt, ite_true, List.length_cons]
        rw [Nat.add_comm 1 (wt m)]
        have h1 : m.length + 1 - (wt m + 1) = m.length - wt m := by omega
        have h2 : k + 1 - (wt m + 1) = k - wt m := by omega
        rw [h1,h2]
        simp
      | false =>
        rw [count_succ_false, ih, ih]
        simp only [wt, Bool.false_eq_true, ite_false, Nat.zero_add, List.length_cons]
        have h1 : m.length+1-wt m = (m.length-wt m)+1 := by omega
        rw [h1]
        by_cases hk : wt m ≤ k
        · have hk' : wt m ≤ k+1 := by omega
          have he : k+1-wt m = k-wt m+1 := by omega
          simp [hk,hk',he,choose,Nat.add_comm]
        · by_cases hk' : wt m ≤ k+1
          · have he : k+1-wt m = 0 := by omega
            simp [hk,hk',he,choose]
            cases (m.length-wt m) <;> simp [choose]
          · simp [hk,hk']

#print axioms weight_le_length
#print axioms count_zero
#print axioms count_succ_true
#print axioms count_succ_false
#print axioms supCount_choose
end LayerCount

namespace LayerCount

theorem masks_mem_iff (r : Nat) (s : List Bool) : s ∈ masks r ↔ s.length = r := by
  induction r generalizing s with
  | zero => cases s <;> simp [masks]
  | succ r ih =>
    cases s with
    | nil => simp [masks, List.mem_map]
    | cons b s => cases b <;> simp [masks, List.mem_map, ih]

theorem masks_nodup (r : Nat) : (masks r).Nodup := by
  induction r with
  | zero => simp [masks]
  | succ r ih =>
    rw [masks, List.nodup_append]
    refine ⟨?_, ?_, ?_⟩
    · exact List.Pairwise.map _ (by simp) ih
    · exact List.Pairwise.map _ (by simp) ih
    · intro a ha b hb
      rw [List.mem_map] at ha hb
      obtain ⟨x, _, rfl⟩ := ha
      obtain ⟨y, _, rfl⟩ := hb
      simp

theorem union_length (a b : List Bool) (h : a.length = b.length) :
    (unionMask a b).length = a.length := by
  induction a generalizing b with
  | nil => simp [unionMask]
  | cons x a ih =>
    cases b with
    | nil => simp at h
    | cons y b =>
      simp only [List.length_cons] at h
      simp [unionMask, ih b (by omega)]

theorem union_contained (a b s : List Bool) (h : a.length = b.length) :
    contained (unionMask a b) s = (contained a s && contained b s) := by
  induction a generalizing b s with
  | nil =>
    have hb : b = [] := by simpa using h.symm
    subst b; cases s <;> rfl
  | cons x a ih =>
    cases b with
    | nil => simp at h
    | cons y b =>
      cases s with
      | nil => rfl
      | cons z s =>
        simp only [List.length_cons] at h
        simp only [unionMask, contained, ih b s (by omega)]
        cases x <;> cases y <;> cases z <;> simp [Bool.and_assoc, Bool.and_comm, Bool.and_left_comm]

def sumF (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum

theorem sumF_add (xs : List α) (f g : α → Nat) :
    sumF xs (fun x => f x + g x) = sumF xs f + sumF xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [sumF] at *; omega

theorem sumF_mul_left (xs : List α) (f : α → Nat) (a : Nat) :
    sumF xs (fun x => a * f x) = a * sumF xs f := by
  induction xs with
  | nil => simp [sumF]
  | cons x xs ih => simp [sumF, Nat.mul_add] at *; omega

theorem sumF_mul_right (xs : List α) (f : α → Nat) (a : Nat) :
    sumF xs (fun x => f x * a) = sumF xs f * a := by
  simpa only [Nat.mul_comm] using sumF_mul_left xs f a

theorem sumF_congr (xs : List α) (f g : α → Nat) (h : ∀ x ∈ xs, f x = g x) :
    sumF xs f = sumF xs g := by
  unfold sumF
  rw [List.map_congr_left h]

theorem sumF_zero (xs : List α) : sumF xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simpa [sumF] using ih

theorem sumF_swap (xs : List α) (ys : List β) (f : α → β → Nat) :
    sumF xs (fun x => sumF ys (f x)) = sumF ys (fun y => sumF xs (fun x => f x y)) := by
  induction xs with
  | nil => simpa [sumF] using (sumF_zero ys).symm
  | cons x xs ih =>
    change sumF ys (f x) + sumF xs (fun x => sumF ys (f x)) =
      sumF ys (fun y => f x y + sumF xs (fun z => f z y))
    rw [sumF_add, ih]

def indicator (b : Bool) : Nat := if b then 1 else 0

theorem indicator_mul (a b : Bool) : indicator a * indicator b = indicator (a && b) := by
  cases a <;> cases b <;> rfl

theorem sumF_indicator (xs : List α) (p : α → Bool) :
    sumF xs (fun x => indicator (p x)) = xs.countP p := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [sumF, List.countP_cons, indicator] at *
    omega

def multiplicity (wits : List α) (hit : α → β → Bool) (s : β) : Nat :=
  sumF wits (fun w => indicator (hit w s))

theorem multiplicity_square (wits : List α) (hit : α → β → Bool) (s : β) :
    multiplicity wits hit s * multiplicity wits hit s =
      sumF wits (fun a => sumF wits (fun b => indicator (hit a s && hit b s))) := by
  unfold multiplicity
  rw [← sumF_mul_right]
  apply sumF_congr
  intro a ha
  rw [← sumF_mul_left]
  apply sumF_congr
  intro b hb
  exact indicator_mul _ _

theorem first_moment (wits : List α) (supports : List β) (hit : α → β → Bool) :
    sumF supports (multiplicity wits hit) =
      sumF wits (fun a => supports.countP (hit a)) := by
  unfold multiplicity
  rw [sumF_swap]
  apply sumF_congr
  intro a ha
  exact sumF_indicator _ _

theorem second_moment (wits : List α) (supports : List β) (hit : α → β → Bool) :
    sumF supports (fun s => multiplicity wits hit s * multiplicity wits hit s) =
      sumF wits (fun a => sumF wits (fun b => supports.countP (fun s => hit a s && hit b s))) := by
  calc
    _ = sumF supports (fun s => sumF wits (fun a => sumF wits (fun b => indicator (hit a s && hit b s)))) := by
      apply sumF_congr; intro s hs; exact multiplicity_square _ _ _
    _ = sumF wits (fun a => sumF supports (fun s => sumF wits (fun b => indicator (hit a s && hit b s)))) := sumF_swap _ _ _
    _ = _ := by
      apply sumF_congr; intro a ha
      rw [sumF_swap]
      apply sumF_congr; intro b hb
      exact sumF_indicator _ _

def layer (r k : Nat) : List (List Bool) := (masks r).filter (fun s => wt s == k)

def A (r k : Nat) (wits : List (List Bool)) : Nat :=
  sumF wits (fun w => if wt w ≤ k then choose (r-wt w) (k-wt w) else 0)

def B (r k : Nat) (wits : List (List Bool)) : Nat :=
  sumF wits (fun a => sumF wits (fun b => if wt (unionMask a b) ≤ k then choose (r-wt (unionMask a b)) (k-wt (unionMask a b)) else 0))

def coverage (r k : Nat) (wits : List (List Bool)) : Nat :=
  ((layer r k).filter (fun s => multiplicity wits contained s != 0)).length

theorem layer_count (r k : Nat) (w : List Bool) (h : w.length = r) :
    (layer r k).countP (contained w) = if wt w ≤ k then choose (r-wt w) (k-wt w) else 0 := by
  unfold layer
  rw [List.countP_filter, ← h]
  exact supCount_choose _ _

theorem moment_A (r k : Nat) (wits : List (List Bool)) (h : ∀ w ∈ wits, w.length = r) :
    sumF (layer r k) (multiplicity wits contained) = A r k wits := by
  rw [first_moment]
  apply sumF_congr; intro w hw
  exact layer_count _ _ _ (h w hw)

theorem moment_B (r k : Nat) (wits : List (List Bool)) (h : ∀ w ∈ wits, w.length = r) :
    sumF (layer r k) (fun s => multiplicity wits contained s * multiplicity wits contained s) = B r k wits := by
  rw [second_moment]
  apply sumF_congr; intro a ha
  apply sumF_congr; intro b hb
  have he : a.length = b.length := (h a ha).trans (h b hb).symm
  have hu : (unionMask a b).length = r := (union_length a b he).trans (h a ha)
  calc
    _ = (layer r k).countP (contained (unionMask a b)) := by
      apply List.countP_congr
      intro s hs
      rw [union_contained a b s he]
    _ = _ := layer_count _ _ _ hu

theorem exact_layer_certificate (r k : Nat) (wits : List (List Bool))
    (h : ∀ w ∈ wits, w.length = r) (hb : 0 < B r k wits) :
    (A r k wits * A r k wits + B r k wits - 1) / B r k wits ≤ coverage r k wits := by
  let l := (layer r k).map (multiplicity wits contained)
  have ha : l.sum = A r k wits := moment_A r k wits h
  have hq : squares l = B r k wits := by
    unfold squares l
    rw [List.map_map]
    exact moment_B r k wits h
  have hc : positiveCount l = coverage r k wits := by
    unfold positiveCount coverage l
    rw [List.filter_map, List.length_map]
    rfl
  have hh := ceil_bound l (by rw [hq]; exact hb)
  rw [ha,hq,hc] at hh
  exact hh

#print axioms masks_mem_iff
#print axioms masks_nodup
#print axioms union_length
#print axioms union_contained
#print axioms first_moment
#print axioms second_moment
#print axioms layer_count
#print axioms moment_A
#print axioms moment_B
#print axioms exact_layer_certificate
end LayerCount
