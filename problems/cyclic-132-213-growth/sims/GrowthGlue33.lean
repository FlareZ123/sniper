import Std

namespace GrowthGlue33

-- A trace lists its successive vertices, excluding the terminal vertex.
def Trace (f : Nat → Nat) : Nat → List Nat → Nat → Prop
  | s, [], t => s = t
  | s, x :: xs, t => s = x ∧ Trace f (f x) xs t

def CycleAt (f : Nat → Nat) (n root : Nat) : Prop :=
  ∃ l : List Nat, l ≠ [] ∧ l.Nodup ∧ (∀ v, v ∈ l ↔ v < n) ∧ Trace f root l root

def sumPerm (m : Nat) (f g : Nat → Nat) (v : Nat) : Nat :=
  if v < m then f v else m + g (v-m)

def swap (a b v : Nat) : Nat := if v = a then b else if v = b then a else v

theorem trace_append {f : Nat → Nat} {s t u : Nat} {l r : List Nat}
    (hl : Trace f s l t) (hr : Trace f t r u) : Trace f s (l ++ r) u := by
  induction l generalizing s with
  | nil => exact (show s = t from hl) ▸ hr
  | cons x xs ih => exact ⟨hl.1, ih hl.2⟩

theorem trace_congr {f g : Nat → Nat} {s t : Nat} {l : List Nat}
    (he : ∀ v ∈ l, f v = g v) (ht : Trace f s l t) : Trace g s l t := by
  induction l generalizing s with
  | nil => exact ht
  | cons x xs ih =>
    refine ⟨ht.1, ?_⟩
    rw [← he x (by simp)]
    exact ih (fun v hv => he v (by simp [hv])) ht.2

theorem trace_shift {f g : Nat → Nat} {m s t : Nat} {l : List Nat}
    (he : ∀ v ∈ l, g (m+v) = m+f v) (ht : Trace f s l t) :
    Trace g (m+s) (l.map (m+·)) (m+t) := by
  induction l generalizing s with
  | nil => exact congrArg (m+·) ht
  | cons x xs ih =>
    refine ⟨congrArg (m+·) ht.1, ?_⟩
    rw [he x (by simp)]
    exact ih (fun v hv => he v (by simp [hv])) ht.2

theorem trace_switch {f : Nat → Nat} {s a b : Nat} {l : List Nat}
    (ht : Trace f s l a) (hne : l ≠ []) (ha : a ∉ l.tail) (hb : b ∉ l) :
    Trace (fun v => swap a b (f v)) s l b := by
  induction l generalizing s with
  | nil => exact False.elim (hne rfl)
  | cons x xs ih =>
    cases xs with
    | nil =>
      have h : f x = a := ht.2
      exact ⟨ht.1, by simp [Trace, swap, h]⟩
    | cons y ys =>
      have h : f x = y := ht.2.1
      have hy : y ≠ a := by intro e; exact ha (by simp [e])
      have hyb : y ≠ b := by intro e; exact hb (by simp [e])
      refine ⟨ht.1, ?_⟩
      change Trace (fun v => swap a b (f v)) (swap a b (f x)) (y :: ys) b
      rw [show swap a b (f x) = f x by simp [swap,h,hy,hyb]]
      exact ih ht.2 (by simp) (by intro h'; exact ha (List.mem_cons_of_mem _ h'))
        (by intro h'; exact hb (by simp [h']))

theorem root_not_tail {f : Nat → Nat} {s : Nat} {l : List Nat}
    (ht : Trace f s l s) (hn : l.Nodup) : s ∉ l.tail := by
  cases l with
  | nil => simp
  | cons x xs =>
    have h : s = x := ht.1
    subst s
    exact (List.nodup_cons.mp hn).1

theorem nodup_shift {l : List Nat} (h : l.Nodup) (m : Nat) :
    (l.map (m+·)).Nodup := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    rw [List.map_cons, List.nodup_cons]
    have h' := List.nodup_cons.mp h
    refine ⟨?_, ih h'.2⟩
    intro hm
    obtain ⟨y, hy, he⟩ := List.mem_map.mp hm
    have eq : y = x := by omega
    subst y
    exact h'.1 hy

theorem swap_comm (a b x : Nat) : swap a b x = swap b a x := by
  by_cases h : a = b
  · subst b; rfl
  · by_cases ha : x = a
    · subst x; simp [swap,h]
    · by_cases hb : x = b
      · subst x; simp [swap,ha]
      · simp [swap,ha,hb]

theorem splice (m n : Nat) (hm : 0 < m) (hn : 0 < n) (f g : Nat → Nat)
    (hf : CycleAt f m (m-1)) (hg : CycleAt g n 0) :
    CycleAt (fun v => swap (m-1) m (sumPerm m f g v)) (m+n) (m-1) := by
  obtain ⟨l, hln, hld, hlc, hlt⟩ := hf
  obtain ⟨r, hrn, hrd, hrc, hrt⟩ := hg
  let r' := r.map (m+·)
  have rc : ∀ v, v ∈ r' ↔ m ≤ v ∧ v < m+n := by
    intro v
    constructor
    · intro h
      obtain ⟨x,hx,he⟩ := List.mem_map.mp h
      have hxn := (hrc x).mp hx
      omega
    · intro h
      apply List.mem_map.mpr
      exact ⟨v-m, (hrc (v-m)).mpr (by omega), by omega⟩
  have t1 : Trace (sumPerm m f g) (m-1) l (m-1) := by
    apply trace_congr (f:=f) ?_ hlt
    intro v hv
    simp [sumPerm, (hlc v).mp hv]
  have t2 : Trace (sumPerm m f g) m r' m := by
    have hh := trace_shift (f:=g) (g:=sumPerm m f g) (m:=m) (l:=r) ?_ hrt
    · simpa [r'] using hh
    · intro v hv
      have hnlt : ¬ m+v < m := by omega
      simp [sumPerm, hnlt]
  have hr'n : r' ≠ [] := by simpa [r'] using hrn
  have hr'd : r'.Nodup := nodup_shift hrd m
  have s1 := trace_switch t1 hln (root_not_tail t1 hld)
    (show m ∉ l by intro h; have := (hlc m).mp h; omega)
  have s2 := trace_switch t2 hr'n (root_not_tail t2 hr'd)
    (show m-1 ∉ r' by intro h; have := (rc (m-1)).mp h; omega)
  have s2' : Trace (fun v => swap (m-1) m (sumPerm m f g v)) m r' (m-1) :=
    trace_congr (fun v _ => swap_comm _ _ _) s2
  refine ⟨l ++ r', ?_, ?_, ?_, trace_append s1 s2'⟩
  · intro h
    exact hln (List.append_eq_nil_iff.mp h).1
  · rw [List.nodup_append]
    refine ⟨hld, hr'd, ?_⟩
    intro a ha b hb he
    have h1 := (hlc a).mp ha
    have h2 := (rc b).mp hb
    omega
  · intro v
    rw [List.mem_append, hlc, rc]
    omega

def blockRev : List Nat → Nat → Nat
  | [], i => i
  | a::as, i => if i < a then a-1-i else a+blockRev as (i-a)

theorem blockRev_bound (p : List Nat) (i : Nat) (h : i < p.sum) : blockRev p i < p.sum := by
  induction p generalizing i with
  | nil => simp at h
  | cons a as ih =>
    rw [blockRev, List.sum_cons] at *
    split
    · omega
    · have h' : i-a < as.sum := by omega
      have := ih (i-a) h'
      omega

theorem blockRev_append (p q : List Nat) (i : Nat) :
    blockRev (p++q) i = sumPerm p.sum (blockRev p) (blockRev q) i := by
  induction p generalizing i with
  | nil => simp [sumPerm]
  | cons a as ih =>
    simp only [List.cons_append, List.sum_cons, blockRev, sumPerm]
    by_cases h : i < a
    · have h' : i < a + as.sum := by omega
      simp [h,h']
    · simp only [h, ite_false]
      rw [ih]
      unfold sumPerm
      by_cases h' : i-a < as.sum
      · have hh : i < a+as.sum := by omega
        simp [h',hh]
      · have hh : ¬i < a+as.sum := by omega
        have he : i-a-as.sum = i-(a+as.sum) := by omega
        simp [h',hh,he,Nat.add_assoc]

theorem blockRev_merge (pre post : List Nat) (i : Nat) :
    blockRev (pre ++ [2] ++ post) i =
      swap pre.sum (pre.sum+1) (blockRev (pre ++ [1,1] ++ post) i) := by
  simp only [List.append_assoc]
  rw [blockRev_append, blockRev_append]
  unfold sumPerm
  by_cases h : i < pre.sum
  · have hb := blockRev_bound pre i h
    have h1 : blockRev pre i ≠ pre.sum := by omega
    have h2 : blockRev pre i ≠ pre.sum+1 := by omega
    simp [h,swap,h1,h2]
  · simp only [h, ite_false, List.cons_append, List.nil_append]
    by_cases h0 : i = pre.sum
    · subst i; simp [blockRev, swap]
    · by_cases h1 : i = pre.sum+1
      · subst i
        simp [blockRev, swap]
      · have hb : ¬ i-pre.sum < 2 := by omega
        have hc : ¬ i-pre.sum < 1 := by omega
        have hd : ¬ i-pre.sum-1 < 1 := by omega
        have he : i-pre.sum-1-1 = i-pre.sum-2 := by omega
        simp only [blockRev, hb, hc, hd, ite_false, he]
        unfold swap
        have htwo : 1 + (1 + blockRev post (i-pre.sum-2)) = 2 + blockRev post (i-pre.sum-2) := by omega
        rw [htwo]
        have hne0 : pre.sum + (2 + blockRev post (i-pre.sum-2)) ≠ pre.sum := by omega
        have hne1 : pre.sum + (2 + blockRev post (i-pre.sum-2)) ≠ pre.sum+1 := by omega
        rw [if_neg hne0, if_neg hne1]

theorem cycleAt_congr {f g : Nat → Nat} {n root : Nat}
    (h : CycleAt f n root) (he : ∀ i, i < n → f i = g i) : CycleAt g n root := by
  obtain ⟨l,h1,h2,h3,h4⟩ := h
  exact ⟨l,h1,h2,h3, trace_congr (fun v hv => he v ((h3 v).mp hv)) h4⟩

-- The first block-reversal pair is already reflected, so the two
-- designated singleton beta blocks are adjacent across the cut.
theorem glue_blockRev (p q pre post : List Nat) (m n : Nat)
    (hm : p.sum = m) (_hn : q.sum = n)
    (hpre : pre.sum+1 = m) (hpost : post.sum+1 = n)
    (h1 : CycleAt (fun i => blockRev (pre++[1]) (blockRev p i)) m (m-1))
    (h2 : CycleAt (fun i => blockRev (1::post) (blockRev q i)) n 0) :
    CycleAt (fun i => blockRev (pre++[2]++post) (blockRev (p++q) i))
      (m+n) (m-1) := by
  have mp : 0 < m := by omega
  have np : 0 < n := by omega
  have h := splice m n mp np _ _ h1 h2
  apply cycleAt_congr h
  intro i hi
  rw [blockRev_append p q i, hm, blockRev_merge]
  have he : pre.sum = m-1 := by omega
  rw [he, show m-1+1 = m by omega]
  have hs : pre ++ [1,1] ++ post = (pre++[1]) ++ (1::post) := by simp
  rw [hs, blockRev_append]
  have hsum : (pre++[1]).sum = m := by simp [← hpre]
  rw [hsum]
  unfold sumPerm
  by_cases hlt : i < m
  · have hb := blockRev_bound p i (by omega)
    simp [hlt, show blockRev p i < m by omega]
  · have hh : ¬ m+blockRev q (i-m) < m := by omega
    simp [hlt,hh]

#print axioms glue_blockRev
#print axioms splice
#print axioms blockRev_bound
#print axioms blockRev_append
end GrowthGlue33
