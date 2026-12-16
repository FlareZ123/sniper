import Std
namespace SingleOutsider60

def Image (s : Nat) (f : Nat → Nat) (x : Nat) : Prop :=
  ∃ i, 0 < i ∧ i < s ∧ f i = x

def next (s i : Nat) : Nat := if i+1<s then i+1 else 0

/-- The two short chord cuts rule out every image core index except the
last one when precisely row zero is exceptional. All indices are literal. -/
theorem one_exception_image {s : Nat} (hs : 3≤s) (f : Nat → Nat)
    (bounded : ∀ i, 0<i → i<s → f i<s)
    (noSelf : ∀ i, 0<i → i<s → f i≠i)
    (noPrev : ∀ i, 0<i → i<s → f i≠i-1)
    (onImage : ∀ i, 0<i → i<s → Image s f i → f i=next s i)
    (noAdj : ∀ i, 0<i → i+1<s → Image s f i → ¬ Image s f (i+1)) :
    f 1=s-1 ∧ f (s-1)=0 ∧
      (∀ i, 0<i → i<s → f i=0 ∨ f i=s-1) := by
  have himg : ∀ i, 0<i → i<s → Image s f i → i=s-1 := by
    intro i hi his H
    by_cases hn : i=s-1
    · exact hn
    · have hlt : i+1<s := by omega
      have eq := onImage i hi his H
      simp [next, hlt] at eq
      exact False.elim (noAdj i hi hlt H ⟨i,hi,his,eq⟩)
  have all : ∀ i, 0<i → i<s → f i=0 ∨ f i=s-1 := by
    intro i hi his
    by_cases hz : f i=0
    · exact Or.inl hz
    · exact Or.inr (himg (f i) (by omega) (bounded i hi his) ⟨i,hi,his,rfl⟩)
  have first : f 1=s-1 := by
    rcases all 1 (by omega) (by omega) with hz | hl
    · exact False.elim (noPrev 1 (by omega) (by omega) (by simpa using hz))
    · exact hl
  have last : f (s-1)=0 := by
    rcases all (s-1) (by omega) (by omega) with hz | hl
    · exact hz
    · exact False.elim (noSelf (s-1) (by omega) (by omega) hl)
  exact ⟨first,last,all⟩

/-- Length three needs no no-adjacency argument. -/
theorem three_boundary (f : Nat → Nat)
    (h1 : f 1<3) (h2 : f 2<3)
    (h10 : f 1≠0) (h11 : f 1≠1)
    (h21 : f 2≠1) (h22 : f 2≠2) :
    f 1=2 ∧ f 2=0 := by omega

/-- A witness pointing to a core pivot's outgoing cannot be either
that pivot or the next row. If the pivot is not all-next, the forward
2-row cut is legal and leaves the witness in the other child. -/
theorem forward_witness {s i j : Nat} {f : Nat → Nat}
    (hi : 0<i) (his : i<s) (hj : 0<j) (hjs : j<s)
    (hf : f j=i)
    (noSelf : ∀ x, 0<x → x<s → f x≠x)
    (noPrev : ∀ x, 0<x → x<s → f x≠x-1) :
    j≠i ∧ j≠next s i := by
  constructor
  · intro h; subst j; exact noSelf i hi his hf
  · intro h
    by_cases hn : i+1<s
    · have eq : j=i+1 := by simpa [next,hn] using h
      have hp : j-1=i := by omega
      exact noPrev j hj hjs (by simpa [hp] using hf)
    · have eq : j=0 := by simpa [next,hn] using h
      omega

/-- Adjacent image core indices have a legal backward 2-row cut: the
last internal label is distinct from the forbidden next outsider. -/
theorem backward_cut_index {s i : Nat} (hs : 4≤s)
    (hi : 1<i) (his : i<s) : i-2≠next s i := by
  by_cases hn : i+1<s
  · simp [next,hn]; omega
  · simp [next,hn]; omega

/-- A pure single-outsider hard rotation requires s-2 distinct active
labels in two different anchors, giving the stated length obstruction. -/
theorem shared_internal_bound {L : Type} (internal : List L)
    (nd : internal.Nodup) (s r : Nat)
    (hsize : internal.length+2=s)
    (strict : ∀ l : List L, l.Nodup →
       (∀ x, x∈l → x∈internal) → l.length+3≤r) : s+1≤r := by
  have h := strict internal nd (fun _ hx => hx)
  omega

/-- Every charged visit at a selected fixed row uses a distinct actual
wrong core label from another fixed row's outsider list. -/
theorem charge_count {L : Type} (charged other : List L)
    (nd : charged.Nodup) (cover : ∀ x, x∈charged → x∈other) :
    charged.length≤other.length := nd.length_le_of_subset cover

theorem single_outsider_credit {r F c T g b : Nat}
    (hF : 1≤F) (agreements : F+c≤T) (charge : b≤F-1)
    (visits : r-1-c≤g+b) : r≤T+g := by omega

/-- Crossing a repeated exceptional row's unique outsider arc with its
single core path arc preserves the two role endpoints at the end. -/
theorem crossing_counts {r : Nat} (hr : 2≤r) :
    (r-1)-1=r-2 ∧ (r-2)+1=r-1 ∧ (r-2)+2=r := by omega

#print axioms one_exception_image
#print axioms three_boundary
#print axioms forward_witness
#print axioms backward_cut_index
#print axioms shared_internal_bound
#print axioms charge_count
#print axioms single_outsider_credit
#print axioms crossing_counts
end SingleOutsider60
