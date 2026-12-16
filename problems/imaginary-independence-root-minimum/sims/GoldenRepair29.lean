import Std

namespace GoldenRepair29

structure R where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq

def add (u v : R) : R := ⟨u.a+v.a,u.b+v.b,u.c+v.c,u.d+v.d⟩
def scale (k : Int) (u : R) : R := ⟨k*u.a,k*u.b,k*u.c,k*u.d⟩
def X (u : R) : R := ⟨-u.d,u.a,u.b-3*u.d,u.c⟩
def Xi (u : R) : R := ⟨u.b,u.c-3*u.a,u.d,-u.a⟩

theorem X_Xi (u : R) : X (Xi u) = u := by
  cases u
  simp [X,Xi]
  omega

theorem Xi_X (u : R) : Xi (X u) = u := by
  cases u
  simp [X,Xi]
  omega

theorem quartic (u : R) : add (add (X (X (X (X u)))) (scale 3 (X (X u)))) u = ⟨0,0,0,0⟩ := by
  cases u
  simp [add,scale,X]
  omega

def L0 (u : R) : Int := 8*u.a-21*u.c
def L1 (u : R) : Int := 8*u.b-21*u.d
def L2 (u : R) : Int := 21*u.a-8*u.c
def L3 (u : R) : Int := 21*u.b-8*u.d
def L4 (u : R) : Int := -21*u.b+55*u.d
def L5 (u : R) : Int := -8*u.b+3*u.d

theorem transformed_directions (u : R) :
    L0 (X u) = L4 u ∧ L1 (X u) = L0 u ∧
    L2 (X u) = L5 u ∧ L3 (X u) = L2 u := by
  simp [L0,L1,L2,L3,L4,L5,X]
  omega

theorem direction_add (u v : R) :
    L0 (add u v) = L0 u + L0 v ∧ L1 (add u v) = L1 u + L1 v ∧
    L2 (add u v) = L2 u + L2 v ∧ L3 (add u v) = L3 u + L3 v := by
  simp [L0,L1,L2,L3,add]
  omega

theorem interval_two (a b t al ah bl bh : Int)
    (ha : al ≤ a ∧ a ≤ ah) (hb : bl ≤ b ∧ b ≤ bh)
    (heq : t = a+b) : al+bl ≤ t ∧ t ≤ ah+bh := by omega

theorem interval_three (a b c t al ah bl bh cl ch : Int)
    (ha : al ≤ a ∧ a ≤ ah) (hb : bl ≤ b ∧ b ≤ bh)
    (hc : cl ≤ c ∧ c ≤ ch) (heq : t = a+b+c) :
    al+bl+cl ≤ t ∧ t ≤ ah+bh+ch := by omega

theorem overlap_count_iff (w a b z : Nat) :
    (z ≤ a ∧ z ≤ b ∧ a+b ≤ w+z) ↔
    ∃ onlyA onlyB neither : Nat,
      a = z+onlyA ∧ b = z+onlyB ∧ w = z+onlyA+onlyB+neither := by
  constructor
  · intro h
    refine ⟨a-z,b-z,w+z-a-b,?_,?_,?_⟩ <;> omega
  · rintro ⟨p,q,r,h1,h2,h3⟩
    omega

-- Twin classes are equivalence classes for any symmetric adjacency relation.
def Twin {V : Type} (adj : V → V → Prop) (u v : V) : Prop :=
  ∀ x, x ≠ u → x ≠ v → (adj u x ↔ adj v x)

theorem twin_trans {V : Type} {adj : V → V → Prop}
    (sym : ∀ a b, adj a b ↔ adj b a) {u v w : V}
    (huv : Twin adj u v) (hvw : Twin adj v w) : Twin adj u w := by
  classical
  intro x hxu hxw
  by_cases hxv : x = v
  · subst x
    -- If the endpoints coincide the result is immediate. Otherwise compare
    -- the three off-diagonal entries using symmetry and the two twin laws.
    by_cases huw : u = w
    · subst w
      rfl
    · have h2 := huv w (Ne.symm huw) (Ne.symm hxw)
      have h3 := hvw u (Ne.symm hxu) huw
      exact (sym u v).trans (h3.trans ((sym w u).trans (h2.trans (sym v w))))
  · exact (huv x hxu hxv).trans (hvw x hxv hxw)

#print axioms X_Xi
#print axioms Xi_X
#print axioms quartic
#print axioms transformed_directions
#print axioms direction_add
#print axioms interval_two
#print axioms interval_three
#print axioms overlap_count_iff
#print axioms twin_trans

end GoldenRepair29
