import Std

set_option warningAsError true
namespace SlaterFourDirector

def hit {V : Type} (p : V → Bool) (x : V) : Nat := if p x then 1 else 0

def hits {V : Type} (a b c d : V → Bool) (x : V) : Nat :=
  hit a x + hit b x + hit c x + hit d x

/-- Exact row/column incidence upper bound on a finite support. -/
theorem four_incidence_bound {V : Type} (U : List V) (a b c d : V → Bool)
    (h : ∀ x ∈ U, hits a b c d x ≤ 2) :
    U.countP a + U.countP b + U.countP c + U.countP d ≤ 2 * U.length := by
  induction U with
  | nil => simp
  | cons x U ih =>
    have hx := h x (by simp)
    have hu := ih (fun y hy => h y (by simp [hy]))
    simp only [hits, hit] at hx
    simp only [List.countP_cons, List.length_cons]
    omega

/-- Four sets of size at least q on fewer than 2q points have a triple hit. -/
theorem triple_hit {V : Type} (U : List V) (q : Nat) (a b c d : V → Bool)
    (size : U.length < 2*q)
    (ha : q ≤ U.countP a) (hb : q ≤ U.countP b)
    (hc : q ≤ U.countP c) (hd : q ≤ U.countP d) :
    ∃ x ∈ U, 3 ≤ hits a b c d x := by
  classical
  apply Classical.byContradiction
  intro hn
  have h := four_incidence_bound U a b c d (fun x hx => by
    have hb : ¬ 3 ≤ hits a b c d x := fun hh => hn ⟨x,hx,hh⟩
    omega)
  omega

/-- Two sets each of size q on fewer than 2q points intersect. -/
theorem pair_hit {V : Type} (U : List V) (q : Nat) (a b : V → Bool)
    (size : U.length < 2*q) (ha : q ≤ U.countP a) (hb : q ≤ U.countP b) :
    ∃ x ∈ U, a x = true ∧ b x = true := by
  obtain ⟨x,hx,h⟩ := triple_hit U q a a b b size ha ha hb hb
  refine ⟨x,hx,?_⟩
  simp only [hits, hit] at h
  cases ea : a x <;> cases eb : b x <;> simp_all

/-- With at most four residual points, some support point hits all but one.
    Predicates encode incidence to the residual points; no graph assumptions. -/
theorem residual_four {V : Type} (U : List V) (q : Nat) (P : List (V → Bool))
    (size : U.length < 2*q) (hU : U ≠ []) (len : P.length ≤ 4)
    (degrees : ∀ p ∈ P, q ≤ U.countP p) :
    ∃ x ∈ U, P.length ≤ (P.countP (fun p => p x)) + 1 := by
  cases P with
  | nil =>
    cases U with
    | nil => contradiction
    | cons x xs => exact ⟨x,by simp,by simp⟩
  | cons a P =>
    cases P with
    | nil =>
      cases U with
      | nil => contradiction
      | cons x xs => exact ⟨x,by simp,by simp⟩
    | cons b P =>
      have ha := degrees a (by simp)
      have hb := degrees b (by simp)
      cases P with
      | nil =>
        obtain ⟨x,hx,ea,eb⟩ := pair_hit U q a b size ha hb
        exact ⟨x,hx,by simp [ea,eb]⟩
      | cons c P =>
        cases P with
        | nil =>
          obtain ⟨x,hx,ea,eb⟩ := pair_hit U q a b size ha hb
          exact ⟨x,hx,by simp [ea,eb]⟩
        | cons d P =>
          have hnil : P = [] := by simpa using len
          subst P
          have hc := degrees c (by simp)
          have hd := degrees d (by simp)
          obtain ⟨x,hx,h⟩ := triple_hit U q a b c d size ha hb hc hd
          refine ⟨x,hx,?_⟩
          simp only [hits, hit] at h
          simp only [List.length_cons,List.length_nil,List.countP_cons,List.countP_nil]
          omega

#print axioms four_incidence_bound
#print axioms triple_hit
#print axioms pair_hit
#print axioms residual_four
end SlaterFourDirector
