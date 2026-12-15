import MeetPairsCode31
set_option autoImplicit false
namespace DavenportExact42
open MeetPairs79

theorem add_neg (x : MeetPairs79.V) : MeetPairs79.add x (MeetPairs79.neg x) = MeetPairs79.zero :=
  (MeetPairs79.add_eq_zero x (MeetPairs79.neg x)).2 rfl

theorem add_sum_neg (x z : MeetPairs79.V) :
    MeetPairs79.add (MeetPairs79.add x z) (MeetPairs79.neg x) = z := by
  calc
    MeetPairs79.add (MeetPairs79.add x z) (MeetPairs79.neg x) =
        MeetPairs79.add x (MeetPairs79.add z (MeetPairs79.neg x)) := by rw [MeetPairs79.add_assoc]
    _ = MeetPairs79.add x (MeetPairs79.add (MeetPairs79.neg x) z) := by
      rw [MeetPairs79.add_comm z (MeetPairs79.neg x)]
    _ = MeetPairs79.add (MeetPairs79.add x (MeetPairs79.neg x)) z := by
      rw [← MeetPairs79.add_assoc]
    _ = z := by rw [add_neg, MeetPairs79.zero_add]

theorem add_conjugate (x y : MeetPairs79.V) :
    MeetPairs79.add x (MeetPairs79.add y (MeetPairs79.neg x)) = y := by
  calc
    MeetPairs79.add x (MeetPairs79.add y (MeetPairs79.neg x)) =
        MeetPairs79.add (MeetPairs79.add x y) (MeetPairs79.neg x) := by
      rw [← MeetPairs79.add_assoc]
    _ = MeetPairs79.add (MeetPairs79.add y x) (MeetPairs79.neg x) := by
      rw [MeetPairs79.add_comm x y]
    _ = MeetPairs79.add y (MeetPairs79.add x (MeetPairs79.neg x)) := by
      rw [MeetPairs79.add_assoc]
    _ = y := by rw [add_neg, MeetPairs79.add_zero]

def BadFor (F : MeetPairs79.V → Prop) (x z : MeetPairs79.V) : Prop :=
  (∃ y, F y ∧ z = MeetPairs79.add y (MeetPairs79.neg x)) ∨
  (x ≠ MeetPairs79.zero ∧ z = MeetPairs79.neg x)

theorem badFor_iff (F : MeetPairs79.V → Prop) (x z : MeetPairs79.V) :
    BadFor F x z ↔
      F (MeetPairs79.add x z) ∨
        (x ≠ MeetPairs79.zero ∧ MeetPairs79.add x z = MeetPairs79.zero) := by
  constructor
  · intro h
    rcases h with ⟨y,hy,hz⟩ | ⟨hx,hz⟩
    · left
      rw [hz]
      exact (add_conjugate x y).symm ▸ hy
    · right
      exact ⟨hx, by rw [hz, add_neg]⟩
  · intro h
    rcases h with hy | ⟨hx,hz⟩
    · left
      exact ⟨MeetPairs79.add x z, hy, (add_sum_neg x z).symm⟩
    · right
      exact ⟨hx, (MeetPairs79.add_eq_zero x z).1 hz⟩

theorem crossGood_iff_noBad (l r : List MeetPairs79.V) (F : MeetPairs79.V → Prop) :
    MeetPairs79.CrossGood l r F ↔
      ∀ x z, x ∈ MeetPairs79.sums l → z ∈ MeetPairs79.sums r → ¬ BadFor F x z := by
  constructor
  · intro h x z hx hz hb
    have hb' := (badFor_iff F x z).1 hb
    rcases hb' with hf | ⟨hx0,hzero⟩
    · exact (h x z hx hz).1 hf
    · exact (h x z hx hz).2 hx0 hzero
  · intro h x z hx hz
    constructor
    · intro hf
      exact h x z hx hz ((badFor_iff F x z).2 (Or.inl hf))
    · intro hx0 hz0
      exact h x z hx hz ((badFor_iff F x z).2 (Or.inr ⟨hx0,hz0⟩))

def badCodeSet (forbidden : List MeetPairs79.V) (x : MeetPairs79.V) : List MeetPairs79.V :=
  forbidden.map (fun y => MeetPairs79.add y (MeetPairs79.neg x)) ++
    (if x = MeetPairs79.zero then [] else [MeetPairs79.neg x])

theorem badCodeSet_mem_iff (forbidden : List MeetPairs79.V) (x z : MeetPairs79.V) :
    z ∈ badCodeSet forbidden x ↔ BadFor (fun y => y ∈ forbidden) x z := by
  simp [badCodeSet, BadFor, eq_comm]

def badCodeBitset (forbidden : List MeetPairs79.V) (x : MeetPairs79.V) : Fin 625 → Bool :=
  fun i => decide (i.val ∈ (badCodeSet forbidden x).map meetCode)

def bitsetIntersects (a b : Fin 625 → Bool) : Prop :=
  ∃ i, a i = true ∧ b i = true

theorem badCodeBitset_spec (forbidden : List MeetPairs79.V) (x : MeetPairs79.V)
    (i : Fin 625) :
    badCodeBitset forbidden x i = true ↔
      ∃ z, z ∈ badCodeSet forbidden x ∧ meetCode z = i.val := by
  simp [badCodeBitset, List.mem_map]

theorem badCodeBitset_inter_iff (forbidden : List MeetPairs79.V)
    (x : MeetPairs79.V) (r : List MeetPairs79.V) :
    bitsetIntersects (badCodeBitset forbidden x) (codeSumsBitset r) ↔
      ∃ z, z ∈ badCodeSet forbidden x ∧ z ∈ MeetPairs79.sums r := by
  constructor
  · rintro ⟨i, hi, hr⟩
    obtain ⟨y, hy, hyi⟩ := (badCodeBitset_spec forbidden x i).1 hi
    obtain ⟨z, hz, hzi⟩ := (codeSumsBitset_spec r i).1 hr
    have hEq : meetCode y = meetCode z := hyi.trans hzi.symm
    have : y = z := meetCode_injective hEq
    exact ⟨z, by simpa [this] using hy, hz⟩
  · rintro ⟨z, hz, hr⟩
    let i : Fin 625 := ⟨meetCode z, meetCode_lt z⟩
    refine ⟨i, (badCodeBitset_spec forbidden x i).2 ?_, (codeSumsBitset_spec r i).2 ?_⟩
    · exact ⟨z, hz, rfl⟩
    · exact ⟨z, hr, rfl⟩

theorem crossGood_iff_disjoint_badBitsets (l r : List MeetPairs79.V)
    (forbidden : List MeetPairs79.V) :
    MeetPairs79.CrossGood l r (fun y => y ∈ forbidden) ↔
      ∀ x, x ∈ MeetPairs79.sums l →
        ¬ bitsetIntersects (badCodeBitset forbidden x) (codeSumsBitset r) := by
  rw [crossGood_iff_noBad]
  constructor
  · intro h x hx hi
    obtain ⟨z, hzBad, hzRight⟩ := (badCodeBitset_inter_iff forbidden x r).1 hi
    exact h x z hx hzRight ((badCodeSet_mem_iff forbidden x z).1 hzBad)
  · intro h x z hx hz hbad
    apply h x hx
    exact (badCodeBitset_inter_iff forbidden x r).2
      ⟨z, (badCodeSet_mem_iff forbidden x z).2 hbad, hz⟩

theorem mem_nonempty_append_singleton (l : List MeetPairs79.V)
    (a z : MeetPairs79.V) :
    z ∈ MeetPairs79.nonemptySums (l ++ [a]) ↔
      z ∈ MeetPairs79.nonemptySums l ∨
        ∃ x, x ∈ MeetPairs79.sums l ∧ MeetPairs79.add x a = z := by
  rw [MeetPairs79.mem_nonempty_append]
  constructor
  · rintro (⟨x,y,hx,hy,hxy⟩ | ⟨x,y,hx,hy,hxy⟩)
    · have hy' : y=MeetPairs79.zero ∨ y=MeetPairs79.add a MeetPairs79.zero := by
        simpa [MeetPairs79.sums, MeetPairs79.zero] using hy
      rcases hy' with hy0 | hya
      · subst y
        left
        have hxz : x=z := by simpa [MeetPairs79.add_zero] using hxy
        simpa [hxz] using hx
      · subst y
        right
        exact ⟨x, MeetPairs79.nonempty_mem_sums hx, by simpa [MeetPairs79.add_zero] using hxy⟩
    · have hy' : y=MeetPairs79.add a MeetPairs79.zero := by
        simpa [MeetPairs79.nonemptySums, MeetPairs79.sums, MeetPairs79.zero] using hy
      subst y
      right
      exact ⟨x,hx,by simpa [MeetPairs79.add_zero] using hxy⟩
  · rintro (hz | ⟨x,hx,hxz⟩)
    · exact Or.inl ⟨z,MeetPairs79.zero,hz,by simp [MeetPairs79.sums,MeetPairs79.zero],MeetPairs79.add_zero z⟩
    · exact Or.inr ⟨x,MeetPairs79.add a MeetPairs79.zero,hx,by simp [MeetPairs79.nonemptySums,MeetPairs79.sums,MeetPairs79.zero],by simpa [MeetPairs79.add_zero] using hxz⟩

theorem halfGood_append_singleton_iff (l : List MeetPairs79.V)
    (a : MeetPairs79.V) (F : MeetPairs79.V → Prop) (S : MeetPairs79.V) :
    MeetPairs79.HalfGood (l ++ [a]) F S ↔
      MeetPairs79.HalfGood l F S ∧
        (∀ x, x ∈ MeetPairs79.sums l →
          MeetPairs79.add x a ≠ MeetPairs79.zero ∧
          MeetPairs79.add x a ≠ S ∧ ¬ F (MeetPairs79.add x a)) := by
  constructor
  · intro h
    constructor
    · intro x hx
      exact h x ((mem_nonempty_append_singleton l a x).2 (Or.inl hx))
    · intro x hx
      exact h (MeetPairs79.add x a)
        ((mem_nonempty_append_singleton l a (MeetPairs79.add x a)).2
          (Or.inr ⟨x,hx,rfl⟩))
  · rintro ⟨hOld,hExtend⟩ x hx
    rcases (mem_nonempty_append_singleton l a x).1 hx with h | ⟨y,hy,hEq⟩
    · exact hOld x h
    · rw [← hEq]
      exact hExtend y hy

#print axioms add_sum_neg
#print axioms add_conjugate
#print axioms badFor_iff
#print axioms crossGood_iff_noBad
#print axioms badCodeSet_mem_iff
#print axioms badCodeBitset_inter_iff
#print axioms crossGood_iff_disjoint_badBitsets
#print axioms mem_nonempty_append_singleton
#print axioms halfGood_append_singleton_iff
end DavenportExact42
