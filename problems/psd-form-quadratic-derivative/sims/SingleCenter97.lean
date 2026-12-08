import Lean

/- Integer certificate for the twelve degree-six invariant moments of the
uniform 4 x 4 grid plus central atom. Common denominator 31200. The analytic
connection to positive sixth powers is in the manuscript. -/
namespace SingleCenter97

def b0 : List Int := [0,0,0,0,0,0,0,288,768,0,3072,7680]
def b1 : List Int := [288,192,192,10368,10368,4224,576,14976,29952,6144,86016,122880]
def rows : List (Int × List Int) := [
  (8775,[576,396,396,21296,21296,8448,1152,30976,61952,12288,180224,262144]),
  (1040,[0,-81,-90,-1710,-1729,0,0,0,0,0,0,0]),
  (585,[0,-36,-20,-630,-854,0,0,0,0,0,0,0]),
  (4144,[0,0,0,-468,-793,0,0,0,0,0,0,0]),
  (1497600,[0,0,0,0,1,0,0,0,4,0,16,64]),
  (413829,[0,0,0,-2,-2,0,0,0,0,0,0,0])]

def coeff (k : Nat) : Int := (rows.map (fun p => p.1 * p.2[k]!)).sum

theorem weights_positive : rows.all (fun p => p.1 > 0) = true := by decide

theorem all_moments : (List.range 12).all (fun k =>
    coeff k == 31200 * b0[k]! + 17550 * b1[k]!) = true := by decide

def square : List Int := [12544,0,0,0,0,-2688,0,288,144,672,-72,9]
def dot (a b : List Int) : Int := (List.zipWith (· * ·) a b).sum

theorem bound_base : dot square b0 = 41472 := by decide
theorem bound_slope : dot square b1 = -73728 := by decide
theorem exact_threshold : (16 : Int) * 41472 = 9 * 73728 := by decide

#print axioms weights_positive
#print axioms all_moments
#print axioms bound_base
#print axioms bound_slope
#print axioms exact_threshold
end SingleCenter97
