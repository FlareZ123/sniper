import Std

namespace MixedCore46

/-- A reserved incidence pays two rank units. A higher-weight edge in a
    port hull still has at least one unit of excess. -/
theorem hull_reserve (w credit : Nat) (hw : 3 ≤ w) (hc : credit ≤ 2) :
    1 ≤ w-credit := by omega

/-- In a weight-two active edge, at most two hull tags receive credit. -/
theorem two_hull_excess (m selected : Nat) (hs : selected ≤ 2) (hm : selected ≤ m) :
    m-2 ≤ 2*m-2*selected := by omega

/-- A half-thick reserved edge with bottom at rank 0 and selected span 2
    cannot reach its opposite terminal, since its weight is at least 3. -/
theorem reserved_not_top (w r : Nat) (hw : 3 ≤ w) (hr : r ≤ 2) : r < w := by omega

/-- Accounting for the additional selected-reserve units in the local
    piece bound.  delta is the extra mixed witness in the exceptional case. -/
theorem piece_budget (f n g R E penalty delta : Nat)
    (hf : f=4*g+2*R+E) (hp : penalty+2 ≤ n+E+delta) :
    4*g+2*R+2+penalty ≤ f+n+delta := by omega

/-- Cost of thinning a higher-weight edge when the inflation marginal
    coefficient is at least three. -/
theorem pay_dummy (c w x v : Nat) (hc : 3 ≤ c) (hv : v ≤ x) :
    c*(2*w)+3*v ≤ c*(2*w+x) := by
  have h : 3*v ≤ c*x := Nat.mul_le_mul hc hv
  rw [Nat.mul_add]
  omega

/-- Cost of making a low-coefficient higher-weight edge fully thick.
    The reserved real failing incidences pay the increase. -/
theorem pay_thick (c w x : Nat) (hc : c ≤ 2) :
    c*(2*w+2) ≤ c*(2*w+x)+2*(2-min x 2) := by
  by_cases hx : 2 ≤ x
  · rw [Nat.min_eq_right hx, Nat.sub_self, Nat.mul_zero, Nat.add_zero]
    exact Nat.mul_le_mul_left c (by omega)
  · have hx' : x ≤ 2 := by omega
    rw [Nat.min_eq_left hx']
    have he : c*(2-x) ≤ 2*(2-x) := Nat.mul_le_mul_right (2-x) hc
    have hxsum : 2*w+2 = (2*w+x)+(2-x) := by omega
    rw [hxsum,Nat.mul_add]
    omega

/-- The factor numerical replacement: dummy cost paid by savings, reserve
    cost paid by the sharpened port inequality. -/
theorem replace_factor (actual newBase L X D V R : Nat)
    (hb : newBase+3*V ≤ actual+2*R)
    (hp : D+2*R ≤ L+X+3*V) :
    newBase+D ≤ actual+L+X := by omega

/-- Edge-forest formula using active and rank-two incident vertex counts. -/
theorem port_vertex_formula (g z c c2 v v2 : Nat)
    (hz : z ≤ g) (h1 : v=g+c) (h2 : v2=z+c2) :
    5*g+c-z+c2 = 4*(g-z)+2*z+v+v2 := by omega

/-- Adding a high edge activates at most two previously uncovered vertices. -/
theorem high_thin_dominates (B e v n cost : Nat)
    (hn : n≤2) (hc : 6≤cost) (hb : cost≤B) :
    B-cost+4*(e+1)+(v+n) ≤ B+4*e+v := by omega

/-- A high edge contributes at least four units even if it joins two
    already active vertices; removing it pays a base increase of <=4. -/
theorem high_thick_dominates (B e v n cost : Nat)
    (hn : n≤v) (he : 1≤e) (hc : cost≤4) :
    B+cost+4*(e-1)+(v-n) ≤ B+4*e+v := by omega

/-- A Boolean mask with opposite endpoint inputs keeps the other input;
    equal endpoint inputs reset it. Abstract lattice laws suffice. -/
theorem reset_or_keep {P : Type} (bot top x : P)
    (meet join : P → P → P)
    (mb : meet bot x=bot) (mt : meet top x=x)
    (jb : join bot x=x) (jt : join top x=top)
    (a b : Bool) :
    (if a then join (if b then top else bot) x
          else meet (if b then top else bot) x) =
    (if a=b then (if a then top else bot) else x) := by
  cases a <;> cases b <;> simp [mb,mt,jb,jt]

#print axioms hull_reserve
#print axioms two_hull_excess
#print axioms reserved_not_top
#print axioms piece_budget
#print axioms pay_dummy
#print axioms pay_thick
#print axioms replace_factor
#print axioms port_vertex_formula
#print axioms high_thin_dominates
#print axioms high_thick_dominates
#print axioms reset_or_keep

end MixedCore46
