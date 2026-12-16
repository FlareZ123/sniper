import Std

namespace ConnectedPacking

def Meets {A : Type} (S T : A → Prop) : Prop := ∃ p, S p ∧ T p

def Touch {V : Type} (E : V → V → Prop) (S T : V → Prop) : Prop :=
  ∃ u v, S u ∧ T v ∧ (u = v ∨ E u v)

def Region {V A : Type} (R : V → A → Prop) (S : V → Prop) (p : A) : Prop :=
  ∃ u, S u ∧ R u p

-- All witnesses are vertices of the common arrangement. No geometry is assumed.
theorem arrangement_union {V A : Type} (E : V → V → Prop) (R : V → A → Prop)
    (hr : ∀ u v, Meets (R u) (R v) ↔ u = v ∨ E u v)
    (S T : V → Prop) : Meets (Region R S) (Region R T) ↔ Touch E S T := by
  constructor
  · rintro ⟨p, ⟨u, hu, hp⟩, ⟨v, hv, hq⟩⟩
    exact ⟨u, v, hu, hv, (hr u v).mp ⟨p, hp, hq⟩⟩
  · rintro ⟨u,v,hu,hv,ht⟩
    obtain ⟨p,hp,hq⟩ := (hr u v).mpr ht
    exact ⟨p, ⟨u,hu,hp⟩, ⟨v,hv,hq⟩⟩

-- If the spanning tree keeps the vertex set, all shared-vertex witnesses survive.
theorem same_vertices {A : Type} (S T S' T' : A → Prop)
    (hs : ∀ p, S p ↔ S' p) (ht : ∀ p, T p ↔ T' p) :
    Meets S T ↔ Meets S' T' := by
  constructor
  · rintro ⟨p,hp,hq⟩
    exact ⟨p,(hs p).mp hp,(ht p).mp hq⟩
  · rintro ⟨p,hp,hq⟩
    exact ⟨p,(hs p).mpr hp,(ht p).mpr hq⟩

def Packing {V I : Type} (E : V → V → Prop) (F : I → V → Prop)
    (S : I → Prop) : Prop :=
  ∀ i j, S i → S j → i ≠ j → ¬ Touch E (F i) (F j)

def Independent {A I : Type} (C : I → A → Prop) (S : I → Prop) : Prop :=
  ∀ i j, S i → S j → i ≠ j → ¬ Meets (C i) (C j)

-- Arbitrary candidate labels (even different copies of the same vertex set).
theorem packing_iff_independent {V A I : Type} (E : V → V → Prop)
    (F : I → V → Prop) (C : I → A → Prop)
    (hr : ∀ i j, i ≠ j → (Meets (C i) (C j) ↔ Touch E (F i) (F j)))
    (S : I → Prop) : Packing E F S ↔ Independent C S := by
  constructor
  · intro h i j hi hj hij hc
    exact h i j hi hj hij ((hr i j hij).mp hc)
  · intro h i j hi hj hij hc
    exact h i j hi hj hij ((hr i j hij).mpr hc)

-- The exact integer token offsets used in the grounded-L construction.
def delta (j : Nat) : Nat := 4*j
def rev (K j : Nat) : Nat := 4*(K+1-j)

theorem token_offsets (K j : Nat) (hj : 1 ≤ j) (hk : j ≤ K) :
    0 < delta j ∧ delta j < 8*(K+1) ∧
    0 < rev K j ∧ rev K j < 8*(K+1) ∧
    delta j + rev K j = 4*(K+1) := by
  unfold delta rev
  omega

-- The midpoint of every first token leg is the same interior point. This
-- statement uses doubled midpoint coordinates, so no real axioms are needed.
theorem token_midpoint (K j x B : Nat) (hj : 1 ≤ j) (hk : j ≤ K) :
    (x + delta j) + (x + rev K j) = 2*(x+2*(K+1)) ∧
    10*B + 12*B = 2*(11*B) := by
  have h := (token_offsets K j hj hk).2.2.2.2
  omega

-- Distinct integer anchor ranks have disjoint short stem windows.
theorem distinct_stems (B x y a b : Nat) (hxy : x < y) (ha : a < B) :
    x*B+a < y*B+b := by
  have h1 : (x+1)*B ≤ y*B := Nat.mul_le_mul_right B (by omega)
  rw [Nat.add_mul, Nat.one_mul] at h1
  omega

#print axioms arrangement_union
#print axioms same_vertices
#print axioms packing_iff_independent
#print axioms token_offsets
#print axioms token_midpoint
#print axioms distinct_stems
end ConnectedPacking
