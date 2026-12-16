import Std.Tactic

theorem triangleDistinctRootEdges (q a b x y z : Nat)
    (hx : x = a ∨ x = b) (hy : y = a ∨ y = b)
    (h : (x+z)%q ≠ (y+z)%q) :
    (x = a ∧ y = b) ∨ (x = b ∧ y = a) := by
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
  · exact False.elim (h rfl)
  · exact Or.inl ⟨rfl,rfl⟩
  · exact Or.inr ⟨rfl,rfl⟩
  · exact False.elim (h rfl)

theorem triangleForbidsSum (q a b x y z w : Nat)
    (hx : x = a ∨ x = b) (hy : y = a ∨ y = b)
    (hz : z = a ∨ z = b)
    (hxy : (x+z)%q ≠ (y+z)%q)
    (hwx : w ≠ (x+z)%q) (hwy : w ≠ (y+z)%q) :
    w ≠ (a+b)%q := by
  rcases triangleDistinctRootEdges q a b x y z hx hy hxy with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · rcases hz with rfl | rfl
    · simpa [Nat.add_comm] using hwy
    · exact hwx
  · rcases hz with rfl | rfl
    · simpa [Nat.add_comm] using hwx
    · exact hwy

theorem triangleClosingChoice (q a b w : Nat)
    (h1 : (a+a)%q ≠ (a+b)%q)
    (h2 : (b+b)%q ≠ (a+b)%q)
    (h3 : (a+a)%q ≠ (b+b)%q)
    (hw : w ≠ (a+b)%q) :
    ∃ z, (z = a ∨ z = b) ∧ (a+z)%q ≠ (b+z)%q ∧
      w ≠ (a+z)%q ∧ w ≠ (b+z)%q := by
  by_cases h : w = (a+a)%q
  · refine ⟨b,Or.inr rfl,Ne.symm h2,hw,?_⟩
    simpa [h] using h3
  · refine ⟨a,Or.inl rfl,?_,h,?_⟩
    · simpa [Nat.add_comm] using h1
    · simpa [Nat.add_comm] using hw

theorem consecutivePalette (q : Nat) (hq : 3 ≤ q) :
    2%q ≠ 3%q ∧ 4%q ≠ 3%q ∧ 2%q ≠ 4%q := by
  rcases (show q=3 ∨ q=4 ∨ 5≤q by omega) with rfl | rfl | h
  · decide
  · decide
  · simp [Nat.mod_eq_of_lt (by omega : 2<q),Nat.mod_eq_of_lt (by omega : 3<q),Nat.mod_eq_of_lt (by omega : 4<q)]

theorem consecutivePorts (q w c : Nat) (hq : 0 < q) (hw : w < q) :
    ∃ t, t ≤ q-1 ∧ (c+(q-1)+t)%q = w := by
  let d := (c+(q-1))%q
  have hd : d < q := Nat.mod_lt _ hq
  refine ⟨(w+q-d)%q, ?_, ?_⟩
  · have := Nat.mod_lt (w+q-d) hq
    omega
  · rw [Nat.add_mod (c+(q-1)) ((w+q-d)%q) q]
    change (d+((w+q-d)%q)%q)%q=w
    rw [Nat.mod_mod]
    have he : d+(w+q-d)=w+q := by omega
    calc
      (d+(w+q-d)%q)%q = (d+(w+q-d))%q := by
        rw [Nat.add_mod d (w+q-d) q, Nat.mod_eq_of_lt hd]
      _ = w := by rw [he,Nat.add_mod_right,Nat.mod_eq_of_lt hw]

#print axioms triangleDistinctRootEdges
#print axioms triangleForbidsSum
#print axioms triangleClosingChoice
#print axioms consecutivePalette
#print axioms consecutivePorts
