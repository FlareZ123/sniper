import Std
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

namespace GroundedLObstruction78

abbrev Vertex := Fin 10

def edges : List (Nat × Nat) :=
  [(0,3),(0,5),(1,3),(1,4),(2,4),(2,5),
   (6,7),(3,6),(4,6),(5,6),(0,7),(1,7),(2,7),
   (0,8),(1,8),(2,8),(6,8),(3,9),(4,9),(5,9),(7,9)]

def adjacent (u v : Vertex) : Bool :=
  if u.val < v.val then edges.contains (u.val,v.val)
  else edges.contains (v.val,u.val)

def forbiddenP1 (a b c d : Vertex) : Bool :=
  adjacent a c && adjacent b d && !(adjacent a b) && !(adjacent b c)

def forbiddenP2 (a b c d : Vertex) : Bool :=
  adjacent a b && adjacent b c && adjacent a d && !(adjacent a c)

def forbidden (a b c d : Vertex) : Bool :=
  forbiddenP1 a b c d || forbiddenP2 a b c d

def badWithFirst (a : Vertex) : List Vertex → Vertex → Bool
  | [], _ => false
  | b::tail, d => tail.any (fun c => forbidden a b c d) || badWithFirst a tail d

def badAppend : List Vertex → Vertex → Bool
  | [], _ => false
  | a::tail, d => badWithFirst a tail d || badAppend tail d

def search (fuel : Nat) (prefix remaining : List Vertex)
    (firstAnchor secondAnchor : Vertex) : Bool :=
  match fuel with
  | 0 => remaining.isEmpty
  | fuel+1 => remaining.any (fun v =>
      if v == secondAnchor && !(prefix.contains firstAnchor) then false
      else if badAppend prefix v then false
      else search fuel (prefix ++ [v]) (remaining.erase v) firstAnchor secondAnchor)

def vertices : List Vertex := List.ofFn (fun i : Fin 10 => i)

def pL : Vertex := ⟨8, by decide⟩
def pR : Vertex := ⟨9, by decide⟩

theorem no_order_pL_before_pR : search 10 [] vertices pL pR = false := by decide

theorem no_order_pR_before_pL : search 10 [] vertices pR pL = false := by decide

end GroundedLObstruction78
