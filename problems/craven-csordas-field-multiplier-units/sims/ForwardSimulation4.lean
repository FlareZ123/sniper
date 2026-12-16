import Std

namespace Agent4ForwardSimulation

/-- The identities needed here are just group laws; they are explicit hypotheses,
    not postulated axioms about polynomial splitting. -/
structure Laws (G : Type) [Mul G] [Inv G] [OfNat G 1] : Prop where
  assoc : ∀ a b c : G, (a*b)*c = a*(b*c)
  one_mul : ∀ a : G, (1:G)*a = a
  mul_one : ∀ a : G, a*(1:G) = a
  inv_mul : ∀ a : G, a⁻¹*a = 1
  mul_inv : ∀ a : G, a*a⁻¹ = 1

variable {G X Y : Type} [Mul G] [Inv G] [OfNat G 1]

def Accessible (P D : G → Prop) (u : X → G) : Prop :=
  ∃ a, D a ∧ ∀ x, P (u x*a)

/-- A fixed diagonal right complement. In the actual construction b is a
    positive power of a, so a*b is a fixed positive diagonal. -/
def Complement (P D : G → Prop) (u : X → G) (a : G) : Prop :=
  ∃ b, D b ∧ ∃ s : X → G, (∀ x, P (s x)) ∧
    ∀ x, (u x*a)*s x = a*b

theorem solve_left (L : Laws G) {u v w : G} (h : u*v=w) : v=u⁻¹*w := by
  calc
    v = (1:G)*v := (L.one_mul v).symm
    _ = (u⁻¹*u)*v := by rw [L.inv_mul]
    _ = u⁻¹*(u*v) := L.assoc _ _ _
    _ = u⁻¹*w := by rw [h]

/-- A right complement supplies the formal inverse up to a fixed diagonal,
    using only forward multiplication. -/
theorem complement_inverse (L : Laws G) (P D : G → Prop)
    (pmul : ∀ a b, P a → P b → P (a*b))
    (dpm : ∀ a, D a → P a)
    (dmul : ∀ a b, D a → D b → D (a*b))
    (u : X → G) (a : G) (ha : D a)
    (hc : Complement P D u a) : Accessible P D (fun x => (u x)⁻¹) := by
  obtain ⟨b, hb, s, hs, hcomp⟩ := hc
  refine ⟨a*b, dmul _ _ ha hb, ?_⟩
  intro x
  have he : u x*(a*s x)=a*b := by rw [← L.assoc, hcomp]
  rw [← solve_left L he]
  exact pmul _ _ (dpm _ ha) (hs x)

/-- Forward composition with the suffix that cancels a second normalized
    family yields the normalized product, with no inverse-preserver premise. -/
theorem common_diagonal_product (L : Laws G) (P D : G → Prop)
    (pmul : ∀ a b, P a → P b → P (a*b))
    (dmul : ∀ a b, D a → D b → D (a*b))
    (u : X → G) (v : Y → G) (a : G) (ha : D a)
    (hu : ∀ x, P (u x*a))
    (hc : Complement P D (fun y => (v y)⁻¹) a) :
    Accessible P D (fun xy : X×Y => u xy.1 * v xy.2) := by
  obtain ⟨b, hb, s, hs, hcomp⟩ := hc
  refine ⟨a*b, dmul _ _ ha hb, ?_⟩
  intro xy
  have hv : a*s xy.2 = v xy.2*(a*b) := by
    have he : v xy.2*((v xy.2)⁻¹*(a*s xy.2)) = v xy.2*(a*b) := by
      rw [← L.assoc ((v xy.2)⁻¹) a (s xy.2), hcomp]
    rw [← L.assoc, L.mul_inv, L.one_mul] at he
    exact he
  rw [L.assoc, ← hv, ← L.assoc]
  exact pmul _ _ (hu xy.1) (hs xy.2)

/-- Enlarge the fixed right diagonal by another commuting positive diagonal. -/
theorem common_diagonal (L : Laws G) (P D : G → Prop)
    (pmul : ∀ a b, P a → P b → P (a*b))
    (dpm : ∀ a, D a → P a)
    (dcomm : ∀ a b, D a → D b → a*b=b*a)
    (u : X → G) (v : Y → G) (a b : G) (ha : D a) (hb : D b)
    (hu : ∀ x, P (u x*a)) (hv : ∀ y, P (v y*b)) :
    (∀ x, P (u x*(a*b))) ∧ (∀ y, P (v y*(a*b))) := by
  constructor
  · intro x
    rw [← L.assoc]
    exact pmul _ _ (hu x) (dpm _ hb)
  · intro y
    rw [dcomm a b ha hb, ← L.assoc]
    exact pmul _ _ (hv y) (dpm _ ha)

/-- Negative conjugation by a positive diagonal is also accessible. The
    complement is applied to the inverse normalized family with diagonal a*d. -/
theorem negative_conjugation (L : Laws G) (P D : G → Prop)
    (pmul : ∀ a b, P a → P b → P (a*b))
    (dpm : ∀ a, D a → P a)
    (dmul : ∀ a b, D a → D b → D (a*b))
    (dcomm : ∀ a b, D a → D b → a*b=b*a)
    (u : X → G) (a d : G) (ha : D a) (hd : D d)
    (hc : Complement P D (fun x => (u x)⁻¹) (a*d)) :
    Accessible P D (fun x => (d⁻¹*u x)*d) := by
  obtain ⟨b, hb, s, hs, hcomp⟩ := hc
  refine ⟨a*b, dmul _ _ ha hb, ?_⟩
  intro x
  have he : u x*((u x)⁻¹*((a*d)*s x)) = u x*((a*d)*b) := by
    rw [← L.assoc ((u x)⁻¹) (a*d) (s x), hcomp]
  rw [← L.assoc, L.mul_inv, L.one_mul] at he
  have he' : d*(a*s x)=u x*(d*(a*b)) := by
    calc
      d*(a*s x) = (d*a)*s x := (L.assoc _ _ _).symm
      _ = (a*d)*s x := by rw [dcomm d a hd ha]
      _ = u x*((a*d)*b) := he
      _ = u x*(d*(a*b)) := by rw [dcomm a d ha hd, L.assoc]
  have he'' := solve_left L he'
  have he''' : a*s x = ((d⁻¹*u x)*d)*(a*b) := by
    rw [he'', ← L.assoc d⁻¹ (u x) (d*(a*b)), ← L.assoc]
  rw [← he''']
  exact pmul _ _ (dpm _ ha) (hs x)

omit [Inv G] [OfNat G 1] in
/-- A parameter family can be restricted or reparametrized without changing
    its fixed right diagonal. -/
theorem reparametrize (P D : G → Prop) (u : X → G) (f : Y → X)
    (h : Accessible P D u) : Accessible P D (fun y => u (f y)) := by
  obtain ⟨a, ha, hp⟩ := h
  exact ⟨a, ha, fun y => hp (f y)⟩

#print axioms solve_left
#print axioms complement_inverse
#print axioms common_diagonal_product
#print axioms common_diagonal
#print axioms negative_conjugation
#print axioms reparametrize

end Agent4ForwardSimulation
