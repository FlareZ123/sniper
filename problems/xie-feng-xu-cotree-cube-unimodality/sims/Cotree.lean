import Std

abbrev Support := Nat → Prop
abbrev Ideal := Support → Prop

def Included (A B : Support) : Prop := ∀ v, A v → B v
def Lower (D : Ideal) : Prop := ∀ A B, D B → Included A B → D A
def SingleFace (i : Nat) : Support := fun v => v = i
def Two (i j : Nat) : Support := fun v => v = i ∨ v = j

def CrossWitness (D : Ideal) (i j : Nat) : Prop :=
  ∃ A B : Support, D A ∧ D B ∧ A i ∧ B i ∧ ¬ A j ∧ B j ∧
    ∀ v, v ≠ j → (A v ↔ B v)

theorem cross_iff_two (D : Ideal) (hD : Lower D) (i j : Nat) (hij : i ≠ j) :
    CrossWitness D i j ↔ D (Two i j) := by
  constructor
  · rintro ⟨A, B, hA, hB, hAi, hBi, hAj, hBj, hEdge⟩
    apply hD (Two i j) B hB
    intro v hv
    rcases hv with hi | hj
    · simpa [hi] using hBi
    · simpa [hj] using hBj
  · intro h
    have hOne : D (SingleFace i) := by
      apply hD (SingleFace i) (Two i j) h
      intro v hv
      exact Or.inl hv
    refine ⟨SingleFace i, Two i j, hOne, h, rfl, Or.inl rfl, ?_, Or.inr rfl, ?_⟩
    · intro heq
      exact hij heq.symm
    · intro v hv
      constructor
      · intro hv'
        exact Or.inl hv'
      · intro hv'
        rcases hv' with hv' | hv'
        · exact hv'
        · exact False.elim (hv hv')

def Daisy (S : Support) (allowed : Nat → Nat → Prop) : Ideal :=
  fun A => Included A S ∨ (∃ i, Included A (SingleFace i)) ∨
    ∃ i j, allowed i j ∧ Included A (Two i j)

theorem daisy_lower (S : Support) (allowed : Nat → Nat → Prop) :
    Lower (Daisy S allowed) := by
  intro A B hB hAB
  rcases hB with h | h | h
  · exact Or.inl (fun v hv => h v (hAB v hv))
  · rcases h with ⟨i, hi⟩
    exact Or.inr (Or.inl ⟨i, fun v hv => hi v (hAB v hv)⟩)
  · rcases h with ⟨i, j, hallow, hIncl⟩
    exact Or.inr (Or.inr ⟨i, j, hallow, fun v hv => hIncl v (hAB v hv)⟩)

theorem daisy_pair (S : Support) (allowed : Nat → Nat → Prop)
    (hs : ∀ i j, i ≠ j → S i → S j → allowed i j)
    (hsym : ∀ i j, allowed i j → allowed j i)
    (i j : Nat) (hij : i ≠ j) :
    Daisy S allowed (Two i j) ↔ allowed i j := by
  constructor
  · intro h
    rcases h with h | h | h
    · exact hs i j hij (h i (Or.inl rfl)) (h j (Or.inr rfl))
    · rcases h with ⟨v, h⟩
      have hi := h i (Or.inl rfl)
      have hj := h j (Or.inr rfl)
      exact False.elim (hij (hi.trans hj.symm))
    · rcases h with ⟨u, v, huv, h⟩
      have hi := h i (Or.inl rfl)
      have hj := h j (Or.inr rfl)
      rcases hi with hi | hi <;> rcases hj with hj | hj
      · exact False.elim (hij (hi.trans hj.symm))
      · simpa [hi, hj] using huv
      · simpa [hi, hj] using hsym u v huv
      · exact False.elim (hij (hi.trans hj.symm))
  · intro h
    exact Or.inr (Or.inr ⟨i, j, h, fun _ hv => hv⟩)

theorem daisy_cross (S : Support) (allowed : Nat → Nat → Prop)
    (hs : ∀ i j, i ≠ j → S i → S j → allowed i j)
    (hsym : ∀ i j, allowed i j → allowed j i)
    (i j : Nat) (hij : i ≠ j) :
    CrossWitness (Daisy S allowed) i j ↔ allowed i j :=
  (cross_iff_two (Daisy S allowed) (daisy_lower S allowed) i j hij).trans
    (daisy_pair S allowed hs hsym i j hij)

def choose2 (n : Nat) := n * (n-1) / 2
def choose3 (n : Nat) := n * (n-1) * (n-2) / 6

def coeffOne (n k : Nat) := k * 2^(k-1) + (n-k) + 2*(choose2 (n-1)-choose2 k)
def coeffTwo (n k : Nat) := choose2 k * 2^(k-2) + (choose2 (n-1)-choose2 k)
def coeffThree (k : Nat) := choose3 k * 2^(k-3)

theorem explicit298 : coeffOne 298 12 = 112642 ∧
    coeffTwo 298 12 = 111474 ∧ coeffThree 12 = 112640 ∧
    coeffOne 298 12 > coeffTwo 298 12 ∧ coeffThree 12 > coeffTwo 298 12 := by decide

theorem explicit295 : coeffOne 295 12 = 110869 ∧
    coeffTwo 295 12 = 110589 ∧ coeffThree 12 = 112640 ∧
    coeffOne 295 12 > coeffTwo 295 12 ∧ coeffThree 12 > coeffTwo 295 12 := by decide

theorem intervalPolynomial (k : Int) (hk : k ≥ 19) :
    k^3-21*k^2+44*k+48 ≥ 6*k+12 := by
  let t := k-19
  have ht : 0 ≤ t := by omega
  have h2 : 0 ≤ t*t := Int.mul_nonneg ht ht
  have h3 : 0 ≤ t*t*t := Int.mul_nonneg h2 ht
  dsimp [t] at *
  grind

theorem sufficientOverlap (k z : Int) (hk : k ≥ 19) (hz : z ≥ 1) :
    z*(k^3-21*k^2+44*k+48) ≥ 6*k+12 := by
  have h := intervalPolynomial k hk
  have hp : 0 ≤ k^3-21*k^2+44*k+48 := by omega
  have hm := Int.mul_nonneg (show z-1 ≥ 0 by omega) hp
  grind

#print axioms cross_iff_two
#print axioms daisy_cross
#print axioms explicit298
#print axioms explicit295
#print axioms sufficientOverlap
