import Std

set_option maxHeartbeats 0
set_option maxRecDepth 20000

namespace Level165

def iter (f : α → α) (x : α) : Nat → α
  | 0 => x
  | n+1 => f (iter f x n)

theorem iter_add (f : α → α) (x : α) (m n : Nat) :
    iter f x (m+n) = iter f (iter f x m) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change f (iter f x (m+n)) = f (iter f (iter f x m) n)
    rw [ih]

theorem repeat_tail (f : α → α) (x : α) (a period n : Nat)
    (h : iter f x a = iter f x (a+period)) :
    iter f x (a+n) = iter f x (a+period+n) := by
  rw [iter_add, iter_add, h]

def coeffs : List (List Nat) :=
  [[], [], [], [2,2], [1,2], [3,6,8,12,12,8],
   [1,3,1,6,0,12,4,24,16,32],
   [5,26,24,36,20,24,56,6,14,44,40,60,28,40,40,49,5,42,32,24,40,48,0,16,16,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]]

def neg64 (n : Nat) : Nat := (64 - n % 64) % 64

def dot : List Nat → List Nat → Nat
  | a::as, b::bs => a*b + dot as bs
  | _, _ => 0

def init (cs : List Nat) : List Nat :=
  (List.range cs.length).foldl (fun xs i =>
    xs ++ [neg64 (dot (cs.take i) xs.reverse + (i+1)*cs[i]!)]) []

def step (cs xs : List Nat) : List Nat :=
  if xs.isEmpty then [] else xs.drop 1 ++ [neg64 (dot cs xs.reverse)]

def start : List (List Nat) := coeffs.map init

def next (xs : List (List Nat)) : List (List Nat) :=
  (coeffs.zip xs).map fun (cs,s) => step cs s

def states (n : Nat) : List (List Nat) := iter next start n

theorem state_repeat : states 10 = states 42 := by decide

theorem state_periodic (n : Nat) : states (10+n) = states (42+n) := by
  exact repeat_tail next start 10 32 n state_repeat

-- Order of levels: 1,3,5,11,15,33,55,165; bits 1,2,4 are 3,5,11.
def levelIndex : Nat → Nat
  | 0 => 0 | 1 => 1 | 2 => 2 | 4 => 3 | 3 => 4 | 5 => 5 | 6 => 6 | _ => 7

def bits (m : Nat) : Nat := m%2 + (m/2)%2 + (m/4)%2

def containsMask (m s : Nat) : Bool := (m &&& s) == s

def trace (level t : Nat) : Nat := ((states (t-1))[level]!).headD 0

def marginal (s t : Nat) : Nat :=
  let k := 2 ^ bits s
  let i := levelIndex s
  let raw := (2^t % 64 + 62 + trace i 1 + 64 - trace i t +
              (if containsMask 4 s then k else 0)) % 64
  raw / k

def posMask (i : Nat) : Nat := 7 - (4*(i%2)+2*((i/2)%2)+(i/4)%2)

def sector (i t : Nat) : Nat :=
  ((List.range 8).foldl (fun acc s =>
    if containsMask s (posMask i) then
      let v := marginal s t
      if (bits s - bits (posMask i)) % 2 == 0 then acc+v else acc+64-v
    else acc) 0) % 8

def parity (t : Nat) : List Nat := (List.range 8).map (fun i => sector i t % 2)

def want : Nat → List Nat
  | 1 => [1,1,1,0,0,1,1,0]
  | 3 => [0,0,0,1,0,1,1,0]
  | 5 => [0,0,0,1,1,0,0,1]
  | _ => [1,1,1,0,1,0,0,1]

theorem parity_table : (List.range 20).all (fun n =>
    let t := 2*n+3
    parity t == want (t%8)) = true := by decide

theorem first_order : parity 1 = [0,0,0,0,0,0,1,0] := by decide

#print axioms repeat_tail
#print axioms state_repeat
#print axioms state_periodic
#print axioms parity_table
#print axioms first_order

end Level165
