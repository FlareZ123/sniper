import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DaviesMixedPair19

/-- The selected internal pair occurs at an A neighbour with labels y,z.
    After dropping the other equality, its freely chosen label makes the
    neighbour good without violating the selected inequality. -/
theorem free_pair_good (y z : Fin 3) :
    ∃ x : Fin 3, x ≠ y ∧ (x = z ∨ y = z) := by
  by_cases h : y = z
  · let x : Fin 3 := ⟨(y.val + 1) % 3, Nat.mod_lt _ (by decide)⟩
    have hx : x ≠ y := by
      intro e
      have he := congrArg Fin.val e
      simp [x] at he
      have hy := y.isLt
      omega
    exact ⟨x, hx, Or.inr h⟩
  · exact ⟨z, Ne.symm h, Or.inl rfl⟩

/-- After an edge is dropped, an equality or inequality at an endpoint
    can always be filled, independently of other constraints. -/
theorem free_endpoint (isEq : Bool) (y : Fin 3) :
    ∃ x : Fin 3, if isEq then x = y else x ≠ y := by
  cases isEq
  · obtain ⟨x,h,_⟩ := free_pair_good y y
    exact ⟨x,h⟩
  · exact ⟨y,rfl⟩

/-- Every length-two inequality path extends arbitrary endpoint labels. -/
theorem two_inequalities : ∀ a b : Fin 3,
    ∃ x : Fin 3, x ≠ a ∧ x ≠ b := by decide

/-- Unbounded path extension with any endpoints, for >=2 inequalities. -/
def DifferentPath (a b : Fin 3) : Nat → Prop
  | 0 => a = b
  | n+1 => ∃ c : Fin 3, a ≠ c ∧ DifferentPath c b n

theorem longer_inequality_path (n : Nat) (a b : Fin 3) :
    DifferentPath a b (n+2) := by
  induction n generalizing a with
  | zero =>
    obtain ⟨x,hx,hy⟩ := two_inequalities a b
    exact ⟨x,Ne.symm hx,b,hy,rfl⟩
  | succ n ih =>
    obtain ⟨x,hx,_⟩ := free_pair_good a a
    exact ⟨x,Ne.symm hx,ih x⟩

/-- Three two-element lists on a triangle, unless their forbidden labels
    are all equal. This is the only all-unfixed tight-tree case. -/
theorem triangle_forbids : ∀ a b c : Fin 3, ¬ (a = b ∧ b = c) →
    ∃ x y z : Fin 3, x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ x ≠ a ∧ y ≠ b ∧ z ≠ c := by decide

/-- A fixed triple occurrence leaves an edge; distinct unary forbids
    on the other positions never obstruct it. -/
theorem one_fixed_two_forbids : ∀ a b c : Fin 3, b ≠ c →
    ∃ x y : Fin 3, x ≠ y ∧ x ≠ a ∧ y ≠ a ∧ x ≠ b ∧ y ≠ c := by decide

/-- Boundary tight-tree slot identity and budget, for an arbitrary number
    of triangles m and special edges s. -/
theorem tight_tree_budget (m s u : Nat) (_hm : 0 < m+s)
    (h : 2*(m+s-1)+u ≥ 3*m+2*s) (hu : u+s ≤ 3) : m+s ≤ 1 := by omega

/-- Private coordinate: if other rows vanish at a pair group, an injective
    projection on the selected span rules out nonzero summands. Abstract
    coordinate type; no finite enumeration is involved. -/
theorem private_projection {R C : Type} (zeroR : R) (zeroC : C)
    (proj : R → C) (h0 : proj zeroR = zeroC)
    (hInj : Function.Injective proj) (r : R) (hr : proj r = zeroC) : r = zeroR :=
  hInj (hr.trans h0.symm)

/-- A strict 8-port atom: parent 4, BC ports 0,1,2,6; A ports 3,5,7.
    Pairs 0..3,8,9; triples 4..7. The first three BC equalities and
    inequality at port 3 form an inconsistent relation cycle. -/
def ports : List (List Nat) := [[0,3,4],[1,0,5],[2,1,6],[3,2,7],
  [6,8,7],[5,9,8],[4,9,6],[5,7,4]]

def inMask (mask i : Nat) : Bool := mask.testBit i

def cross (mask g : Nat) : Bool :=
  ((ports.zipIdx).any fun (p,i) => inMask mask i && p.contains g) &&
  ((ports.zipIdx).any fun (p,i) => !inMask mask i && p.contains g)

def cutWidth (mask : Nat) : Nat := ((List.range 10).filter (cross mask)).length

def pop (mask : Nat) : Nat := ((List.range 8).filter (inMask mask)).length

theorem irreducible_example : (List.range 256).all (fun mask =>
  !(2 ≤ pop mask && pop mask ≤ 6) || decide (4 ≤ cutWidth mask)) = true := by decide

theorem cycle_obstruction : ∀ a b c d : Fin 3,
  a = d → b = a → c = b → d ≠ c → False := by
  intro a b c d h1 h2 h3 h4
  exact h4 (h1.symm.trans (h2.symm.trans h3.symm))

def tuplesD : List (List Nat) := [[1,2,1],[1,1,1],[1,1,1],[2,1,1],
  [2,1,3],[2,1,1],[2,1,3],[3,2,3]]
def tuples112 : List (List Nat) := [[1,2,1],[1,1,1],[1,1,1],[2,1,1],
  [2,2,3],[2,3,2],[2,3,3],[3,2,3]]
def tuples122 : List (List Nat) := [[1,2,1],[1,1,1],[1,1,1],[2,1,1],
  [2,3,3],[2,3,3],[2,3,3],[3,2,3]]
def tuples121 : List (List Nat) := [[1,2,1],[1,1,1],[1,1,1],[2,1,3],
  [2,1,2],[2,1,1],[2,1,3],[3,1,3]]

def groupLabels (ts : List (List Nat)) (g : Nat) : List Nat :=
  (ports.zip ts).flatMap fun (p,t) => (p.zip t).filterMap fun (x,v) => if x = g then some v else none

def groupOK (vs : List Nat) : Bool :=
  match vs with
  | [a,b] => decide (a = b ∧ 1 ≤ a ∧ a ≤ 3)
  | [a,b,c] => decide (a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ 1 ≤ a ∧ a ≤ 3 ∧ 1 ≤ b ∧ b ≤ 3 ∧ 1 ≤ c ∧ c ≤ 3)
  | _ => false

def get (ts : List (List Nat)) (i j : Nat) : Nat := ((ts[i]?).getD [])[j]?.getD 0

def goodWitness (ts : List (List Nat)) : Bool :=
  (List.range 10).all (fun g => groupOK (groupLabels ts g)) &&
  decide (get ts 1 0 = get ts 1 1 ∧ get ts 2 0 = get ts 2 1 ∧
          get ts 3 0 ≠ get ts 3 1 ∧ get ts 5 0 ≠ get ts 5 1 ∧
          (get ts 5 0 = get ts 5 2 ∨ get ts 5 1 = get ts 5 2) ∧
          get ts 7 0 ≠ get ts 7 1)

theorem strict_witnesses : ([tuplesD,tuples112,tuples122,tuples121].all goodWitness) = true ∧
  tuplesD[4]? = some [2,1,3] ∧ tuples112[4]? = some [2,2,3] ∧
  tuples122[4]? = some [2,3,3] ∧ tuples121[4]? = some [2,1,2] := by decide

#print axioms free_pair_good
#print axioms free_endpoint
#print axioms two_inequalities
#print axioms longer_inequality_path
#print axioms triangle_forbids
#print axioms one_fixed_two_forbids
#print axioms tight_tree_budget
#print axioms private_projection
#print axioms irreducible_example
#print axioms cycle_obstruction
#print axioms strict_witnesses

end DaviesMixedPair19
