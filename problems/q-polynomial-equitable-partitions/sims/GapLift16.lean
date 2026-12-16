import Std

/-! Agent 16: finite local residue obstructions for B2 and B3.
All graph/Fourier arguments connecting a real block to the finite domains
are in the companion manuscript. This file checks the finite enumeration
in Lean's kernel, with no numerical prime or exponent bound. -/
namespace GapLift16

structure St where
  x : Nat
  y : Nat
  px : Nat
  py : Nat
  h : Nat
  mixed : Bool
  deriving DecidableEq, Repr

def states (d : Nat) : List St :=
  ((List.range d).map (· + 1)).flatMap fun x =>
    ((List.range d).map (· + 1)).flatMap fun y =>
      if x == y then
        [⟨x,y,x,y,x,false⟩] ++
          (if x < d then [⟨x,y,x+1,y+1,x+1,true⟩] else [])
      else [⟨x,y,x,y,max x y,false⟩]

def rgs : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (rgs n).flatMap fun f =>
      (List.range (if f.isEmpty then 1 else f.foldl max 0 + 2)).map (fun c => f ++ [c])

def pop (t s : Nat) : Nat :=
  ((List.range t).filter fun i => s.testBit i).length

def residue (f : List Nat) (i : Nat) : Nat := f[i-1]?.getD 0

def samePair (a b c d : Nat) : Bool :=
  (a == c && b == d) || (a == d && b == c)

def admiss (t : Nat) (f : List Nat) (axis : Nat × Nat) (s : Nat) (v : St) : Bool :=
  let j := pop t s
  let (a,k) := axis
  let l := min v.x v.y
  let u := residue f j
  let w := residue f (j+2)
  decide (j ≤ l ∧ v.h ≤ j+k) &&
  samePair (residue f l) (residue f v.h) u w &&
  (v.mixed || u == w) &&
  decide (j+2-a ≤ min v.px v.py ∧ max v.x v.y ≤ j+a)

def close (a b delta : Nat) : Bool := decide (a ≤ b+delta ∧ b ≤ a+delta)

def compatible (t s : Nat) (v : St) (r : Nat) (w : St) : Bool :=
  let j := pop t s
  let k := pop t r
  let both := s &&& r
  let disj := if both == 0 then
    decide (j+k+2 ≤ v.px+w.x ∧ j+k+2 ≤ v.x+w.px ∧
            j+k+2 ≤ v.py+w.y ∧ j+k+2 ≤ v.y+w.py) else true
  let nest := if both == s || both == r then
    let delta := max j k - min j k
    close v.x w.x delta && close v.y w.y delta &&
    close v.px w.px delta && close v.py w.py delta else true
  disj && nest

def search (t : Nat) : List (Nat × List St) → List (Nat × St) → Bool
  | [], _ => true
  | (s,vs)::rest, prev => vs.any fun v =>
      prev.all (fun a => compatible t s v a.1 a.2) &&
      search t rest ((s,v)::prev)

/-- The witness property follows the same ordered pair tests as the search;
    it does not assert that a finite table row is realizable by a graph. -/
def witness (t : Nat) : List (Nat × List St) → List (Nat × St) → List St → Prop
  | [], _, vals => vals = []
  | (s,vs)::rest, prev, v::vals =>
      v ∈ vs ∧ prev.all (fun a => compatible t s v a.1 a.2) = true ∧
      witness t rest ((s,v)::prev) vals
  | _::_, _, [] => False

theorem search_complete (t : Nat) (ds : List (Nat × List St))
    (prev : List (Nat × St)) (vals : List St)
    (hw : witness t ds prev vals) : search t ds prev = true := by
  induction ds generalizing prev vals with
  | nil => rfl
  | cons head rest ih =>
    rcases head with ⟨s, vs⟩
    cases vals with
    | nil => simp [witness] at hw
    | cons v vals =>
      simp only [witness] at hw
      simp only [search, List.any_eq_true]
      exact ⟨v, hw.1, by simp [hw.2.1, ih _ _ hw.2.2]⟩

def axes : List (Nat × Nat) := [(1,2),(2,2),(2,3)]

def insertDom (a : Nat × List St) : List (Nat × List St) → List (Nat × List St)
  | [] => [a]
  | b::bs => if a.2.length ≤ b.2.length then a::b::bs else b::insertDom a bs

def sortDom : List (Nat × List St) → List (Nat × List St)
  | [] => []
  | a::as => insertDom a (sortDom as)

def survive (t : Nat) (f : List Nat) (a : Nat × Nat) : Bool :=
  if f.all (· == 0) then false else
    let ds := ((List.range (2^t-1)).map (· + 1)).map fun s =>
      (s, (states (t+2)).filter (admiss t f a s))
    search t (sortDom ds) []

def table (t : Nat) : List (List Nat × List (Nat × Nat)) :=
  ((rgs (t+2)).map fun f => (f,axes.filter (survive t f))).filter (fun row => !row.2.isEmpty)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem table2 : table 2 = [
  ([0,0,0,1],[(1,2),(2,2),(2,3)]),
  ([0,0,1,0],[(2,2),(2,3)]),
  ([0,0,1,1],[(1,2),(2,2),(2,3)]),
  ([0,1,0,0],[(2,2),(2,3)]),
  ([0,1,0,1],[(2,2),(2,3)]),
  ([0,1,1,0],[(2,3)])] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem table3 : table 3 = [
  ([0,0,0,0,1],[(1,2),(2,2),(2,3)]),
  ([0,0,0,1,0],[(2,2),(2,3)]),
  ([0,0,0,1,1],[(1,2),(2,2),(2,3)]),
  ([0,0,1,0,0],[(2,3)]),
  ([0,0,1,0,1],[(2,3)]),
  ([0,0,1,1,1],[(1,2),(2,2),(2,3)]),
  ([0,1,0,0,0],[(2,2),(2,3)]),
  ([0,1,0,0,1],[(2,3)]),
  ([0,1,0,1,0],[(2,2),(2,3)]),
  ([0,1,0,1,1],[(2,2),(2,3)]),
  ([0,1,1,0,0],[(2,3)]),
  ([0,1,1,0,1],[(2,3)])] := by decide

#print axioms search_complete
#print axioms table2
#print axioms table3
end GapLift16
