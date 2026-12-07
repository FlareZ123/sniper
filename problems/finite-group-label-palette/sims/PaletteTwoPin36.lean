import Std

namespace PaletteTwoPin36

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- Cap counts without losing their parity or any available residues modulo four. -/
def cap (n : Nat) : Nat := if n ≤ 2 then n else if n % 2 = 1 then 3 else 4

theorem cap_le (n : Nat) : cap n ≤ n := by
  by_cases h : n ≤ 2
  · simp [cap,h]
  · by_cases h2 : n%2=1 <;> simp [cap,h,h2] <;> omega

theorem cap_bound (n : Nat) : cap n ≤ 4 := by
  by_cases h : n ≤ 2
  · simp [cap,h]; omega
  · by_cases h2 : n%2=1 <;> simp [cap,h,h2]

theorem cap_parity (n : Nat) : cap n % 2 = n % 2 := by
  by_cases h : n ≤ 2
  · simp [cap,h]
  · by_cases h2 : n%2=1 <;> simp [cap,h,h2] <;> omega

theorem cap_ge3 (n : Nat) (h : 3 ≤ n) : 3 ≤ cap n := by
  have hn : ¬ n ≤ 2 := by omega
  by_cases h2 : n%2=1 <;> simp [cap,hn,h2]

theorem cap_add (a b : Nat) : cap (cap a + cap b) = cap (a+b) := by
  by_cases h : a+b ≤ 2
  · have ha : a≤2 := by omega
    have hb : b≤2 := by omega
    simp [cap,ha,hb,h]
  · have hsmall : ¬ cap a + cap b ≤ 2 := by
      by_cases ha : a≤2
      · by_cases hb : b≤2
        · simpa [cap,ha,hb] using h
        · have hb' := cap_ge3 b (by omega)
          omega
      · have ha' := cap_ge3 a (by omega)
        omega
    have hp : (cap a + cap b)%2 = (a+b)%2 := by
      have ha := cap_parity a
      have hb := cap_parity b
      omega
    calc
      cap (cap a + cap b) = (if (cap a+cap b)%2=1 then 3 else 4) := by rw [cap,if_neg hsmall]
      _ = (if (a+b)%2=1 then 3 else 4) := by rw [hp]
      _ = cap (a+b) := by rw [cap,if_neg h]

theorem cap_residue (n k : Nat) (h : k ≤ n) : ∃ j ≤ cap n, j % 4 = k % 4 := by
  by_cases hn : n ≤ 2
  · exact ⟨k, by simpa [cap,hn] using h, rfl⟩
  · have h3 := cap_ge3 n (by omega)
    exact ⟨k%4, by omega, by omega⟩

theorem cap_group (a b : Nat) (h : 4 ≤ a+b) (hp : (a+b)%2=0) :
    4 ≤ cap a + cap b ∧ (cap a + cap b)%2=0 := by
  have hpa := cap_parity a
  have hpb := cap_parity b
  have hp' : (cap a + cap b)%2=0 := by omega
  refine ⟨?_,hp'⟩
  by_cases ha : a≤2
  · by_cases hb : b≤2
    · simpa [cap,ha,hb] using h
    · have h3 := cap_ge3 b (by omega)
      omega
  · have h3 := cap_ge3 a (by omega)
    omega

structure State where
  m : Nat
  a : Nat
  b : Nat
  group : Bool
  deriving DecidableEq, Repr

def zero : State := ⟨1,0,0,false⟩
def pos : State := ⟨33,1,1,false⟩
def neg : State := ⟨18,1,1,false⟩
def groupOdd : State := ⟨594,2,2,true⟩

def rotate (n a b : Nat) : Nat :=
  let r := ((n <<< (4*a)) ||| (n >>> (16-4*a))) &&& 65535
  if b==0 then r else if b==1 then
    ((r &&& 30583) <<< 1) ||| ((r &&& 34952) >>> 3)
  else if b==2 then
    ((r &&& 13107) <<< 2) ||| ((r &&& 52428) >>> 2)
  else ((r &&& 4369) <<< 3) ||| ((r &&& 61166) >>> 1)

def addMask (m n : Nat) : Nat :=
  (List.range 16).foldl (fun out i => if m.testBit i then out ||| rotate n (i/4) (i%4) else out) 0

def plus (s t : State) : State := ⟨addMask s.m t.m,cap (s.a+t.a),cap (s.b+t.b),s.group || t.group⟩

def groupMask (a b k : Nat) : Nat :=
  (List.range 16).foldl (fun out i => if i/4 ≤ a ∧ i%4 ≤ b ∧ (i/4+i%4)%2=k then out ||| (1 <<< i) else out) 0

def generator (a b k : Nat) : State := ⟨groupMask a b k,a,b,true⟩

def ops : List State := [pos,neg] ++ ((List.range 5).flatMap fun a =>
  (List.range 5).flatMap fun b => if 4 ≤ a+b ∧ (a+b)%2=0 then
    [generator a b 0,generator a b 1] else [])

-- Reachable abstract states. Each row represents a mask of pairs in Z/4 x Z/4,
-- capped nonloop degrees, and presence of a nonempty free component.
def states : List State := [
  ⟨1,0,0,false⟩,
  ⟨5,0,4,true⟩,
  ⟨10,0,4,true⟩,
  ⟨18,1,1,false⟩,
  ⟨33,1,1,false⟩,
  ⟨90,1,3,true⟩,
  ⟨165,1,3,true⟩,
  ⟨257,4,0,true⟩,
  ⟨292,2,2,false⟩,
  ⟨594,2,2,false⟩,
  ⟨594,2,2,true⟩,
  ⟨1057,2,2,false⟩,
  ⟨1285,4,4,true⟩,
  ⟨1317,2,2,true⟩,
  ⟨1445,2,4,true⟩,
  ⟨2570,4,4,true⟩,
  ⟨2650,2,4,true⟩,
  ⟨4112,4,0,true⟩,
  ⟨4626,3,1,true⟩,
  ⟨4680,3,3,false⟩,
  ⟨8481,3,1,true⟩,
  ⟨9345,4,4,false⟩,
  ⟨9509,4,2,true⟩,
  ⟨9636,3,3,false⟩,
  ⟨9636,3,3,true⟩,
  ⟨18450,3,3,false⟩,
  ⟨19026,3,3,false⟩,
  ⟨19026,3,3,true⟩,
  ⟨20560,4,4,true⟩,
  ⟨21074,4,2,true⟩,
  ⟨23130,3,3,false⟩,
  ⟨23130,3,3,true⟩,
  ⟨23130,4,4,false⟩,
  ⟨23130,4,4,true⟩,
  ⟨33060,4,4,false⟩,
  ⟨33825,3,3,false⟩,
  ⟨33825,4,4,false⟩,
  ⟨41120,4,4,true⟩,
  ⟨42404,4,4,false⟩,
  ⟨42404,4,4,true⟩,
  ⟨42405,3,3,false⟩,
  ⟨42405,3,3,true⟩,
  ⟨42405,4,4,false⟩,
  ⟨42405,4,4,true⟩,
]

def full (m : Nat) : Bool :=
  (List.range 16).all fun i => if m.testBit i then
    m.testBit (4*((i/4+2)%4)+i%4) && m.testBit (4*(i/4)+(i%4+2)%4) else true

def oddBad (s : State) : Bool := s.group && (s.a==3) && (s.b==3) && !(full s.m)
def evenBad (s : State) : Bool := s.group && (s.a==4) && (s.b==4) && !(full s.m)

def predOk (s t : State) : Bool :=
  if oddBad (plus s t) then ((s==pos || s==neg) && t==groupOdd) || (s==groupOdd && (t==pos || t==neg)) else true

theorem zero_mem : zero ∈ states := by decide

theorem op_count : ops.length = 20 := by decide

theorem state_count : states.length = 44 := by decide

/-- Closure proves the finite table contains every word over the generators. -/
theorem closure : states.all (fun s => ops.all (fun t => (states.contains (plus s t)))) = true := by decide

theorem odd_bad_list : states.filter oddBad = [⟨9636,3,3,true⟩,⟨19026,3,3,true⟩] := by decide

theorem even_bad_list : states.filter evenBad = [⟨42404,4,4,true⟩] := by decide

theorem bad_pred : states.all (fun s => ops.all (predOk s)) = true := by decide

theorem small_pred : states.all (fun s => ops.all (fun t =>
  let u := plus s t
  if u==pos || u==neg || u==groupOdd then s==zero && u==t else true)) = true := by decide

/-- If the odd residual degrees are at least three, the only missing feasible-parity
    pairs require both counts to be extreme (0 or 3) in the two exceptional masks. -/
theorem odd_missing_extreme : ([⟨9636,3,3,true⟩,⟨19026,3,3,true⟩] : List State).all (fun s =>
  (List.range 16).all (fun i =>
    if !(s.m.testBit i) && (List.range 16).any (fun j => s.m.testBit j && (i/4)%2==(j/4)%2 && (i%4)%2==(j%4)%2) then
      (i/4==0 || i/4==3) && (i%4==0 || i%4==3) else true)) = true := by decide

#print axioms cap_add
#print axioms cap_group
#print axioms closure
#print axioms odd_bad_list
#print axioms even_bad_list
#print axioms bad_pred
#print axioms small_pred
#print axioms odd_missing_extreme
end PaletteTwoPin36
