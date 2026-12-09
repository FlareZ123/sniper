import Std

namespace BlockSafe100

def shift (g x : Nat) : Nat := if x ≤ g then x else x + 2

def markerCap (g x z : Nat) : Nat :=
  if x ≤ g ∧ g < z then g + 1 else shift g z

-- A common newly inserted high at g+1 replaces the old upper marker in
-- the middle case. The marker is retained since it is after x.
theorem marker_step (g x z : Nat) (h : x ≤ z) :
    shift g x ≤ markerCap g x z ∧
    markerCap g x z - shift g x ≤ z - x := by
  by_cases hx : x ≤ g
  · by_cases hz : g < z
    · simp [markerCap, shift, hx, hz]; omega
    · have hzg : z ≤ g := by omega
      simp [markerCap, shift, hx, hz, hzg, h]
  · have hzg : ¬z ≤ g := by omega
    simp [markerCap, shift, hx, hzg, h]

theorem right_distance (M g x : Nat) (h : x ≤ M) :
    M - x ≤ M + 2 - shift g x := by
  unfold shift
  split <;> omega

def advance (G : List Nat) (x z : Nat) : Nat × Nat :=
  G.foldl (fun (u,v) g => (shift g u, markerCap g u v)) (x,z)

theorem marker_iter (G : List Nat) (x z : Nat) (h : x ≤ z) :
    (advance G x z).1 ≤ (advance G x z).2 ∧
    (advance G x z).2 - (advance G x z).1 ≤ z - x := by
  induction G generalizing x z with
  | nil => simp [advance, h]
  | cons g G ih =>
    have hs := marker_step g x z h
    have ht := ih (shift g x) (markerCap g x z) hs.1
    simp only [advance, List.foldl_cons] at *
    exact ⟨ht.1, Nat.le_trans ht.2 hs.2⟩

-- Polynomial identity at t=5+u proving a uniform amplification of 11/10.
-- grind's ring solver handles the exact integer polynomial identity.
theorem amplification_scalar (u : Int) (hu : 0 ≤ u) :
    11 * (u+5) * (5*(u+5)^2 + 18*(u+5)+7) ≤
      30 * ((u+5)-1) * ((u+5)+1) * (3*(u+5)+2) := by
  have h1 : 0 ≤ u*u := Int.mul_nonneg hu hu
  have h2 : 0 ≤ u*u*u := Int.mul_nonneg h1 hu
  have h3 : 0 ≤ 35*(u*u*u) := Int.mul_nonneg (by decide) h2
  have h4 : 0 ≤ 387*(u*u) := Int.mul_nonneg (by decide) h1
  have h5 : 0 ≤ 1078*u := Int.mul_nonneg (by decide) hu
  grind

-- The coefficient comparison used after cyclic flow: a-k >= 2.
theorem strict_row (n a k : Nat) (hn : 0 < n) (ha : a ≤ n-1)
    (hr : k+2 ≤ a) : n*(k+1) < (n-1)*a := by
  have h : n*(k+1)+n ≤ n*a := by
    have he : k+2 = (k+1)+1 := by omega
    have ht := Nat.mul_le_mul_left n hr
    rw [he, Nat.mul_add, Nat.mul_one] at ht
    exact ht
  have h' : (n-1)*a+a = n*a := by
    calc
      (n-1)*a+a = ((n-1)+1)*a := by rw [Nat.add_mul, Nat.one_mul]
      _ = n*a := by congr 1; omega
  omega

abbrev State := List Nat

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
    X.all (fun (x,c) => outMass E x == c) &&
    Y.all (fun (y,c) => inMass E y ≤ c)

def certAA : List Edge := [
  (170,226,7), (172,228,6), (178,178,7), (180,180,6), (184,184,5),
  (202,226,7), (204,228,6), (210,226,7), (212,228,6), (216,232,5),
  (226,226,7), (228,228,6), (232,232,5), (240,240,4)
]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem flow_AA : check [false,false] certAA = true := by decide

def certAAA : List Edge := [
  (682,738,9), (684,740,8), (690,690,9), (692,692,8), (696,696,7),
  (714,738,9), (716,740,8), (722,738,9), (724,740,8), (728,744,7),
  (738,738,9), (740,740,8), (744,744,7), (752,752,6), (810,866,4),
  (810,872,5), (812,868,8), (818,818,9), (820,820,8), (824,824,7),
  (842,866,9), (844,868,8), (850,944,4), (850,866,5), (852,944,8),
  (856,936,7), (866,930,9), (868,932,8), (872,936,7), (880,944,6),
  (906,930,9), (908,932,8), (914,930,9), (916,932,8), (920,936,7),
  (930,930,9), (932,932,8), (936,936,7), (944,944,6), (962,962,9),
  (964,964,8), (968,968,7), (976,976,6), (992,992,5)
]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem flow_AAA : check [false,false,false] certAAA = true := by decide

def certAAB : List Edge := [
  (714,976,9), (716,752,6), (716,976,2), (722,738,9), (724,740,8),
  (728,744,7), (738,738,9), (740,740,8), (744,744,7), (752,752,6),
  (906,962,18), (906,976,18), (908,964,16), (908,968,14), (908,976,2),
  (914,962,36), (916,964,32), (920,968,28), (930,930,18), (930,962,18),
  (932,932,16), (932,964,16), (936,936,14), (936,968,14), (944,944,12),
  (944,976,12), (962,962,36), (964,964,32), (968,968,28), (976,976,24),
  (992,992,20)
]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem flow_AAB : check [false,false,true] certAAB = true := by decide

def certABA : List Edge := [
  (810,962,9), (812,964,8), (818,818,9), (820,820,8), (824,824,7),
  (842,962,9), (844,880,6), (844,964,2), (850,866,9), (852,868,8),
  (856,872,7), (866,866,9), (868,868,8), (872,872,7), (880,880,6),
  (906,962,9), (908,964,8), (914,962,9), (916,964,8), (920,968,7),
  (930,962,9), (932,964,8), (936,968,7), (944,976,6), (962,962,9),
  (964,964,8), (968,968,7), (976,976,6), (992,992,5)
]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem flow_ABA : check [false,true,false] certABA = true := by decide

end BlockSafe100

#print axioms BlockSafe100.marker_step
#print axioms BlockSafe100.right_distance
#print axioms BlockSafe100.marker_iter
#print axioms BlockSafe100.amplification_scalar
#print axioms BlockSafe100.strict_row
#print axioms BlockSafe100.flow_AA
#print axioms BlockSafe100.flow_AAA
#print axioms BlockSafe100.flow_AAB
#print axioms BlockSafe100.flow_ABA
