import Std

namespace CirculantCore31

def diffs : List Nat := [1,2,5,7,8,9,11,12,23,24,26,27,28,30,33,34]
def j (u v : Nat) : Bool := diffs.contains ((v+35-u)%35)
def vs : List Nat := List.range 35
def triple (a b : Nat) : Bool := vs.any fun c => j 0 c && j a c && j b c

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem all_anchored_triples :
  vs.all (fun a => vs.all (fun b => if 0 < a && a < b then triple a b else true)) = true := by decide

theorem regular_complement : vs.all (fun a => (vs.filter (j a)).length == 16) = true := by decide
theorem no_loop : vs.all (fun a => !(j a a)) = true := by decide
theorem symmetric : vs.all (fun a => vs.all (fun b => j a b == j b a)) = true := by decide

theorem four_cover : vs.any (fun c => j 0 c && j 1 c && j 2 c && j 3 c) = false := by decide

theorem n111_count (g w : Nat) (hg : 111 <= 39*g) (hw : 333 <= 39*w) : 3 <= g ∧ 9 <= w := by omega

end CirculantCore31
