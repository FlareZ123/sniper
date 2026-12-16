import Lean

namespace SeparatedSquareAgent57
abbrev Edge := Nat × Nat

def adjacent (edges : List Edge) (u v : Nat) : Bool :=
  edges.any fun e => (e.1 == u && e.2 == v) || (e.1 == v && e.2 == u)

def inducedPath (n : Nat) (edges : List Edge) (p : List Nat) (k : Nat) : Bool :=
  p.length == k && p.all (· < n) &&
  (List.range k).all fun i => (List.range k).all fun j =>
    if i < j then p[i]! != p[j]! && (adjacent edges p[i]! p[j]! == (j == i+1)) else true

-- x,y,m,w,l_m,l_w,r_m,r_w,u,v = 0,...,9.
def core : List Edge := [(0,4),(0,5),(1,6),(1,7),(2,4),(2,6),(3,5),(3,7),(4,5),(6,7),(5,8),(7,9)]
def opt (v a : Nat) : List Edge := if a == 0 then [] else [(v,a+1)]
def firstGraph (a b e : Nat) : List Edge := core ++ opt 8 a ++ opt 9 b ++ (if e == 1 then [(8,9)] else [])

def firstPaths : List (List Nat) := [
  [8,5,4,2,6,7,9], [0,4,2,6,7,9,8],
  [1,7,9,2,4,5,8], [0,5,8,9,2,6,1],
  [1,6,2,4,5,3,9], [0,4,2,6,7,9,8],
  [0,5,8,2,6,7,9], [0,4,2,8,9,7,1],
  [0,5,8,2,9,7,1], [],
  [0,5,8,2,6,7,9], [0,4,2,8,9,7,1],
  [0,4,2,6,7,3,8], [0,4,2,6,7,3,8],
  [0,4,2,6,7,3,8], [0,4,2,6,7,3,8],
  [0,4,2,6,7,3,8], [0,4,2,6,7,3,8]]

def firstCheck : Bool := (List.range 3).all fun a => (List.range 3).all fun b => (List.range 2).all fun e =>
  if a == 1 && b == 1 && e == 1 then true
  else inducedPath 10 (firstGraph a b e) firstPaths[(a*3+b)*2+e]! 7

theorem firstCertificate : firstCheck = true := by decide

-- u',v'=10,11, the opposite two exclusive witnesses.
def secondCore : List Edge := core ++ [(2,8),(2,9),(8,9),(4,10),(6,11),(3,10),(3,11),(10,11)]
def cross : List Edge := [(8,10),(8,11),(9,10),(9,11)]
def secondGraph (mask : Nat) : List Edge := secondCore ++ ((cross.zipIdx).filter fun z => mask.testBit z.2).map Prod.fst

def secondPaths : List (List Nat) := [
  [0,4,2,9,7,3,11],[0,4,2,9,7,3,11],
  [0,4,2,8,11,3,7],[0,4,2,8,11,3,7],
  [0,4,2,9,7,3,11],[0,4,2,9,7,3,11],
  [0,4,2,8,11,3,7],[0,4,2,8,11,3,7],
  [0,4,10,3,7,9,8],[0,4,10,8,9,7,1],
  [0,4,2,8,11,3,7],[0,4,2,8,11,3,7],
  [0,5,3,10,9,2,6],[0,5,3,10,9,2,6],
  [0,4,2,8,11,3,7],[0,4,2,8,11,3,7]]

def secondCheck : Bool := (List.range 16).all fun m => inducedPath 12 (secondGraph m) secondPaths[m]! 7

theorem secondCertificate : secondCheck = true := by decide

#print axioms firstCertificate
#print axioms secondCertificate
end SeparatedSquareAgent57
