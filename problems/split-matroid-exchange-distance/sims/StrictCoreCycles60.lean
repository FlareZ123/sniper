import Std
namespace StrictCoreCycles60

def next (s i : Nat) : Nat := if i+1<s then i+1 else 0

/-- If every point of the image points to its cyclic successor, then the
image is successor-closed, hence the whole cycle. Otherwise a 2-row
cut removes a label which is an outsider at a remaining pivot. -/
theorem image_dichotomy {s : Nat} (hs : 0<s) (f : Nat → Nat)
    (bounded : ∀ i, i<s → f i<s) :
    (∀ i, i<s → f i=next s i) ∨
    ∃ i j, i<s ∧ j<s ∧ f j=i ∧ f i≠next s i := by
  classical
  by_cases h : ∃ i j, i<s ∧ j<s ∧ f j=i ∧ f i≠next s i
  · exact Or.inr h
  · left
    let S : Nat → Prop := fun i => ∃ j, j<s ∧ f j=i
    have onImage : ∀ i, i<s → S i → f i=next s i := by
      intro i hi hS
      obtain ⟨j,hj,hji⟩ := hS
      by_cases hh : f i=next s i
      · exact hh
      · exact False.elim (h ⟨i,j,hi,hj,hji,hh⟩)
    have closed : ∀ i, i<s → S i → S (next s i) := by
      intro i hi hS
      exact ⟨i,hi,onImage i hi hS⟩
    have f0 : f 0<s := bounded 0 hs
    have seed : S (f 0) := ⟨0,hs,rfl⟩
    have walk : ∀ d, f 0+d<s → S (f 0+d) := by
      intro d
      induction d with
      | zero => simpa using fun _ => seed
      | succ d ih =>
        intro hd
        have prev : f 0+d<s := by omega
        have nxt : f 0+d+1<s := by omega
        have q := closed (f 0+d) prev (ih prev)
        simpa [next,Nat.add_assoc,show f 0+(d+1)<s by omega] using q
    have last : S (s-1) := by
      have q := walk (s-1-f 0) (by omega)
      have eq : f 0+(s-1-f 0)=s-1 := by omega
      simpa [eq] using q
    have zero : S 0 := by
      have q := closed (s-1) (by omega) last
      have no : ¬ (s-1+1<s) := by omega
      simpa [next,no] using q
    have all : ∀ i, i<s → S i := by
      intro i
      induction i with
      | zero => exact fun _ => zero
      | succ i ih =>
        intro hi
        have prev : i<s := by omega
        have q := closed i prev (ih prev)
        simpa [next,hi] using q
    exact fun i hi => onImage i hi (all i hi)

/-- The receiving next row cannot hold the just-received core label
as its outsider. Thus the image witness survives the 2-row split. -/
theorem witness_survives {s i j : Nat} {f : Nat → Nat}
    (hi : i<s) (hj : j<s) (hji : f j=i)
    (noSelf : ∀ a, a<s → f a≠a)
    (noIncoming : ∀ a, a<s → f (next s a)≠a) :
    j≠i ∧ j≠next s i := by
  constructor
  · intro h; subst j; exact noSelf i hi hji
  · intro h; subst j; exact noIncoming i hi hji

/-- If all outsiders are the successor labels, the two selected safe
pivots for a length>=4 cut are rows 2 and s-1. Their outsiders are
absent from their respective child words [0,1,2], [2,...,s-1]. -/
theorem all_next_cut {s : Nat} (hs : 4≤s) :
    next s 2=3 ∧ next s (s-1)=0 ∧
    2<s-1 ∧ 3<s ∧ 0<2 := by
  have h : ¬ (s-1+1<s) := by omega
  simp [next,show 2+1<s by omega,h]
  omega

/-- The charged outgoing labels in unavoidable hard triangles at one
fixed row are distinct, and each occurs among the other fixed outsiders. -/
theorem hard_count {L : Type} (charged other : List L)
    (nd : charged.Nodup) (witness : ∀ x, x∈charged → x∈other) :
    charged.length≤other.length :=
  nd.length_le_of_subset witness

/-- Count a fixed row's remaining cheap core visits, allowing repetitions
of other fixed outsiders but not of the outgoing labels at that row. -/
theorem fixed_credit {r F c T g b : Nat}
    (hF : 1≤F) (ht : F+c≤T) (hb : b≤F-1)
    (visits : r-1-c≤g+b) : r≤T+g := by omega

/-- With no fixed outsider, a positive core agreement count suffices. -/
theorem positive_credit {r T c g : Nat}
    (ht : 1≤T) (hc : 2*c≤T) (hg : r-1-c≤g) : r≤T+g := by omega

/-- A proper first rotation at zero agreement leaves one row with all
r-1 core visits still to come. -/
theorem proper_credit {r g : Nat} (hg : r-1+1≤g) (hr : 1≤r) : r≤g := by omega

#print axioms image_dichotomy
#print axioms witness_survives
#print axioms all_next_cut
#print axioms hard_count
#print axioms fixed_credit
#print axioms positive_credit
#print axioms proper_credit
end StrictCoreCycles60
