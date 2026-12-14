import Std
namespace RootedGraft22
abbrev F := Fin 3
def vals : List F := [0,1,2]
def nonzero : List F := [1,2]
def propRow (r s : List F) : Bool := nonzero.any fun a => r == s.map (a*·)
def localMat (e w f : F) : List (List F) :=
  [[1,0,1,1,1,0], [0,1,e,0,f,0], [1,e,1,0,w,0],
   [1,0,0,1,0,1], [1,f,w,0,1,0], [0,0,0,1,0,1]]
def safe (M : List (List F)) : Bool :=
  let root := M[0]! |>.drop 1
  let rs := M.drop 1
  rs.all (fun r => (r.drop 1).any (· != 0) && !propRow (r.drop 1) root) &&
  (List.range rs.length).all (fun i => (List.range i).all fun j => !propRow rs[i]! rs[j]!)
def dot (x y : List F) : F := (x.zipWith (·*·) y).foldl (·+·) 0
def act (M : List (List F)) (v : List F) : List F := M.map fun r => dot r v
def outer (v : List F) : List (List F) := v.map fun x => v.map (x*·)
def tri (a b c x y z : F) : List (List F) := [[a,x,y],[x,b,z],[y,z,c]]
def det3 (a b c x y z : F) : F := a*b*c+2*x*y*z-a*z*z-b*y*y-c*x*x

theorem original_safe : nonzero.all (fun w => safe (localMat 1 w 0)) = true := by decide
theorem toggles_safe : safe (localMat 0 2 0) = true ∧ safe (localMat 1 2 2) = true := by decide
theorem original_block : nonzero.all (fun w => det3 1 1 1 1 0 w == 2) = true := by decide
theorem lowrank_blocks :
  ([[1,1],[1,1]] : List (List F)) = outer [1,1] ∧
  ([[1,2],[2,1]] : List (List F)) = outer [1,2] ∧
  tri 1 1 1 1 2 2 = outer [1,1,2] := by decide
theorem visible_p2 : nonzero.all (fun w =>
  act (localMat 1 w 0) [0,0,0,1,0,2] == [1,0,0,0,0,0]) = true ∧
  act (localMat 0 2 0) [0,0,0,1,0,2] = [1,0,0,0,0,0] ∧
  act (localMat 1 2 2) [0,0,0,1,0,2] = [1,0,0,0,0,0] := by decide

def pawTriangle (a w : F) : List (List F) := [[a,1,w],[1,w,1],[w,1,w]]
theorem paw_choices : vals.all (fun a => vals.all (fun b => nonzero.any fun w =>
  b != w && nonzero.any (fun t => (b-w)*t == 1 && b-t == w &&
    act (pawTriangle a w) [0,-w,1] == [0,0,0] &&
    (if a==w then act (pawTriangle a w) [1,-w,0] == [0,0,0]
     else a*w-1 != 0)))) = true := by decide
theorem paw_rankone : nonzero.all (fun w => pawTriangle w w == (outer [1,w,1]).map (fun r => r.map (w*·))) = true := by decide

def cont (l : List F) : F × F := l.foldl (fun (x,y) a => (a*x-y,x)) (1,0)
theorem short_prefix : nonzero.all (fun s =>
  vals.any (fun a => vals.any (fun b => (cont [a,b]).1 == s)) &&
  vals.any (fun a => vals.any (fun b => cont [a,b] == (0,s)))) = true := by decide
theorem fixed_end_three : vals.all (fun z =>
  vals.any (fun a => vals.any (fun b => (cont [a,b,z]).1 == 0)) &&
  vals.any (fun a => vals.any (fun b => (cont [a,b,z]).1 != 0))) = true := by decide

#print axioms original_safe
#print axioms toggles_safe
#print axioms original_block
#print axioms lowrank_blocks
#print axioms visible_p2
#print axioms paw_choices
#print axioms paw_rankone
#print axioms short_prefix
#print axioms fixed_end_three
end RootedGraft22
