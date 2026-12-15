import Std
namespace BrokenSparse123
set_option maxHeartbeats 0

/-! Independent finite cores of the density-dependent and independence-number bounds.
The asymmetric lemma permits differently sized cross sets, and the rank count is
an actual induction on height levels. Random graph estimates remain prose. -/
theorem sum_le_mul (l : List Nat) (k : Nat)
    (h : ∀ x ∈ l, x ≤ k) : l.sum ≤ l.length*k := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (by simp [hx]))
    simp only [List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

theorem pigeonhole (l : List Nat) (ell r : Nat) (hell : 0 < ell) (hr : 0 < r)
    (hlen : l.length = ell) (hs : ell*r ≤ l.sum) : ∃ k ∈ l, r ≤ k := by
  apply Classical.byContradiction
  intro hn
  have h : ∀ x ∈ l, x ≤ r-1 := by
    intro x hx
    have h' : ¬ r ≤ x := fun he => hn ⟨x,hx,he⟩
    omega
  have hb := sum_le_mul l (r-1) h
  rw [hlen] at hb
  have hlt : ell*(r-1) < ell*r := Nat.mul_lt_mul_of_pos_left (by omega) hell
  omega

theorem partition_length {α : Type} (p : α → Bool) (l : List α) :
    (l.filter p).length + (l.filter (fun x => !p x)).length = l.length := by
  induction l with
  | nil => simp
  | cons x l ih =>
    cases h : p x <;> simp [h] <;> omega

theorem filter_length_mono {α : Type} (p q : α → Bool) (l : List α)
    (h : ∀ x ∈ l, p x = true → q x = true) :
    (l.filter p).length ≤ (l.filter q).length := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have hl := ih (fun y hy => h y (by simp [hy]))
    have hx := h x (by simp)
    cases hp : p x <;> cases hq : q x <;> simp_all <;> omega

theorem asymmetric_ancestor_vertex (ell r : Nat) (A B C : List Nat)
    (edge anc : Nat → Nat → Bool) (hell : 0 < ell) (hr : 0 < r) (hA : A.length = ell) (hB : B.length = ell)
    (hEdges : ell*r ≤ (A.map (fun v => (B.filter (fun u => edge u v)).length)).sum)
    (hBV : ∀ u ∈ B, ∀ v ∈ A, edge u v = true → anc u v = true)
    (hCB : ∀ x ∈ C, ∀ y ∈ B, edge x y = true → anc x y = true)
    (hTrans : ∀ x y v, anc x y = true → anc y v = true → anc x v = true)
    (hRefl : ∀ v ∈ A, anc v v = true)
    (hCross : ∀ X Y : List Nat, X.Sublist C → Y.Sublist B →
       X.length = ell → Y.length = r → ∃ x ∈ X, ∃ y ∈ Y, edge x y = true) :
    ∃ v ∈ A, (C++B++A).length ≤ ((C++B++A).filter (fun u => anc u v)).length + 3*ell := by
  have hm : (A.map (fun v => (B.filter (fun u => edge u v)).length)).length = ell := by
    simp [hA]
  obtain ⟨k,hk,hkr⟩ := pigeonhole _ ell r hell hr hm hEdges
  obtain ⟨v,hv,heq⟩ := List.mem_map.mp hk
  let R := (B.filter (fun u => edge u v)).take r
  have hRlen : R.length = r := by
    simp only [R,List.length_take]
    omega
  have hRf : R.Sublist (B.filter (fun u => edge u v)) := List.take_sublist _ _
  have hRb : R.Sublist B := hRf.trans List.filter_sublist
  have hRanc : ∀ y ∈ R, anc y v = true := by
    intro y hy
    have hy' := List.mem_filter.mp (hRf.subset hy)
    exact hBV y hy'.1 v hv hy'.2
  let N := C.filter (fun x => !(anc x v))
  have hN : N.length < ell := by
    apply Classical.byContradiction
    intro hNbad
    let X := N.take ell
    have hXlen : X.length = ell := by
      simp only [X,List.length_take]
      omega
    have hXn : X.Sublist N := List.take_sublist _ _
    have hXc : X.Sublist C := hXn.trans List.filter_sublist
    obtain ⟨x,hx,y,hy,hedge⟩ := hCross X R hXc hRb hXlen hRlen
    have hxy := hCB x (hXc.subset hx) y (hRb.subset hy) hedge
    have hxv := hTrans x y v hxy (hRanc y hy)
    have hnx := (List.mem_filter.mp (hXn.subset hx)).2
    simp [hxv] at hnx
  have hCp := partition_length (fun u => anc u v) C
  have hCn : C.length = (C.filter (fun u => anc u v)).length + N.length := by
    simpa [N] using hCp.symm
  have hBn : r ≤ (B.filter (fun u => anc u v)).length := by
    rw [← heq] at hkr
    exact Nat.le_trans hkr (filter_length_mono _ _ B (fun u hu he => hBV u hu v hv he))
  have hvf : v ∈ A.filter (fun u => anc u v) := List.mem_filter.mpr ⟨hv,hRefl v hv⟩
  have hAn : 0 < (A.filter (fun u => anc u v)).length :=
    List.length_pos_iff.mpr (List.ne_nil_of_mem hvf)
  refine ⟨v,hv,?_⟩
  simp only [List.filter_append,List.length_append]
  omega

/-- The levels up to k+1 partition into levels up to k and exactly k+1. -/
theorem level_partition (l : List Nat) (k : Nat) :
    (l.filter (fun x => decide (x ≤ k+1))).length =
      (l.filter (fun x => decide (x ≤ k))).length +
      (l.filter (fun x => decide (x = k+1))).length := by
  induction l with
  | nil => simp
  | cons x l ih =>
    by_cases h : x ≤ k
    · have h1 : x ≤ k+1 := by omega
      have h2 : x ≠ k+1 := by omega
      simp [h,h1,h2,ih]
      omega
    · by_cases h1 : x = k+1
      · have h2 : x ≤ k+1 := by omega
        simp [h1,ih]
        omega
      · have h2 : ¬ x ≤ k+1 := by omega
        simp [h,h1,h2,ih]

/-- At most alpha vertices occupy each positive height level. -/
theorem width_prefix_count (l : List Nat) (alpha k : Nat)
    (pos : ∀ x ∈ l, 0 < x)
    (width : ∀ j, (l.filter (fun x => decide (x = j))).length ≤ alpha) :
    (l.filter (fun x => decide (x ≤ k))).length ≤ alpha*k := by
  induction k with
  | zero =>
    have he : l.filter (fun x => decide (x ≤ 0)) = [] := by
      apply List.filter_eq_nil_iff.mpr
      intro x hx
      have hp := pos x hx
      intro hd
      have h := of_decide_eq_true hd
      omega
    rw [he]
    simp
  | succ k ih =>
    rw [level_partition]
    have hw := width (k+1)
    rw [Nat.mul_succ]
    omega

/-- Apply the preceding theorem to the levels of an actual sorted ancestor
prefix: each level is positive and bounded by the largest ancestor size. -/
theorem prefix_size_bound (l : List Nat) (alpha k : Nat)
    (pos : ∀ x ∈ l, 0 < x)
    (cap : ∀ x ∈ l, x ≤ k)
    (width : ∀ j, (l.filter (fun x => decide (x = j))).length ≤ alpha) :
    l.length ≤ alpha*k := by
  have h := width_prefix_count l alpha k pos width
  have he : l.filter (fun x => decide (x ≤ k)) = l := by
    apply List.filter_eq_self.mpr
    intro x hx
    simp [cap x hx]
  rwa [he] at h

#print axioms sum_le_mul
#print axioms pigeonhole
#print axioms partition_length
#print axioms filter_length_mono
#print axioms asymmetric_ancestor_vertex
#print axioms level_partition
#print axioms width_prefix_count
#print axioms prefix_size_bound
end BrokenSparse123
