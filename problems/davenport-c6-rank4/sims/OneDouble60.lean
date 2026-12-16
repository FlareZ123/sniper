import Std

namespace OneDouble60

/-- The two-by-two inverse-matrix obstruction, over the actual field F_5.
`r` is M^{-1}(1,1), and the last two equations say J r = t r. -/
theorem scalar_forces_swap :
    ∀ x z t r0 r1 : Fin 5,
      x + z + t = 1 →
      x*r0 + t*r1 = 1 → t*r0 + z*r1 = 1 →
      r1 = t*r0 → r0 = t*r1 →
      x = 0 ∧ z = 0 ∧ t = 1 := by
  decide

/-- Exact reduced scalar system, including the nonzero common pair covector
    forced by the within-row good triples. -/
theorem scalar_obstruction :
    ∀ x z t r0 r1 : Fin 5,
      x + z + t = 1 →
      x*r0 + t*r1 = 1 → t*r0 + z*r1 = 1 →
      r1 = t*r0 → r0 = t*r1 →
      ((1-(z+t) ≠ 0) ∨ (1-(x+t) ≠ 0)) → False := by
  intro x z t r0 r1 hs h0 h1 hj0 hj1 hn
  obtain ⟨hx,hz,ht⟩ := scalar_forces_swap x z t r0 r1 hs h0 h1 hj0 hj1
  subst x; subst z; subst t
  exact hn.elim (fun h => h (by decide)) (fun h => h (by decide))

/-- If a two-by-two change of basis is invertible, and each nonradical
    old difference can occur in at most one new difference, there is a
    common choice of diagonal/antidiagonal alignment. Zero radical flags
    allow a completely arbitrary column in a radical direction. -/
theorem alignment :
    ∀ a b c d : Fin 5, ∀ np nq : Bool,
      a*d ≠ b*c →
      (np = true → a = 0 ∨ c = 0) →
      (nq = true → b = 0 ∨ d = 0) →
      ((np = true → c = 0) ∧ (nq = true → b = 0)) ∨
      ((np = true → a = 0) ∧ (nq = true → d = 0)) := by
  decide

/-- In the proportional-covector case, evaluating the common pair covector
    on the second basis forces the proportionality to be one. -/
theorem proportional_forces_one :
    ∀ l li : Fin 5, l*li = 1 → (1-l)*li = 1-li → l = 1 := by
  decide

#print axioms scalar_forces_swap
#print axioms scalar_obstruction
#print axioms alignment
#print axioms proportional_forces_one
end OneDouble60
