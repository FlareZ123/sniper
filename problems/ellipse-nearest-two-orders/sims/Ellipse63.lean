import Std
open Std Lean.Grind
namespace Ellipse63
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
section Ordered
variable {F : Type} [CommRing F] [LE F] [LT F] [LawfulOrderLT F]
  [IsLinearOrder F] [OrderedRing F]

theorem crossing_forces_exception (L N p u : F) (h : N+L < p+u) :
    N < p ∨ L < u := by grind

theorem outer_impossible (L M N p q h u v : F)
    (cpq : L+v < p+q) (cpu : N+L < p+u)
    (cvu : N+q < v+u) (cvh : p+M < v+h) (cqh : L+M < q+h)
    (o0 : v ≤ N) (e0 : N < p) (o3 : v ≤ M) (e3 : M < q)
    (w1 : u ≤ L ∨ q ≤ L) (w2 : h ≤ L ∨ p ≤ L)
    (w4 : u ≤ N ∨ u ≤ M ∨ h ≤ N ∨ h ≤ M) : False := by grind

theorem mixed_consequences (L M N p q h u v : F)
    (cpu : N+L < p+u) (cvu : N+q < v+u)
    (cvh : p+M < v+h) (cqh : L+M < q+h)
    (s0 : p ≤ N) (w1 : q ≤ L) (e1 : L < u)
    (s2 : h ≤ L) (w3 : v ≤ M) (e3 : M < q)
    (w4 : u ≤ N ∨ u ≤ M ∨ h ≤ N ∨ h ≤ M) :
    h ≤ N ∧ p < h ∧ p < L := by grind

-- The real sign implication after extracting the exact positive factor y-z.
theorem cap_sign (R B x y z : F) (hR : 0 < R) (hB : 0 < B)
    (hBR : B < R) (hyz : z < y)
    (hcomp : (z-y)*(B*(z+y)-2*R*x) ≥ 0) :
    (z ≤ 0 → z < x) ∧ (x < 0 → z < 0 ∧ z < x) := by
  have hbracket : B*(z+y)-2*R*x ≤ 0 := by
    apply Classical.byContradiction
    intro hn
    have hb : 0 < B*(z+y)-2*R*x := by grind
    have hzy : z-y < 0 := by grind
    have hp := OrderedRing.mul_lt_mul_of_pos_right (c := B*(z+y)-2*R*x) hzy hb
    grind
  have hfirst : z ≤ 0 → z < x := by
    intro hz
    apply Classical.byContradiction
    intro hn
    have hx : x ≤ z := by grind
    have hRz := OrderedRing.mul_lt_mul_of_pos_left (c := R) hyz hR
    have hRx : R*x ≤ R*z := OrderedRing.mul_le_mul_of_nonneg_left hx (by grind)
    by_cases h : 0 ≤ z+y
    · have hprod := OrderedRing.mul_nonneg (a := B) (b := z+y) (by grind) h
      by_cases hxn : x < 0
      · have hneg := OrderedRing.mul_lt_mul_of_pos_left (c := R) hxn hR
        grind
      · have hx0 : x = 0 := by grind
        have hz0 : z = 0 := by grind
        have hzp : 0 < z+y := by grind
        have hpos := OrderedRing.mul_lt_mul_of_pos_left (c := B) hzp hB
        grind
    · have hneg : 0 < -(z+y) := by grind
      have hp := OrderedRing.mul_lt_mul_of_pos_right (c := -(z+y)) hBR hneg
      grind
  constructor
  · exact hfirst
  · intro hx
    have hz : z < 0 := by
      apply Classical.byContradiction
      intro hn
      have hz0 : 0 ≤ z := by grind
      have hsum : 0 < z+y := by grind
      have hp := OrderedRing.mul_lt_mul_of_pos_left (c := B) hsum hB
      have hn := OrderedRing.mul_lt_mul_of_pos_left (c := R) hx hR
      grind
    exact ⟨hz, hfirst (by grind)⟩

-- Polynomial identity in the opposite-cap distance difference; square roots
-- are represented by positive heights and their defining square equations.
theorem cap_difference (R x z y u vz vy B : F)
    (hz : vz*vz = 1-z*z) (hy : vy*vy = 1-y*y)
    (hB : (B-(R-1))*(vz+vy) = -2*u)
    (hs : 0 < vz+vy) :
    R*(x-z)*(x-z)+(u+vz)*(u+vz) -
      (R*(x-y)*(x-y)+(u+vy)*(u+vy)) =
      (z-y)*(B*(z+y)-2*R*x) := by
  have h1 : (vz-vy)*(vz+vy) = -(z-y)*(z+y) := by grind
  have h2 : (vz+vy) * (2*u*(vz-vy) - (z-y)*(B-(R-1))*(z+y)) = 0 := by grind
  have h3 : 2*u*(vz-vy) - (z-y)*(B-(R-1))*(z+y) = 0 := by
    by_cases hpos : 0 < 2*u*(vz-vy) - (z-y)*(B-(R-1))*(z+y)
    · have h := OrderedRing.mul_lt_mul_of_pos_left (c := vz+vy) hpos hs
      grind
    · by_cases hneg : 2*u*(vz-vy) - (z-y)*(B-(R-1))*(z+y) < 0
      · have h := OrderedRing.mul_lt_mul_of_pos_left (c := vz+vy) hneg hs
        grind
      · grind
  grind

-- W on the upper closed half; the signed difference is strictly positive.
theorem mixed_upper_difference (R x0 z w s u t : F)
    (hR : 1 < R) (hx : z < x0) (hx0 : x0 < 0)
    (hw : 0 ≤ w) (hs : 0 ≤ s) (hu : 0 ≤ u) (ht : 0 ≤ t)
    (hu2 : u*u = 1-x0*x0) (ht2 : t*t = 1-z*z) :
    R*(w-z)*(w-z)+(s+t)*(s+t) > R*(w-x0)*(w-x0)+(s-u)*(s-u) := by
  have hA : 0 < x0-z := by grind
  have hB : 0 < -(x0+z) := by grind
  have hp := OrderedRing.mul_lt_mul_of_pos_left (c := R-1) hB (by grind)
  have hwprod := OrderedRing.mul_nonneg (a := R) (b := w) (by grind) hw
  have hC : 0 < 2*R*w-(R-1)*(x0+z) := by grind
  have hD := OrderedRing.mul_lt_mul_of_pos_left (c := x0-z) hC hA
  have hE := OrderedRing.mul_nonneg (a := s) (b := t+u) hs (by grind)
  have heq : R*(w-z)*(w-z)+(s+t)*(s+t) - (R*(w-x0)*(w-x0)+(s-u)*(s-u)) =
      (x0-z)*(2*R*w-(R-1)*(x0+z))+2*s*(t+u) := by grind
  grind


-- A division-free identity for the stationary-normal chord parameter.
theorem normal_parameter (R c s x y lam p q : F)
    (hc : c*c+s*s=1) (ha : x*x+y*y=1)
    (hx : R*x=(R-lam)*c) (hy : y=(1-lam)*s)
    (hp : p=c*c+R*s*s) (hq : q=c*c+R*R*s*s) :
    lam*(lam*q-2*R*p)=0 := by
  have hs : (R*x)*(R*x)+R*R*y*y=R*R := by grind
  grind

-- Algebraic replacement for differentiating the cap-envelope rational function.
theorem cap_envelope (R q : F) :
    R*(R-2)^3*q*q-(R*R-q)*((R-1)*q-2*R)^2 =
      (q-2*R)^2*((R-1)^2*q-R*R) := by grind

theorem cap_envelope_nonneg (R q : F) (hr : 2 ≤ R) (hq : 2*R ≤ q) :
    0 ≤ R*(R-2)^3*q*q-(R*R-q)*((R-1)*q-2*R)^2 := by
  have h0 := OrderedRing.mul_nonneg (a := R-1) (b := R-1) (by grind) (by grind)
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left (c := (R-1)*(R-1)) hq h0
  have h2 := OrderedRing.mul_nonneg (a := R-2) (b := 2*R-1) (by grind) (by grind)
  have h3 := OrderedRing.mul_nonneg (a := R) (b := (R-2)*(2*R-1)) (by grind) h2
  have h4 : 0 ≤ (R-1)^2*q-R*R := by grind
  have h5 := OrderedRing.mul_nonneg (a := q-2*R) (b := q-2*R) (by grind) (by grind)
  have h6 := OrderedRing.mul_nonneg (a := (q-2*R)^2) (b := (R-1)^2*q-R*R) (by grind) h4
  rw [cap_envelope]
  exact h6

theorem normal_length_factor (R q : F) :
    4*R*(q+R)^3-27*R*R*q*q=R*(q-2*R)^2*(4*q+R) := by grind

theorem rho_factor (R : F) :
    64*R*R-9*(R+1)^3=(3-R)*(9*R*R-10*R-3) := by grind

-- Degenerate endpoint R=2, opposite minor tip: strict maximum of distance,
-- not a local minimum, except at the tip itself. y is the ordinate of Q.
theorem endpoint_squared_distance (y : F) :
    2*(1-y*y)+(1-y)*(1-y)=4-(y+1)*(y+1) := by grind

end Ordered

-- Pure finite pigeonhole. Here the index denotes a short-side doublet;
-- cap(i) is the cap of one chosen exceptional endpoint of that doublet.
theorem at_most_two_doublets (n : Nat) (cap : Fin n → Bool)
    (sep : ∀ i j, i ≠ j → cap i ≠ cap j) : n ≤ 2 := by
  apply Classical.byContradiction
  intro h
  let i : Fin n := ⟨0, by omega⟩
  let j : Fin n := ⟨1, by omega⟩
  let k : Fin n := ⟨2, by omega⟩
  have hij := sep i j (by intro h; have := congrArg Fin.val h; simp [i,j] at this)
  have hik := sep i k (by intro h; have := congrArg Fin.val h; simp [i,k] at this)
  have hjk := sep j k (by intro h; have := congrArg Fin.val h; simp [j,k] at this)
  cases hi : cap i <;> cases hj : cap j <;> cases hk : cap k <;> simp_all

-- An end-to-end logical bridge from one eligible endpoint per doublet and
-- pairwise cap separation, with no choice of endpoints assumed as an input.
theorem cap_cover_bound (n : Nat) (eligible : Fin n → Bool → Prop)
    (cap : Fin n → Bool → Bool)
    (ex : ∀ i, ∃ e, eligible i e)
    (sep : ∀ i j e f, i ≠ j → eligible i e → eligible j f → cap i e ≠ cap j f) : n ≤ 2 := by
  classical
  let e (i : Fin n) : Bool := Classical.choose (ex i)
  apply at_most_two_doublets n (fun i => cap i (e i))
  intro i j h
  exact sep i j (e i) (e j) h (Classical.choose_spec (ex i)) (Classical.choose_spec (ex j))

#print axioms crossing_forces_exception
#print axioms outer_impossible
#print axioms mixed_consequences
#print axioms cap_sign
#print axioms cap_difference
#print axioms mixed_upper_difference
#print axioms normal_parameter
#print axioms cap_envelope
#print axioms cap_envelope_nonneg
#print axioms normal_length_factor
#print axioms rho_factor
#print axioms endpoint_squared_distance
#print axioms at_most_two_doublets
#print axioms cap_cover_bound
end Ellipse63
