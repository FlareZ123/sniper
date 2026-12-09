import Std.Tactic

/-! Independent local formal core for the four-port separation theorem.
    Integer oriented chains are tested coefficientwise. The geometric
    square/Dowker presentation and global surface topology are analytic. -/
namespace DowkerPort70

section Chains
variable {V : Type} [DecidableEq V]

/-- Coefficient of a directed arc at a chosen oriented test edge. -/
def arc (x y a b : V) : Int :=
  (if x = a ∧ y = b then 1 else 0) -
  (if x = b ∧ y = a then 1 else 0)

@[simp] theorem arc_self (x a b : V) : arc x x a b = 0 := by
  unfold arc
  by_cases h : x = a ∧ x = b
  · have h' : x = b ∧ x = a := ⟨h.2, h.1⟩
    simp [h]
  · have h' : ¬ (x = b ∧ x = a) := fun h' => h ⟨h'.2, h'.1⟩
    simp [h, h']

theorem arc_reverse (x y a b : V) : arc y x a b = - arc x y a b := by
  unfold arc
  have h₁ : (y = a ∧ x = b) ↔ (x = b ∧ y = a) := and_comm
  have h₂ : (y = b ∧ x = a) ↔ (x = a ∧ y = b) := and_comm
  simp only [h₁, h₂]
  omega

/-- Arc chain of a walk specified by its start and subsequent vertices. -/
def walkChain (a b : V) : V → List V → Int
  | _, [] => 0
  | x, y :: ys => arc x y a b + walkChain a b y ys

/-- The H-path of a terminal pair (the middle arc may be stationary). -/
def portPath (n : V → V) (x y a b : V) : Int :=
  arc x (n x) a b + arc (n x) (n y) a b + arc (n y) y a b

/-- Sum of terminal-pair H-paths along a terminal walk. -/
def portWalk (n : V → V) (a b : V) : V → List V → Int
  | _, [] => 0
  | x, y :: ys => portPath n x y a b + portWalk n a b y ys

/-- Append a last vertex without introducing an implicit closing edge. -/
def endVertex : V → List V → V
  | x, [] => x
  | _, y :: ys => endVertex y ys

/-- Exact telescope of terminal leaf edges, for arbitrary terminal walks. -/
theorem port_telescope (n : V → V) (a b x : V) (ys : List V) :
    portWalk n a b x ys =
      arc x (n x) a b + walkChain a b (n x) (ys.map n) +
      arc (n (endVertex x ys)) (endVertex x ys) a b := by
  induction ys generalizing x with
  | nil =>
      simp [portWalk, walkChain, endVertex]
      have h := arc_reverse (n x) x a b
      omega
  | cons y ys ih =>
      simp only [portWalk, portPath, List.map_cons, walkChain, endVertex, ih]
      have h := arc_reverse (n y) y a b
      omega

/-- Closed terminal walks lose every terminal leaf edge. -/
theorem closed_port_telescope (n : V → V) (a b x : V) (ys : List V)
    (h : endVertex x ys = x) :
    portWalk n a b x ys = walkChain a b (n x) (ys.map n) := by
  rw [port_telescope, h, arc_reverse (n x) x a b]
  omega

/-- A compressed walk of length four; stationary steps are permitted. -/
def fourChain (w x y z a b : V) : Int :=
  arc w x a b + arc x y a b + arc y z a b + arc z w a b

/-- Distinct endpoints of each compressed step have opposite bipartite colors. -/
def step (c : V → Bool) (x y : V) : Prop := x = y ∨ c x ≠ c y

/-- A short closed bipartite walk is either a simple square or has zero
    integral edge chain. Stationary padding covers shorter walks too. -/
theorem short_walk_zero (c : V → Bool) (w x y z a b : V)
    (h₁ : step c w x) (h₂ : step c x y)
    (h₃ : step c y z) (h₄ : step c z w)
    (h : ¬ (w ≠ x ∧ w ≠ y ∧ w ≠ z ∧ x ≠ y ∧ x ≠ z ∧ y ≠ z)) :
    fourChain w x y z a b = 0 := by
  by_cases hwx : w = x <;> by_cases hwy : w = y <;>
    by_cases hwz : w = z <;> by_cases hxy : x = y <;>
    by_cases hxz : x = z <;> by_cases hyz : y = z <;>
    simp_all [step, fourChain] <;>
    first | (have h := arc_reverse w x a b; have h2 := arc_reverse w y a b; have h3 := arc_reverse w z a b; have h4 := arc_reverse x y a b; have h5 := arc_reverse x z a b; have h6 := arc_reverse y z a b; omega) | (cases hcw : c w <;> cases hcx : c x <;> cases hcy : c y <;> cases hcz : c z <;> simp_all)

end Chains

/-- Incidence difference on the four-terminal free module. -/
def unit (i : Fin 4) (j : Fin 4) : Int := if i = j then 1 else 0

def diff (i j k : Fin 4) : Int := unit j k - unit i k

/-- Forest-path incidence sums telescope, including all possible lengths. -/
theorem diff_trans (i j k x : Fin 4) : diff i j x + diff j k x = diff i k x := by
  unfold diff
  omega

theorem diff_cycle (i j k l x : Fin 4) :
    diff i j x + diff j k x + diff k l x + diff l i x = 0 := by
  unfold diff
  omega

/-- Two chord components contribute e1,e2 and at most one joint relation.
    Any pair of distinct directions below is unimodular. -/
def chordVec : Fin 3 → Int × Int
  | 0 => (1, 0)
  | 1 => (0, 1)
  | 2 => (1, 1)

def det (u v : Int × Int) : Int := u.1 * v.2 - u.2 * v.1

theorem chord_unimodular : ∀ i j : Fin 3, i ≠ j →
    det (chordVec i) (chordVec j) = 1 ∨ det (chordVec i) (chordVec j) = -1 := by
  decide

/-- A connected degree-3/4 quadrangulated closed surface has the following
    curvature identity when every edge is in exactly two faces. -/
theorem surface_curvature (v e f n3 n4 : Nat)
    (hv : v = n3 + n4) (he : 2*e = 3*n3 + 4*n4)
    (hf : 4*f = 2*e) :
    4 * (Int.ofNat v - Int.ofNat e + Int.ofNat f) = Int.ofNat n3 := by
  change 4 * ((v : Int) - (e : Int) + (f : Int)) = (n3 : Int)
  omega

theorem rp2_deficits (a b x y : Nat)
    (h : 4*a - x = 4*b - y) (hx : x ≤ 4*a) (hy : y ≤ 4*b)
    (hxy : x+y = 4) (hab : b ≤ a) :
    (a=b ∧ x=2 ∧ y=2) ∨ (a=b+1 ∧ x=4 ∧ y=0) := by
  omega

/-- The all-rank regular extremum is the even rounding of 17r. -/
theorem even_round (n r : Nat) (h : 17*r ≤ n) (he : n % 2 = 0) :
    17*r + r%2 ≤ n := by omega

theorem regular_count (r : Nat) : (17*r+r%2)%2 = 0 := by omega

/-! Coordinate arithmetic for deck isometries of a flat square Klein bottle. -/

def coordDisp (a b y : Int) : Nat := a.natAbs + (b-2*y).natAbs

theorem coord_parity_lower (b y : Int) : (b%2).natAbs ≤ (b-2*y).natAbs := by
  have hb : b%2=0 ∨ b%2=1 := by omega
  rcases hb with hb | hb
  · simp [hb]
  · rw [hb]
    have hne : b-2*y ≠ 0 := by omega
    have hp := Int.natAbs_pos.mpr hne
    omega

theorem coord_min (a b y : Int) : coordDisp a b (b/2) ≤ coordDisp a b y := by
  unfold coordDisp
  have he : b-2*(b/2) = b%2 := by omega
  rw [he]
  have := coord_parity_lower b y
  omega

theorem coord_min_formula (a b : Int) : coordDisp a b (b/2) = a.natAbs + (b%2).natAbs := by
  unfold coordDisp
  have he : b-2*(b/2) = b%2 := by omega
  rw [he]

theorem coord_min_period (a b k : Int) :
    coordDisp a (b+2*k) ((b+2*k)/2) = coordDisp a b (b/2) := by
  rw [coord_min_formula, coord_min_formula]
  have : (b+2*k)%2 = b%2 := by omega
  rw [this]

theorem coord_axis_lower (a b : Int) (h : 4 ≤ coordDisp a b (b/2)) : 3 ≤ a.natAbs := by
  rw [coord_min_formula] at h
  have hb : b%2=0 ∨ b%2=1 := by omega
  rcases hb with hb | hb <;> simp [hb] at h <;> omega

theorem coord_double_not_four (a b : Int) (h : 4 ≤ coordDisp a b (b/2)) :
    6 ≤ (2*a).natAbs := by
  have ha := coord_axis_lower a b h
  rw [Int.natAbs_mul]
  change 6 ≤ 2*a.natAbs
  omega

/-- Diagonal reflection displacement; d=y-x is arbitrary. -/
def diagDisp (a b d : Int) : Nat := (a+d).natAbs + (b-d).natAbs

theorem diag_lower (a b d : Int) : (a+b).natAbs ≤ diagDisp a b d := by
  have h := Int.natAbs_add_le (a+d) (b-d)
  have he : a+d+(b-d)=a+b := by omega
  rw [he] at h
  exact h

theorem diag_min_formula (a b : Int) : diagDisp a b (-a) = (a+b).natAbs := by
  unfold diagDisp
  have h1 : a + -a = 0 := by omega
  have h2 : b - -a = a+b := by omega
  simp [h1,h2]

theorem diag_min_period (a b k : Int) :
    diagDisp (a+k) (b-k) (-(a+k)) = diagDisp a b (-a) := by
  rw [diag_min_formula, diag_min_formula]
  have he : a+k+(b-k)=a+b := by omega
  rw [he]

theorem diag_double_not_four (a b : Int) (h : 4 ≤ diagDisp a b (-a)) :
    8 ≤ (2*(a+b)).natAbs := by
  rw [diag_min_formula] at h
  rw [Int.natAbs_mul]
  change 8 ≤ 2*(a+b).natAbs
  omega

/-! Literal extremal 17-vertex block. A14 found this graph. Here the exact
    common-neighbor pattern of the four deficient ports is the additional
    ingredient in the regular all-rank construction. -/

def masks : Fin 9 → Nat
  | 0 => 240 | 1 => 204 | 2 => 60 | 3 => 43 | 4 => 23
  | 5 => 146 | 6 => 138 | 7 => 97 | 8 => 69

def adj (i : Fin 9) (j : Fin 8) : Bool := (masks i).testBit (7-j.val)

def rowDeg (i : Fin 9) : Nat := ((List.finRange 8).filter (adj i)).length

def colDeg (j : Fin 8) : Nat := ((List.finRange 9).filter (fun i => adj i j)).length

def common (i k : Fin 9) : Nat := ((List.finRange 8).filter (fun j => adj i j && adj k j)).length

theorem base_row_deg : ∀ i : Fin 9, rowDeg i = (if i.val < 5 then 4 else 3) := by decide

theorem base_col_deg : ∀ j : Fin 8, colDeg j = 4 := by decide

theorem base_port_pairs : ∀ i k : Fin 9, 5 ≤ i.val → 5 ≤ k.val → i < k →
    common i k = (if (i.val=5 ∧ k.val=6) ∨ (i.val=7 ∧ k.val=8) then 2 else 0) := by decide

def squares : List (Fin 9 × Fin 9 × Fin 8 × Fin 8) :=
  (List.finRange 9).flatMap (fun i => (List.finRange 9).flatMap (fun k =>
    (List.finRange 8).flatMap (fun j => ((List.finRange 8).filter (fun l =>
      i<k && j<l && adj i j && adj i l && adj k j && adj k l)).map (fun l => (i,k,j,l)))))

def squareEdgeCount (i : Fin 9) (j : Fin 8) : Nat :=
  (squares.filter (fun (a,b,c,d) => (i==a || i==b) && (j==c || j==d))).length

theorem base_squares : squares.length = 16 := by decide

theorem base_two_faces : ∀ i : Fin 9, ∀ j : Fin 8,
    squareEdgeCount i j = (if adj i j then 2 else 0) := by decide

def linkCountA (i : Fin 9) (j l : Fin 8) : Nat :=
  (squares.filter (fun (a,b,c,d) => (i==a || i==b) && ((j==c && l==d)||(l==c && j==d)))).length

def linkCountB (j : Fin 8) (i k : Fin 9) : Nat :=
  (squares.filter (fun (a,b,c,d) => (j==c || j==d) && ((i==a && k==b)||(k==a && i==b)))).length

theorem base_no_parallel_A : ∀ i : Fin 9, ∀ j l : Fin 8, linkCountA i j l ≤ 1 := by decide

theorem base_no_parallel_B : ∀ j : Fin 8, ∀ i k : Fin 9, linkCountB j i k ≤ 1 := by decide

def edgeList : List (Fin 9 × Fin 8) :=
  (List.finRange 9).flatMap (fun i => ((List.finRange 8).filter (adj i)).map (fun j => (i,j)))

theorem base_edges : edgeList.length = 32 := by decide

/-- Reachability closure of the literal bipartite graph, encoded by 0..16. -/
def literalAdj (x y : Fin 17) : Bool :=
  if hx : x.val < 9 then
    if hy : 9 ≤ y.val then adj ⟨x.val,hx⟩ ⟨y.val-9, by omega⟩ else false
  else if hy : y.val < 9 then adj ⟨y.val,hy⟩ ⟨x.val-9, by omega⟩ else false

def reach (r : Nat) (x : Fin 17) : Bool :=
  match r with
  | 0 => x.val == 0
  | r+1 => reach r x || (List.finRange 17).any (fun y => literalAdj x y && reach r y)

/-- A spanning sequence suffices instead of exponentially unfolding reach. -/
def connectedStep (seen : List (Fin 17)) (x : Fin 17) : Bool :=
  seen.any (literalAdj x)

def spanOrder : List (Fin 17) := [0,9,10,11,12,1,5,6,7,8,2,3,4,13,14,15,16]

def checkSpan : List (Fin 17) → List (Fin 17) → Bool
  | _, [] => true
  | seen, x::xs => connectedStep seen x && checkSpan (x::seen) xs

theorem base_spanning : checkSpan [0] spanOrder.tail = true := by decide

theorem base_spanning_all : ∀ x : Fin 17, x ∈ spanOrder := by decide

#print axioms arc_self
#print axioms arc_reverse
#print axioms port_telescope
#print axioms closed_port_telescope
#print axioms short_walk_zero
#print axioms diff_trans
#print axioms diff_cycle
#print axioms chord_unimodular
#print axioms surface_curvature
#print axioms rp2_deficits
#print axioms even_round
#print axioms regular_count
#print axioms coord_parity_lower
#print axioms coord_min
#print axioms coord_min_formula
#print axioms coord_min_period
#print axioms coord_axis_lower
#print axioms coord_double_not_four
#print axioms diag_lower
#print axioms diag_min_formula
#print axioms diag_min_period
#print axioms diag_double_not_four
#print axioms base_row_deg
#print axioms base_col_deg
#print axioms base_port_pairs
#print axioms base_squares
#print axioms base_two_faces
#print axioms base_no_parallel_A
#print axioms base_no_parallel_B
#print axioms base_edges
#print axioms base_spanning
#print axioms base_spanning_all
end DowkerPort70
