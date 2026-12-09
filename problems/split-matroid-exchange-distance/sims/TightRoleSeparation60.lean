import Std

/- Guarded fixed-core walks and exact savings for role-separated tight rows.
   The full cycle planning and pause scheduling are proved in the manuscript. -/
namespace TightRoleSeparation60
abbrev Label := Nat
abbrev Hyper := Label → Bool
abbrev Row := List Label

def InHyper (H : Hyper) (B : Row) : Prop := ∀ x ∈ B, H x = true
def Basis (r : Nat) (hs : List Hyper) (B : Row) : Prop :=
  B.Nodup ∧ B.length = r ∧ ∀ H ∈ hs, ∃ x ∈ B, H x = false
def Strict (r : Nat) (hs : List Hyper) : Prop :=
  ∀ H ∈ hs, ∀ J ∈ hs, H ≠ J → ∀ C : Row,
    C.Nodup → InHyper H C → InHyper J C → C.length + 3 ≤ r

theorem guard {r : Nat} {hs : List Hyper} (strict : Strict r hs)
    {B C : Row} {H : Hyper} (hH : H ∈ hs) (nB : B.Nodup)
    (lB : B.length = r) (nC : C.Nodup) (sub : C ⊆ B)
    (large : r ≤ C.length + 2) (inside : InHyper H C)
    (outside : ∃ x ∈ B, H x = false) : Basis r hs B := by
  refine ⟨nB,lB,?_⟩
  intro J hJ
  by_cases eq : H = J
  · subst J; exact outside
  · apply Classical.byContradiction; intro hn
    have hin : InHyper J C := by
      intro x hx
      cases hj : J x with
      | false => exact False.elim (hn ⟨x, sub hx, hj⟩)
      | true => rfl
    have bound := strict H hH J hJ eq C nC inside hin
    omega

-- For a fixed r-2 H-core and fixed outsider, the other slot is free.
theorem guarded_slot {r : Nat} {hs : List Hyper} (strict : Strict r hs)
    {H : Hyper} (hH : H ∈ hs) {C : Row} (nd : C.Nodup)
    (size : C.length + 2 = r) (inside : InHyper H C)
    {b z : Label} (hb : H b = false) (hz : z ∉ C) (hzb : z ≠ b) :
    Basis r hs (z :: b :: C) := by
  have bn : b ∉ C := by
    intro hm
    have := inside b hm
    rw [hb] at this; contradiction
  have nB : (z :: b :: C).Nodup := by
    apply List.nodup_cons.mpr
    refine ⟨?_,List.nodup_cons.mpr ⟨bn,nd⟩⟩
    simp [hzb,hz]
  apply guard strict hH nB (by simpa using size) nd
  · intro x hx; exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hx)
  · omega
  · exact inside
  · exact ⟨b,by simp,hb⟩

-- At a pause one core label b is an outside buffer. Arbitrary successive
-- distinct free-slot labels are feasible. This theorem uses literal absence
-- from the fixed list, not artificial occurrence labels.
theorem guarded_walk {r : Nat} {hs : List Hyper} (strict : Strict r hs)
    {H : Hyper} (hH : H ∈ hs) {C : Row} (nd : C.Nodup)
    (size : C.length + 2 = r) (inside : InHyper H C)
    {b : Label} (hb : H b = false) {zs : Row}
    (free : ∀ z ∈ zs, z ∉ C ∧ z ≠ b) :
    ∀ z ∈ zs, Basis r hs (z :: b :: C) := by
  intro z hz
  exact guarded_slot strict hH nd size inside hb (free z hz).1 (free z hz).2

-- In a core segment the original outsider remains fixed. A core donor
-- completes its designated core-to-core substitution in its own hyperplane.
theorem tight_row {r : Nat} {hs : List Hyper} (strict : Strict r hs)
    {H : Hyper} (hH : H ∈ hs) {C : Row} (nd : C.Nodup)
    (size : C.length + 1 = r) (inside : InHyper H C)
    {o : Label} (ho : H o = false) :
    Basis r hs (o :: C) := by
  have on : o ∉ C := by
    intro hm
    have := inside o hm
    rw [ho] at this; contradiction
  apply guard strict hH (List.nodup_cons.mpr ⟨on,nd⟩) (by simpa using size) nd
  · intro x hx; exact List.mem_cons_of_mem _ hx
  · omega
  · exact inside
  · exact ⟨o,by simp,ho⟩

-- Exchange of two core labels, followed by outsider replacement, preserves
-- the literal multiset in the non-moving core and yields a tight row.
theorem resume_after_pause {r : Nat} {hs : List Hyper} (strict : Strict r hs)
    {H : Hyper} (hH : H ∈ hs) {C : Row} (nd : C.Nodup)
    (size : C.length + 2 = r) (inside : InHyper H C)
    {b o z a : Label} (hb : H b = false) (ho : H o = false)
    (hz : H z = false) (ha : H a = true) (hoa : o ≠ b)
    (hzb : z ≠ b) (han : a ∉ C) :
    Basis r hs (o :: b :: C) ∧ Basis r hs (z :: b :: C) ∧
    Basis r hs (z :: a :: C) := by
  have hon : o ∉ C := by intro h; have := inside o h; rw [ho] at this; contradiction
  have hzn : z ∉ C := by intro h; have := inside z h; rw [hz] at this; contradiction
  refine ⟨guarded_slot strict hH nd size inside hb hon hoa,
    guarded_slot strict hH nd size inside hb hzn hzb,?_⟩
  apply tight_row strict hH (List.nodup_cons.mpr ⟨han,nd⟩)
  · simpa using size
  · intro x hx
    rcases List.mem_cons.mp hx with e|h
    · subst x; exact ha
    · exact inside x h
  · exact hz

-- r-1 distinct H-core labels cannot all lie in a different hyperplane.
theorem foreign_core_label {r : Nat} {hs : List Hyper} (strict : Strict r hs)
    {H J : Hyper} (hH : H ∈ hs) (hJ : J ∈ hs) (ne : H ≠ J)
    {C : Row} (nd : C.Nodup) (size : C.length + 1 = r)
    (inside : InHyper H C) : ∃ b ∈ C, J b = false := by
  apply Classical.byContradiction; intro hn
  have inJ : InHyper J C := by
    intro b hb
    cases h : J b with
    | false => exact False.elim (hn ⟨b,hb,h⟩)
    | true => rfl
  have bound := strict H hH J hJ ne C nd inside inJ
  omega

-- At least one initial agreement pays the missing one core saving.
theorem positive_agreement_savings (r k T c g : Nat)
    (hk : 2 ≤ k) (hT : 1 ≤ T) (hc : c + 1 ≤ r)
    (hm : k*c ≤ T) (hg : r-1-c ≤ g) : r ≤ T+g := by
  have h2 : 2*c ≤ k*c := Nat.mul_le_mul_right c hk
  omega

-- A minimal core decomposition of r-1 cycles visits every row in every
-- cycle; the scalar equality used by the proof.
private theorem sum_bound {k : Nat} (xs : List Nat)
    (bound : ∀ x ∈ xs, x ≤ k) : xs.sum ≤ xs.length*k := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := bound a (by simp)
    have hb : ∀ x ∈ xs, x ≤ k := by intro x hx; exact bound x (List.mem_cons_of_mem _ hx)
    have hs := ih hb
    simp only [List.sum_cons,List.length_cons,Nat.add_mul]
    omega

theorem full_visits {k : Nat} (xs : List Nat)
    (bound : ∀ x ∈ xs, x ≤ k) (total : xs.sum = xs.length*k) :
    ∀ x ∈ xs, x = k := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := bound a (by simp)
    have hb : ∀ x ∈ xs, x ≤ k := by intro x hx; exact bound x (List.mem_cons_of_mem _ hx)
    have hs := sum_bound xs hb
    simp only [List.sum_cons,List.length_cons,Nat.add_mul] at total
    have e : a = k := by omega
    have eq : xs.sum = xs.length*k := by omega
    intro x hx
    rcases List.mem_cons.mp hx with ex|ex
    · subst x; exact e
    · exact ih hb eq x ex

#print axioms guarded_slot
#print axioms guarded_walk
#print axioms tight_row
#print axioms resume_after_pause
#print axioms foreign_core_label
#print axioms positive_agreement_savings
#print axioms full_visits
end TightRoleSeparation60
