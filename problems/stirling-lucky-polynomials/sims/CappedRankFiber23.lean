import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 100000

namespace CappedRankFiber23

def fact : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def rising (x : Nat) : Nat -> Nat
  | 0 => 1
  | n+1 => (x+n+1)*rising x n

def falling (x : Nat) : Nat -> Nat
  | 0 => 1
  | n+1 => (x-n)*falling x n

-- Upper bounds in thousandths for gamma(j/100), j=0,...,49.
def grid : List Nat := List.replicate 32 730 ++
  [718,705,691,677,662,646,629,611,591,571,549,525,499,471,440,405,365,318]

def cell (j u : Nat) : Bool :=
  decide (u = 730 ∨ u^2*(100-j) >= 67600*(100-j)+844900*(100-2*j))

theorem grid_cells : (grid.zipIdx.all (fun (u,j) => cell j u)) = true := by decide

theorem grid_length : grid.length = 50 := by decide

theorem grid_product :
  177429^100 * (grid.map (fun u => 1000-u)).foldl (·*·) 1 >=
    100000^100 * 1000^50 := by decide

theorem part9 : fact 9 * 5^10 * 100 >= 21^9 * 73 * 6 := by decide

theorem cap_degrees : 9*8449 <= 29*2704 ∧ 9*8449 <= 109*702 := by decide

theorem cutoff_saturation : 3*7300^2 <= 3*2600^2+4*8449*5000 := by decide

theorem monotone_endpoint : 4500*338 >= 3*211225 := by decide

theorem overhead_base :
  8*(40500+1)*27^55*falling 20250 55*rising 40500 29*5^4500 <=
    fact 55*fact 29*6^4500 := by decide

theorem overhead_L_growth :
  5*40510^30*20201^55 <= 6*40501^30*20196^55 := by decide

theorem overhead_h_growth :
  7*40502^30*20197^55 <= 15*40501^30*20196^55 := by decide

-- An opening's suffix contains no singleton: d is its carry plus twice its remaining twos.
theorem opening_length (d prior pre post : Nat) (hp : prior <= pre)
    (hd : d = prior+1+2*post) : d+1 <= 2*(pre+1+post) := by omega

theorem close_length (d prior pre post : Nat) (hp : prior <= pre)
    (hd : d = prior+2*post) : d <= 2*(pre+post) := by omega

-- Cross multiplication used for the prefix rank bound (w=2W, u=n-2e, v=2R).
theorem rank_cross (w u v e : Nat) (hw : w <= u) (hv : w+e <= v) :
    w*(u+e) <= v*u := by
  calc
    w*(u+e) = w*u+w*e := Nat.mul_add ..
    _ <= w*u+u*e := Nat.add_le_add_left (Nat.mul_le_mul_right e hw) _
    _ = (w+e)*u := by rw [Nat.add_mul, Nat.mul_comm e u]
    _ <= v*u := Nat.mul_le_mul_right u hv

theorem external_spacing (e s bad : Nat) (h : s+(s-bad) <= e) :
    2*s-bad <= e := by omega

theorem cap_balance (a b cap : Nat) (h : b+1 <= a) :
    min (b+1) cap <= min a cap := by omega

#print axioms grid_cells
#print axioms grid_length
#print axioms grid_product
#print axioms part9
#print axioms cap_degrees
#print axioms cutoff_saturation
#print axioms monotone_endpoint
#print axioms overhead_base
#print axioms overhead_L_growth
#print axioms overhead_h_growth
#print axioms opening_length
#print axioms close_length
#print axioms rank_cross
#print axioms external_spacing
#print axioms cap_balance

end CappedRankFiber23
