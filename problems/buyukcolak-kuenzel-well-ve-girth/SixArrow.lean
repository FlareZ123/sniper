import Std

abbrev V := Fin 3 × Bool

def partner (v : V) : V := (v.1, !v.2)

@[simp] theorem partner_partner (v : V) : partner (partner v) = v := by
  rcases v with ⟨g,b⟩
  cases b <;> rfl

-- The two members of a group are a vertex and its partner.
theorem group_cases (u v : V) (h : u.1 = v.1) : u = v ∨ u = partner v := by
  rcases u with ⟨i,a⟩
  rcases v with ⟨j,b⟩
  dsimp at h
  subst j
  cases a <;> cases b <;> simp [partner]

theorem third_group (i j : Fin 3) (h : i ≠ j) : ∃ k : Fin 3, k ≠ i ∧ k ≠ j := by
  have hi := i.isLt
  have hj := j.isLt
  have hval : i.val ≠ j.val := by
    intro eq
    apply h
    exact Fin.ext eq
  let k : Fin 3 := ⟨3-i.val-j.val, by omega⟩
  refine ⟨k, ?_, ?_⟩
  · intro eq
    have := congrArg Fin.val eq
    dsimp [k] at this
    omega
  · intro eq
    have := congrArg Fin.val eq
    dsimp [k] at this
    omega

theorem six_arrow_impossible (A : V → V)
    (cross : ∀ u, (A u).1 ≠ u.1)
    (back : ∀ u, A (partner (A u)) = u) : False := by
  let u : V := (0, false)
  let v : V := A u
  have uv : v.1 ≠ u.1 := cross u
  have hvp : A (partner v) = u := back u
  have hup : A (partner u) = partner v := by
    simpa [hvp] using back (partner v)
  have hv : A v = partner u := by
    simpa [hup] using back (partner u)
  obtain ⟨g, gu, gv⟩ := third_group u.1 v.1 (Ne.symm uv)
  let t : V := (g,false)
  have tc : (A t).1 ≠ g := cross t
  have group : (A t).1 = u.1 ∨ (A t).1 = v.1 := by
    have hu := u.1.isLt
    have hv := v.1.isLt
    have hg := g.isLt
    have ha := (A t).1.isLt
    have h1 : g.val ≠ u.1.val := fun e => gu (Fin.ext e)
    have h2 : g.val ≠ v.1.val := fun e => gv (Fin.ext e)
    have h3 : v.1.val ≠ u.1.val := fun e => uv (Fin.ext e)
    have h4 : (A t).1.val ≠ g.val := fun e => tc (Fin.ext e)
    by_cases h5 : (A t).1.val = u.1.val
    · exact Or.inl (Fin.ext h5)
    · exact Or.inr (Fin.ext (by omega))
  have ht := back t
  rcases group with h | h
  · rcases group_cases (A t) u h with h | h
    · rw [h, hup] at ht
      exact gv (congrArg Prod.fst ht).symm
    · rw [h, partner_partner] at ht
      have huv : A u = v := rfl
      rw [huv] at ht
      exact gv (congrArg Prod.fst ht).symm
  · rcases group_cases (A t) v h with h | h
    · rw [h, hvp] at ht
      exact gu (congrArg Prod.fst ht).symm
    · rw [h, partner_partner, hv] at ht
      exact gu (congrArg Prod.fst ht).symm

#print axioms six_arrow_impossible
