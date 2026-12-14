import Std

namespace PathParity121

def spin (b : Bool) : Int := if b then 1 else -1

def pairSum (q : Bool × Bool) : Int := spin q.1 + spin q.2

def sumPairs : List (Bool × Bool) → Int
  | [] => 0
  | q :: qs => pairSum q + sumPairs qs

theorem opposite_spin (b : Bool) : spin b + spin (!b) = 0 := by
  cases b <;> decide

theorem all_opposite (qs : List (Bool × Bool))
    (h : ∀ q ∈ qs, q.2 = !q.1) : sumPairs qs = 0 := by
  induction qs with
  | nil => rfl
  | cons q qs ih =>
    have hq : q.2 = !q.1 := h q (by simp)
    have hr : ∀ a ∈ qs, a.2 = !a.1 := by
      intro a ha
      exact h a (by simp [ha])
    simp [sumPairs, pairSum, hq, opposite_spin, ih hr]

theorem one_equal (a : Bool) (qs : List (Bool × Bool))
    (h : ∀ q ∈ qs, q.2 = !q.1) :
    sumPairs ((a, a) :: qs) = 2 * spin a := by
  simp [sumPairs, pairSum, all_opposite qs h]
  omega

theorem unreversed_interior (t : Bool) (s : Int) (h : s = 0) :
    s + spin t + spin t = 2 * spin t := by omega

theorem reversed_interior (t : Bool) (s : Int) (h : s = 2 * spin t) :
    s + spin t + spin (!t) = 2 * spin t := by
  have z := opposite_spin t
  omega

theorem double_reversed_interior (t : Bool) (s : Int) (h : s = 4 * spin t) :
    s + spin (!t) + spin (!t) = 2 * spin t := by
  have z := opposite_spin t
  omega

-- At an internal vertex, suppressing two incidences lowers the half degree
-- by one. The unreversed pair preserves red parity; one reversal flips it.
theorem internal_parity (k p r : Int)
    (hp : p % 2 = (k + 1) % 2) (hr : r % 2 = p % 2) :
    r % 2 = (k - 1) % 2 := by omega

theorem switch_parity (k p r : Int)
    (hp : p % 2 = (k + 1) % 2) (hr : r % 2 = (p + 1) % 2) :
    r % 2 ≠ (k - 1) % 2 := by omega

-- The cyclic transition word has an even number of opposite transitions.
-- At a vertex with m visits and e equal transitions its red parity is m-e.
theorem circuit_wrap (edges eq par : Int)
    (h : par % 2 = (edges - eq) % 2) (hp : par % 2 = 0) :
    (edges - eq) % 2 = 0 := by omega

def parityAfter (p : Bool) (switches : List Bool) : Bool :=
  switches.foldl (fun x y => x ^^ y) p

theorem matched_odd_component (p : Bool) (h : p = true) :
    parityAfter p [true] = false := by cases p <;> simp_all [parityAfter]

-- A forest of one-incidence odd reservoirs attached to independent phase
-- bases is solved simultaneously by one explicit assignment per leaf.
theorem phase_star {α β : Type} (base : β → Bool) (parent : α → β)
    (relative : α → Bool) : ∃ leaf : α → Bool,
    ∀ a, (leaf a ^^ base (parent a)) = relative a := by
  refine ⟨fun a => relative a ^^ base (parent a), ?_⟩
  intro a
  change ((relative a ^^ base (parent a)) ^^ base (parent a)) = relative a
  cases relative a <;> cases base (parent a) <;> decide

theorem mixed_same_spin (B C s : Int) (hB : B = 0 ∨ B = 1)
    (hC : C = 0 ∨ C = 1) (hne : B ≠ C) :
    (4*B+s) % 8 ≠ (4*C+s) % 8 := by omega

theorem different_middle (B C s t : Int)
    (hs : s % 4 = 0) (ht : t % 4 = 2) :
    (4*B+s) % 8 ≠ (4*C+t) % 8 := by omega

-- Two degree-two leaves with opposite forced bits have opposite high phases;
-- they cannot both agree modulo eight with the mixed-residue common center.
theorem path_sector_obstruction (a b : Bool) (z : Int) (h : a ≠ b) :
    ¬ ((2*spin a-z)%8 = 0 ∧ (2*spin b-z)%8 = 0) := by
  cases a <;> cases b <;> simp [spin] at * <;> omega

-- An exact 12-root, 12-normal instance of the infinite family.
def E : List (Nat × Nat) := [(0,1),(1,2),(3,4),(4,5),(5,6),(6,7),(8,9),(10,11),
 (0,8),(8,10),(10,3),(3,0),(2,5),(4,1),(6,1),(0,12),(3,12),(4,13),(5,13),
 (6,14),(7,14),(2,15),(2,15),(3,16),(3,16),(4,17),(4,17),(5,18),(5,18),
 (6,19),(6,19),(8,20),(9,20),(8,21),(8,21),(10,22),(11,22),(11,23),(11,23)]
def x : List Int := [-1,-1,1,-1,-1,1,-1,1,1,-1,1,1,1,1,1,1,1,1,1,1,1,
 1,1,-1,-1,-1,-1,1,1,-1,-1,1,1,1,1,1,1,-1,-1]
def p : List Int := [1,0,1,0,1,0,1,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0]
def degree (v : Nat) : Int := Int.ofNat ((E.filter (fun e => e.1 == v || e.2 == v)).length)
def vertexSpin (v : Nat) : Int := ((E.zip x).filter (fun q => q.1.1 == v || q.1.2 == v)).foldl (fun a q => a+q.2) 0
def weight (v : Nat) : Int := (2*degree v + vertexSpin v)%8

theorem family_witness :
    ((List.range 24).all (fun v => (degree v + vertexSpin v)/2%2 == p[v]!)) = true ∧
    (E.all (fun e => if e.1 < 12 && e.2 < 12 then weight e.1 != weight e.2 else true)) = true := by decide

end PathParity121

#print axioms PathParity121.all_opposite
#print axioms PathParity121.one_equal
#print axioms PathParity121.unreversed_interior
#print axioms PathParity121.reversed_interior
#print axioms PathParity121.double_reversed_interior
#print axioms PathParity121.internal_parity
#print axioms PathParity121.switch_parity
#print axioms PathParity121.circuit_wrap
#print axioms PathParity121.matched_odd_component
#print axioms PathParity121.phase_star
#print axioms PathParity121.mixed_same_spin
#print axioms PathParity121.different_middle
#print axioms PathParity121.path_sector_obstruction
#print axioms PathParity121.family_witness
