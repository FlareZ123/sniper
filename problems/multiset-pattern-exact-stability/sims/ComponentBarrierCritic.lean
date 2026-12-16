import Std
import Std.Tactic

/-!
Finite kernel-checked sublemmas for the independent review of
\`component-profile-barrier-agent95.md\`.
These formalize only the finite order/cardinality core, not the word
construction or its embedding analysis.
-/

theorem fin_strictMono_surjective_eq_id {n : Nat} (f : Fin n → Fin n)
    (hmono : ∀ {a b : Fin n}, a < b → f a < f b)
    (hsurj : Function.Surjective f) : f = id := by
  cases n with
  | zero =>
      funext x
      exact Fin.elim0 x
  | succ n =>
      funext x
      have hpoint : ∀ y : Fin (n + 1), ∀ z, z ≤ y → f z = z := by
        intro y
        induction y using Fin.induction with
        | zero =>
            intro z hle
            have hz0 : z = 0 := Fin.ext (by
              have hv := Fin.le_def.mp hle
              simpa using hv)
            subst z
            obtain ⟨w, hw⟩ := hsurj 0
            by_cases hw0 : w = 0
            · simpa [hw0] using hw
            · have hwpos : 0 < w := Fin.pos_iff_ne_zero.mpr hw0
              have hbad := hmono hwpos
              rw [hw] at hbad
              exact False.elim (Nat.not_lt_zero _ (Fin.lt_def.mp hbad))
        | succ y ih =>
            intro z hle
            have hzle : z.val ≤ (Fin.succ y).val := Fin.le_def.mp hle
            by_cases hzsmall : z.val ≤ y.val
            · have hle' : z ≤ y.castSucc := Fin.le_def.mpr (by simpa using hzsmall)
              exact ih z hle'
            · have hzeq : z = Fin.succ y := Fin.ext (by
                have hs : (Fin.succ y).val = y.val + 1 := by simp
                omega)
              subst z
              obtain ⟨w, hw⟩ := hsurj (Fin.succ y)
              by_cases hweq : w.val = (Fin.succ y).val
              · have hwid : w = Fin.succ y := Fin.ext hweq
                subst w
                exact hw
              · by_cases hwsmall : w.val ≤ y.val
                · have hwle : w ≤ y.castSucc := Fin.le_def.mpr (by simpa using hwsmall)
                  have hwid := ih w hwle
                  rw [hwid] at hw
                  have hv := congrArg Fin.val hw
                  simp at hv
                  omega
                · have hwgt : Fin.succ y < w := Fin.lt_def.mpr (by
                    have hs : (Fin.succ y).val = y.val + 1 := by simp
                    omega)
                  have hupper := hmono hwgt
                  rw [hw] at hupper
                  have hprev := ih y.castSucc (by simp)
                  have hlower := hmono (Fin.castSucc_lt_succ (i := y))
                  rw [hprev] at hlower
                  have hlo := Fin.lt_def.mp hlower
                  have hhi := Fin.lt_def.mp hupper
                  simp at hlo hhi
                  omega
      have hx := hpoint x x (by simp)
      simpa using hx

theorem selected_clone_count_at_least_component
    {c u s t : Nat}
    (hlabels : c + u = s + t)
    (hnonclone : t ≤ u) : c ≤ s := by
  omega

theorem selected_clone_count_exact
    {c u s t : Nat}
    (hlabels : c + u = s + t)
    (hnonclone : t ≤ u)
    (hcloneCap : s ≤ c) : s = c ∧ t = u := by
  omega

#print axioms fin_strictMono_surjective_eq_id
#print axioms selected_clone_count_at_least_component
#print axioms selected_clone_count_exact
