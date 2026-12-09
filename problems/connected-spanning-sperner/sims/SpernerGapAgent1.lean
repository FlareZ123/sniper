import Std

namespace SpernerGapAgent1

/-- Integer-scaled sharp two-resource bound. a and b are the two
    complementary fractions, with denominator a+b. -/
theorem resource_bound (g a b x y e : Nat)
    (hd : 0 < a+b)
    (hx : g*(a+b)*e ≤ a*x)
    (hy : g*(a+b)*e ≤ b*y) :
    4*g*e ≤ x+y := by
  have h1 := Nat.mul_le_mul_right b hx
  have h2 := Nat.mul_le_mul_right a hy
  have h3 := Nat.add_le_add h1 h2
  have h4 : g*e*((a+b)*(a+b)) ≤ a*b*(x+y) := by
    grind
  have hs : 4*(a*b) ≤ (a+b)*(a+b) := by
    rcases Nat.le_total a b with hab | hba
    · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hab
      have hd : 0 ≤ d*d := Nat.zero_le _
      grind
    · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hba
      have hd : 0 ≤ d*d := Nat.zero_le _
      grind
  have h5 := Nat.mul_le_mul_right (x+y) hs
  have h6 := Nat.mul_le_mul_left 4 h4
  have h7 : (4*g*e)*((a+b)*(a+b)) ≤ (x+y)*((a+b)*(a+b)) := by
    grind
  exact Nat.le_of_mul_le_mul_right h7 (Nat.mul_pos hd hd)

/-- Exact conversion from rank-relative to width-relative deficit. -/
theorem width_bound (g e rank width : Nat)
    (h : 4*g*e ≤ rank) (hw : width=rank+e) :
    (4*g+1)*e ≤ width := by grind

#print axioms resource_bound
#print axioms width_bound
end SpernerGapAgent1

namespace SpernerCubicAgent1

abbrev Edge := Nat × Nat
abbrev Poly := List Nat

def diamond : List Edge := [(0,2),(0,3),(1,2),(1,3),(2,3)]
def cube : List Edge := [(0,2),(0,4),(1,3),(1,5),(2,3),(2,6),(3,7),(4,5),(4,6),(5,7),(6,7)]

def retained (es : List Edge) (mask : Nat) : List Edge :=
  es.zipIdx.filterMap fun (e,i) => if mask.testBit i then none else some e

def spread (es : List Edge) (seen : Nat) : Nat :=
  es.foldl (fun acc (u,v) =>
    if acc.testBit u || acc.testBit v then acc ||| (1 <<< u) ||| (1 <<< v) else acc) seen

def reach (n : Nat) (es : List Edge) (v : Nat) : Nat :=
  (List.range n).foldl (fun acc _ => spread es acc) (1 <<< v)

def bitCount (n mask : Nat) : Nat :=
  (List.range n).countP fun i => mask.testBit i

def localCounts (n : Nat) (es : List Edge) (split : Bool) : Poly :=
  (List.range (es.length+1)).map fun k =>
    (List.range (2^es.length)).countP fun mask =>
      if bitCount es.length mask != k then false else
      let rem := retained es mask
      let a := reach n rem 0
      if split then
        !a.testBit 1 && (a ||| reach n rem 1) == 2^n-1
      else a == 2^n-1

theorem diamond_local :
  localCounts 4 diamond false = [1,5,8,0,0,0] ∧
  localCounts 4 diamond true = [0,0,2,8,0,0] := by decide

def padd : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p,b::q => (a+b)::padd p q

def scale (k : Nat) (p : Poly) : Poly := p.map (k*·)
def pmul : Poly → Poly → Poly
  | [], _ => []
  | a::p, q => padd (scale a q) (0::pmul p q)
def ppow (p : Poly) : Nat → Poly
  | 0 => [1]
  | k+1 => pmul p (ppow p k)

def blockPolys (C D : Poly) (p q : Nat) : Poly × Poly :=
  let F := padd (0::scale 2 C) D
  let O1 := padd (padd C (0::C)) F
  let H1 := 0::F
  let O2 := padd (pmul C C) (scale 2 (pmul C F))
  let H2 := pmul F F
  let base := pmul (ppow O1 p) (ppow O2 q)
  let A := padd base (padd
    (scale p (pmul H1 (pmul (ppow O1 (p-1)) (ppow O2 q))))
    (scale q (pmul H2 (pmul (ppow O1 p) (ppow O2 (q-1))))))
  let B := 0::scale (p+q) base
  (A,B)

def largest (p : Poly) := p.foldl max 0
def mixed (P : Poly × Poly) (a b : Nat) := P.1[a]! + P.2[b]!
def diamondP := blockPolys [1,5,8] [0,0,2,8] 4 2
def cubeP := blockPolys [1,11,53,136,160] [0,0,2,23,112,224] 3 2

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem diamond_witness :
  mixed diamondP 19 18 = 66899891363840 ∧
  largest (padd diamondP.1 diamondP.2) = 66780307126272 ∧
  mixed diamondP 19 18 > largest (padd diamondP.1 diamondP.2) := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cube_witness :
  mixed cubeP 29 28 = 8481221250609743659008 ∧
  largest (padd cubeP.1 cubeP.2) = 8473983798237271687168 ∧
  mixed cubeP 29 28 > largest (padd cubeP.1 cubeP.2) := by decide

#print axioms diamond_local
#print axioms diamond_witness
#print axioms cube_witness
end SpernerCubicAgent1
