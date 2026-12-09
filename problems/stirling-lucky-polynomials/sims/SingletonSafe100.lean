import Std

namespace SingletonSafe100

-- 25 * (maximum BA minus BB deficit) < 2 * AB count.
-- n = 9+u, d = n-1-h.  The strict gap is
-- 2*u*u + (u-d)^2 + 23*d*(d-1) + 8*d + 22*u + 9.
theorem terminal_scalar (u d : Int) (hu : 0 ≤ u) (hd : 0 ≤ d) :
    25 * ((9+u)-2-d*d) < ((9+u)-1-d)*(3*(9+u)-4+d) := by
  have hu2 : 0 ≤ u*u := Int.mul_nonneg hu hu
  have hsq : 0 ≤ (u-d)*(u-d) := by
    by_cases h : 0 ≤ u-d
    · exact Int.mul_nonneg h h
    · have h' : u-d ≤ 0 := by omega
      exact Int.mul_nonneg_of_nonpos_of_nonpos h' h'
  have hd2 : 0 ≤ d*(d-1) := by
    by_cases h : d=0
    · simp [h]
    · exact Int.mul_nonneg hd (by omega)
  grind

def oddSum : Nat → Nat
  | 0 => 0
  | d+1 => oddSum d + 2*d+1

theorem odd_sum (d : Nat) : oddSum d = d*d := by
  induction d with
  | zero => rfl
  | succ d ih => simp only [oddSum, ih]; grind

-- Integer mass summation for each paired source and its distinct images.
theorem pair_gain (a b c d : Int)
    (h1 : 25*(a-c) < 2*b) (h2 : 27*b ≤ 25*d) :
    a+b < c+d := by omega

abbrev State := List Nat

def shift (g x : Nat) : Nat := if x ≤ g then x else x + 2

def ins (x : Nat) : State → State
  | [] => [x]
  | y::ys => if x ≤ y then x::y::ys else y::ins x ys

def sort (S : State) : State := S.foldr ins []

def step (S : State) (g : Nat) : State :=
  (sort ((S.map (shift g)) ++ [g+1,g+2])).drop 1

def expand (P : List State) (b : Bool) : List State :=
  P.flatMap fun S =>
    let h := S.headD 1
    ((List.range (2*S.length+1)).filter fun g => (decide (h ≤ g)) == b).map (step S)

def histories (word : List Bool) : List State := word.foldl expand [[]]

def encode (S : State) : Nat := S.foldl (fun a h => a+2^(h-1)) 0

def decode (m s : Nat) : State :=
  ((List.range (2*m)).filter fun i => s.testBit i).map (·+1)

def ordered (m x y : Nat) : Bool :=
  let X := decode m x
  let Y := decode m y
  X.length == m && Y.length == m &&
    (X.zip Y).all (fun (a,b) => decide (a ≤ b))

abbrev Edge := Nat × Nat × Nat

def weight (m s : Nat) : Nat := 2*m+1-(decode m s).headD 0

def caps (m : Nat) (P : List State) : List (Nat × Nat) :=
  let Q := P.map encode
  (Q.foldl (fun R x => if R.contains x then R else x::R) []).map
    (fun x => (x, (Q.filter (· == x)).length * weight m x))

def outMass (E : List Edge) (x : Nat) : Nat :=
  (E.filter (fun (a,_,_) => a == x)).foldl (fun s (_,_,w) => s+w) 0

def inMass (E : List Edge) (y : Nat) : Nat :=
  (E.filter (fun (_,b,_) => b == y)).foldl (fun s (_,_,w) => s+w) 0

def check (p : List Bool) (E : List Edge) : Bool :=
  let m := p.length+2
  let X := caps m (histories (p ++ [false,false]))
  let Y := caps m (histories (p ++ [true,false]))
  E.all (fun (x,y,w) => w > 0 && ordered m x y &&
    X.any (fun (z,_) => z==x) && Y.any (fun (z,_) => z==y)) &&
    X.all (fun (x,c) => outMass E x == 27*c) &&
    Y.all (fun (y,c) => inMass E y ≤ 25*c)
def certAA : List Edge := [
  (170,178,175), (170,180,14), (172,180,136), (172,184,26), (178,184,99),
  (178,226,90), (180,228,162), (184,232,135), (202,226,189), (204,228,162),
  (210,226,189), (212,228,162), (216,232,135), (226,226,189), (228,228,114),
  (228,232,48), (232,232,135), (240,240,108)
]
def certAAA : List Edge := [
  (682,690,225), (682,692,18), (684,692,182), (684,696,34), (690,696,141),
  (690,738,102), (692,740,216), (696,744,189), (714,738,243), (716,740,216),
  (722,738,243), (724,740,216), (728,744,189), (738,738,243), (740,740,152),
  (740,744,64), (744,744,189), (752,752,162), (810,930,243), (812,932,216),
  (818,930,243), (820,932,216), (824,936,189), (842,930,243), (844,932,216),
  (850,930,171), (850,932,72), (852,932,80), (852,936,136), (856,936,189),
  (866,936,186), (866,944,57), (868,944,216), (872,944,189), (880,880,24),
  (880,944,138), (906,962,243), (908,964,216), (914,962,243), (916,964,216),
  (920,968,189), (930,962,243), (932,964,216), (936,968,189), (944,976,162),
  (962,962,243), (964,964,216), (968,968,189), (976,976,162), (992,992,135)
]
def certAAB : List Edge := [
  (714,738,243), (716,740,216), (722,738,207), (722,740,36), (724,740,148),
  (724,744,68), (728,744,189), (738,744,93), (738,752,150), (740,752,150),
  (740,932,66), (744,936,189), (752,944,162), (906,930,450), (906,932,334),
  (906,936,161), (906,944,27), (908,944,111), (908,964,753), (914,962,972),
  (916,964,864), (920,968,756), (930,962,972), (932,964,783), (932,968,81),
  (936,968,756), (944,976,648), (962,962,756), (962,968,216), (964,968,291),
  (964,976,573), (968,976,579), (968,992,177), (976,992,648), (992,992,540)
]
def certABA : List Edge := [
  (810,818,225), (810,820,18), (812,820,182), (812,824,34), (818,824,141),
  (818,866,102), (820,868,216), (824,872,189), (842,866,243), (844,868,184),
  (844,872,32), (850,866,105), (850,872,129), (850,880,9), (852,880,216),
  (856,880,75), (856,968,114), (866,962,243), (868,964,216), (872,968,189),
  (880,976,162), (906,962,243), (908,964,216), (914,962,243), (916,964,216),
  (920,968,189), (930,962,243), (932,964,216), (936,968,189), (944,976,162),
  (962,962,243), (964,964,216), (968,968,189), (976,976,162), (992,992,135)
]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem flow_AA : check [false,false] certAA = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem flow_AAA : check [false,false,false] certAAA = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem flow_AAB : check [false,false,true] certAAB = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem flow_ABA : check [false,true,false] certABA = true := by decide

end SingletonSafe100

#print axioms SingletonSafe100.terminal_scalar
#print axioms SingletonSafe100.odd_sum
#print axioms SingletonSafe100.pair_gain
#print axioms SingletonSafe100.flow_AA
#print axioms SingletonSafe100.flow_AAA
#print axioms SingletonSafe100.flow_AAB
#print axioms SingletonSafe100.flow_ABA
