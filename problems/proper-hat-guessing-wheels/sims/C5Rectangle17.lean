import Std
import Std.Tactic

namespace C5Rectangle17
abbrev Mask := BitVec 5
abbrev Color := Fin 5

def has (A : Mask) (x : Color) : Bool := A.getLsbD x.val

def edge (A B : Mask) (x y : Color) : Bool := has A x && has B y && (x != y)

def hitX (A B : Mask) (x y g : Color) : Bool := edge A B x y && (x == g)
def hitY (A B : Mask) (x y h : Color) : Bool := edge A B x y && (y == h)
def miss (A B : Mask) (x y g h : Color) : Bool := edge A B x y && (x != g) && (y != h)

def size5 (A : Mask) : Nat :=
  (has A 0).toNat + (has A 1).toNat + (has A 2).toNat + (has A 3).toNat + (has A 4).toNat
def edgeCount (A B : Mask) : Nat :=
  (edge A B 0 0).toNat + (edge A B 0 1).toNat + (edge A B 0 2).toNat + (edge A B 0 3).toNat + (edge A B 0 4).toNat + (edge A B 1 0).toNat + (edge A B 1 1).toNat + (edge A B 1 2).toNat + (edge A B 1 3).toNat + (edge A B 1 4).toNat + (edge A B 2 0).toNat + (edge A B 2 1).toNat + (edge A B 2 2).toNat + (edge A B 2 3).toNat + (edge A B 2 4).toNat + (edge A B 3 0).toNat + (edge A B 3 1).toNat + (edge A B 3 2).toNat + (edge A B 3 3).toNat + (edge A B 3 4).toNat + (edge A B 4 0).toNat + (edge A B 4 1).toNat + (edge A B 4 2).toNat + (edge A B 4 3).toNat + (edge A B 4 4).toNat
def missCount (A B : Mask) (g h : Color -> Color) : Nat :=
  (miss A B 0 0 (g 0) (h 0)).toNat + (miss A B 0 1 (g 1) (h 0)).toNat + (miss A B 0 2 (g 2) (h 0)).toNat + (miss A B 0 3 (g 3) (h 0)).toNat + (miss A B 0 4 (g 4) (h 0)).toNat + (miss A B 1 0 (g 0) (h 1)).toNat + (miss A B 1 1 (g 1) (h 1)).toNat + (miss A B 1 2 (g 2) (h 1)).toNat + (miss A B 1 3 (g 3) (h 1)).toNat + (miss A B 1 4 (g 4) (h 1)).toNat + (miss A B 2 0 (g 0) (h 2)).toNat + (miss A B 2 1 (g 1) (h 2)).toNat + (miss A B 2 2 (g 2) (h 2)).toNat + (miss A B 2 3 (g 3) (h 2)).toNat + (miss A B 2 4 (g 4) (h 2)).toNat + (miss A B 3 0 (g 0) (h 3)).toNat + (miss A B 3 1 (g 1) (h 3)).toNat + (miss A B 3 2 (g 2) (h 3)).toNat + (miss A B 3 3 (g 3) (h 3)).toNat + (miss A B 3 4 (g 4) (h 3)).toNat + (miss A B 4 0 (g 0) (h 4)).toNat + (miss A B 4 1 (g 1) (h 4)).toNat + (miss A B 4 2 (g 2) (h 4)).toNat + (miss A B 4 3 (g 3) (h 4)).toNat + (miss A B 4 4 (g 4) (h 4)).toNat

private theorem color_cases (x : Color) : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 := by
  have hx := x.isLt
  have hh : x.val=0 ∨ x.val=1 ∨ x.val=2 ∨ x.val=3 ∨ x.val=4 := by omega
  rcases hh with hh|hh|hh|hh|hh <;> first | exact Or.inl (Fin.ext hh) | exact Or.inr (Or.inl (Fin.ext hh)) | exact Or.inr (Or.inr (Or.inl (Fin.ext hh))) | exact Or.inr (Or.inr (Or.inr (Or.inl (Fin.ext hh)))) | exact Or.inr (Or.inr (Or.inr (Or.inr (Fin.ext hh))))

-- A proper candidate pair is either missed, or at least one of the two guesses hits.
theorem perEdge (A B : Mask) (x y g h : Color) :
  (edge A B x y).toNat ≤ (hitX A B x y g).toNat + (hitY A B x y h).toNat + (miss A B x y g h).toNat := by
  unfold hitX hitY miss
  cases he : edge A B x y <;> cases hg : x == g <;> cases hh : y == h <;> simp [he, hg, hh, bne]

-- Each fixed y has at most one hit from the x-player.
theorem colBound (A B : Mask) (y g : Color) :
  (hitX A B 0 y g).toNat + (hitX A B 1 y g).toNat + (hitX A B 2 y g).toNat + (hitX A B 3 y g).toNat + (hitX A B 4 y g).toNat ≤ (has B y).toNat := by
  rcases color_cases g with hg|hg|hg|hg|hg <;> subst g <;> simp [hitX,edge] <;> cases h : has B y <;> simp [h] <;> exact Bool.toNat_le _

-- Each fixed x has at most one hit from the y-player.
theorem rowBound (A B : Mask) (x h : Color) :
  (hitY A B x 0 h).toNat + (hitY A B x 1 h).toNat + (hitY A B x 2 h).toNat + (hitY A B x 3 h).toNat + (hitY A B x 4 h).toNat ≤ (has A x).toNat := by
  rcases color_cases h with hh|hh|hh|hh|hh <;> subst h <;> simp [hitY,edge] <;> cases hh : has A x <;> simp [hh] <;> exact Bool.toNat_le _

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem countIdentity : ∀ A B : Mask, edgeCount A B + size5 (A &&& B) = size5 A * size5 B := by decide

set_option maxHeartbeats 0 in
theorem rectangle_bound (A B : Mask) (g h : Color -> Color) :
  size5 A * size5 B ≤ size5 A + size5 B + size5 (A &&& B) + missCount A B g h := by
  rw [← countIdentity A B]
  unfold edgeCount size5 missCount
  have e00 := perEdge A B 0 0 (g 0) (h 0)
  have e01 := perEdge A B 0 1 (g 1) (h 0)
  have e02 := perEdge A B 0 2 (g 2) (h 0)
  have e03 := perEdge A B 0 3 (g 3) (h 0)
  have e04 := perEdge A B 0 4 (g 4) (h 0)
  have e10 := perEdge A B 1 0 (g 0) (h 1)
  have e11 := perEdge A B 1 1 (g 1) (h 1)
  have e12 := perEdge A B 1 2 (g 2) (h 1)
  have e13 := perEdge A B 1 3 (g 3) (h 1)
  have e14 := perEdge A B 1 4 (g 4) (h 1)
  have e20 := perEdge A B 2 0 (g 0) (h 2)
  have e21 := perEdge A B 2 1 (g 1) (h 2)
  have e22 := perEdge A B 2 2 (g 2) (h 2)
  have e23 := perEdge A B 2 3 (g 3) (h 2)
  have e24 := perEdge A B 2 4 (g 4) (h 2)
  have e30 := perEdge A B 3 0 (g 0) (h 3)
  have e31 := perEdge A B 3 1 (g 1) (h 3)
  have e32 := perEdge A B 3 2 (g 2) (h 3)
  have e33 := perEdge A B 3 3 (g 3) (h 3)
  have e34 := perEdge A B 3 4 (g 4) (h 3)
  have e40 := perEdge A B 4 0 (g 0) (h 4)
  have e41 := perEdge A B 4 1 (g 1) (h 4)
  have e42 := perEdge A B 4 2 (g 2) (h 4)
  have e43 := perEdge A B 4 3 (g 3) (h 4)
  have e44 := perEdge A B 4 4 (g 4) (h 4)
  have c0 := colBound A B 0 (g 0)
  have c1 := colBound A B 1 (g 1)
  have c2 := colBound A B 2 (g 2)
  have c3 := colBound A B 3 (g 3)
  have c4 := colBound A B 4 (g 4)
  have r0 := rowBound A B 0 (h 0)
  have r1 := rowBound A B 1 (h 1)
  have r2 := rowBound A B 2 (h 2)
  have r3 := rowBound A B 3 (h 3)
  have r4 := rowBound A B 4 (h 4)
  omega

#print axioms perEdge
#print axioms colBound
#print axioms rowBound
#print axioms countIdentity
#print axioms rectangle_bound
end C5Rectangle17
