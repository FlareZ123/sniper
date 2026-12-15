import Std
namespace FourHead148

def pop (x : Nat) : Nat := ((List.range 4).filter (fun k => x.testBit k)).length

def wt (x : Nat) : Nat := 2^(pop x)*3^(4-pop x)

def star : List Nat := [3,7,11,15]
def triple : List Nat := [7,11,13,14,15]

def starFlow : List (Nat × Nat × Nat) := [
 (0,15,8100),(1,11,5100),(1,15,300),(2,7,5100),(2,11,300),
 (4,7,5400),(5,11,3600),(6,11,3600),(8,3,3300),(8,7,2100),
 (9,3,3600),(10,3,3600),(12,3,3600),(13,3,2400),(14,3,2400)]
def tripleFlow : List (Nat × Nat × Nat) := [
 (0,14,864),(0,15,8208),(1,14,6048),(2,13,2232),(2,14,3816),
 (3,13,4032),(4,13,6048),(5,11,2448),(5,14,1584),(6,11,4032),
 (8,7,216),(8,11,5832),(9,7,4032),(10,7,4032),(12,7,4032)]

def check (I : List Nat) (W : Nat) (F : List (Nat × Nat × Nat)) : Bool :=
  ((I.map wt).sum == W) &&
  ((List.range 16).map wt).sum == 625 &&
  F.all (fun (x,y,z) => x < 16 && y < 16 && !(I.contains x) && I.contains y &&
    pop (x &&& y) < 2 && z > 0) &&
  (List.range 16).all (fun x =>
    ((F.filter (fun v => v.1 == x)).map (fun v => v.2.2)).sum ==
      (if I.contains x then 0 else wt x * W)) &&
  (List.range 16).all (fun y =>
    ((F.filter (fun v => v.2.1 == y)).map (fun v => v.2.2)).sum ==
      (if I.contains y then wt y * (625-W) else 0))

theorem star_certificate : check star 100 starFlow = true := by decide
theorem triple_certificate : check triple 112 tripleFlow = true := by decide

end FourHead148
#print axioms FourHead148.star_certificate
#print axioms FourHead148.triple_certificate
