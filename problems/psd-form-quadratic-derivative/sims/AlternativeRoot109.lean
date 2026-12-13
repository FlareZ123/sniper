import Std
namespace AlternativeRoot109

def powerSum (v : List Int) (k : Nat) : Rat :=
  (v.map (fun x : Int => (x : Rat)^k)).foldl (·+·) 0

def moment (v : List Int) (j : Nat) : Rat :=
  let p2 := powerSum v 2
  match j with
  | 0 => 1
  | 1 => powerSum v 4 / p2^2
  | 2 => powerSum v 3 ^ 2 / p2^3
  | _ => powerSum v 6 / p2^3

def target (n j : Nat) : Rat :=
  let a : Rat := n
  let N := a*(a-1)/2
  (match j with
  | 0 => 12*a*(a+3)
  | 1 => 2*a^2+38*a-24
  | 2 => 18*(a-2)
  | _ => 30*(a-1)) / (8*N)

def check (n : Nat) (rows : List (List Int × Rat × Rat)) (cost10 : Nat) : Bool :=
  let r : Rat := (rows.map (fun (_,a,_) => a)).foldl (·+·) 0
  rows.all (fun (v,a,b) => v.length == n && v.foldl (·+·) 0 == 0 && powerSum v 2 > 0 && a >= 0 && b >= 0 && a+b > 0) &&
  r > 0 && (rows.map (fun (v,a,_) => (a : Rat)*moment v 1)).foldl (·+·) 0 == r/2 &&
  (List.range 4).all (fun j => (rows.map (fun (v,a,b) => ((a : Rat)+b)*moment v j)).foldl (·+·) 0 == target n j) &&
  (16 : Rat)/(1+r) <= (cost10 : Rat)/10 && (16 : Rat)/(1+r) <= 4
theorem alternative3 : check 3 [([-2, 1, 1],9/2,0),([-1, 0, 1],9/2,0)] 16 = true := by decide +kernel
theorem alternative4 : check 4 [([-2, 0, 1, 1],9/2,0),([-1, 0, 0, 1],11/6,0),([-1, -1, 1, 1],0,2/3)] 22 = true := by decide +kernel
theorem alternative5 : check 5 [([-2, 0, 0, 1, 1],81/20,0),([-1, 0, 0, 0, 1],3/4,0),([-1, -1, 0, 1, 1],0,6/5)] 28 = true := by decide +kernel
theorem alternative6 : check 6 [([-2, 0, 0, 0, 1, 1],78/25,0),([-1, 0, 0, 0, 0, 1],21/25,0),([-2, -2, 1, 1, 1, 1],0,24/25),([-1, -1, -1, 1, 1, 1],0,12/25)] 33 = true := by decide +kernel
theorem alternative7 : check 7 [([-2, 0, 0, 0, 0, 1, 1],37/14,0),([-1, 0, 0, 0, 0, 0, 1],9/14,0),([-2, -2, 0, 1, 1, 1, 1],0,8/7),([-1, -1, -1, 0, 1, 1, 1],0,4/7)] 38 = true := by decide +kernel
theorem alternative8 : check 8 [([-4, -2, 1, 1, 1, 1, 1, 1],291863/379988,0),([-4, 0, 0, 0, 1, 1, 1, 1],43175/94997,0),([-1, 0, 0, 0, 0, 0, 0, 1],8913193/4939844,0),([-3, -3, -3, 1, 2, 2, 2, 2],0,1715659/1234961),([-3, -3, 1, 1, 1, 1, 1, 1],0,52596/176423)] 40 = true := by decide +kernel
theorem strictEight : (19759376/4973089 : Rat) < 4 := by decide +kernel
#print axioms alternative3
#print axioms alternative4
#print axioms alternative5
#print axioms alternative6
#print axioms alternative7
#print axioms alternative8
#print axioms strictEight
end AlternativeRoot109
