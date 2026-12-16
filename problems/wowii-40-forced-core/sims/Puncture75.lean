import Std

namespace Puncture75

/-- The arithmetic core of the tight-set obstruction. D is the number
of shared targets; K the number of labels with >=2 private targets;
R the remaining labels; L the private targets; v the residual private
incidences; eps the shared capacity-one discount. -/
theorem tight_structure (D K R L v eps : Nat)
    (hrank : 2*D + L = 2*(K+R) + eps)
    (hpriv : 2*K + v ≤ L) (hdel : R ≤ D)
    (heps : eps ≤ 1) (hv : 1 ≤ v) :
    R = D ∧ eps = 1 ∧ v = 1 ∧ L = 2*K+1 := by
  omega

/-- Two shared targets, a two-label puncture, and the same arithmetic
force exactly two residual labels, two shared targets and one private
incidence. -/
theorem two_label_structure (D K R L v eps : Nat)
    (hrank : 2*D + L = 2*(K+R) + eps)
    (hpriv : 2*K + v ≤ L) (hdel : R ≤ D)
    (heps : eps ≤ 1) (hv : 1 ≤ v)
    (hsize : K+R = 2) (hshared : 2 ≤ D) :
    D = 2 ∧ K = 0 ∧ R = 2 ∧ L = 1 ∧ v = 1 ∧ eps = 1 := by
  obtain ⟨h₁,h₂,h₃,h₄⟩ := tight_structure D K R L v eps hrank hpriv hdel heps hv
  omega

/-- Exact Hall balance for a saturated target-side enlargement. The
nonsingleton case contributes every newly added universal label. -/
theorem universal_padding (a b k z q : Nat)
    (_hbal : a+k=b) (hk : 1≤k) (hz : 2≤z)
    (hD : z≤q+k) : z-1≤q+(k-1) := by omega

/-- Abstract cycle family: if deleting both labels always suffices and
one explicitly known cycle is supported on exactly four critical
vertices, the feedback number is two iff every critical singleton
leaves some cycle. Here `C` is any family of vertex sets. -/
def Hits {α : Type} (C : (α → Prop) → Prop) (s : α → Prop) : Prop :=
  ∀ c, C c → ∃ x, s x ∧ c x

theorem four_critical {α : Type} (C : (α → Prop) → Prop)
    (a b d e : α)
    (hcycle : C (fun x => x=a ∨ x=b ∨ x=d ∨ x=e)) :
    (∀ x, ¬ Hits C (fun y => y=x)) ↔
    (¬ Hits C (fun y => y=a)) ∧ (¬ Hits C (fun y => y=b)) ∧
    (¬ Hits C (fun y => y=d)) ∧ (¬ Hits C (fun y => y=e)) := by
  constructor
  · intro h
    exact ⟨h a,h b,h d,h e⟩
  · intro h x hx
    obtain ⟨y,hy,hc⟩ := hx _ hcycle
    subst y
    rcases hc with ha | hb | hd | he
    · subst x; exact h.1 hx
    · subst x; exact h.2.1 hx
    · subst x; exact h.2.2.1 hx
    · subst x; exact h.2.2.2 hx

/-- One-label extension of an abstract forest: if a cycle occurs exactly
when two surviving distinct neighbours lie in the same component, then
the two relevant deletion tests reduce to the specified pair tests.
The graph-theoretic cycle/connectedness correspondence is supplied in
the accompanying manuscript, not assumed as a theorem about graphs here. -/
theorem pair_test {α : Type} (d e l : α) (hde : d ≠ e)
    (hdl : d ≠ l) (hel : e ≠ l) (R : α → α → Prop)
    (hs : ∀ x y, R x y → R y x) :
    (∃ x y, (x=e ∨ x=l) ∧ (y=e ∨ y=l) ∧ x≠y ∧ R x y) ↔ R e l := by
  constructor
  · rintro ⟨x,y,hx,hy,hn,hr⟩
    rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
    · exact False.elim (hn rfl)
    · exact hr
    · exact hs _ _ hr
    · exact False.elim (hn rfl)
  · intro h
    exact ⟨e,l,Or.inl rfl,Or.inr rfl,hel,h⟩

#print axioms tight_structure
#print axioms two_label_structure
#print axioms universal_padding
#print axioms four_critical
#print axioms pair_test
end Puncture75

namespace Puncture75

/-- Crossing a partition along a closed simple cycle that starts outside
must cross at least twice if any interior vertex lies inside. -/
def changes (a : Bool) : List Bool → Bool → Nat
  | [], b => if a=b then 0 else 1
  | x::xs, b => (if a=x then 0 else 1) + changes x xs b

theorem changes_ge (a b : Bool) (xs : List Bool) :
    (if a=b then 0 else 1) ≤ changes a xs b := by
  induction xs generalizing a with
  | nil => simp [changes]
  | cons x xs ih =>
    specialize ih x
    cases a <;> cases b <;> cases x <;> simp [changes] at * <;> omega

theorem two_changes (xs : List Bool) (h : true ∈ xs) :
    2 ≤ changes false xs false := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    cases x
    · simp [changes] at *; exact ih h
    · have h' := changes_ge true false xs
      simp [changes] at *; omega

/-- The selected R-edges can exit through only the exceptional target `l`.
The target list of the simple cycle has no repetitions. -/
def crossAllowed {α : Type} (a : Bool) (bs : List Bool) (b : Bool)
    (ts : List α) (l : α) : Prop :=
  match bs,ts with
  | [],[t] => a=b ∨ t=l
  | x::xs,t::us => (a=x ∨ t=l) ∧ crossAllowed x xs b us l
  | _,_ => False

theorem cross_le_count {α : Type} [DecidableEq α] (a b : Bool)
    (xs : List Bool) (ts : List α) (l : α)
    (h : crossAllowed a xs b ts l) : changes a xs b ≤ ts.count l := by
  induction xs generalizing a ts with
  | nil =>
    cases ts with
    | nil => simp [crossAllowed] at h
    | cons t us =>
      cases us with
      | nil =>
        simp [crossAllowed] at h
        rcases h with hab | ht
        · simp [changes,hab]
        · subst t; simp [changes]; split <;> omega
      | cons u us => simp [crossAllowed] at h
  | cons x xs ih =>
    cases ts with
    | nil => simp [crossAllowed] at h
    | cons t us =>
      have h' : (a=x ∨ t=l) ∧ crossAllowed x xs b us l := h
      have hind := ih x us h'.2
      have hstep : (if a=x then 0 else 1) ≤ (if t=l then 1 else 0) := by
        rcases h'.1 with ha | ht
        · simp [ha]
        · simp [ht]; split <;> omega
      by_cases ha : a=x
      · rw [changes, ite_eq_left ha, Nat.zero_add]
        exact Nat.le_trans hind List.count_le_count_cons
      · have ht : t=l := h'.1.resolve_left ha
        subst t
        rw [changes, ite_eq_right ha, List.count_cons_self]
        omega

theorem nodup_count_le_one {α : Type} [DecidableEq α] (ts : List α)
    (l : α) (h : ts.Nodup) : ts.count l ≤ 1 := by
  induction ts with
  | nil => simp
  | cons t us ih =>
    have hp := List.nodup_cons.mp h
    by_cases ht : t=l
    · subst t
      have hz : us.count l = 0 := List.count_eq_zero.mpr hp.1
      simp [hz]
    · simpa [List.count_cons,ht] using ih hp.2

theorem cycle_disjoint {α : Type} [DecidableEq α]
    (xs : List Bool) (ts : List α) (l : α)
    (hn : ts.Nodup) (hc : crossAllowed false xs false ts l) :
    true ∉ xs := by
  intro h
  have h1 := two_changes xs h
  have h2 := cross_le_count false false xs ts l hc
  have h3 := nodup_count_le_one ts l hn
  omega

theorem order_lower_bound (p r a b n : Nat)
    (hr : 2≤r) (ha : p+r≤a) (hb : 2*a+1≤2*b)
    (hn : a+b+1≤n) : 2*p+6≤n := by omega

theorem order_equality (p r a b n : Nat)
    (hr : 2≤r) (ha : p+r≤a) (hb : 2*a+1≤2*b)
    (hn : a+b+1≤n) (he : n=2*p+6) :
    r=2 ∧ a=p+2 ∧ b=p+3 ∧ n=a+b+1 := by omega

#print axioms two_changes
#print axioms cross_le_count
#print axioms nodup_count_le_one
#print axioms cycle_disjoint
#print axioms order_lower_bound
#print axioms order_equality
end Puncture75
