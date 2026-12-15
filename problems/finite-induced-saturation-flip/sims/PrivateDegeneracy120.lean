import Std

namespace PrivateDegeneracy120

/-- Cardinality of a Boolean subset on a specified finite list. -/
def card {V : Type} (L : List V) (P : V → Bool) : Nat := (L.filter P).length

theorem card_mono {V : Type} (L : List V) (P Q : V → Bool)
    (h : ∀ x ∈ L, P x = true → Q x = true) : card L P ≤ card L Q := by
  induction L with
  | nil => simp [card]
  | cons a L ih =>
    have ht : ∀ x ∈ L, P x = true → Q x = true := by
      intro x hx hp
      exact h x (List.mem_cons_of_mem _ hx) hp
    have hb := ih ht
    have ha := h a (by simp)
    cases hp : P a <;> cases hq : Q a <;>
      simp_all [card] <;> omega

/-- Directed neighborhood difference, with no loops. -/
def privateCard {n : Nat} (R : Fin n → Fin n → Bool) (a b : Fin n) : Nat :=
  card (List.finRange n) (fun x => R a x && !(R b x))

/-- Later-neighbor degree in the given ordering of the vertices. -/
def laterDegree {n : Nat} (R : Fin n → Fin n → Bool) (a : Fin n) : Nat :=
  card (List.finRange n) (fun x => decide (a.val < x.val) && R a x)

/-- The nonedge-separation property is enough: a graph ordered with fewer
than k later neighbors at every vertex, and at least k private neighbors
in one direction at every nonedge, must be complete. -/
theorem ordered_complete {n k : Nat} (R : Fin n → Fin n → Bool)
    (sym : ∀ a b, R a b = R b a) (loop : ∀ a, R a a = false)
    (sep : ∀ a b, a.val < b.val → R a b = false →
        k ≤ privateCard R a b ∨ k ≤ privateCard R b a)
    (deg : ∀ a, laterDegree R a < k) :
    ∀ a b, a.val < b.val → R a b = true := by
  have main : ∀ j : Nat, ∀ hj : j < n, ∀ i : Nat, ∀ hi : i < n,
      i < j → R ⟨i, hi⟩ ⟨j, hj⟩ = true := by
    intro j
    induction j using Nat.strongRecOn with
    | ind j ih =>
      intro hj i
      induction i using Nat.strongRecOn with
      | ind i ih' =>
        intro hi hij
        let a : Fin n := ⟨i, hi⟩
        let b : Fin n := ⟨j, hj⟩
        change R a b = true
        by_cases hab : R a b = true
        · exact hab
        have hab0 : R a b = false := by cases h : R a b <;> simp_all
        rcases sep a b hij hab0 with hpriv | hpriv
        · have hm : privateCard R a b ≤ laterDegree R a := by
            apply card_mono
            intro x _ hx
            have hax : R a x = true := (Bool.and_eq_true_iff.mp hx).1
            have hbx : R b x = false := by simpa using (Bool.and_eq_true_iff.mp hx).2
            have hlt : a.val < x.val := by
              change i < x.val
              by_cases hn : i < x.val
              · exact hn
              exfalso
              have hle : x.val ≤ i := by omega
              by_cases he : x.val = i
              · have hxa : x = a := Fin.ext he
                rw [hxa, loop] at hax
                contradiction
              · have hxi : x.val < i := by omega
                have hxj : x.val < j := by omega
                have hxb : R x b = true := ih' x.val hxi x.isLt hxj
                rw [sym b x, hxb] at hbx
                contradiction
            simp [hlt, hax]
          have hd := deg a
          omega
        · have hm : privateCard R b a ≤ laterDegree R b := by
            apply card_mono
            intro x _ hx
            have hbx : R b x = true := (Bool.and_eq_true_iff.mp hx).1
            have hax : R a x = false := by simpa using (Bool.and_eq_true_iff.mp hx).2
            have hlt : b.val < x.val := by
              change j < x.val
              by_cases hn : j < x.val
              · exact hn
              exfalso
              have hle : x.val ≤ j := by omega
              by_cases he : x.val = j
              · have hxb : x = b := Fin.ext he
                rw [hxb, loop] at hbx
                contradiction
              have hxj : x.val < j := by omega
              by_cases hei : x.val = i
              · have hxa : x = a := Fin.ext hei
                rw [hxa, sym b a, hab0] at hbx
                contradiction
              by_cases hxi : x.val < i
              · have hxa : R x a = true := ih i hij hi x.val x.isLt hxi
                rw [sym a x, hxa] at hax
                contradiction
              · have hix : i < x.val := by omega
                have hax1 : R a x = true := ih x.val hxj x.isLt i hi hix
                rw [hax1] at hax
                contradiction
            simp [hlt, hbx]
          have hd := deg b
          omega
  intro a b hab
  exact main b.val b.isLt a.val a.isLt hab

/-- Contrapositive: every ordering of a noncomplete graph with the
nonedge-separation property has a vertex with at least k later neighbors. -/
theorem ordered_lower_bound {n k : Nat} (R : Fin n → Fin n → Bool)
    (sym : ∀ a b, R a b = R b a) (loop : ∀ a, R a a = false)
    (sep : ∀ a b, a.val < b.val → R a b = false →
        k ≤ privateCard R a b ∨ k ≤ privateCard R b a)
    (gap : ∃ a b, a.val < b.val ∧ R a b = false) :
    ∃ a, k ≤ laterDegree R a := by
  classical
  by_cases h : ∃ a, k ≤ laterDegree R a
  · exact h
  exfalso
  have hd : ∀ a, laterDegree R a < k := by
    intro a
    by_cases hlt : laterDegree R a < k
    · exact hlt
    exact False.elim (h ⟨a, by omega⟩)
  obtain ⟨a,b,hab,hgap⟩ := gap
  have ht := ordered_complete R sym loop sep hd a b hab
  rw [hgap] at ht
  contradiction

#print axioms card_mono
#print axioms ordered_complete
#print axioms ordered_lower_bound
end PrivateDegeneracy120
