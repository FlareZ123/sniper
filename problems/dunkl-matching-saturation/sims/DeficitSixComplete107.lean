import Std

namespace DeficitSixComplete107

def cost6 (a : Nat) : Nat := if 1 <= a && a <= 6 then 60 / (7-a) else 60

def load6 (n : Nat) : Nat :=
  let ds := (List.range n).foldl (fun ds i =>
    ds ++ [((List.range (i+1)).map (fun j => cost6 (j+1) + ds.getD (i-j) 60)).foldl min 60]) [0]
  ds.getD n 60

-- The strict cut-load contradiction for every non-full singleton-capable block.
theorem singleton_ten : (List.range 9).all (fun i =>
    30 * load6 (10-(i+1)) + 60*(i+1) > 60*8) = true := by decide

theorem singleton_eleven : (List.range 10).all (fun i =>
    48 * load6 (11-(i+1)) + 60*(i+1) > 60*14) = true := by decide

-- A full-X block in the eleven case costs b+5, so at least seven Y
-- vertices require other blocks; the residual incidence budget is at most 3.
theorem full_eleven_gap (b y p : Nat) (hc : b+5 <= p) (hp : p+2 <= y) :
    7 <= y-b := by omega

theorem two_singletons_impossible (r m a b c : Nat)
    (hr : r = 3) (hm : 5 <= m) (ha : a = 11) (hb : m <= b) (hc : 1 <= c) :
    6*r < a+b+c+2 := by omega

-- A rank-deficient s-set has a Hall witness with at most t-1 neighbors.
theorem witness_neighbors (s t m r : Nat) (hm : m <= s)
    (hh : m >= r+s-t+1) (ht : t <= s) : r < t := by omega

#print axioms singleton_ten
#print axioms singleton_eleven
#print axioms full_eleven_gap
#print axioms two_singletons_impossible
#print axioms witness_neighbors
end DeficitSixComplete107
