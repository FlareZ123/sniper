import Std

/-! Finite combinatorial core of the dense random broken-cycle proof.
The lists are successive blocks of a topological ordering. The assumptions
express forward-edge reachability, transitivity, and exclusion of empty
cross pairs. The theorem extracts the large-ancestor vertex by a genuine
pigeonhole and sublist argument; it does not assume the deficit bound. -/
namespace BrokenPrefix123
set_option maxHeartbeats 0

theorem sum_le_mul (l : List Nat) (k : Nat)
    (h : ∀ x ∈ l, x ≤ k) : l.sum ≤ l.length*k := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (by simp [hx]))
    simp only [List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

theorem pigeonhole (l : List Nat) (r : Nat) (hr : 0 < r)
    (hlen : l.length = r) (hs : r*r ≤ l.sum) : ∃ k ∈ l, r ≤ k := by
  apply Classical.byContradiction
  intro hn
  have h : ∀ x ∈ l, x ≤ r-1 := by
    intro x hx
    have h' : ¬ r ≤ x := fun he => hn ⟨x,hx,he⟩
    omega
  have hb := sum_le_mul l (r-1) h
  rw [hlen] at hb
  have hlt : r*(r-1) < r*r := Nat.mul_lt_mul_of_pos_left (by omega) hr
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

/-- The selected vertex lies in the last block and has at least C.length+2
ancestors in the entire prefix, as in the analytic proof's deterministic
cross-density lemma. All conditions on the edge and ancestor relations are
explicit. The anticomplete-pair hypothesis is on actual equal-size sublists. -/
theorem large_ancestor_vertex (r : Nat) (A B C : List Nat)
    (edge anc : Nat → Nat → Bool) (hr : 0 < r) (hA : A.length = r)
    (hEdges : r*r ≤ (A.map (fun v => (B.filter (fun u => edge u v)).length)).sum)
    (hBV : ∀ u ∈ B, ∀ v ∈ A, edge u v = true → anc u v = true)
    (hCB : ∀ x ∈ C, ∀ y ∈ B, edge x y = true → anc x y = true)
    (hTrans : ∀ x y v, anc x y = true → anc y v = true → anc x v = true)
    (hRefl : ∀ v ∈ A, anc v v = true)
    (hCross : ∀ X Y : List Nat, X.Sublist C → Y.Sublist B →
       X.length = r → Y.length = r → ∃ x ∈ X, ∃ y ∈ Y, edge x y = true) :
    ∃ v ∈ A, C.length+2 ≤ ((C++B++A).filter (fun u => anc u v)).length := by
  have hm : (A.map (fun v => (B.filter (fun u => edge u v)).length)).length = r := by
    simp [hA]
  obtain ⟨k,hk,hkr⟩ := pigeonhole _ r hr hm hEdges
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
  have hN : N.length < r := by
    apply Classical.byContradiction
    intro hNbad
    let X := N.take r
    have hXlen : X.length = r := by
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

/-- Clear-denominator form of the reciprocal excess estimate. -/
theorem reciprocal_bound_cleared (a i d : Rat) (_ha : 0 < a) (hi : 0 < i)
    (hai : a ≤ i) (hd : i-a ≤ d) (hhalf : i ≤ 2*a) :
    (i-a)*i ≤ 2*d*a := by
  have h0 : 0 ≤ i-a := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hhalf h0
  have h2 := Rat.mul_le_mul_of_nonneg_right hd (show 0 ≤ 2*a by grind)
  grind

#print axioms sum_le_mul
#print axioms pigeonhole
#print axioms partition_length
#print axioms filter_length_mono
#print axioms large_ancestor_vertex
#print axioms reciprocal_bound_cleared
end BrokenPrefix123
