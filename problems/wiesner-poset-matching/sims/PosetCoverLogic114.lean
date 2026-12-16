import Std
namespace PosetCoverLogic114

def Sub (x z : Nat) : Prop := ∀ i, x.testBit i = true → z.testBit i = true

def clear (z i : Nat) : Nat := z ^^^ (1 <<< i)

theorem sub_iff (x z : Nat) : Sub x z ↔ x &&& z = x := by
  constructor
  · intro h
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_and]
    cases hx : x.testBit i
    · simp
    · simp [h i hx]
  · intro h i hx
    have hb := congrArg (fun y : Nat => y.testBit i) h
    simpa [Nat.testBit_and,hx] using hb

theorem clear_bit (z i j : Nat) : (clear z i).testBit j = (z.testBit j ^^ decide (i=j)) := by
  rw [clear, Nat.testBit_xor, Nat.shiftLeft_eq, Nat.one_mul, Nat.testBit_two_pow]

theorem clear_sub (z i : Nat) (hi : z.testBit i = true) : Sub (clear z i) z := by
  intro j hj
  rw [clear_bit] at hj
  by_cases h : i=j
  · subst j; simp [hi] at hj
  · simpa [h] using hj

theorem sub_clear (x z i : Nat) (hx : Sub x z) (hi : x.testBit i = false) : Sub x (clear z i) := by
  intro j hj
  have hn : i ≠ j := by intro h; subst j; simp [hi] at hj
  simp [clear_bit,hn,hx j hj]

theorem clear_ne (z i : Nat) : clear z i ≠ z := by
  intro h
  have hb := congrArg (fun y : Nat => y.testBit i) h
  rw [clear_bit] at hb
  cases hz : z.testBit i <;> simp [hz] at hb

def Minimal (u : Nat → Bool) (x z : Nat) : Prop :=
  Sub x z ∧ u z = true ∧ ∀ w, Sub x w → Sub w z → u w = true → w = z

theorem deletion_iff (u : Nat → Bool) (x z : Nat)
    (mono : ∀ a b, Sub a b → u a = true → u b = true) :
    Minimal u x z ↔ Sub x z ∧ u z = true ∧
      ∀ i, z.testBit i = true → x.testBit i = false → u (clear z i) = false := by
  constructor
  · rintro ⟨hx,hz,hm⟩
    refine ⟨hx,hz,?_⟩
    intro i hi hxi
    cases hu : u (clear z i)
    · rfl
    · exact False.elim (clear_ne z i (hm _ (sub_clear x z i hx hxi) (clear_sub z i hi) hu))
  · rintro ⟨hx,hz,hd⟩
    refine ⟨hx,hz,?_⟩
    intro w hxw hwz huw
    by_cases hn : w = z
    · exact hn
    exfalso
    obtain ⟨i,hi⟩ := Nat.exists_testBit_ne_of_ne hn
    have hwi : w.testBit i = false := by
      cases h : w.testBit i
      · rfl
      · exact False.elim (hi (h.trans (hwz i h).symm))
    have hzi : z.testBit i = true := by cases h : z.testBit i <;> simp_all
    have hxi : x.testBit i = false := by
      cases h : x.testBit i
      · rfl
      · have := hxw i h; simp [hwi] at this
    have hu := mono w (clear z i) (sub_clear w z i hwz hwi) huw
    rw [hd i hzi hxi] at hu
    contradiction

-- A cover counts each selected vertex only on its own side.
def choose (L : List Nat) (p : Nat × Nat) : Sum Nat Nat :=
  if p.1 ∈ L then .inl p.1 else .inr p.2

theorem matching_bound (es : List (Nat × Nat)) (L R : List Nat)
    (hx : (es.map Prod.fst).Nodup) (hy : (es.map Prod.snd).Nodup)
    (hc : ∀ p ∈ es, p.1 ∈ L ∨ p.2 ∈ R) : es.length ≤ L.length + R.length := by
  have hp := List.pairwise_map.mp hx
  have hq := List.pairwise_map.mp hy
  have hboth : es.Pairwise (fun a b => a.1 ≠ b.1 ∧ a.2 ≠ b.2) := hp.and hq
  have hn : (es.map (choose L)).Nodup := by
    apply List.pairwise_map.mpr
    apply hboth.imp
    intro a b hab
    unfold choose
    split <;> split <;> simp_all
  have hs : es.map (choose L) ⊆ (L.map Sum.inl ++ R.map Sum.inr) := by
    intro u hu
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hu
    have h := hc p hp
    unfold choose
    split <;> simp_all
  simpa using hn.length_le_of_subset hs

#print axioms sub_iff
#print axioms deletion_iff
#print axioms matching_bound
end PosetCoverLogic114
