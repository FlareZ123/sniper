import Std

namespace PuncturedSphere19
abbrev Tet := List Nat

def dropAt (xs : List Nat) (i : Nat) := xs.take i ++ xs.drop (i+1)
def boundary (t : Tet) : List Tet := (List.range 4).map (dropAt t)
def stack (F : List Tet) (v : Nat) (f : Tet) : List Tet :=
  F.filter (· != f) ++ (boundary f).map (· ++ [v])
-- Boundary of [0,1,2,3,4]: dropAt 0,...,4.
def base0 : List Tet := (List.range 5).map (dropAt [0,1,2,3,4])
def moves : List (Nat × Tet) :=
  [(5,[0,2,3,4]),(6,[0,3,4,5]),(7,[1,2,3,4]),(8,[1,2,3,7]),
   (9,[0,4,5,6]),(10,[0,5,6,9]),(11,[1,2,7,8])]
def perform (F : List Tet) : List (Nat × Tet) → Bool × List Tet
  | [] => (true,F)
  | (v,f)::ms =>
    let (b,G) := perform (stack F v f) ms
    (F.contains f && b,G)
def base := (perform base0 moves).2
def holes : List Tet := [[0,1,3,4],[2,7,8,11],[5,6,9,10]]
def inc (F : List Tet) (v : Nat) := (F.filter (·.contains v)).length

theorem valid_base : (perform base0 moves).1 = true := by decide
theorem base_count : base.length = 26 := by decide
theorem base_incidences : (List.range 12).map (inc base) =
  [12,10,12,12,12,10,8,8,6,6,4,4] := by decide
theorem valid_holes : holes.all (fun f => base.contains f && f.any (fun v => inc base v ≤ 10)) = true := by decide
theorem disjoint_holes : (List.range 12).all (fun v => inc holes v == 1) = true := by decide

-- The literal staircase tetrahedra, outer vertices 4..7, inner 0..3.
def prism (t : Tet) : List Tet :=
  match t with
  | [a,b,c] => [[a,a+4,b+4,c+4],[a,b,b+4,c+4],[a,b,c,c+4]]
  | _ => []
def collar : List Tet := (boundary [0,1,2,3]).flatMap prism

theorem collar_count : collar.length = 12 := by decide
theorem collar_incidences : (List.range 8).map (inc collar) = [9,7,5,3,3,5,7,9] := by decide

def patterns : List (List Nat) := [[0,1,2,3],[0,2,3,1],[3,2,0,1]]
def outerInc (r : Nat) := 3+2*r
def totals := (List.range 4).map (fun v => (patterns.map (fun p => outerInc (p[v]!))).sum)
theorem triple_attachment : totals = [15,19,19,19] := by decide

theorem two_attachment (r : Nat) (h : r ≤ 3) : outerInc r + outerInc (3-r) = 12 := by
  unfold outerInc
  omega

theorem high_inner (d r : Nat) (hd : d ≤ 12) (hr : 1 ≤ r) (hr' : r ≤ 3) :
  d-1+(9-2*r) ≤ 18 := by omega

theorem low_inner (d : Nat) (hd : d ≤ 10) : d-1+9 ≤ 18 := by omega

-- Every binary stage is a reversible integral elimination.
theorem step_zero (_x y u w : Int) (hu : u = y) (hw : w = u+y) : w = 2*y := by omega

theorem step_one (x y u w z : Int) (hu : u = y) (hw : w = u+y) (hz : z = w+x) :
  z = 2*y+x := by omega

theorem reverse_zero (_x y : Int) : ∃ u w : Int, u=y ∧ w=u+y ∧ w=2*y := by
  exact ⟨y,2*y,rfl,by omega,rfl⟩

theorem reverse_one (x y : Int) : ∃ u w z : Int, u=y ∧ w=u+y ∧ z=w+x ∧ z=2*y+x := by
  exact ⟨y,2*y,2*y+x,rfl,by omega,rfl,rfl⟩

#print axioms valid_base
#print axioms base_incidences
#print axioms valid_holes
#print axioms disjoint_holes
#print axioms collar_incidences
#print axioms triple_attachment
#print axioms high_inner
#print axioms reverse_one
end PuncturedSphere19
