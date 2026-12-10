import Std
set_option autoImplicit false
set_option warningAsError true
namespace Response108

abbrev Edge := Nat × Nat

def sq (x : Rat) : Rat := x*x

def vertexEnergy (vs : List Nat) (x : Nat → Rat) : Rat :=
  (vs.map (fun v => sq (x v))).sum

def degreeEnergy (es : List Edge) (x : Nat → Rat) : Rat :=
  (es.map (fun e => sq (x e.1) + sq (x e.2))).sum

def adjEnergy (es : List Edge) (x : Nat → Rat) : Rat :=
  (es.map (fun e => 2 * x e.1 * x e.2)).sum

def lapEnergy (es : List Edge) (x : Nat → Rat) : Rat :=
  (es.map (fun e => sq (x e.1 - x e.2))).sum

def signlessEnergy (es : List Edge) (x : Nat → Rat) : Rat :=
  (es.map (fun e => sq (x e.1 + x e.2))).sum

theorem lap_identity (es : List Edge) (x : Nat → Rat) :
    lapEnergy es x = degreeEnergy es x - adjEnergy es x := by
  induction es with
  | nil => change (0 : Rat) = 0 - 0; grind
  | cons e es ih =>
    simp only [lapEnergy,degreeEnergy,adjEnergy,List.map_cons,List.sum_cons] at ih ⊢
    simp only [sq] at ih ⊢
    grind

theorem signless_identity (es : List Edge) (x : Nat → Rat) :
    signlessEnergy es x = degreeEnergy es x + adjEnergy es x := by
  induction es with
  | nil => simp [signlessEnergy,degreeEnergy,adjEnergy,Rat.add_zero]
  | cons e es ih =>
    simp only [signlessEnergy,degreeEnergy,adjEnergy,List.map_cons,List.sum_cons] at ih ⊢
    simp only [sq] at ih ⊢
    grind

theorem sq_nonnegative (a : Rat) : 0 ≤ sq a := by
  unfold sq
  rcases Rat.nonneg_total a with h | h
  · exact Rat.mul_nonneg h h
  · have hh := Rat.mul_nonneg h h
    grind

theorem lap_nonnegative (es : List Edge) (x : Nat → Rat) : 0 ≤ lapEnergy es x := by
  induction es with
  | nil => simp [lapEnergy]
  | cons e es ih =>
    simp only [lapEnergy,List.map_cons,List.sum_cons] at ih ⊢
    have h := sq_nonnegative (x e.1 - x e.2)
    grind

theorem signless_nonnegative (es : List Edge) (x : Nat → Rat) : 0 ≤ signlessEnergy es x := by
  induction es with
  | nil => simp [signlessEnergy]
  | cons e es ih =>
    simp only [signlessEnergy,List.map_cons,List.sum_cons] at ih ⊢
    have h := sq_nonnegative (x e.1 + x e.2)
    grind

/-- The diagonal degree identity is the exact cubic boundary-stub condition.
The two quadratic-form inequalities are D >= diag(k), D <= diag(6-k). -/
theorem grounded_sandwich (vs : List Nat) (es : List Edge) (stubs : List Nat)
    (x : Nat → Rat)
    (hdeg : degreeEnergy es x + vertexEnergy stubs x = 3*vertexEnergy vs x) :
    vertexEnergy stubs x ≤ 3*vertexEnergy vs x - adjEnergy es x ∧
    3*vertexEnergy vs x - adjEnergy es x ≤ 6*vertexEnergy vs x - vertexEnergy stubs x := by
  have hL := lap_nonnegative es x
  have hS := signless_nonnegative es x
  rw [lap_identity] at hL
  rw [signless_identity] at hS
  grind

/-- The incidence-degree identity is obtained from a literal endpoint/stub
multiset equality, not assumed as an unexplained numerical constraint. -/
def endpoints (es : List Edge) : List Nat :=
  es.flatMap (fun e => [e.1,e.2])

theorem endpoint_energy (es : List Edge) (x : Nat → Rat) :
    vertexEnergy (endpoints es) x = degreeEnergy es x := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    simp only [endpoints, List.flatMap_cons, List.cons_append, List.nil_append,
      vertexEnergy, degreeEnergy, List.map_cons, List.sum_cons] at ih ⊢
    grind

theorem vertex_energy_append (vs ws : List Nat) (x : Nat → Rat) :
    vertexEnergy (vs ++ ws) x = vertexEnergy vs x + vertexEnergy ws x := by
  unfold vertexEnergy
  rw [List.map_append]
  induction vs with
  | nil => simp [Rat.zero_add]
  | cons v vs ih =>
    simp only [List.map_cons,List.cons_append,List.sum_cons] at ih ⊢
    grind

theorem vertex_energy_perm (vs ws : List Nat) (p : List.Perm vs ws)
    (x : Nat → Rat) : vertexEnergy vs x = vertexEnergy ws x := by
  induction p with
  | nil => rfl
  | cons a p ih => simp only [vertexEnergy,List.map_cons,List.sum_cons] at ih ⊢; grind
  | swap a b l => simp only [vertexEnergy,List.map_cons,List.sum_cons]; grind
  | trans p q hp hq => exact hp.trans hq

theorem grounded_sandwich_incidence (vs : List Nat) (es : List Edge)
    (stubs : List Nat) (x : Nat → Rat)
    (hdeg : List.Perm (endpoints es ++ stubs) (vs ++ vs ++ vs)) :
    vertexEnergy stubs x ≤ 3*vertexEnergy vs x - adjEnergy es x ∧
    3*vertexEnergy vs x - adjEnergy es x ≤ 6*vertexEnergy vs x - vertexEnergy stubs x := by
  apply grounded_sandwich
  have h := vertex_energy_perm _ _ hdeg x
  repeat rw [vertex_energy_append] at h
  rw [endpoint_energy] at h
  grind

/-- Variational comparison: exact inverse quadratic forms are the attained
maxima of a common linear term minus the two quadratic forms. This theorem
allows arbitrary carriers and needs no matrix-library assumptions. -/
theorem inverse_order_of_maxima {X : Type} (L Qlo Qhi : X → Rat)
    (xlo xhi : X) (horder : ∀ x, Qlo x ≤ Qhi x)
    (hlo : ∀ x, 2*L x-Qlo x ≤ 2*L xlo-Qlo xlo) :
    2*L xhi-Qhi xhi ≤ 2*L xlo-Qlo xlo := by
  have h1 := horder xhi
  have h2 := hlo xhi
  grind

/-- The maximum identity follows from a nonnegative difference energy. -/
theorem inverse_quadratic_maximum {X : Type} (L Q : X → Rat)
    (u : X) (R : X → Rat) (hR : ∀ x, 0 ≤ R x)
    (hexp : ∀ x, R x = Q x - 2*L x + Q u)
    (hs : L u = Q u) (x : X) :
    2*L x-Q x ≤ 2*L u-Q u := by
  have h := hR x
  rw [hexp x] at h
  grind

/-- An abstract rank/inertia bridge only needs this 2x2 determinant condition
on each prospective frontier adjacency. -/
theorem psd_pair_det (a b c : Rat)
    (h : ∀ x y : Rat, 0 ≤ a*x*x + 2*b*x*y + c*y*y) : b*b ≤ a*c := by
  have ha := h 1 0
  have hc := h 0 1
  have ha' : 0 ≤ a := by grind
  have hc' : 0 ≤ c := by grind
  by_cases hp : 0 < a
  · have hh := h b (-a)
    have hx : 0 ≤ a*(a*c-b*b) := by grind
    have hy : 0 ≤ a*c-b*b := by
      apply Classical.byContradiction
      intro hn
      have hn' : a*c-b*b < 0 := (Rat.not_le).1 hn
      have hneg := (Rat.mul_neg_iff_of_pos_left hp).2 hn'
      grind
    grind
  · have hz : a = 0 := by grind
    subst a
    have hh := h (c+1) (-b)
    have hx : 0 ≤ -(c+2)*(b*b) := by grind
    have hb : 0 ≤ b*b := sq_nonnegative b
    have he : b*b = 0 := by
      apply Classical.byContradiction
      intro hn
      have hp : 0 < b*b := by grind
      have hcpos : 0 < c+2 := by grind
      have hneg := Rat.mul_pos hcpos hp
      grind
    grind

/-- Integer convexity kernel: no integer lies strictly between 0 and 1. -/
theorem int_convex (a d : Int) : 2*a*d-a*(a+1) ≤ d*(d-1) := by
  have hz : 0 ≤ (d-a)*(d-a-1) := by
    by_cases h : d ≤ a
    · have h1 : d-a ≤ 0 := by omega
      have h2 : d-a-1 ≤ 0 := by omega
      exact Int.mul_nonneg_of_nonpos_of_nonpos h1 h2
    · have h1 : 0 ≤ d-a := by omega
      have h2 : 0 ≤ d-a-1 := by omega
      exact Int.mul_nonneg h1 h2
  grind

def degreePairs (ds : List Int) : Int := (ds.map (fun d => d*(d-1))).sum

theorem degree_pair_lower (a : Int) (ds : List Int) :
    2*a*ds.sum - (Int.ofNat ds.length)*a*(a+1) ≤ degreePairs ds := by
  induction ds with
  | nil => simp [degreePairs]
  | cons d ds ih =>
    simp only [List.sum_cons,List.length_cons,degreePairs,List.map_cons] at ih ⊢
    have h := int_convex a d
    grind

/-- The number of ordered length-two paths of a girth>=5 deep graph
has this exact balanced lower bound when its degree sum is a*n+b. -/
theorem balanced_pairs (a b : Int) (ds : List Int)
    (ht : ds.sum = a*(Int.ofNat ds.length)+b) :
    ((Int.ofNat ds.length)-b)*a*(a-1)+b*a*(a+1) ≤ degreePairs ds := by
  have h := degree_pair_lower a ds
  rw [ht] at h
  have he : 2*a*(a*(Int.ofNat ds.length)+b) - (Int.ofNat ds.length)*a*(a+1) = ((Int.ofNat ds.length)-b)*a*(a-1)+b*a*(a+1) := by grind
  rw [he] at h
  exact h

#print axioms lap_identity
#print axioms signless_identity
#print axioms lap_nonnegative
#print axioms signless_nonnegative
#print axioms grounded_sandwich
#print axioms endpoint_energy
#print axioms vertex_energy_append
#print axioms vertex_energy_perm
#print axioms grounded_sandwich_incidence
#print axioms inverse_order_of_maxima
#print axioms inverse_quadratic_maximum
#print axioms psd_pair_det
#print axioms int_convex
#print axioms degree_pair_lower
#print axioms balanced_pairs
end Response108
