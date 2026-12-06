import Std

namespace PaletteReservoir32

def a (i : Fin 8) : Int := match i.val with
  | 0 => 0 | 1 => 0 | 2 => 1 | 3 => 1
  | 4 => 2 | 5 => 2 | 6 => 3 | _ => 1

def b (i : Fin 8) : Int := match i.val with
  | 0 => 2 | 1 => 1 | 2 => 2 | 3 => 1
  | 4 => 0 | 5 => 1 | 6 => 0 | _ => 3

def parity (i : Fin 8) : Int := if i.val < 4 then 0 else 1

def hit (c j : Fin 3) : Int := if c = j then 1 else 0

def cnt (c z j : Fin 3) : Int := hit c j + hit z j

-- A common divisor of all profile differences divides the two selected
-- coordinates and the difference of total degrees.
def Safe (x y total : Int) : Prop :=
  ∀ p : Int, 1 < p → ¬ (p ∣ x ∧ p ∣ y ∧ p ∣ total)

theorem libraryFacts : ∀ i j : Fin 8, i ≠ j →
    ((a i - a j).natAbs ≤ 3 ∧ (b i - b j).natAbs ≤ 3) ∧
    (a i ≠ a j ∨ b i ≠ b j) ∧
    ((a i-a j)%3 ≠ 0 ∨ (b i-b j)%3 ≠ 0) ∧
    (parity i = parity j → ((a i-a j)%2 ≠ 0 ∨ (b i-b j)%2 ≠ 0)) := by decide

theorem capacities : ∀ i : Fin 8,
    0 ≤ a i ∧ 0 ≤ b i ∧ a i+b i ≤ 3+parity i := by decide

theorem parityBits : ∀ i : Fin 8, parity i = 0 ∨ parity i = 1 := by decide

theorem boundDivisor (p x : Int) (_hp : 0 < p) (hx : x ≠ 0) (hd : p ∣ x) :
    p ≤ (x.natAbs : Int) := by
  have hpos : 0 < (x.natAbs : Int) := by
    have := Int.natAbs_pos.mpr hx
    omega
  exact Int.le_of_dvd hpos (Int.dvd_natAbs.mpr hd)

theorem coreSafe (i j : Fin 8) (di dj : Int)
    (hi : di % 2 = parity i) (hj : dj % 2 = parity j) (hne : i ≠ j) :
    Safe (a i-a j) (b i-b j) (di-dj) := by
  intro p hp h
  obtain ⟨hx,hy,hd⟩ := h
  obtain ⟨⟨bx,byy⟩,hne',h3,h2⟩ := libraryFacts i j hne
  have ple : p ≤ 3 := by
    rcases hne' with hx' | hy'
    · have hbound := boundDivisor p (a i-a j) (by omega) (by omega) hx
      omega
    · have hbound := boundDivisor p (b i-b j) (by omega) (by omega) hy
      omega
  have hp' : p = 2 ∨ p = 3 := by omega
  rcases hp' with rfl | rfl
  · have ex := Int.emod_eq_zero_of_dvd hx
    have ey := Int.emod_eq_zero_of_dvd hy
    have ed := Int.emod_eq_zero_of_dvd hd
    have same : parity i = parity j := by omega
    rcases h2 same with h | h <;> contradiction
  · have ex := Int.emod_eq_zero_of_dvd hx
    have ey := Int.emod_eq_zero_of_dvd hy
    rcases h3 with h | h <;> contradiction

theorem unitSafe (x y t : Int) (h : x = 1 ∨ x = -1 ∨ y = 1 ∨ y = -1) : Safe x y t := by
  intro p hp hdiv
  obtain ⟨hx,hy,_⟩ := hdiv
  rcases h with h | h | h | h
  · have hbound := boundDivisor p x (by omega) (by omega) hx
    rw [h] at hbound
    omega
  · have hbound := boundDivisor p x (by omega) (by omega) hx
    rw [h] at hbound
    omega
  · have hbound := boundDivisor p y (by omega) (by omega) hy
    rw [h] at hbound
    omega
  · have hbound := boundDivisor p y (by omega) (by omega) hy
    rw [h] at hbound
    omega

abbrev PowTwoSmall (z : Int) : Prop :=
  z = 2 ∨ z = -2 ∨ z = 4 ∨ z = -4

abbrev Unit (z : Int) : Prop := z = 1 ∨ z = -1

theorem deltaSafe (x y t : Int)
    (h : Unit (x-y) ∨ (PowTwoSmall (x-y) ∧ (x%2=1 ∨ t%2=1))) : Safe x y t := by
  intro p hp hdiv
  obtain ⟨hx,hy,ht⟩ := hdiv
  have hd := Int.dvd_sub hx hy
  rcases h with hu | ⟨hq,ho⟩
  · have hb := boundDivisor p (x-y) (by omega) (by unfold Unit at hu; omega) hd
    unfold Unit at hu
    rcases hu with hu | hu <;> rw [hu] at hb <;> omega
  · have hnz : x-y ≠ 0 := by unfold PowTwoSmall at hq; omega
    have hb := boundDivisor p (x-y) (by omega) hnz hd
    have hb4 : (x-y).natAbs ≤ 4 := by
      unfold PowTwoSmall at hq
      rcases hq with hq | hq | hq | hq <;> rw [hq] <;> decide
    have hcases : p=2 ∨ p=3 ∨ p=4 := by omega
    rcases hcases with rfl | rfl | rfl
    · have ex := Int.emod_eq_zero_of_dvd hx
      have et := Int.emod_eq_zero_of_dvd ht
      omega
    · have ed := Int.emod_eq_zero_of_dvd hd
      unfold PowTwoSmall at hq
      omega
    · have ex := Int.emod_eq_zero_of_dvd hx
      have et := Int.emod_eq_zero_of_dvd ht
      omega

-- Unshifted endpoint pair: use a marker coordinate of absolute difference 1.
def unshiftSecond (i : Fin 8) (c : Fin 3) : Fin 3 :=
  match i.val, c.val with
  | 0, 0 => 0 | 0, 1 => 0 | 0, _ => 0
  | 1, 0 => 0 | 1, 1 => 0 | 1, _ => 0
  | 2, 0 => 0 | 2, 1 => 0 | 2, _ => 1
  | 3, 0 => 0 | 3, 1 => 1 | 3, _ => 0
  | 4, 0 => 1 | 4, 1 => 0 | 4, _ => 0
  | 5, 0 => 0 | 5, 1 => 0 | 5, _ => 0
  | 6, 0 => 0 | 6, 1 => 0 | 6, _ => 1
  | _, 0 => 0 | _, 1 => 1 | _, _ => 1

abbrev permitted (i : Fin 8) (c : Fin 3) : Prop := c = 2 ∨ (c = 0 ∧ 0 < a i) ∨ (c = 1 ∧ 0 < b i)

theorem unshiftTable : ∀ (i : Fin 8) (c : Fin 3), permitted i c →
    Unit (a i - cnt c (unshiftSecond i c) 0) ∨ Unit (b i - cnt c (unshiftSecond i c) 1) := by decide

theorem unshiftPathSafe (i : Fin 8) (c : Fin 3) (d : Int) (h : permitted i c) :
    Safe (a i-cnt c (unshiftSecond i c) 0) (b i-cnt c (unshiftSecond i c) 1) (d-2) := by
  have h' := unshiftTable i c h
  unfold Unit at h'
  exact unitSafe _ _ _ (by
    rcases h' with h' | h'
    · rcases h' with h' | h'
      · exact Or.inl h'
      · exact Or.inr (Or.inl h')
    · exact Or.inr (Or.inr h'))

-- Common odd shift T for arbitrary numbers of direct leaves.
def shiftedSecond (i : Fin 8) (c : Fin 3) : Fin 3 :=
  match i.val, c.val with
  | 0, 0 => 0 | 0, 1 => 2 | 0, _ => 1
  | 1, 0 => 1 | 1, 1 => 0 | 1, _ => 2
  | 2, 0 => 1 | 2, 1 => 0 | 2, _ => 2
  | 3, 0 => 2 | 3, 1 => 2 | 3, _ => 0
  | 4, 0 => 2 | 4, 1 => 0 | 4, _ => 0
  | 5, 0 => 1 | 5, 1 => 0 | 5, _ => 2
  | 6, 0 => 0 | 6, 1 => 2 | 6, _ => 0
  | _, 0 => 1 | _, 1 => 2 | _, _ => 1

def shiftLeaf (i : Fin 8) : Fin 3 := match i.val with
  | 0 => 1 | 1 => 0 | 2 => 0 | 3 => 0
  | 4 => 0 | 5 => 1 | 6 => 0 | _ => 1

def shiftPathA (i : Fin 8) (c : Fin 3) : Int := a i-cnt c (shiftedSecond i c) 0
def shiftPathB (i : Fin 8) (c : Fin 3) : Int := b i-cnt c (shiftedSecond i c) 1

theorem shiftedPathTable : ∀ (i : Fin 8) (c : Fin 3),
    Unit (shiftPathA i c - shiftPathB i c) ∨
    (PowTwoSmall (shiftPathA i c - shiftPathB i c) ∧
      (parity i = 1 ∨ shiftPathA i c % 2 = 0)) := by decide

theorem shiftedPathSafe (i : Fin 8) (c : Fin 3) (d T : Int)
    (hd : d%2 = parity i) (hT : T%2=1) :
    Safe (T+shiftPathA i c) (T+shiftPathB i c) (d-2) := by
  apply deltaSafe
  have h := shiftedPathTable i c
  have heq : T + shiftPathA i c - (T + shiftPathB i c) = shiftPathA i c - shiftPathB i c := by omega
  rw [heq]
  rcases h with h | ⟨h,hh⟩
  · exact Or.inl h
  · refine Or.inr ⟨h,?_⟩
    rcases hh with hh | hh
    · right; omega
    · left; omega

def shiftLeafA (i : Fin 8) : Int := a i-hit (shiftLeaf i) 0
def shiftLeafB (i : Fin 8) : Int := b i-hit (shiftLeaf i) 1

theorem shiftedLeafTable : ∀ i : Fin 8,
    Unit (shiftLeafA i - shiftLeafB i) ∨
    (PowTwoSmall (shiftLeafA i-shiftLeafB i) ∧
      (parity i = 0 ∨ shiftLeafA i % 2 = 0)) := by decide

theorem shiftedLeafSafe (i : Fin 8) (d T : Int)
    (hd : d%2 = parity i) (hT : T%2=1) :
    Safe (T+shiftLeafA i) (T+shiftLeafB i) (d-1) := by
  apply deltaSafe
  have h := shiftedLeafTable i
  have heq : T + shiftLeafA i - (T + shiftLeafB i) = shiftLeafA i - shiftLeafB i := by omega
  rw [heq]
  rcases h with h | ⟨h,hh⟩
  · exact Or.inl h
  · refine Or.inr ⟨h,?_⟩
    rcases hh with hh | hh
    · right; omega
    · left; omega

-- Unshifted even-degree direct leaves receive the background color.
theorem evenLeafTable : ∀ i : Fin 8, parity i=0 →
    Unit (a i) ∨ Unit (b i) ∨ (a i=0 ∧ b i=2) := by decide

theorem evenLeafSafe (i : Fin 8) (d : Int) (hi : parity i=0) (hd : d%2=0) :
    Safe (a i) (b i) (d-1) := by
  rcases evenLeafTable i hi with h | h | ⟨ha,hb⟩
  · apply unitSafe
    rcases h with h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
  · apply unitSafe
    rcases h with h | h
    · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inr (Or.inr (Or.inr h))
  · apply deltaSafe
    right
    constructor
    · unfold PowTwoSmall; omega
    · right; omega

-- Arbitrary fixed endpoint pairs, extending the repeated-pair argument
-- in MarkerSubdivision32.lean. The remaining middle uses three colors.
abbrev C := Fin 3

def good : List C → Prop
  | a::b::c::w => a ≠ c ∧ good (b::c::w)
  | _ => True

theorem avoidTwo (a b : C) : ∃ c : C, c ≠ a ∧ c ≠ b := by decide +revert

theorem avoidPair (a b : C) : ∃ c d : C, c ≠ a ∧ d ≠ b ∧ c ≠ d := by decide +revert

theorem insertTwo {a b c d : C} {w : List C} (h : good (a::b::c::d::w)) :
    ∃ x y : C, good (a::b::x::y::c::d::w) := by
  obtain ⟨x,hxa,hxc⟩ := avoidTwo a c
  obtain ⟨y,hyb,hyd⟩ := avoidTwo b d
  refine ⟨x,y,?_⟩
  simp only [good] at h ⊢
  exact ⟨Ne.symm hxa,Ne.symm hyb,hxc,hyd,h.2.2⟩

theorem longArbitrary (n : Nat) (a b c d : C) (hn : 2 ≤ n) :
    ∃ mid : List C, mid.length = n ∧ good ([a,b] ++ mid ++ [c,d]) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h2 : n=2
    · subst n
      obtain ⟨x,hxa,hxc⟩ := avoidTwo a c
      obtain ⟨y,hyb,hyd⟩ := avoidTwo b d
      refine ⟨[x,y],rfl,?_⟩
      simp [good,Ne.symm hxa,Ne.symm hyb,hxc,hyd]
    · by_cases h3 : n=3
      · subst n
        obtain ⟨y,hyb,hyc⟩ := avoidTwo b c
        obtain ⟨x,z,hxa,hzd,hxz⟩ := avoidPair a d
        refine ⟨[x,y,z],rfl,?_⟩
        simp [good,Ne.symm hxa,Ne.symm hyb,hxz,hyc,hzd]
      · have hlt : n-2<n := by omega
        have hn' : 2≤n-2 := by omega
        obtain ⟨mid,hm,hgood⟩ := ih (n-2) hlt hn'
        cases mid with
        | nil => simp at hm; omega
        | cons e mid =>
          cases mid with
          | nil => simp at hm; omega
          | cons f w =>
            have h : good (a::b::e::f::(w++[c,d])) := hgood
            obtain ⟨x,y,hxy⟩ := insertTwo h
            refine ⟨x::y::e::f::w,?_ ,hxy⟩
            simp at hm ⊢; omega

#print axioms libraryFacts
#print axioms capacities
#print axioms coreSafe
#print axioms unitSafe
#print axioms deltaSafe
#print axioms unshiftPathSafe
#print axioms shiftedPathSafe
#print axioms shiftedLeafSafe
#print axioms evenLeafSafe
#print axioms longArbitrary
end PaletteReservoir32
