import Std

namespace AbelianComposition71

def NoAdjHigh : List Bool -> Prop
  | [] => True
  | [_] => True
  | a :: b :: xs => (a = false \/ b = false) /\ NoAdjHigh (b :: xs)

theorem high_count_bound_aux : ∀ n (w : List Bool), w.length = n ->
    NoAdjHigh w -> w.head? = some false -> w.getLast? = some false ->
    2 * w.count true + 1 <= w.length := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro w hlen hsep hfirst hlast
    cases w with
    | nil => simp at hfirst
    | cons a xs =>
      have ha : a = false := by simpa using hfirst
      subst a
      cases xs with
      | nil => simp
      | cons b ys =>
        by_cases hb : b = false
        · subst b
          have hsep' : NoAdjHigh (false :: ys) := by
            simpa [NoAdjHigh] using hsep
          have hfirst' : (false :: ys).head? = some false := rfl
          have hlast' : (false :: ys).getLast? = some false := by simpa using hlast
          have hge : 2 ≤ n := by simp at hlen; omega
          have hlen' : (false :: ys).length = n - 1 := by simp at hlen ⊢; omega
          have hlt : n - 1 < n := by omega
          have h := ih (n - 1) hlt (false :: ys) hlen' hsep' hfirst' hlast'
          have hc : (false :: false :: ys).count true = (false :: ys).count true := by simp
          have hl : (false :: false :: ys).length = (false :: ys).length + 1 := by simp
          rw [hc, hl]
          omega
        · have hb' : b = true := by cases b <;> simp_all
          subst b
          have hsep2 : NoAdjHigh (true :: ys) := by
            simpa [NoAdjHigh] using hsep
          cases ys with
          | nil => simp at hlast
          | cons c zs =>
            have hsep3 : (true = false \/ c = false) /\ NoAdjHigh (c :: zs) := by
              simpa [NoAdjHigh] using hsep2
            have hc : c = false := hsep3.1.resolve_left (by decide)
            subst c
            have hsep' : NoAdjHigh (false :: zs) := by simpa using hsep3.2
            have hfirst' : (false :: zs).head? = some false := rfl
            have hlast' : (false :: zs).getLast? = some false := by simpa using hlast
            have hge : 3 ≤ n := by simp at hlen; omega
            have hlen' : (false :: zs).length = n - 2 := by simp at hlen ⊢; omega
            have hlt : n - 2 < n := by omega
            have h := ih (n - 2) hlt (false :: zs) hlen' hsep' hfirst' hlast'
            have hc' : (false :: true :: false :: zs).count true = (false :: zs).count true + 1 := by simp
            have hl' : (false :: true :: false :: zs).length = (false :: zs).length + 2 := by simp
            rw [hc', hl']
            omega

theorem high_count_bound (w : List Bool) (hsep : NoAdjHigh w)
    (hfirst : w.head? = some false) (hlast : w.getLast? = some false) :
    2 * w.count true + 1 <= w.length :=
  high_count_bound_aux w.length w rfl hsep hfirst hlast

theorem high_count_budget (T : Nat) (w : List Bool) (hsep : NoAdjHigh w)
    (hfirst : w.head? = some false) (hlast : w.getLast? = some false)
    (hlen : w.length <= 2 * T) : w.count true <= T - 1 := by
  have h := high_count_bound w hsep hfirst hlast
  omega

end AbelianComposition71

namespace AbelianComposition71.Projection

universe u v w

variable {A : Type u} {B : Type v}

def Square {X : Type w} (word : List X) : Prop :=
  ∃ l t u r : List X, t ≠ [] ∧ t.Perm u ∧ word = l ++ t ++ u ++ r

def highMap : Sum A B → Option B
  | .inl _ => none
  | .inr b => some b

def highProj (word : List (Sum A B)) : List B := word.filterMap highMap

def LowSquareFree (word : List (Sum A B)) : Prop :=
  ∀ l t u r, word = l ++ t ++ u ++ r → t ≠ [] → t.Perm u →
    highProj (t ++ u) = [] → False

theorem no_square_of_projection_safety (word : List (Sum A B))
    (hlow : LowSquareFree word) (hhigh : ¬ Square (highProj word)) :
    ¬ Square word := by
  intro hs
  obtain ⟨l,t,u,r,ht,hperm,he⟩ := hs
  by_cases hlowOnly : highProj (t ++ u) = []
  · exact hlow l t u r he ht hperm hlowOnly
  · have hpermHigh : (highProj t).Perm (highProj u) :=
      List.Perm.filterMap highMap hperm
    have htHigh : highProj t ≠ [] := by
      intro hnil
      have huNil : highProj u = [] := by
        have hh := hpermHigh.length_eq
        simp [hnil] at hh
        exact List.eq_nil_of_length_eq_zero hh.symm
      have hsum : highProj (t ++ u) = highProj t ++ highProj u := by
        simp [highProj, List.filterMap_append]
      apply hlowOnly
      rw [hsum, hnil, huNil]
      rfl
    have hhighSq : Square (highProj word) := by
      refine ⟨highProj l, highProj t, highProj u, highProj r, htHigh, hpermHigh, ?_⟩
      simp [highProj, List.filterMap_append, he, List.append_assoc]
    exact hhigh hhighSq

end AbelianComposition71.Projection

#print axioms AbelianComposition71.high_count_bound
#print axioms AbelianComposition71.high_count_budget
#print axioms AbelianComposition71.Projection.no_square_of_projection_safety
