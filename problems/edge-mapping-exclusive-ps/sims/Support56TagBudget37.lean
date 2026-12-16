import Std

/-- Aggregate tag-budget alternatives for the B=0 support-five/six frontier.
    D is the number of odd sites, S the number of odd supported saturated
    vertices, U the site tag sum, and V the saturated-support tag sum. -/
theorem support56TagBudget37 (n D S U V : Nat)
    (supportBound : n <= 6)
    (oddSiteBound : D <= 1)
    (oddSaturatedBound : S <= n)
    (oddTotal : 6 <= D + S)
    (siteMinimum : 8 + 2 * D <= U)
    (saturatedMinimum : 2 * n + 2 * S <= V)
    (totalTagBudget : U + V <= 32)
    (siteEven : Even U)
    (saturatedEven : Even V) :
    (D = 0 ∧ n = 6 ∧ S = 6 ∧ U = 8 ∧ V = 24) ∨
    (D = 1 ∧ n = 5 ∧ S = 5 ∧
      ((U = 10 ∧ V = 20) ∨ (U = 10 ∧ V = 22) ∨ (U = 12 ∧ V = 20))) ∨
    (D = 1 ∧ n = 6 ∧ S = 5 ∧ U = 10 ∧ V = 22) := by
  rcases siteEven with ⟨u, hu⟩
  rcases saturatedEven with ⟨v, hv⟩
  omega

#print axioms support56TagBudget37
