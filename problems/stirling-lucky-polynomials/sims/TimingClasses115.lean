import Std

/-! Ordered-class quotient for exact timing forests (Agent 115).
The interval and breakpoint bounds below are independent of the parking bridge.
The combinatorial split count and class-order lemmas check the DP's core. -/
namespace TimingClasses115

structure Interval where
  lo : Nat
  hi : Nat
  time : Nat
  deriving DecidableEq

def covers (I : Interval) (k : Nat) : Bool := decide (I.lo ≤ k ∧ k < I.hi)

def clearTime (is : List Interval) (k : Nat) : Nat :=
  is.foldr (fun I v => max (if covers I k then I.time else 0) v) 0

def intervalCuts (is : List Interval) : List Nat :=
  is.flatMap (fun I => [I.lo, I.hi])

def shiftedCuts (is : List Interval) : List Nat :=
  is.flatMap (fun I => [I.lo - 1, I.hi - 1])

theorem covers_change (I : Interval) (x y : Nat) (hxy : x < y)
    (h : covers I x ≠ covers I y) :
    (x < I.lo ∧ I.lo ≤ y) ∨ (x < I.hi ∧ I.hi ≤ y) := by
  unfold covers at h
  by_cases hn : (x < I.lo ∧ I.lo ≤ y) ∨ (x < I.hi ∧ I.hi ≤ y)
  · exact hn
  · exfalso
    have he : (I.lo ≤ x ∧ x < I.hi) ↔ (I.lo ≤ y ∧ y < I.hi) := by omega
    apply h
    by_cases H : I.lo ≤ x ∧ x < I.hi
    · simp [H,he.mp H]
    · have H' : ¬(I.lo ≤ y ∧ y < I.hi) := fun h => H (he.mpr h)
      simp [H,H']

theorem clear_change (is : List Interval) (x y : Nat) (hxy : x < y)
    (h : clearTime is x ≠ clearTime is y) :
    ∃ z ∈ intervalCuts is, x < z ∧ z ≤ y := by
  induction is with
  | nil => simp [clearTime] at h
  | cons I is ih =>
    by_cases hc : covers I x = covers I y
    · have htail : clearTime is x ≠ clearTime is y := by
        intro ht
        apply h
        simp [clearTime, hc, show is.foldr (fun I v => max (if covers I x then I.time else 0) v) 0 =
          is.foldr (fun I v => max (if covers I y then I.time else 0) v) 0 from ht]
      obtain ⟨z,hz,hz'⟩ := ih htail
      exact ⟨z, by
        change z ∈ [I.lo,I.hi] ++ intervalCuts is
        exact List.mem_append.mpr (Or.inr hz), hz'⟩
    · rcases covers_change I x y hxy hc with h0 | h1
      · exact ⟨I.lo, by simp [intervalCuts], h0⟩
      · exact ⟨I.hi, by simp [intervalCuts], h1⟩

theorem intervalCuts_length (is : List Interval) : (intervalCuts is).length = 2 * is.length := by
  induction is with
  | nil => rfl
  | cons I is ih =>
    change ([I.lo,I.hi] ++ intervalCuts is).length = 2*(is.length+1)
    rw [List.length_append,ih]
    simp
    omega

theorem shiftedCuts_eq (is : List Interval) : shiftedCuts is = (intervalCuts is).map (fun x => x-1) := by
  induction is with
  | nil => rfl
  | cons I is ih =>
    change [I.lo-1,I.hi-1] ++ shiftedCuts is = ([I.lo,I.hi] ++ intervalCuts is).map (fun x => x-1)
    rw [List.map_append,ih]
    rfl

theorem shifted_clear_change (is : List Interval) (x y : Nat) (hxy : x < y)
    (h : clearTime is (x+1) ≠ clearTime is (y+1)) :
    ∃ z ∈ shiftedCuts is, x < z ∧ z ≤ y := by
  obtain ⟨z,hz,hz'⟩ := clear_change is (x+1) (y+1) (by omega) h
  refine ⟨z-1, ?_, by omega⟩
  rw [shiftedCuts_eq]
  exact List.mem_map.mpr ⟨z,hz,rfl⟩

def pointTime (ps : List (Nat × Nat)) (k : Nat) : Nat :=
  ps.foldr (fun p v => max (if p.1 = k then p.2 else 0) v) 0

def pointCuts (ps : List (Nat × Nat)) : List Nat :=
  ps.flatMap (fun p => [p.1-1,p.1])

theorem point_change (ps : List (Nat × Nat)) (x y : Nat) (hxy : x < y)
    (h : pointTime ps (x+1) ≠ pointTime ps (y+1)) :
    ∃ z ∈ pointCuts ps, x < z ∧ z ≤ y := by
  induction ps with
  | nil => simp [pointTime] at h
  | cons p ps ih =>
    by_cases h0 : p.1 = x+1
    · refine ⟨p.1, by simp [pointCuts], by omega⟩
    · by_cases h1 : p.1 = y+1
      · refine ⟨p.1-1, by simp [pointCuts], by omega⟩
      · have ht : pointTime ps (x+1) ≠ pointTime ps (y+1) := by
          intro ht
          apply h
          simp [pointTime, h0, h1, show ps.foldr (fun p v => max (if p.1 = x+1 then p.2 else 0) v) 0 =
            ps.foldr (fun p v => max (if p.1 = y+1 then p.2 else 0) v) 0 from ht]
        obtain ⟨z,hz,hz'⟩ := ih ht
        exact ⟨z,by
          change z ∈ [p.1-1,p.1] ++ pointCuts ps
          exact List.mem_append.mpr (Or.inr hz),hz'⟩

theorem pointCuts_length (ps : List (Nat × Nat)) : (pointCuts ps).length = 2 * ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    change ([p.1-1,p.1] ++ pointCuts ps).length = 2*(ps.length+1)
    rw [List.length_append,ih]
    simp
    omega

def rankBelow (ks : List Nat) (j : Nat) : Nat := ks.countP (fun k => decide (k < j))

def rankCuts (ks : List Nat) : List Nat := ks.map (fun k => k+1)

theorem rank_change (ks : List Nat) (x y : Nat) (hxy : x < y)
    (h : rankBelow ks x ≠ rankBelow ks y) :
    ∃ z ∈ rankCuts ks, x < z ∧ z ≤ y := by
  induction ks with
  | nil => simp [rankBelow] at h
  | cons k ks ih =>
    by_cases hk : x ≤ k ∧ k < y
    · exact ⟨k+1, by simp [rankCuts], by omega⟩
    · have hc : decide (k < x) = decide (k < y) := by
        by_cases H : k < x
        · have H' : k < y := by omega
          simp [H,H']
        · have H' : ¬k < y := by omega
          simp [H,H']
      have ht : rankBelow ks x ≠ rankBelow ks y := by
        intro ht
        apply h
        simp only [rankBelow, List.countP_cons] at ht ⊢
        rw [hc, ht]
      obtain ⟨z,hz,hz'⟩ := ih ht
      exact ⟨z,by
        change z ∈ (k+1)::rankCuts ks
        exact List.mem_cons.mpr (Or.inr hz),hz'⟩

def release (is : List Interval) (ps : List (Nat × Nat)) (j : Nat) : Nat :=
  max (max (clearTime is j) (clearTime is (j+1))) (pointTime ps (j+1))

def key (is : List Interval) (ps : List (Nat × Nat)) (ks : List Nat) (j : Nat) : Nat × Nat :=
  (rankBelow ks j, release is ps j)

def cuts (is : List Interval) (ps : List (Nat × Nat)) (ks : List Nat) : List Nat :=
  intervalCuts is ++ shiftedCuts is ++ pointCuts ps ++ rankCuts ks

theorem key_change (is : List Interval) (ps : List (Nat × Nat)) (ks : List Nat)
    (x y : Nat) (hxy : x < y) (h : key is ps ks x ≠ key is ps ks y) :
    ∃ z ∈ cuts is ps ks, x < z ∧ z ≤ y := by
  by_cases h0 : clearTime is x = clearTime is y
  · by_cases h1 : clearTime is (x+1) = clearTime is (y+1)
    · by_cases h2 : pointTime ps (x+1) = pointTime ps (y+1)
      · have h3 : rankBelow ks x ≠ rankBelow ks y := by
          intro hh
          apply h
          simp [key,release,h0,h1,h2,hh]
        obtain ⟨z,hz,hz'⟩ := rank_change ks x y hxy h3
        exact ⟨z,by simp [cuts,hz],hz'⟩
      · obtain ⟨z,hz,hz'⟩ := point_change ps x y hxy h2
        exact ⟨z,by simp [cuts,hz],hz'⟩
    · obtain ⟨z,hz,hz'⟩ := shifted_clear_change is x y hxy h1
      exact ⟨z,by simp [cuts,hz],hz'⟩
  · obtain ⟨z,hz,hz'⟩ := clear_change is x y hxy h0
    exact ⟨z,by simp [cuts,hz],hz'⟩

theorem cuts_length (is : List Interval) (ps : List (Nat × Nat)) (ks : List Nat) :
    (cuts is ps ks).length = 4*is.length + 2*ps.length + ks.length := by
  simp [cuts, shiftedCuts_eq, intervalCuts_length, pointCuts_length, rankCuts]
  omega

def changes {α : Type} [DecidableEq α] (f : Nat → α) : List Nat → Nat
  | a::b::xs => (if f a = f b then 0 else 1) + changes f (b::xs)
  | _ => 0

theorem changes_bound {α : Type} [DecidableEq α] (f : Nat → α) (xs bp : List Nat)
    (hs : xs.Pairwise (· < ·))
    (hc : ∀ a b, a ∈ xs → b ∈ xs → a < b → f a ≠ f b →
      ∃ z ∈ bp, a < z ∧ z ≤ b) : changes f xs ≤ bp.length := by
  induction xs generalizing bp with
  | nil => simp [changes]
  | cons a xs ih =>
    cases xs with
    | nil => simp [changes]
    | cons b ys =>
      have hs' := hs.tail
      have hab : a < b := (List.pairwise_cons.mp hs).1 b (by simp)
      let bp' := bp.filter (fun z => decide (b < z))
      have hc' : ∀ u v, u ∈ b::ys → v ∈ b::ys → u < v → f u ≠ f v →
          ∃ z ∈ bp', u < z ∧ z ≤ v := by
        intro u v hu hv huv hfv
        obtain ⟨z,hz,hz'⟩ := hc u v (by simp [hu]) (by simp [hv]) huv hfv
        have hbu : b ≤ u := by
          rcases List.mem_cons.mp hu with rfl | hu'
          · omega
          · have := (List.pairwise_cons.mp hs').1 u hu'
            omega
        exact ⟨z,List.mem_filter.mpr ⟨hz,by simp; omega⟩,hz'⟩
      have ht := ih bp' hs' hc'
      have hlen : bp'.length ≤ bp.length := List.length_filter_le _ _
      by_cases he : f a = f b
      · simp only [changes,he,ite_true,Nat.zero_add]
        omega
      · obtain ⟨z,hz,hz'⟩ := hc a b (by simp) (by simp) hab he
        have hne : bp'.length ≠ bp.length := by
          intro hEq
          have hf := (List.length_filter_eq_length_iff.mp hEq) z hz
          simp at hf
          omega
        simp only [changes,he,ite_false]
        omega

theorem ordered_class_bound (is : List Interval) (ps : List (Nat × Nat)) (ks labels : List Nat)
    (hs : labels.Pairwise (· < ·)) (r : Nat)
    (hp : ps.length ≤ is.length+r) (hk : ks.length ≤ is.length+r) :
    changes (key is ps ks) labels + 1 ≤ 7*is.length+3*r+1 := by
  have h := changes_bound (key is ps ks) labels (cuts is ps ks) hs
    (fun a b _ _ hab hne => key_change is ps ks a b hab hne)
  rw [cuts_length] at h
  omega

/- The following split enumeration chooses actual labels, not only class sizes. -/
def splits {α : Type} : List α → List (List α × List α)
  | [] => [([],[])]
  | a::xs => (splits xs).map (fun p => (a::p.1,p.2)) ++
             (splits xs).map (fun p => (p.1,a::p.2))

def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1,k+1 => binom n k + binom n (k+1)

def splitCount {α : Type} (xs : List α) (k : Nat) : Nat :=
  (splits xs).countP (fun p => decide (p.1.length = k))

theorem splitCount_binom {α : Type} (xs : List α) (k : Nat) :
    splitCount xs k = binom xs.length k := by
  induction xs generalizing k with
  | nil => cases k <;> simp [splitCount,splits,binom]
  | cons a xs ih =>
    cases k with
    | zero =>
      simp [splitCount,splits,List.countP_append,List.countP_map,Function.comp_def,binom]
      simpa [splitCount,binom] using ih 0
    | succ k =>
      simp [splitCount,splits,List.countP_append,List.countP_map,Function.comp_def,binom]
      change splitCount xs k + splitCount xs (k+1) = _
      rw [ih,ih]

theorem split_filter_mem {α : Type} (xs : List α) (p : α → Bool) :
    (xs.filter p,xs.filter (fun a => !p a)) ∈ splits xs := by
  induction xs with
  | nil => simp [splits]
  | cons a xs ih =>
    cases h : p a <;> simp [splits,h,List.mem_append,List.mem_map]
    · exact Or.inr ih
    · exact Or.inl ih

theorem split_partition {α : Type} (xs : List α) (p : List α × List α)
    (h : p ∈ splits xs) : (p.1 ++ p.2).Perm xs := by
  induction xs generalizing p with
  | nil => simp [splits] at h; subst p; simp
  | cons a xs ih =>
    simp only [splits,List.mem_append,List.mem_map] at h
    rcases h with ⟨q,hq,rfl⟩ | ⟨q,hq,rfl⟩
    · exact List.Perm.cons a (ih q hq)
    · have H := List.Perm.cons a (ih q hq)
      have H' : (q.1 ++ a::q.2).Perm (a::(q.1++q.2)) := by
        induction q.1 with
        | nil => simp
        | cons b bs ih' =>
          exact (List.Perm.cons b ih').trans (List.Perm.swap a b (bs++q.2))
      exact H'.trans H

/- Admissibility and ancestor inequalities are invariant under classwise
order-preserving replacement of actual labels. -/
def allowedLabel (l u tau T j : Nat) : Prop := l < j ∧ j < u ∧ tau ≤ T

theorem allowed_uniform (l u T j k tau sigma : Nat)
    (hl : (l < j ↔ l < k)) (hu : (j < u ↔ k < u)) (ht : tau=sigma) :
    allowedLabel l u tau T j ↔ allowedLabel l u sigma T k := by
  simp [allowedLabel,hl,hu,ht]

theorem root_minimum (cls : Nat → Nat) (root : Nat) (labels : List Nat)
    (ordered : ∀ x y, cls x < cls y → x < y)
    (hclass : ∀ x ∈ labels, cls root ≤ cls x) :
    (∀ x ∈ labels, root < x) ↔ (∀ x ∈ labels, cls x = cls root → root < x) := by
  constructor
  · intro h x hx _; exact h x hx
  · intro h x hx
    by_cases he : cls x = cls root
    · exact h x hx he
    · exact ordered root x (by have := hclass x hx; omega)

theorem rename_ancestor (cls f : Nat → Nat) (labels : List Nat) (x y : Nat)
    (hx : x ∈ labels) (hy : y ∈ labels)
    (hf : ∀ a ∈ labels, ∀ b ∈ labels, (a < b ↔ f a < f b))
    (hc : ∀ a ∈ labels, cls (f a) = cls a) :
    (x < y ∧ cls x ≤ cls y) ↔ (f x < f y ∧ cls (f x) ≤ cls (f y)) := by
  rw [hc x hx,hc y hy,← hf x hx y hy]

#print axioms covers_change
#print axioms clear_change
#print axioms shifted_clear_change
#print axioms point_change
#print axioms rank_change
#print axioms key_change
#print axioms cuts_length
#print axioms changes_bound
#print axioms ordered_class_bound
#print axioms splitCount_binom
#print axioms split_filter_mem
#print axioms split_partition
#print axioms allowed_uniform
#print axioms root_minimum
#print axioms rename_ancestor

end TimingClasses115
