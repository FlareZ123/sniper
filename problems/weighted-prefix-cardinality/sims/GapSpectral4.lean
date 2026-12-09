import Std
namespace GapSpectral4

theorem row_disjunction (a b c d D u v : Nat)
    (ha : a ≤ D) (hd : d ≤ D) (hu : 0 < u) (hv : 0 < v)
    (hdet : b*c ≤ (D-a)*(D-d)) :
    a*u+b*v ≤ D*u ∨ c*u+d*v ≤ D*v := by
  by_cases h : a*u+b*v ≤ D*u
  · exact Or.inl h
  · by_cases h' : c*u+d*v ≤ D*v
    · exact Or.inr h'
    · exfalso
      have h₁ : D*u < a*u+b*v := Nat.lt_of_not_ge h
      have h₂ : D*v < c*u+d*v := Nat.lt_of_not_ge h'
      have h₃ : (D-a)*u < b*v := by
        rw [Nat.sub_mul]
        have hle := Nat.mul_le_mul_right u ha
        omega
      have h₄ : (D-d)*v < c*u := by
        rw [Nat.sub_mul]
        have hle := Nat.mul_le_mul_right v hd
        omega
      have hpos : 0 < c*u := by omega
      have h₆ : ((D-a)*u)*((D-d)*v) < (b*v)*(c*u) := by
        exact Nat.mul_lt_mul_of_lt_of_le h₃ (Nat.le_of_lt h₄) hpos
      have h₇ : (b*c)*(u*v) ≤ ((D-a)*(D-d))*(u*v) := Nat.mul_le_mul_right _ hdet
      have h₈ : ((D-a)*u)*((D-d)*v) = ((D-a)*(D-d))*(u*v) := by ac_rfl
      have h₉ : (b*v)*(c*u) = (b*c)*(u*v) := by ac_rfl
      rw [h₈,h₉] at h₆
      omega

def blocks (L R : List Nat) : List Bool → List Nat
  | [] => []
  | false :: bs => L ++ blocks L R bs
  | true :: bs => R ++ blocks L R bs

theorem blocks_injective (L R : List Nat) (hlen : L.length = R.length)
    (hpos : 0 < L.length) (hne : L ≠ R) :
    ∀ x y, blocks L R x = blocks L R y → x = y := by
  intro x
  induction x with
  | nil =>
    intro y h
    cases y with
    | nil => rfl
    | cons b ys =>
      cases b <;> simp [blocks] at h
      · have : L = [] := h.1
        subst L
        simp at hpos
      · have : R = [] := h.1
        subst R
        simp at hlen
        rw [hlen] at hpos
        contradiction
  | cons a xs ih =>
    intro y h
    cases y with
    | nil =>
      cases a <;> simp [blocks] at h
      · have : L = [] := h.1
        subst L
        simp at hpos
      · have : R = [] := h.1
        subst R
        simp at hlen
        rw [hlen] at hpos
        contradiction
    | cons b ys =>
      cases a <;> cases b
      · simp only [blocks] at h
        have hs : blocks L R xs = blocks L R ys := List.append_cancel_left h
        simp [ih ys hs]
      · simp only [blocks] at h
        have he : L = R := by
          have hh := congrArg (List.take L.length) h
          simpa [List.take_append, hlen] using hh
        exact False.elim (hne he)
      · simp only [blocks] at h
        have he : R = L := by
          have hh := congrArg (List.take R.length) h
          simpa [List.take_append, ← hlen] using hh
        exact False.elim (hne he.symm)
      · simp only [blocks] at h
        have hs : blocks L R xs = blocks L R ys := List.append_cancel_left h
        simp [ih ys hs]

def weight (f : Nat → Nat) (L : List Nat) : Nat := (L.map f).sum

theorem weighted_cut (f : Nat → Nat) (hf : ∀ a, 0 < f a) :
    ∀ L R X Y, weight f L = weight f R → L ++ X = R ++ Y → L = R := by
  intro L
  induction L with
  | nil =>
    intro R X Y hw he
    cases R with
    | nil => rfl
    | cons r rs =>
      have hp := hf r
      simp [weight] at hw
      omega
  | cons l ls ih =>
    intro R X Y hw he
    cases R with
    | nil =>
      have hp := hf l
      simp [weight] at hw
      omega
    | cons r rs =>
      simp only [List.cons_append, List.cons.injEq] at he
      rcases he with ⟨hl, ht⟩
      subst r
      simp [weight] at hw
      have hw' : weight f ls = weight f rs := by simpa [weight] using hw
      rw [ih rs X Y hw' ht]

theorem weighted_blocks_injective (f : Nat → Nat) (hf : ∀ a, 0 < f a)
    (L R : List Nat) (hlen : weight f L = weight f R)
    (hpos : 0 < weight f L) (hne : L ≠ R) :
    ∀ x y, blocks L R x = blocks L R y → x = y := by
  intro x
  induction x with
  | nil =>
    intro y h
    cases y with
    | nil => rfl
    | cons b ys =>
      cases b <;> simp [blocks] at h
      · have : L = [] := h.1
        subst L
        simp [weight] at hpos
      · have : R = [] := h.1
        subst R
        simp [weight] at hlen
        have hp : 0 < (L.map f).sum := by simpa [weight] using hpos
        omega
  | cons a xs ih =>
    intro y h
    cases y with
    | nil =>
      cases a <;> simp [blocks] at h
      · have : L = [] := h.1
        subst L
        simp [weight] at hpos
      · have : R = [] := h.1
        subst R
        simp [weight] at hlen
        have hp : 0 < (L.map f).sum := by simpa [weight] using hpos
        omega
    | cons b ys =>
      cases a <;> cases b
      · simp only [blocks] at h
        simp [ih ys (List.append_cancel_left h)]
      · simp only [blocks] at h
        exact False.elim (hne (weighted_cut f hf L R _ _ hlen h))
      · simp only [blocks] at h
        exact False.elim (hne (weighted_cut f hf R L _ _ hlen.symm h).symm)
      · simp only [blocks] at h
        simp [ih ys (List.append_cancel_left h)]

#print axioms weighted_cut
#print axioms weighted_blocks_injective
#print axioms row_disjunction
#print axioms blocks_injective
end GapSpectral4
