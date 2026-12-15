import TerminalBridge42

open DavenportExact42

namespace DavenportQuotientBridge31

/-- The nontrivial forbidden targets contributed by proper binary-zero
    sublists of the singleton part. -/
def PairBadVec (ps ys : List CRTVec) (x : Vec 5) : Prop :=
  ∃ v : List CRTVec, v.Sublist ys ∧ v ≠ [] ∧ v ≠ ys ∧
    zeroSum (v.map Prod.fst) ∧
    (x = neg5 (oddSum v) ∨ x = add5 (oddSum ps) (oddSum v))

/-- Every nonempty sublist avoids zero and the proper-pair forbidden targets. -/
def FullGoodCRT (ps ys : List CRTVec) : Prop :=
  ∀ u : List CRTVec, u.Sublist ps → u ≠ [] →
    oddSum u ≠ zero5 ∧ ¬ PairBadVec ps ys (oddSum u)

theorem oddSum_append (xs ys : List CRTVec) :
    oddSum (xs ++ ys) = add5 (oddSum xs) (oddSum ys) := by
  funext k
  apply Fin.ext
  simp [oddSum, blockSum, coordSum, add5, List.map_append,
    List.sum_append, Nat.add_mod]

theorem add5_assoc (x y z : Vec 5) :
    add5 (add5 x y) z = add5 x (add5 y z) := by
  funext k
  apply Fin.ext
  simp [add5]
  omega

theorem add5_comm (x y : Vec 5) : add5 x y = add5 y x := by
  funext k
  apply Fin.ext
  simp [add5]
  omega

theorem add5_zero (x : Vec 5) : add5 x zero5 = x := by
  funext k
  apply Fin.ext
  simp [add5, zero5]

theorem add5_zero_left (x : Vec 5) : add5 zero5 x = x := by
  rw [add5_comm, add5_zero]

theorem add5_neg (x : Vec 5) : add5 x (neg5 x) = zero5 := by
  funext k
  apply Fin.ext
  simp [add5, neg5, zero5]
  omega

theorem add5_cancel_left {x y z : Vec 5}
    (h : add5 x y = add5 x z) : y = z := by
  funext k
  apply Fin.ext
  have hk := congrArg (fun v : Vec 5 => (v k).val) h
  simp [add5] at hk ⊢
  omega

/-- A sublist of a list ending in one distinguished element either omits
    that occurrence, or consists of a sublist of the prefix followed by it.
    This is positional, so repeated values cause no ambiguity. -/
theorem sublist_split_last {α : Type} (pref : List α) (a : α)
    (u : List α) (h : u.Sublist (pref ++ [a])) :
    u.Sublist pref ∨ ∃ u₁ : List α, u = u₁ ++ [a] ∧ u₁.Sublist pref := by
  obtain ⟨u₁, u₂, hu, h₁, h₂⟩ := List.sublist_append_iff.mp h
  have h₂' : u₂ = [] ∨ u₂ = [a] := by
    cases u₂ with
    | nil => exact Or.inl rfl
    | cons b bs =>
        have hlen := h₂.length_le
        simp only [List.length_cons] at hlen
        cases bs with
        | nil =>
            have hmem : b ∈ [a] := h₂.subset (by simp)
            simp at hmem
            subst b
            exact Or.inr rfl
        | cons c cs => simp at hlen
  rcases h₂' with hnil | hlast
  · left
    simpa [hu, hnil] using h₁
  · right
    exact ⟨u₁, by simp [hu, hlast], h₁⟩

theorem pairBad_flip (ps ys : List CRTVec) (x w : Vec 5)
    (hs : oddSum ps = add5 x w)
    (hb : PairBadVec ps ys x) :
    PairBadVec ps ys w := by
  rcases hb with ⟨v, hv, hne, hproper, hbin, hx | hx⟩
  · refine ⟨v, hv, hne, hproper, hbin, Or.inr ?_⟩
    have hc :
        add5 (neg5 (oddSum v)) w =
          add5 (neg5 (oddSum v)) (add5 (oddSum ps) (oddSum v)) := by
      calc
        add5 (neg5 (oddSum v)) w = oddSum ps := by
          simpa [hx] using hs.symm
        _ = add5 (neg5 (oddSum v)) (add5 (oddSum ps) (oddSum v)) := by
          simp [add5_assoc, add5_comm, add5_neg, add5_zero, add5_zero_left]
    exact add5_cancel_left hc
  · refine ⟨v, hv, hne, hproper, hbin, Or.inl ?_⟩
    have hz : add5 (oddSum v) w = zero5 := by
      apply add5_cancel_left (x := oddSum ps)
      calc
        add5 (oddSum ps) (add5 (oddSum v) w) = oddSum ps := by
          simpa [hx, add5_assoc] using hs.symm
        _ = add5 (oddSum ps) zero5 := (add5_zero _).symm
    exact add5_cancel_left (hz.trans (add5_neg _).symm)

/-- A safe prefix, together with a nonzero full sum and exclusion of the
    full forbidden-target case, forces FullGood for the entire 13-term list. -/
theorem safePrefix_to_fullGood (pref : List CRTVec) (a : CRTVec)
    (ys : List CRTVec)
    (hSafe : SafePrefix (pref ++ [a]) ys pref)
    (hSNe : oddSum (pref ++ [a]) ≠ zero5)
    (hFull : ¬ PairBadVec (pref ++ [a]) ys (oddSum (pref ++ [a]))) :
    FullGoodCRT (pref ++ [a]) ys := by
  intro s hs hne
  obtain hleft | ⟨u, heq, hu⟩ := sublist_split_last pref a s hs
  · have hnot := hSafe s hleft hne
    constructor
    · intro hz
      exact hnot (Or.inl hz)
    · intro hb
      exact hnot (Or.inr (Or.inr hb))
  · obtain ⟨w, hw, hlen, hSumPref, _⟩ := oddSum_complement hu
    have hSumFull :
        oddSum (pref ++ [a]) = add5 (oddSum s) (oddSum w) := by
      rw [heq]
      calc
        oddSum (pref ++ [a]) = add5 (oddSum pref) (oddSum [a]) :=
          oddSum_append pref [a]
        _ = add5 (add5 (oddSum u) (oddSum w)) (oddSum [a]) := by
          rw [hSumPref]
        _ = add5 (add5 (oddSum u) (oddSum [a])) (oddSum w) := by
          calc
            add5 (add5 (oddSum u) (oddSum w)) (oddSum [a]) =
                add5 (oddSum u) (add5 (oddSum w) (oddSum [a])) :=
              add5_assoc _ _ _
            _ = add5 (oddSum u) (add5 (oddSum [a]) (oddSum w)) := by
              rw [add5_comm (oddSum w) (oddSum [a])]
            _ = add5 (add5 (oddSum u) (oddSum [a])) (oddSum w) :=
              (add5_assoc _ _ _).symm
        _ = add5 (oddSum (u ++ [a])) (oddSum w) := by
          rw [oddSum_append]
    by_cases hw0 : w = []
    · have huEq : u = pref := hu.eq_of_length (by simp [hw0] at hlen; omega)
      subst u
      subst s
      exact ⟨hSNe, hFull⟩
    · have hnot := hSafe w hw hw0
      constructor
      · intro hz
        have ht : oddSum w = oddSum (pref ++ [a]) := by
          calc
            oddSum w = add5 zero5 (oddSum w) := (add5_zero_left _).symm
            _ = oddSum (pref ++ [a]) := by
              rw [hSumFull, hz, add5_zero_left]
        exact hnot (Or.inr (Or.inl ht))
      · intro hb
        exact hnot (Or.inr (Or.inr (pairBad_flip _ _ _ _ hSumFull hb)))

end DavenportQuotientBridge31
