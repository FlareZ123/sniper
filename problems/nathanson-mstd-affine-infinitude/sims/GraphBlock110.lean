import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace GraphBlock110
abbrev P := Int × Int × Int × Int
def add (p q : P) : P := (p.1+q.1,p.2.1+q.2.1,p.2.2.1+q.2.2.1,p.2.2.2+q.2.2.2)
def neg (p : P) : P := (-p.1,-p.2.1,-p.2.2.1,-p.2.2.2)
def axis (x : Int) : P := (x,0,0,0)
def a := axis 1
def u : P := (0,1,0,0)
def v : P := (0,0,1,0)
def w : P := (0,0,0,1)
def sym (l : List P) := l ++ l.map neg
def sums (l r : List P) := (l.flatMap fun p => r.map (add p)).eraseDups
def shifts (l : List P) := l.map (add a) ++ l.map (add (neg a))
def nonzeroTrans (p : P) : Bool := p.2 != (0,0,0)
def positiveBlock : List P := [u,v,w,(-1,1,1,0),(3,1,1,0),(-1,-1,0,1),(-1,0,-1,-1)]
def block := sym positiveBlock
def goodCore (B : List P) (n s : Nat) : Bool :=
  let A := a::B
  let BB := sums B B
  A.eraseDups.length == n && (sums A A).length == s &&
  (sums A (A.map neg)).length == s-1 && !(BB.contains (axis 2)) &&
  (shifts B).all BB.contains && B.contains (axis 5)
def evenPos : List Int := [4,5,8,11]
def oddPos : List Int := [2,5,6,11]
def evenCore (extra : List Int) := axis 0 :: sym ((evenPos ++ extra).map axis)
def oddCore (extra : List Int) := sym ((oddPos ++ extra).map axis)
theorem even_base : goodCore (evenCore []) 10 34 = true := by decide
theorem odd_base : goodCore (oddCore []) 9 32 = true := by decide
-- The auxiliary cores only need shift coverage, no forbidden double, and cardinality.
def coreCheck (B : List P) (n : Nat) : Bool :=
  (a::B).eraseDups.length == n && !(sums B B).contains (axis 2) &&
  (shifts B).all (sums B B).contains && B.contains (axis 5)
theorem even_extensions : coreCheck (evenCore [12]) 12 = true ∧ coreCheck (evenCore [12,16]) 14 = true := by decide
theorem odd_extensions : coreCheck (oddCore [10]) 11 = true ∧ coreCheck (oddCore [10,14]) 13 = true := by decide
-- Only the single shared core point +/-5a is needed for this block.
def graphCheck : Bool :=
  block.eraseDups.length == 14 && block.all nonzeroTrans &&
  !(sums block block).contains (axis 2) &&
  (shifts block).all (sums (block ++ [axis 5,axis (-5)]) (block ++ [axis 5,axis (-5)])).contains &&
  block.contains u && block.contains v && block.contains w
theorem graph_ok : graphCheck = true := by decide
-- 1D horizontal offset lists for filling residue classes.
def diff (l r : List P) := sums l (r.map neg)
def avoid (l : List P) := !(diff l l).contains (axis 2)
def axisGood (B : List P) (L : List Int) (n : Nat) : Bool :=
  let P' := L.map axis
  P'.eraseDups.length == n && (shifts P').all (sums P' B).contains && avoid P'
theorem even_axes : axisGood (evenCore []) [0,1,7] 3 = true ∧ axisGood (evenCore []) [0,1,6,7] 4 = true := by decide
theorem odd_axes : axisGood (oddCore []) [0,3,10] 3 = true ∧ axisGood (oddCore []) [0,3,4,9] 4 = true := by decide
-- Triangle fibers [0,b], [0,c], [1] in rows u,v,u+v.
def triGood (B : List P) (b c : Int) : Bool :=
  let U := [axis 0,axis b]; let V := [axis 0,axis c]; let W := [a]
  (shifts U).all ((sums U B ++ diff W V).contains) &&
  (shifts V).all ((sums V B ++ diff W U).contains) &&
  (shifts W).all ((sums W B ++ sums U V).contains) &&
  avoid U && avoid V && avoid W && U.eraseDups.length == 2 && V.eraseDups.length == 2
theorem even_triangle : triGood (evenCore []) (-1) 3 = true := by decide
theorem odd_triangle : triGood (oddCore []) (-3) 5 = true := by decide
#print axioms even_base
#print axioms odd_base
#print axioms even_extensions
#print axioms odd_extensions
#print axioms graph_ok
#print axioms even_axes
#print axioms odd_axes
#print axioms even_triangle
#print axioms odd_triangle
end GraphBlock110
