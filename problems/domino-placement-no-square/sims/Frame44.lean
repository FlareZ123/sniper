import Boundary74

namespace Frame44
open Boundary74

-- A completed escape block fills THREE old neighbours, not only (2,2).
theorem escape_terminal {S : Occupancy} (h01 : S (0,1)) (h10 : S (1,0)) (h11 : ¬ S (1,1))
    (hn : New S (0,2) (1,2) (1,2))
    (hu : ∀ p, New S (0,2) (1,2) p → p = (1,2))
    (x y : Cell) (hor : Prop) :
    ¬ Basic (Boundary74.Add S (0,2) (1,2)) (1,2) hor (New S (0,2) (1,2)) x y := by
  let T := Boundary74.Add S (0,2) (1,2)
  have t01 : T (0,1) := Or.inl h01
  have t10 : T (1,0) := Or.inl h10
  have t02 : T (0,2) := by simp [T, Boundary74.Add]
  have t12 : T (1,2) := by simp [T, Boundary74.Add]
  have t22 : T (2,2) := hn.1.2.1
  have t13 : T (1,3) := hn.1.2.2.1
  have t11 : ¬ T (1,1) := by simp [T, Boundary74.Add, h11]
  intro hb
  change Basic T (1,2) hor (New S (0,2) (1,2)) x y at hb
  obtain ⟨ha,hb,hx,hy,hali,hperp⟩ := hb
  simp [Adj] at ha
  have hx11 : x = (1,1) := by
    rcases ha with h|h|h|h
    · subst x; exact False.elim (hx t22)
    · subst x; exact False.elim (hx t02)
    · subst x; exact False.elim (hx t13)
    · exact h
  subst x
  simp [Adj] at hb
  rcases hb with h|h|h|h
  · subst y
    apply leaf_move_illegal t11 t12 t22 hn hu hor
    exact ⟨by simp [Adj], by simp [Adj], hx, hy, hali, hperp⟩
  · subst y
    exact hy t01
  · subst y; exact hy t12
  · subst y
    exact hy t10

-- If a legal inward escape exists, it is the very last move of the game.
-- No assumption about a target board, parity, or a residual Hamilton path.
theorem extension_terminal {S P : Occupancy} (hs : HalfPlane S)
    (h00 : S (0,0)) (h01 : S (0,1)) (h10 : S (1,0))
    (h02 : ¬ S (0,2)) (h03 : ¬ S (0,3))
    (hp0 : P (0,-1)) (hP : ∀ p, P p → p.1 = 0)
    {x y : Cell} (hx : 0 ≤ x.1) (hy : 0 ≤ y.1)
    (hl : Legal S (0,1) True P x y) :
    x = (0,2) ∧ y = (1,2) ∧
      ∀ a b : Cell, ¬ Basic (Boundary74.Add S x y) y False (New S x y) a b := by
  obtain ⟨rfl,rfl,h11,hn,hu,_⟩ := extension_next hs h00 h01 h10 h02 h03 hp0 hP hx hy hl
  exact ⟨rfl,rfl,fun a b => escape_terminal h01 h10 h11 hn hu a b False⟩

#print axioms escape_terminal
#print axioms extension_terminal
end Frame44
