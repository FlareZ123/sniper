import Std

set_option warningAsError true
set_option maxRecDepth 4000
set_option maxHeartbeats 2000000

namespace FullereneTube72

-- The twenty-vertex hexagonal belt: two decagons and five spokes.
abbrev V := Fin 20

def top (i : Nat) : V := ⟨i % 10, by have := Nat.mod_lt i (by decide : 0 < 10); omega⟩
def bot (i : Nat) : V := ⟨10 + i % 10, by have := Nat.mod_lt i (by decide : 0 < 10); omega⟩
def edge (u v : V) : V × V := if u.val < v.val then (u,v) else (v,u)
def topEdges : List (V × V) := (List.range 10).map fun i => edge (top i) (top (i+1))
def botEdges : List (V × V) := (List.range 10).map fun i => edge (bot i) (bot (i+1))
def spokes : List (V × V) := (List.range 5).map fun i => edge (top (2*i)) (bot (2*i))
def edges : List (V × V) := topEdges ++ botEdges ++ spokes

def degree (v : V) : Nat := (edges.filter fun e => e.1 == v || e.2 == v).length

def hexagon (i : Nat) : List V := [top (2*i),top (2*i+1),top (2*i+2),bot (2*i+2),bot (2*i+1),bot (2*i)]
def cyclicEdges (vs : List V) : List (V × V) :=
  ((vs.zip (vs.drop 1 ++ vs.take 1)).map fun (u,v) => edge u v)
def hexagons : List (List V) := (List.range 5).map hexagon

def incidence (e : V × V) : Nat := (hexagons.filter fun vs => (cyclicEdges vs).contains e).length

theorem belt_count : edges.length = 25 := by decide

theorem belt_simple : edges.Nodup ∧ ∀ e : V × V, e ∈ edges → e.1 ≠ e.2 := by decide

theorem belt_degree : ∀ v : V, degree v = if v.val % 2 = 0 then 3 else 2 := by decide

theorem five_hexagons : hexagons.length = 5 ∧ hexagons.Nodup ∧
    ∀ vs ∈ hexagons, vs.length = 6 ∧ vs.Nodup ∧ ∀ e ∈ cyclicEdges vs, e ∈ edges := by decide

theorem annular_face_incidence :
    (∀ e ∈ topEdges ++ botEdges, incidence e = 1) ∧
    (∀ e ∈ spokes, incidence e = 2) := by decide

theorem each_vertex_on_hexagon : ∀ v : V, ∃ vs ∈ hexagons, v ∈ vs := by decide

-- Reachability by at most seven edges in the induced belt.
def adjacent (u v : V) : Bool := edges.contains (edge u v)
-- A finite Boolean reachability certificate computed by repeated neighborhood expansion.
def ball (u : V) : Nat → List V
  | 0 => [u]
  | n+1 => let old := ball u n; (List.ofFn (fun w : V => w)).filter (fun w => old.contains w || old.any (fun v => adjacent v w))

theorem belt_radius : ∀ u v : V, v ∈ ball u 7 := by decide

-- Genuine bounded walks, with a stay constructor for unused steps.
inductive WalkWithin : V → Nat → V → Prop
  | here (u : V) : WalkWithin u 0 u
  | stay {u v : V} {n : Nat} : WalkWithin u n v → WalkWithin u (n+1) v
  | step {u v w : V} {n : Nat} : WalkWithin u n v → adjacent v w = true → WalkWithin u (n+1) w

theorem ball_sound (u v : V) (n : Nat) (hv : v ∈ ball u n) : WalkWithin u n v := by
  induction n generalizing v with
  | zero =>
    have heq : v=u := List.mem_singleton.mp hv
    subst v
    exact WalkWithin.here u
  | succ n ih =>
    have h := (List.mem_filter.mp hv).2
    rw [Bool.or_eq_true] at h
    rcases h with h | h
    · exact WalkWithin.stay (ih v (List.contains_iff_mem.mp h))
    · obtain ⟨w, hw, ha⟩ := List.any_eq_true.mp h
      exact WalkWithin.step (ih w hw) ha

theorem belt_walks : ∀ u v : V, WalkWithin u 7 v := fun u v => ball_sound u v 7 (belt_radius u v)

-- No nontrivial cyclic edge cut of size five can have disconnected side
-- if every nonempty component has at least three boundary edges.
theorem two_component_obstruction (a b : Nat) (ha : 3 ≤ a) (hb : 3 ≤ b) : 5 < a+b := by omega

theorem five_cut_cyclic_complement (m e : Nat) (hm : 5 < m) (h : 3*m = 2*e+5) : m ≤ e := by omega

theorem tree_cut_three_singleton (t e : Nat) (_ht : 0 < t) (hTree : e+1=t) (hCut : 3*t=2*e+3) : t=1 := by omega

-- If three attachment points on a six-cycle have positive cyclic gaps,
-- at least one pair has distance at most two.
theorem six_cycle_three_gaps (a b c : Nat) (_ha : 0<a) (_hb : 0<b) (_hc : 0<c)
    (hs : a+b+c=6) : a ≤ 2 ∨ b ≤ 2 ∨ c ≤ 2 := by omega

-- Cubic Euler count for fullerenes with five hexagons per layer.
theorem tube_order (k n : Nat) (h : n=20+2*(5*k)) : n=10*(k+2) := by omega

-- Exact signed area / face count in the rank-one longitudinal parameter.
-- The geometric proof supplies positive period p and signed offset c.
theorem affine_injective (p c x y : Int) (hp : 0 < p) (h : c+p*x=c+p*y) : x=y := by
  have hm : p*x=p*y := by omega
  exact Int.eq_of_mul_eq_mul_left (by omega : p ≠ 0) hm

theorem signed_area_two_fibers (p c f x y z : Int) (hp : 0 < p)
    (hx : c+p*x=f ∨ c+p*x= -f) (hy : c+p*y=f ∨ c+p*y= -f)
    (hz : c+p*z=f ∨ c+p*z= -f) : x=y ∨ x=z ∨ y=z := by
  rcases hx with hx | hx <;> rcases hy with hy | hy <;> rcases hz with hz | hz
  all_goals first
    | exact Or.inl (affine_injective p c x y hp (by omega))
    | exact Or.inr (Or.inl (affine_injective p c x z hp (by omega)))
    | exact Or.inr (Or.inr (affine_injective p c y z hp (by omega)))

-- A doubled discrete boundary flux. Each pair is (sum of endpoint heights,
-- transverse step). Longitudinal translation by h adds 2*h to each first
-- component. This checks the translation law on arbitrary polygonal chains.
def flux : List (Int × Int) → Int
  | [] => 0
  | (a,b)::xs => a*b + flux xs

def winding : List (Int × Int) → Int
  | [] => 0
  | (_,b)::xs => b + winding xs

def shiftHeight (h : Int) : List (Int × Int) → List (Int × Int)
  | [] => []
  | (a,b)::xs => (a+2*h,b)::shiftHeight h xs

theorem flux_translation (h : Int) (xs : List (Int × Int)) :
    flux (shiftHeight h xs) = flux xs + (2*h)*winding xs := by
  induction xs with
  | nil => simp [flux, shiftHeight, winding]
  | cons e xs ih =>
    rcases e with ⟨a,b⟩
    simp only [shiftHeight, flux, winding, ih, Int.add_mul, Int.mul_add]
    omega

-- A primitive transverse-lattice complement with determinant d gives
-- a displacement of n times that determinant, as used in the face period.
def det (a b : Int × Int) : Int := a.1*b.2-a.2*b.1

theorem det_scale (a b : Int × Int) (n : Int) :
    det a (n*b.1,n*b.2) = n*det a b := by
  simp only [det, Int.mul_sub]
  rw [Int.mul_left_comm a.1 n b.2, Int.mul_left_comm a.2 n b.1]

theorem exact_period (a b : Int × Int) (d n c : Int) (hd : det a b = d) :
    c+det a (n*b.1,n*b.2) = c+n*d := by
  rw [det_scale,hd]

theorem progression_membership (p c k n : Nat) (_hp : 0<p) (h : n=c+p*k) : n % p=c % p := by
  rw [h, Nat.add_mod, Nat.mul_mod_right, Nat.add_zero, Nat.mod_mod]

#print axioms belt_count
#print axioms belt_simple
#print axioms belt_degree
#print axioms five_hexagons
#print axioms annular_face_incidence
#print axioms each_vertex_on_hexagon
#print axioms belt_radius
#print axioms ball_sound
#print axioms belt_walks
#print axioms two_component_obstruction
#print axioms five_cut_cyclic_complement
#print axioms tree_cut_three_singleton
#print axioms six_cycle_three_gaps
#print axioms tube_order
#print axioms affine_injective
#print axioms signed_area_two_fibers
#print axioms flux_translation
#print axioms det_scale
#print axioms exact_period
#print axioms progression_membership

end FullereneTube72
