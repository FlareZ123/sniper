import Std

namespace Agent86

/-- A minimal group structure used to kernel-check the conjugation identity
    without importing any external algebra library. -/
structure GroupLike (G : Type) where
  mul : G → G → G
  one : G
  inv : G → G
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  inv_mul_cancel : ∀ a, mul (inv a) a = one
  mul_inv_cancel : ∀ a, mul a (inv a) = one
  inv_mul : ∀ a b, inv (mul a b) = mul (inv b) (inv a)

def conj {G : Type} (g : GroupLike G) (a k : G) : G :=
  g.mul (g.mul (g.inv a) k) a

def Central {G : Type} (g : GroupLike G) (z : G) : Prop :=
  ∀ x, g.mul z x = g.mul x z

/-- If two conjugation actions on k differ only by central multipliers,
    their commutator fixes k. -/
theorem commutator_centralizes_of_central_shifts
    {G : Type} (g : GroupLike G) (a b k z₁ z₂ : G)
    (ha : conj g a k = g.mul k z₁)
    (hb : conj g b k = g.mul k z₂)
    (hz₁ : Central g z₁)
    (hz₂ : Central g z₂) :
    g.mul (g.mul (g.mul a b) (g.inv (g.mul b a))) k =
      g.mul k (g.mul (g.mul a b) (g.inv (g.mul b a))) := by
  have hab : conj g (g.mul a b) k = g.mul (g.mul k z₂) z₁ := by
    unfold conj
    rw [g.inv_mul]
    calc
      g.mul (g.mul (g.mul (g.inv b) (g.inv a)) k) (g.mul a b) =
          g.mul (g.mul (g.inv b) (conj g a k)) b := by
            simp [g.mul_assoc, conj]
      _ = g.mul (g.mul (g.inv b) (g.mul k z₁)) b := by rw [ha]
      _ = g.mul (g.mul (g.mul (g.inv b) k) z₁) b := by
            simp [g.mul_assoc]
      _ = g.mul (g.mul (g.mul (g.inv b) k) b) z₁ := by
            calc
              g.mul (g.mul (g.mul (g.inv b) k) z₁) b =
                  g.mul (g.mul (g.inv b) k) (g.mul z₁ b) := by
                    simp [g.mul_assoc]
              _ = g.mul (g.mul (g.inv b) k) (g.mul b z₁) := by rw [hz₁ b]
              _ = g.mul (g.mul (g.mul (g.inv b) k) b) z₁ := by
                    simp [g.mul_assoc]
      _ = g.mul (conj g b k) z₁ := by simp [conj, g.mul_assoc]
      _ = g.mul (g.mul k z₂) z₁ := by rw [hb]
  have hba : conj g (g.mul b a) k = g.mul (g.mul k z₁) z₂ := by
    unfold conj
    rw [g.inv_mul]
    calc
      g.mul (g.mul (g.mul (g.inv a) (g.inv b)) k) (g.mul b a) =
          g.mul (g.mul (g.inv a) (conj g b k)) a := by
            simp [g.mul_assoc, conj]
      _ = g.mul (g.mul (g.inv a) (g.mul k z₂)) a := by rw [hb]
      _ = g.mul (g.mul (g.mul (g.inv a) k) z₂) a := by
            simp [g.mul_assoc]
      _ = g.mul (g.mul (g.mul (g.inv a) k) a) z₂ := by
            calc
              g.mul (g.mul (g.mul (g.inv a) k) z₂) a =
                  g.mul (g.mul (g.inv a) k) (g.mul z₂ a) := by
                    simp [g.mul_assoc]
              _ = g.mul (g.mul (g.inv a) k) (g.mul a z₂) := by rw [hz₂ a]
              _ = g.mul (g.mul (g.mul (g.inv a) k) a) z₂ := by
                    simp [g.mul_assoc]
      _ = g.mul (conj g a k) z₂ := by simp [conj, g.mul_assoc]
      _ = g.mul (g.mul k z₁) z₂ := by rw [ha]
  have hconj : conj g (g.mul a b) k = conj g (g.mul b a) k := by
    calc
      conj g (g.mul a b) k = g.mul (g.mul k z₂) z₁ := hab
      _ = g.mul k (g.mul z₂ z₁) := by simp [g.mul_assoc]
      _ = g.mul k (g.mul z₁ z₂) := by rw [← hz₁ z₂]
      _ = g.mul (g.mul k z₁) z₂ := by simp [g.mul_assoc]
      _ = conj g (g.mul b a) k := hba.symm
  let p := g.mul a b
  let q := g.mul b a
  have hpq : conj g p k = conj g q k := by simpa [p, q] using hconj
  calc
    g.mul (g.mul p (g.inv q)) k =
        g.mul p (g.mul (conj g q k) (g.inv q)) := by
          simp [conj, g.mul_assoc, g.mul_inv_cancel, g.mul_one]
    _ = g.mul p (g.mul (conj g p k) (g.inv q)) := by rw [← hpq]
    _ = g.mul (g.mul (g.mul p (g.inv p)) k) (g.mul p (g.inv q)) := by
          simp [conj, g.mul_assoc]
    _ = g.mul (g.mul g.one k) (g.mul p (g.inv q)) := by
          rw [g.mul_inv_cancel]
    _ = g.mul k (g.mul p (g.inv q)) := by
          rw [g.one_mul]

/-- The pointwise conclusion applies to every pair of elements of A. -/
theorem pairwise_commutators_centralize
    {G : Type} (g : GroupLike G) (A K : G → Prop)
    (hshift : ∀ a, A a → ∀ k, K k →
      ∃ z, Central g z ∧ conj g a k = g.mul k z)
    {a b k : G} (haA : A a) (hbA : A b) (hkK : K k) :
    g.mul (g.mul (g.mul a b) (g.inv (g.mul b a))) k =
      g.mul k (g.mul (g.mul a b) (g.inv (g.mul b a))) := by
  obtain ⟨z₁, hz₁, h₁⟩ := hshift a haA k hkK
  obtain ⟨z₂, hz₂, h₂⟩ := hshift b hbA k hkK
  exact commutator_centralizes_of_central_shifts g a b k z₁ z₂ h₁ h₂ hz₁ hz₂

end Agent86

#print axioms Agent86.commutator_centralizes_of_central_shifts
#print axioms Agent86.pairwise_commutators_centralize
