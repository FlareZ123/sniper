import Std

namespace ModelIISuperHalf30
set_option maxRecDepth 10000
set_option maxHeartbeats 0
abbrev F := Nat
abbrev P := Nat × Nat × Nat
abbrev Line := P × P

def els : List F := List.range 8
def add (a b : F) : F := Nat.xor a b
def xtime (a : F) : F := if a < 4 then 2*a else Nat.xor (2*a) 11
def mul (a b : F) : F :=
  add (if b % 2 = 1 then a else 0)
    (add (if b / 2 % 2 = 1 then xtime a else 0)
         (if b / 4 % 2 = 1 then xtime (xtime a) else 0))
def sq (a : F) : F := mul a a
def tr (a : F) : F := add a (add (sq a) (sq (sq a)))
def plus (p q : P) : P := (add p.1 q.1, add p.2.1 q.2.1, add p.2.2 q.2.2)
def scale (t : F) (p : P) : P := (mul t p.1,mul t p.2.1,mul t p.2.2)
def dot (p q : P) : F := add (mul p.1 q.1) (add (mul p.2.1 q.2.1) (mul p.2.2 q.2.2))
def points : List P := els.flatMap fun x => els.flatMap fun y => els.map fun z => (x,y,z)
def hole (p : P) : Bool := p.2.1 == sq p.1 && tr p.2.2 == 0

def lines : List Line := [
  ((0,4,0),(0,0,1)),
  ((1,5,0),(0,0,1)),
  ((2,2,0),(0,0,1)),
  ((3,3,0),(0,0,1)),
  ((6,0,0),(0,0,1)),
  ((7,1,0),(0,0,1)),
  ((0,6,3),(1,0,0)),
  ((0,7,4),(1,0,1)),
  ((0,1,0),(1,1,1)),
  ((0,1,1),(1,1,1)),
  ((0,1,2),(1,1,1)),
  ((0,2,5),(1,1,0)),
  ((0,2,7),(1,1,0)),
  ((0,3,2),(1,1,3)),
  ((0,3,3),(1,1,3)),
  ((0,3,4),(1,1,3)),
  ((0,5,0),(1,1,5)),
  ((0,5,2),(1,1,5)),
  ((0,5,6),(1,1,5)),
  ((0,7,1),(1,1,7)),
  ((0,7,3),(1,1,7)),
  ((0,7,5),(1,1,7)),
  ((0,0,3),(1,2,1)),
  ((0,1,4),(1,2,7)),
  ((0,1,6),(1,2,7)),
  ((0,2,1),(1,2,4)),
  ((0,2,3),(1,2,4)),
  ((0,3,1),(1,2,2)),
  ((0,0,5),(1,3,5)),
  ((0,2,2),(1,3,7)),
  ((0,5,1),(1,3,6)),
  ((0,5,3),(1,3,6)),
  ((0,7,0),(1,3,4)),
  ((0,7,2),(1,3,4)),
  ((0,2,4),(1,4,4)),
  ((0,3,0),(1,4,3)),
  ((0,3,7),(1,4,3)),
  ((0,6,2),(1,4,6)),
  ((0,6,5),(1,4,6)),
  ((0,7,7),(1,4,1)),
  ((0,1,7),(1,5,7)),
  ((0,2,0),(1,5,6)),
  ((0,2,6),(1,5,6)),
  ((0,5,5),(1,5,3)),
  ((0,6,0),(1,5,2)),
  ((0,6,6),(1,5,2)),
  ((0,0,7),(1,6,6)),
  ((0,1,3),(1,6,2)),
  ((0,1,5),(1,6,2)),
  ((0,6,1),(1,6,5)),
  ((0,6,7),(1,6,5)),
  ((0,7,6),(1,6,1)),
  ((0,0,1),(1,7,3)),
  ((0,3,5),(1,7,4)),
  ((0,3,6),(1,7,4)),
  ((0,5,4),(1,7,2)),
  ((0,5,7),(1,7,2)),
  ((0,6,4),(1,7,5)),
  ((4,0,1),(0,1,0)),
  ((5,0,4),(0,1,1))
]

def onLine (l : Line) : List P := els.map fun t => plus l.1 (scale t l.2)
def fieldLaws : Bool := els.all fun a => els.all fun b =>
  add a b < 8 && mul a b < 8 && add a b == add b a && mul a b == mul b a &&
  add a a == 0 && add a 0 == a && mul a 1 == a && mul a 0 == 0 &&
  (a == 0 || els.any (fun c => mul a c == 1)) &&
  els.all (fun c => add (add a b) c == add a (add b c) &&
    mul (mul a b) c == mul a (mul b c) && mul a (add b c) == add (mul a b) (mul a c))
theorem field_laws : fieldLaws = true := by decide
theorem trace_binary : els.all (fun x => tr x < 2) = true := by decide
theorem counts : lines.length = 60 ∧ (points.filter hole).length = 32 ∧
  (lines.filter (fun l => l.2 == (0,0,1))).length = 6 := by decide
theorem valid_affine_lines : lines.all (fun l => l.2 != (0,0,0) &&
    (onLine l).length == 8 && (onLine l).eraseDups.length == 8 &&
    (onLine l).all (fun p => points.contains p)) = true := by decide

def encode (p : P) : Nat := p.1 * 64 + p.2.1 * 8 + p.2.2
def insertPoint (acc : Nat × Bool) (p : P) : Nat × Bool :=
  let bit := Nat.shiftLeft 1 (encode p)
  (Nat.lor acc.1 bit, acc.2 && (Nat.land acc.1 bit == 0))
def coverageCheck : Bool :=
  let a := (lines.flatMap onLine).foldl insertPoint (0,true)
  let b := (points.filter fun p => !hole p).foldl insertPoint (0,true)
  a == b && a.2
theorem exact_coverage : coverageCheck = true := by decide

/- All normalized planes are checked. The plane contains at most three
   lines; there are at most eight holes geometrically, so no plane is
   the union of blocks (3*8+8<64). -/
def offsets (n : P) : List F :=
  lines.filterMap fun l => if dot n l.2 == 0 then some (dot n l.1) else none
def ordinaryAt (a : F) : Bool := els.all fun b =>
  let ds := offsets (a,b,1)
  els.all fun d => ds.count d <= 3
def verticalCheck : Bool := ((els.map fun a => (1,a,0)) ++ [(0,1,0)]).all fun n =>
  let ds := offsets n
  els.all fun d => ds.count d <= 3
theorem all_ordinary : els.all ordinaryAt = true := by decide
theorem all_vertical : verticalCheck = true := by decide
theorem no_full_singleton_line_core :
    (els.all fun a => !(mul a 1 == sq 1 && mul a 2 == sq 2)) = true ∧ tr 1 = 1 := by decide

/- Scalar equality mechanism in the super-half argument. The analytic
   proof derives the lower/upper character-sum capacities. -/
theorem aggregate_equality (k s r lhs upper : Int) (hk : k>0) (hr : r≥1)
    (hl : k*(s-1)≤lhs) (hu : lhs≤upper) (hc : upper=k*(s-r)) :
    r=1 ∧ lhs=upper := by
  have h : k*(s-1)≤k*(s-r) := by omega
  have he : k*(s-1) - k*(s-r) = k*(r-1) := by grind
  have hn : k*(r-1)≤0 := by omega
  by_cases hr1 : r=1
  · subst r; omega
  · have hpos : 0<k*(r-1) := Int.mul_pos hk (by omega)
    omega

theorem fourier_multiplicity_bound (m s n W : Int) (hm : 0<m)
    (_hs : 0<s) (hW : s*s≤W) (he : W=s*s+m*(s-n)) : n≤s := by
  by_cases hn : n ≤ s
  · exact hn
  · have hneg : m*(s-n)<0 := Int.mul_neg_of_pos_of_neg hm (by omega)
    omega

#print axioms field_laws
#print axioms trace_binary
#print axioms counts
#print axioms valid_affine_lines
#print axioms exact_coverage
#print axioms all_ordinary
#print axioms all_vertical
#print axioms no_full_singleton_line_core
#print axioms aggregate_equality
#print axioms fourier_multiplicity_bound
end ModelIISuperHalf30
