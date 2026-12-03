import Std

namespace PackingTemplatesAgent47

abbrev Profile := List Nat
abbrev Word := List (List Nat)

def allowed (s t : Profile) (c : Nat) : Bool :=
  0 < c && c <= s.length && t.getD (c-1) 0 == s.getD (c-1) 0

def increment (s t : Profile) (c : Nat) (b : Option Nat) : Profile :=
  (s.zip t).mapIdx fun i (r,d) =>
    if i+1 == c then 0 else if b == some (i+1) then 1 else min r (d+1)

def advance (s t : Profile) (op : List Nat) : Option Profile :=
  match op with
  | [c] => if allowed s t c then some (increment s t c none) else none
  | [c,b] => if c != b && allowed s t c && allowed s t b then
      some (increment s t c (some b)) else none
  | _ => none

def run (s q : Profile) (w : Word) : Option Profile :=
  w.foldl (fun t op => t.bind fun u => advance s u op) (some q)

def edgeWord (w : List Nat) : Word := w.map fun c => [c]
def block (t e : List Nat) : Word := t :: edgeWord e

def valid (s q : Profile) (ws : List Word) : Bool := ws.all fun w => run s q w == some q

def s1233 : Profile := [1,2,3,3]
def q1233 : Profile := [1,2,0,3]
def w1233 : List Word := [
  edgeWord [4,2,1,3],
  block [4,1] [2,1,3],
  block [4,2] [1,2,1,3],
  block [2,1] [1,4,2,1,3],
  block [2,1] [1,4,1,2,1,3],
  block [2,1] [1,4] ++ block [1,3] [2,1,3],
  block [4,2] [1,2] ++ block [3,1] [4,2,1,3],
  block [4,2] [1,2] ++ block [3,1] [4,1,2,1,3],
  block [2,1] [1,4] ++ block [2,1] [1,3,4,2,1,3],
  block [2,1] [1,4] ++ block [2,1] [1,3],
  block [2,1] [1,4] ++ block [2,1] [3,1] ++ block [2,4] [1,3]
]
theorem templates1233 : valid s1233 q1233 w1233 = true := by decide

def s1224 : Profile := [1,2,2,4]
def q1224 : Profile := [1,0,2,4]
def w1224 : List Word := [
  edgeWord [1,3,1,2],
  block [3,1] [1,2],
  block [1,4] [3,1,2],
  block [4,3] [1,3,1,2],
  block [4,3] [1,2,3,1,2]
]
theorem templates1224 : valid s1224 q1224 w1224 = true := by decide

def s22224 : Profile := [2,2,2,2,4]
def q22224 : Profile := [0,1,2,2,4]
def w22224 : List Word := [
  edgeWord [4,3,2,1],
  block [4,3] [2,1],
  block [4,5] [3,2,1],
  block [5,4] [3,4,2,1],
  block [4,3] [5,3,4,2,1]
]
theorem templates22224 : valid s22224 q22224 w22224 = true := by decide

def s12345 : Profile := [1,2,3,4,5]
def q12345 : Profile := [1,0,2,4,5]
def w12345 : List Word := [
  edgeWord [1,3,1,2],
  block [1,4] [3,1,2],
  block [4,5] [1,3,1,2],
  block [5,1] [4,2,3,1,2],
  block [5,1] [1,4,2,3,1,2],
  block [5,1] [1,4] ++ block [2,1] [3,1,2],
  block [5,1] [3,2] ++ block [4,1] [1,3,1,2],
  block [5,1] [1,3] ++ block [4,1] [2,1,3,1,2],
  block [4,1] [1,2] ++ block [3,1] [5,4,2,3,1,2],
  block [5,1] [4,2] ++ block [3,1] [1,2],
  block [5,1] [1,3] ++ block [4,1] [1,2] ++ block [3,1] [1,2]
]
theorem templates12345 : valid s12345 q12345 w12345 = true := by decide

#print axioms templates1233
#print axioms templates1224
#print axioms templates22224
#print axioms templates12345
end PackingTemplatesAgent47
