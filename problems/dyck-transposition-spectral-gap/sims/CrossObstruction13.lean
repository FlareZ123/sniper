import Std

theorem rank39_ratio_gt_one :
  (42070526971295964530597165850984 : Nat) <
  42148089786134636790143494730735 := by decide

theorem prefix_one_expansion (t : Nat) :
  ((t+91)^2 * (t+92)^2) =
  24*(t+90)*(2*t+179)*(2*t+181) +
  (t^4 + 270*t^3 + 24313*t^2 + 731376*t + 108544) := by
  grind

def catalan : Nat -> Nat
  | 0 => 1
  | n+1 => catalan n * (4*n+2) / (n+2)

def scale39 : Nat := (List.range 39).foldl (fun x i => x*(i+1)) 1

def reciprocalSum39 : Nat := ((List.range 38).map (fun i =>
  catalan (i+1) * catalan (38-i) * (scale39 / (i+2)))).foldl (· + ·) 0

theorem exact_catalan_obstruction :
  40*catalan 39*reciprocalSum39 >
    scale39*catalan 40*(catalan 40-catalan 39) := by decide

#print axioms rank39_ratio_gt_one
#print axioms prefix_one_expansion
#print axioms exact_catalan_obstruction
