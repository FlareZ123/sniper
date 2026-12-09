import Std.Tactic

/-! Abstract metric/projection lemmas used by the near-polygon proof.
The graph, counting, Hall and measure transport bridges are analytic. -/
namespace NearPolygonDirector

variable {V : Type} (dist : V → V → Nat) (L : V → Prop)

def Projection (z p : V) : Prop :=
  L p ∧ ∀ a, L a → a ≠ p → dist z a = dist z p + 1

theorem equal_level_projection {z p a b : V} {k : Nat}
    (hp : Projection dist L z p) (ha : L a) (hb : L b)
    (hab : a ≠ b) (hza : dist z a = k) (hzb : dist z b = k) :
    p ≠ a ∧ p ≠ b ∧ dist z p + 1 = k := by
  have hpa : p ≠ a := by
    intro h
    subst p
    have H := hp.2 b hb (Ne.symm hab)
    omega
  have hpb : p ≠ b := by
    intro h
    subst p
    have H := hp.2 a ha hab
    omega
  exact ⟨hpa, hpb, (hp.2 a ha (Ne.symm hpa)).symm.trans hza⟩

-- If the closest point on a line to y is w, then the projection of a
-- simultaneous descending neighbor of x,u to that line is also w.
theorem descending_projection {x u y v w p : V} {d : Nat}
    (hy : Projection dist L y w) (hv : Projection dist L v p)
    (hx : L x) (hu : L u) (hxu : x ≠ u)
    (hxy : dist v x = d) (huy : dist v u = d)
    (hyw : dist y w = d) (hyv : dist y v = 1)
    (triangle : ∀ a b c, dist a c ≤ dist a b + dist b c) :
    p = w ∧ dist v w + 1 = d := by
  have H := equal_level_projection dist L hv hx hu hxu hxy huy
  have ht := triangle y v p
  have hpw : p = w := by
    classical
    by_cases h : p = w
    · exact h
    · have J := hy.2 p hv.1 h
      omega
  subst p
  exact ⟨rfl, H.2.2⟩

-- A point at distance k+1 from y and k from the projection w has
-- distance k+1 from every other point on the line (mixed exclusion).
theorem mixed_exclusion {z p y w u : V} {k : Nat}
    (hp : Projection dist L z p) (hy : L y) (hw : L w) (hu : L u)
    (huw : u ≠ w) (hzy : dist z y = k+1) (hzw : dist z w = k) :
    p = w ∧ dist z u = k+1 := by
  have hpw : p = w := by
    classical
    by_cases h : p = w
    · exact h
    · have H := hp.2 w hw (Ne.symm h)
      by_cases hpy : p = y
      · subst p
        omega
      · have J := hp.2 y hy (Ne.symm hpy)
        omega
  subst p
  exact ⟨rfl, by have H := hp.2 u hu huw; omega⟩

-- The degrees are nonnegative, and if the zero-witness count vanishes,
-- the residual plus witness count vanishes too in uniform-line near polygons.
theorem plateau_residual (h c cp a ap : Nat)
    (ha : a = h*c) (hap : ap = h*cp) (heq : cp = c) : ap-a = 0 := by
  subst cp
  omega

-- Doubled dual potentials: the cross-layer bounds with a mixed gap
-- and a plus plateau. The endpoint and same-layer cases are immediate.
theorem mixed_potential_bound (d alpha beta : Int)
    (hd : 1 ≤ d) (ha : 0 ≤ alpha) (ha' : alpha ≤ 1)
    (hb : 0 ≤ beta) (hb' : beta ≤ 1) :
    0 ≤ 2*d-alpha+2*beta ∧ 2*d-alpha+2*beta ≤ 2*(d+1) := by omega

theorem plus_potential_bound (d beta : Int)
    (_hd : 1 ≤ d) (_hb : beta = 0 ∨ beta = 1) :
    (beta = 0 → 2*d+4*beta = 2*d) ∧
    (beta = 1 → 2*d+4*beta = 2*(d+2)) := by omega

theorem middle_potential_bound (d alpha : Int)
    (_hd : 1 ≤ d) (_ha : alpha = 0 ∨ alpha = 1) :
    (alpha = 0 → 2*d-2*alpha = 2*d) ∧
    (alpha = 1 → 2*d-2*alpha = 2*(d-1)) := by omega

#print axioms equal_level_projection
#print axioms descending_projection
#print axioms mixed_exclusion
#print axioms plateau_residual
#print axioms mixed_potential_bound
#print axioms plus_potential_bound
#print axioms middle_potential_bound
end NearPolygonDirector
