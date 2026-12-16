import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DaviesAllA19

/-- An alternating component is a cycle of at least two port edges, or a
    path of at least one. At most three boundary unmatched vertices, an even
    number, give at most one path per colour pair. -/
theorem at_most_one_path (unmatched paths : Nat)
    (h : unmatched = 2*paths) (hu : unmatched ≤ 3) : paths ≤ 1 := by omega

theorem component_bound (s cycles paths : Nat)
    (h : 2*cycles+paths ≤ s) : cycles+paths ≤ (s+paths)/2 := by omega

/-- Except for a three-port dependence with one open path in each of the
    three colour-pair systems, the number of full components is strictly
    smaller than the 2s removed child-port edges. -/
theorem break_count (s h1 h2 h3 : Nat) (hs : 2 ≤ s)
    (hh1 : h1 ≤ 1) (hh2 : h2 ≤ 1) (hh3 : h3 ≤ 1)
    (h : 2*s ≤ (s+h1)/2+(s+h2)/2+(s+h3)/2) :
    s = 3 ∧ h1 = 1 ∧ h2 = 1 ∧ h3 = 1 := by omega

/-- If one of the three exceptional systems has a path using all three
    ports, the total full-component count is at most five. -/
theorem exceptional_improvement (c1 c2 c3 : Nat)
    (h1 : c1 ≤ 2) (h2 : c2 ≤ 1) (h3 : c3 ≤ 2) : c1+c2+c3 < 6 := by omega

abbrev Label := Fin 3
def code (x : Label) : Nat := x.val+1
def swap (a b x : Label) : Label := if x = a then b else if x = b then a else x

def xorList : List Label → Nat
  | [] => 0
  | x::xs => code x ^^^ xorList xs

theorem swap_pair_xor : ∀ a b x y : Label,
    (x = a ∨ x = b) → (y = a ∨ y = b) →
    code (swap a b x) ^^^ code (swap a b y) = code x ^^^ code y := by decide

/-- Even many swaps within a single group's selected occurrences preserve
    its total binary vector. No multiplicity bound. -/
theorem swap_even_xor (a b : Label) (xs : List Label)
    (h : ∀ x ∈ xs, x = a ∨ x = b) (he : xs.length % 2 = 0) :
    xorList (xs.map (swap a b)) = xorList xs := by
  match xs with
  | [] => rfl
  | x::[] => simp at he
  | x::y::zs =>
    have hx := h x (List.mem_cons_self)
    have hy := h y (List.mem_cons_of_mem _ List.mem_cons_self)
    have hz : ∀ z ∈ zs, z = a ∨ z = b := by
      intro z hm
      exact h z (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hm))
    have hzEven : zs.length % 2 = 0 := by simp at he; omega
    have ih := swap_even_xor a b zs hz hzEven
    simp only [List.map_cons, xorList, ← Nat.xor_assoc, swap_pair_xor a b x y hx hy, ih]
termination_by xs.length

/-- Swapping one of two distinct colours in an all-distinct port makes
    a repeated tuple. The designated inequality is still true if it was
    not the removed pair. This declaration treats either surviving pair. -/
theorem endpoint_swap : ∀ a b c : Label,
    a ≠ b → a ≠ c → b ≠ c →
    swap a b a = b ∧ swap a b a ≠ c ∧ b ≠ c := by decide

theorem full_port_swap : ∀ a b c : Label,
    a ≠ b → a ≠ c → b ≠ c →
    swap a b a ≠ swap a b b ∧ swap a b a ≠ swap a b c ∧
    swap a b b ≠ swap a b c := by decide

/-- The nonzero label codes give the three nonzero vectors of F_2^2.
    Zero xor is equivalent to equal parity of all three colour counts. -/
def countCode (a b c : Bool) : Nat :=
    (if a then 1 else 0) ^^^ (if b then 2 else 0) ^^^ (if c then 3 else 0)

theorem parity_equivalence : ∀ a b c : Bool,
    countCode a b c = 0 ↔ (a = b ∧ b = c) := by decide

/-- A nonzero group sum contributes exactly two unmatched colour-pairs. -/
def oddPairs (a b c : Bool) : Nat :=
    (if a != b then 1 else 0) + (if a != c then 1 else 0) + (if b != c then 1 else 0)

theorem unmatched_budget : ∀ a b c : Bool,
    oddPairs a b c = (if countCode a b c = 0 then 0 else 2) := by decide

/-- Strict irreducible seven-port atom with group multiplicities 5,4,4,5,3.
    Ports 1,2,3 form the only exceptional dependence pattern after taking
    the parent-supported sum (no group of multiplicity <=3 suffices). -/
def ports : List (List Nat) := [[0,1,2],[3,0,1],[3,0,2],[3,1,2],
  [0,1,4],[0,3,4],[2,3,4]]

def groupMultiplicity (g : Nat) : Nat := (ports.filter (fun p => p.contains g)).length

theorem group_multiplicities : (List.range 5).map groupMultiplicity = [5,4,4,5,3] := by decide

def inMask (mask i : Nat) : Bool := mask.testBit i

def cross (mask g : Nat) : Bool :=
  ((ports.zipIdx).any fun (p,i) => inMask mask i && p.contains g) &&
  ((ports.zipIdx).any fun (p,i) => !inMask mask i && p.contains g)

def cutWidth (mask : Nat) : Nat := ((List.range 5).filter (cross mask)).length

def pop (mask : Nat) : Nat := ((List.range 7).filter (inMask mask)).length

theorem irreducible_example : (List.range 128).all (fun mask =>
  !(2 ≤ pop mask && pop mask ≤ 5) || decide (4 ≤ cutWidth mask)) = true := by decide

def before : List (List Nat) := [[2,1,3],[1,2,3],[2,1,3],[3,1,2],
  [2,3,1],[3,1,2],[2,1,3]]
def afterCycle : List (List Nat) := [[2,1,3],[2,1,3],[1,2,3],[3,1,2],
  [2,3,1],[3,1,2],[2,1,3]]
def afterPath : List (List Nat) := [[2,1,3],[3,1,3],[1,2,3],[2,1,2],
  [2,3,1],[3,1,2],[2,1,3]]

def groupLabels (ts : List (List Nat)) (g : Nat) : List Nat :=
  (ports.zip ts).flatMap fun (p,t) => (p.zip t).filterMap fun (x,v) => if x = g then some v else none

def balanced (ts : List (List Nat)) : Bool := (List.range 5).all fun g =>
  ((groupLabels ts g).foldl Nat.xor 0) == 0

def get (ts : List (List Nat)) (i j : Nat) : Nat := ((ts[i]?).getD [])[j]?.getD 0

def AOK (ts : List (List Nat)) : Bool :=
  (List.range 6).all fun i => decide (get ts (i+1) 0 ≠ get ts (i+1) (if i=1 then 2 else 1))

def isD (t : List Nat) : Bool := match t with
  | [a,b,c] => decide (a ≠ b ∧ a ≠ c ∧ b ≠ c)
  | _ => false

def defects (ts : List (List Nat)) : Nat := (ts.drop 1).filter isD |>.length

def partialSum (ts : List (List Nat)) (g : Nat) : Nat :=
  ((ports.zip ts).drop 1 |>.take 3 |>.flatMap fun (p,t) =>
    (p.zip t).filterMap fun (x,v) => if x = g then some v else none).foldl Nat.xor 0

theorem actual_dependency : (List.range 5).map (partialSum before) = [3,2,1,0,0] := by decide

theorem example_exchanges :
  [before,afterCycle,afterPath].all (fun ts => balanced ts && AOK ts) = true ∧
  defects before = 6 ∧ defects afterCycle = 6 ∧ defects afterPath = 4 ∧
  afterPath[0]? = before[0]? ∧ afterPath.drop 4 = before.drop 4 := by decide

#print axioms at_most_one_path
#print axioms component_bound
#print axioms break_count
#print axioms exceptional_improvement
#print axioms swap_pair_xor
#print axioms swap_even_xor
#print axioms endpoint_swap
#print axioms full_port_swap
#print axioms parity_equivalence
#print axioms unmatched_budget
#print axioms group_multiplicities
#print axioms irreducible_example
#print axioms actual_dependency
#print axioms example_exchanges

end DaviesAllA19
