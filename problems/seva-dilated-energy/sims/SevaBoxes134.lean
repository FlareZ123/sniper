import Std
namespace SevaBoxes134
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def lo (i : Nat) : Int := if i=0 then 0 else 17
def hi (i : Nat) : Int := if i=0 then 1 else 31
def len (i : Nat) : Int := hi i - lo i
def bit (m j : Nat) : Nat := (m / 2^j) % 2
def tp (m j : Nat) : Nat := bit m j

def start (m : Nat) : Int := lo (tp m 0)-hi (tp m 1)-2*hi (tp m 2)+2*lo (tp m 3)
def width (m j : Nat) : Int := (if j<2 then 1 else 2)*len (tp m j)
def pc (s : Nat) : Nat := (List.range 4).foldl (fun a j => a+bit s j) 0
def cut (m s : Nat) : Int := (List.range 4).foldl (fun a j => a+(Int.ofNat (bit s j))*width m j) 0
def cubePlus (x : Int) : Int := if x≥0 then x*x*x else 0
def summand (m s : Nat) (k : Int) : Int :=
  (if pc s % 2 = 0 then 1 else -1)*cubePlus (48*k-start m-cut m s)
def boxNumerator (m : Nat) : Int := ([-1,0,1] : List Int).foldl
  (fun a k => a+(List.range 16).foldl (fun b s => b+summand m s k) 0) 0

def numerators : List Int := (List.range 16).map boxNumerator
def total : Int := numerators.foldl (·+·) 0
#eval numerators

theorem exact_box_sum : total = 24*1421 := by decide
theorem gap : 12*1421 > 5*(15:Int)^3 := by decide
theorem strict_density : 3*(15:Nat)<48 := by decide
#print axioms exact_box_sum
#print axioms gap
#print axioms strict_density
end SevaBoxes134
