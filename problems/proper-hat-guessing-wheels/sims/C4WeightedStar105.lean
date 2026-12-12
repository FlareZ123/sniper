import Std

namespace C4WeightedStar105
abbrev t : Rat := 607/2000
abbrev lam : Rat := 61/200
abbrev a : Rat := 1-t
abbrev d : Rat := (t/a)*(t/a)
abbrev c : Rat := d/(1-d)
abbrev k : Rat := 1-t/a
abbrev B : List Rat := [0,d,c,d/k,k,1]

def g (x y : Rat) : Rat := x*y+x*max 0 (y-t)+y*max 0 (x-t)
def half (x : Rat) : Rat :=
  let z := if x=0 then 1 else min 1 (d/x)
  a*(3-x-z-min d (1-z)) + lam*g (a*(1-x)) (a*(1-z))

def verts : List (Rat × Rat) :=
  (B.flatMap (fun x => (B.filter (fun y => x+y<=1)).map (fun y => (x,y)))) ++
    B.map (fun x => (x,1-x)) ++ B.map (fun x => (1-x,x))

theorem parameter_order : 0<d ∧ d<c ∧ c<d/k ∧ d/k<k ∧ k<1 ∧ d<1/3 := by decide +kernel

theorem minimum_at_cc : verts.all (fun xy => half xy.1 + half xy.2 >= 2*half c) = true := by decide +kernel

theorem gap_positive :
  4*a*(1-d)+(2-4*t)*(2*half c-4*a*(1-d)) > 8*t+4*lam*(4*t-2*t*t-1) := by decide +kernel

#print axioms parameter_order
#print axioms minimum_at_cc
#print axioms gap_positive
end C4WeightedStar105
