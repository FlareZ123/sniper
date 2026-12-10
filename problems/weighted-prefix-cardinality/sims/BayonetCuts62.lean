import Std
set_option warningAsError true
set_option maxRecDepth 10000
set_option maxHeartbeats 6000000

namespace BayonetCuts62
abbrev Pair := Nat × Nat

def ad (x y : Nat) : Nat := x-y + (y-x)
def bit (m d : Nat) : Bool := (m / 2^d) % 2 == 1
def compatible (m : Nat) (x y : Pair) : Bool :=
  x == y || (!(ad x.1 y.1 == 0 || bit m (ad x.1 y.1)) || bit m (ad x.2 y.2))
def valid (k m sz : Nat) (xs : List Pair) : Bool :=
  xs.length == sz && xs.eraseDups.length == sz && !bit m 0 &&
  xs.all (fun x => x.1+x.2<k && xs.all (compatible m x))

def w16 : List Pair := [(5,0),(0,5),(0,14),(13,0),(0,3),(5,1),(0,15),(0,4),(13,1),(3,11),(8,0),(5,10),(8,6),(13,2),(3,12),(8,4),(8,2)]
def w17 : List Pair := [(0,15),(0,16),(0,5),(8,8),(13,3),(0,14),(3,13),(13,1),(5,1),(0,4),(5,2),(5,11),(13,2),(3,12),(8,6),(8,4),(8,2),(16,0)]
def w18 : List Pair := [(2,6),(0,6),(0,0),(14,0),(2,0),(16,0),(9,7),(12,0),(1,7),(4,6),(0,13),(12,1),(6,7),(16,1),(14,1),(4,0),(2,13),(4,7),(4,13)]
theorem witness16 : valid 16 40534 17 w16 = true := by decide
theorem witness17 : valid 17 7766 18 w17 = true := by decide
theorem witness18 : valid 18 43714 19 w18 = true := by decide

def examples : List (List Pair) := [
 [(0,0),(0,2),(0,8),(0,10),(1,8),(1,10),(4,0),(4,2),(5,0),(5,3),(5,6),(9,0),(9,2)],
 [(0,1),(0,3),(0,9),(0,11),(1,8),(1,10),(4,0),(4,2),(5,0),(5,3),(5,6),(9,0),(9,2)],
 [(0,2),(0,8),(0,10),(1,0),(1,8),(1,10),(4,2),(5,0),(5,3),(5,6),(6,0),(9,2),(10,0)],
 [(0,2),(0,8),(0,10),(1,8),(1,10),(2,0),(4,2),(5,3),(5,6),(6,0),(7,0),(9,2),(11,0)]]
theorem cordero_valid : examples.all (valid 12 1356 13) = true := by decide
-- 1356 = 2^2 + 2^3 + 2^6 + 2^8 + 2^10

def fac : Nat → Nat | 0 => 1 | n+1 => (n+1)*fac n
def choose (n k : Nat) : Nat := if k <= n then fac n / (fac k * fac (n-k)) else 0
def counts (xs : List Pair) (j : Nat) : Nat := (xs.filter (fun x => x.1+x.2+1==j)).length
def stock (xs : List Pair) (k r : Nat) : Int :=
  (choose k r : Int) - (if r=0 then 0 else ((List.range (k+1)).foldl (fun s j => s + counts xs j * choose (k-j) (r-1)) 0 : Nat))
def row (xs : List Pair) (k : Nat) := (List.range (k+1)).map (stock xs k)
theorem early_later : examples.all (fun xs =>
  (List.range 12).all (fun k => (row xs k).all (fun z => 0<=z)) &&
  (row xs 13).all (fun z => 0<=z)) = true := by decide

theorem deficient : examples.all (fun xs =>
  stock xs 12 0 == 1 && stock xs 12 1 == -1 &&
  ((List.range 11).all (fun i => 0 <= stock xs 12 (i+2)))) = true := by decide

theorem central_lb : examples.all (fun xs =>
  (List.range 9).all (fun i => 20 * stock xs 12 (i+2) >= 3*(choose 12 (i+2):Int))) = true := by decide
theorem far_lb : examples.all (fun xs =>
  (List.range 10).all (fun i => 12 * stock xs 12 (i+2) >= (choose 12 (i+2):Int))) = true := by decide

theorem max_one_bound : (12 : Nat)*11^121*100^12 < 52^12*12^121 := by decide
theorem many_b_bound : (1000 : Nat)*12*3^10 < 10^10 := by decide
theorem far_q_bound : (10 : Nat)^9 > 24*7^9 := by decide
theorem margin : (3:Nat)*479*12 > 520*20 := by decide

#print axioms witness16
#print axioms witness17
#print axioms witness18
#print axioms cordero_valid
#print axioms early_later
#print axioms deficient
#print axioms central_lb
#print axioms far_lb
#print axioms max_one_bound
#print axioms many_b_bound
#print axioms far_q_bound
#print axioms margin
end BayonetCuts62
