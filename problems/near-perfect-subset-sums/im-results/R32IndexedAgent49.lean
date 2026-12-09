import R32Agent49
namespace R32Agent49
set_option maxHeartbeats 1000000

-- Each occurrence is an index.  Values on different indices may coincide.
def choices : List Nat → Nat → List (List Nat)
  | _, 0 => [[]]
  | [], _+1 => []
  | i::xs, k+1 => choices xs (k+1) ++ (choices xs k).map (i::·)

def isum (a : Nat → Int) (xs : List Nat) : Int := (xs.map a).sum

def qsum (m : Nat) (q : Nat → Nat) (xs : List Nat) : Nat := (xs.map q).sum % m

theorem choices_spec (xs : List Nat) (k : Nat) :
    ∀ s ∈ choices xs k, s.Sublist xs ∧ s.length = k := by
  induction xs generalizing k with
  | nil => cases k <;> simp [choices]
  | cons x xs ih =>
    cases k with
    | zero => simp [choices]
    | succ k =>
      intro s hs
      simp only [choices,List.mem_append,List.mem_map] at hs
      rcases hs with h | ⟨t,ht,rfl⟩
      · exact ⟨(ih _ _ h).1.cons _, (ih _ _ h).2⟩
      · exact ⟨(ih _ _ ht).1.cons_cons _, by simp [(ih _ _ ht).2]⟩

theorem choices_complete {s xs : List Nat} (h : s.Sublist xs) : s ∈ choices xs s.length := by
  induction h with
  | slnil => simp [choices]
  | @cons s xs x h ih =>
    cases s with
    | nil => simp [choices]
    | cons a t =>
      change a::t ∈ choices xs (t.length+1) ++ (choices xs t.length).map (x::·)
      exact List.mem_append_left _ ih
  | @cons_cons s xs x h ih =>
    change x::s ∈ choices xs (s.length+1) ++ (choices xs s.length).map (x::·)
    exact List.mem_append_right _ (List.mem_map.mpr ⟨_,ih,rfl⟩)

theorem qsum_lt (m : Nat) (q : Nat → Nat) (xs : List Nat) (hm : 0 < m) : qsum m q xs < m :=
  Nat.mod_lt _ hm

theorem qsum_cons (m : Nat) (q : Nat → Nat) (x : Nat) (xs : List Nat) :
    qsum m q (x::xs) = (q x + qsum m q xs)%m := by
  simp [qsum, Nat.add_mod_mod]

theorem choices_residues (m : Nat) (q : Nat → Nat) (xs : List Nat) (k : Nat) :
    (choices xs k).map (qsum m q) = sumsC m (xs.map q) k := by
  induction xs generalizing k with
  | nil => cases k <;> simp [choices,sumsC,qsum]
  | cons x xs ih =>
    cases k with
    | zero => simp [choices,sumsC,qsum]
    | succ k =>
      simp only [choices,List.map_append,List.map_map,List.map_cons,sumsC,ih]
      rw [← ih k, List.map_map]
      congr 1
      apply List.map_congr_left
      intro s _
      exact qsum_cons _ _ _ _

theorem countP_residue (m : Nat) (q : Nat → Nat) (xs : List Nat) (k y : Nat)
    (hm : 0 < m) (hy : y < m) :
    (choices xs k).countP (fun s => qsum m q s == y) = countCoeff m (xs.map q) k y := by
  rw [countCoeff_correct _ hm _ _ _ hy, ← choices_residues]
  simp [List.count_eq_length_filter,List.countP_eq_length_filter,List.filter_map,Function.comp_def]

-- Count the indexed subsets of a specified residue containing one occurrence.
def incCount (m : Nat) (q : Nat → Nat) (xs : List Nat) (k y i : Nat) : Nat :=
  (choices xs k).countP (fun s => s.contains i && qsum m q s == y)

theorem incCount_absent (m : Nat) (q : Nat → Nat) (xs : List Nat) (k y i : Nat)
    (hi : i ∉ xs) : incCount m q xs k y i = 0 := by
  unfold incCount
  apply List.countP_eq_zero.mpr
  intro s hs hh
  have hmem : i ∈ s := by simp at hh; exact hh.1
  exact hi ((choices_spec _ _ _ hs).1.subset hmem)

theorem incCount_succ (m : Nat) (q : Nat → Nat) (xs : List Nat) (k y i : Nat)
    (hm : 0 < m) (hy : y < m) (hn : xs.Nodup) (hi : i ∈ xs) :
    incCount m q xs (k+1) y i = countCoeff m ((xs.erase i).map q) k (shift m (q i) y) := by
  induction xs generalizing k y with
  | nil => simp at hi
  | cons x xs ih =>
    obtain ⟨hx,hn'⟩ := List.nodup_cons.mp hn
    by_cases hxi : x=i
    · subst x
      unfold incCount
      simp only [choices,List.countP_append,List.countP_map,List.erase_cons_head]
      have hz := incCount_absent m q xs (k+1) y i hx
      unfold incCount at hz
      rw [hz, Nat.zero_add]
      have he : (choices xs k).countP ((fun s => s.contains i && qsum m q s == y) ∘ (i::·)) =
          (choices xs k).countP (fun s => qsum m q s == shift m (q i) y) := by
        apply List.countP_congr
        intro s _
        simp [Function.comp_def,qsum_cons,mod_shift_iff m (q i) _ y hm (qsum_lt _ _ _ hm) hy]
      rw [he,countP_residue _ _ _ _ _ hm (shift_lt _ _ _ hm)]
    · have hix : i ≠ x := Ne.symm hxi
      have hi' : i ∈ xs := by simpa [hix] using hi
      have herase : (x::xs).erase i = x::xs.erase i := by simp [List.erase_cons,hxi]
      unfold incCount
      simp only [choices,List.countP_append,List.countP_map,herase,List.map_cons]
      change incCount m q xs (k+1) y i + _ = _
      rw [ih k y hy hn' hi']
      have he : (choices xs k).countP ((fun s => s.contains i && qsum m q s == y) ∘ (x::·)) =
          incCount m q xs k (shift m (q x) y) i := by
        unfold incCount
        apply List.countP_congr
        intro s _
        simp [Function.comp_def,hix,qsum_cons,mod_shift_iff m (q x) _ y hm (qsum_lt _ _ _ hm) hy]
      rw [he]
      cases k with
      | zero => simp [incCount,choices,countCoeff]
      | succ k =>
        rw [ih k (shift m (q x) y) (shift_lt _ _ _ hm) hn' hi']
        simp only [countCoeff]
        rw [shift_comm m (q i) (q x) y hm hy]

-- Finite double counting, with indexed and signed (integer) weights.
def lsum {α : Type} (xs : List α) (f : α → Int) : Int := (xs.map f).sum

theorem lsum_congr {α : Type} (xs : List α) (f g : α → Int)
    (h : ∀ i ∈ xs, f i = g i) : lsum xs f = lsum xs g := by
  unfold lsum
  rw [List.map_congr_left h]

theorem lsum_add {α : Type} (xs : List α) (f g : α → Int) :
    lsum xs (fun x => f x + g x) = lsum xs f + lsum xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [lsum,List.map_cons,List.sum_cons] at ih ⊢; omega

theorem lsum_zero {α : Type} (xs : List α) : lsum xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [lsum] at ih ⊢; exact ih

theorem lsum_mul {α : Type} (xs : List α) (a : Int) (f : α → Int) :
    lsum xs (fun x => a * f x) = a * lsum xs f := by
  induction xs with
  | nil => simp [lsum]
  | cons x xs ih => simp only [lsum,List.map_cons,List.sum_cons] at ih ⊢; rw [ih,Int.mul_add]

theorem lsum_swap {α β : Type} (xs : List α) (ys : List β) (f : α → β → Int) :
    lsum xs (fun x => lsum ys (f x)) = lsum ys (fun y => lsum xs (fun x => f x y)) := by
  induction xs with
  | nil => simp only [lsum,List.map_nil,List.sum_nil]; exact (lsum_zero ys).symm
  | cons x xs ih =>
    change lsum ys (f x) + lsum xs (fun x => lsum ys (f x)) = _
    rw [ih, ← lsum_add]
    rfl

theorem lsum_indicator {α : Type} (xs : List α) (f : α → Bool) :
    lsum xs (fun x => if f x then 1 else 0) = (xs.countP f : Int) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [lsum,List.map_cons,List.sum_cons] at ih ⊢
    rw [List.countP_cons,Int.natCast_add,← ih]
    cases h : f x <;> simp [h,Int.add_comm]

theorem isum_sublist (a : Nat → Int) {s xs : List Nat} (hs : s.Sublist xs) (hn : xs.Nodup) :
    isum a s = lsum xs (fun i => if i ∈ s then a i else 0) := by
  induction hs with
  | slnil => rfl
  | @cons s xs x hs ih =>
    obtain ⟨hx,hn'⟩ := List.nodup_cons.mp hn
    have hnot : x ∉ s := fun h => hx (hs.subset h)
    simp only [lsum,List.map_cons,List.sum_cons,if_neg hnot,Int.zero_add]
    exact ih hn'
  | @cons_cons s xs x hs ih =>
    obtain ⟨hx,hn'⟩ := List.nodup_cons.mp hn
    have hnot : x ∉ s := fun h => hx (hs.subset h)
    simp only [isum,List.map_cons,List.sum_cons,lsum,List.mem_cons,or_true,if_pos rfl,true_or]
    have he : lsum xs (fun i => if i = x ∨ i ∈ s then a i else 0) =
        lsum xs (fun i => if i ∈ s then a i else 0) := by
      apply lsum_congr
      intro i hi
      have hix : i ≠ x := by intro h; subst i; contradiction
      simp [hix]
    change a x + isum a s = a x + lsum xs (fun i => if i = x ∨ i ∈ s then a i else 0)
    rw [he, ← ih hn']

theorem weighted_incidence (m : Nat) (q : Nat → Nat) (a : Nat → Int)
    (xs : List Nat) (k y : Nat) (hn : xs.Nodup) :
    lsum (choices xs k) (fun s => if qsum m q s = y then isum a s else 0) =
      lsum xs (fun i => (incCount m q xs k y i : Int) * a i) := by
  calc
    _ = lsum (choices xs k) (fun s => lsum xs (fun i => if s.contains i && qsum m q s == y then a i else 0)) := by
      apply lsum_congr
      intro s hs
      rw [isum_sublist a (choices_spec _ _ _ hs).1 hn]
      by_cases hy : qsum m q s = y
      · simp only [hy,if_pos rfl]
        apply lsum_congr
        intro i _
        simp
      · simp only [hy,if_false]
        have hz : lsum xs (fun i => if s.contains i && qsum m q s == y then a i else 0) = 0 := by
          calc
            _ = lsum xs (fun _ => 0) := by apply lsum_congr; intro i _; simp [hy]
            _ = 0 := lsum_zero _
        exact hz.symm
    _ = lsum xs (fun i => lsum (choices xs k) (fun s => if s.contains i && qsum m q s == y then a i else 0)) :=
      lsum_swap _ _ _
    _ = _ := by
      apply lsum_congr
      intro i _
      calc
        _ = lsum (choices xs k) (fun s => a i * (if s.contains i && qsum m q s == y then 1 else 0)) := by
          apply lsum_congr
          intro s _
          cases h : (s.contains i && qsum m q s == y) <;> simp [h]
        _ = _ := by rw [lsum_mul,lsum_indicator]; simp [incCount,Int.mul_comm]

theorem lsum_range (n : Nat) (f : Nat → Int) : lsum (List.range n) f = sumN n f := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [List.range_succ,lsum,List.map_append,List.sum_append]
    change lsum (List.range n) f + (List.map f [n]).sum = sumN n f + f n
    rw [ih]; simp

theorem lsum_mod_congr {α : Type} (xs : List α) (p : Int) (f g : α → Int)
    (h : ∀ i ∈ xs, f i % p = g i % p) : lsum xs f % p = lsum xs g % p := by
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    change (f i + lsum xs f) % p = (g i + lsum xs g) % p
    rw [Int.add_emod,Int.add_emod (g i),h i (by simp),ih (fun j hj => h j (by simp [hj]))]

theorem sumN_delta (m j : Nat) (x : Int) :
    sumN m (fun i => if i = j then x else 0) = if j < m then x else 0 := by
  induction m with
  | zero => simp [sumN]
  | succ m ih =>
    simp only [sumN,ih]
    by_cases h : j < m
    · have hne : m ≠ j := by omega
      simp [h,hne,show j < m+1 by omega]
    · by_cases he : m=j
      · subst j; simp
      · simp [h,he,show ¬j < m+1 by omega]

def fibreSum (xs : List Nat) (q : Nat → Nat) (a : Nat → Int) (i : Nat) : Int :=
    lsum xs (fun j => if q j = i then a j else 0)

theorem lsum_group (xs : List Nat) (m : Nat) (q : Nat → Nat) (a : Nat → Int) (f : Nat → Int)
    (hq : ∀ j ∈ xs, q j < m) :
    lsum xs (fun j => f (q j)*a j) = sumN m (fun i => f i * fibreSum xs q a i) := by
  rw [← lsum_range]
  unfold fibreSum
  calc
    _ = lsum xs (fun j => lsum (List.range m) (fun i => if i=q j then f i*a j else 0)) := by
      apply lsum_congr
      intro j hj
      rw [lsum_range]
      have hh : sumN m (fun i => if i=q j then f i*a j else 0) =
          sumN m (fun i => if i=q j then f (q j)*a j else 0) := by
        apply sumN_congr; intro i _; by_cases h : i=q j <;> simp [h]
      rw [hh,sumN_delta,if_pos (hq j hj)]
    _ = lsum (List.range m) (fun i => lsum xs (fun j => if i=q j then f i*a j else 0)) := lsum_swap _ _ _
    _ = _ := by
      apply lsum_congr
      intro i _
      rw [← lsum_mul]
      apply lsum_congr
      intro j _
      by_cases h : i=q j <;> simp [h,eq_comm]

theorem weighted_profile (n xs : List Nat) (q : Nat → Nat) (a : Nat → Int) (y : Nat)
    (hn : xs.Nodup) (hy : y < n.length)
    (hq : ∀ j ∈ xs, q j < n.length ∧ n.getD (q j) 0 ≠ 0)
    (hp : (labels n).Perm (xs.map q)) :
    lsum (choices xs 32) (fun s => if qsum n.length q s = y then isum a s else 0) =
      sumN n.length (fun i => entry (incMat n) y i * fibreSum xs q a i) := by
  rw [weighted_incidence _ _ _ _ _ _ hn]
  calc
    _ = lsum xs (fun j => entry (incMat n) y (q j)*a j) := by
      apply lsum_congr
      intro j hj
      rw [incCount_succ _ _ _ 31 _ _ (by omega) hy hn hj]
      have h := hp.trans ((List.perm_cons_erase hj).map q)
      have hd := incidence_column_correct n (q j) y ((xs.erase j).map q) (hq j hj).1 hy (hq j hj).2 h
      rw [entry,hd,← countCoeff_correct _ (by omega) _ _ _ (shift_lt _ _ _ (by omega))]
      rfl
    _ = _ := lsum_group xs n.length q a (entry (incMat n) y) (fun j hj => (hq j hj).1)

#print axioms weighted_profile
#print axioms choices_spec
#print axioms choices_complete
#print axioms incCount_succ
#print axioms weighted_incidence
end R32Agent49
