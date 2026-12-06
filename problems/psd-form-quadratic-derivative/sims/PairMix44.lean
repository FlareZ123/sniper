import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace PairMix44

def basis (point : List Int) : Array Rat := Id.run do
  let z := point.head!
  let y := point.tail
  let t := (y.map (fun x => x^2)).sum
  let p3 := (y.map (fun x => x^3)).sum
  let p4 := (y.map (fun x => x^4)).sum
  let p5 := (y.map (fun x => x^5)).sum
  let p6 := (y.map (fun x => x^6)).sum
  return #[z^6,z^4*t,z^3*p3,z^2*t^2,z^2*p4,z*t*p3,z*p5,t^3,t*p4,p3^2,p6].map (fun x : Int => (x : Rat))

def target6 (a b : Int) : Array Rat :=
  let A : Int := 256
  let B := 96*a*b
  let G := 192*(a+b)
  let T : Int := 9216
  let U : Int := 2688
  #[210*A, 84*B+84*A,42*G,14*T+216*B,14*U+63*B,156*G,105*G,396*T,180*U+63*T,108*(U-T/8),315*U/2].map (fun x : Int => (x : Rat))

def solve (ps : List (List Int)) (a b : Int) : Option (Array Rat) := Id.run do
  let cols := ps.toArray.map basis
  let m := cols.size
  let tgt := target6 a b
  let mut mat : Array (Array Rat) := (Array.range 11).map (fun i => (cols.map (fun c => c[i]!)).push (tgt[i]!))
  for j in [0:m] do
    let some k := ((List.range (11-j)).map (fun k => j+k)).find? (fun k => mat[k]![j]! != 0) | return none
    let rj := mat[j]!
    let rk := mat[k]!
    mat := (mat.set! j rk).set! k rj
    let p := mat[j]![j]!
    let r := mat[j]!.map (fun x => x/p)
    mat := mat.set! j r
    for i in [0:11] do
      if i != j then
        let c := mat[i]![j]!
        mat := mat.set! i ((Array.range (m+1)).map (fun l => mat[i]![l]! - c*r[l]!))
  return some ((Array.range m).map (fun i => mat[i]![m]!))

def validPoint (p : List Int) : Bool := p.length == 9 && p.tail.sum == 0 && p.any (fun x => x != 0)

def check (ps : List (List Int)) (a b : Int) : Bool :=
  ps.all validPoint &&
  match solve ps a b with
  | none => false
  | some ws =>
      ws.size == ps.length && ws.all (fun w => w > 0) &&
      (Array.range 11).all (fun i =>
        ((Array.range ws.size).map (fun j => ws[j]! * (basis ps.toArray[j]!)[i]!)).foldl (· + ·) 0 == (target6 a b)[i]!)

def pts00 : List (List Int) := [[1, 0, 0, 0, 0, 0, 0, 0, 0], [1, -24, -24, 8, 8, 8, 8, 8, 8], [2, -3, 0, 0, 0, 0, 0, 0, 3], [1, -5, -5, -4, -4, -4, -4, -4, 30], [1, -30, 4, 4, 4, 4, 4, 5, 5], [6, -20, -20, 3, 3, 3, 3, 3, 25], [6, -25, -3, -3, -3, -3, -3, 20, 20], [3, -16, -16, -16, -16, 16, 16, 16, 16], [1, -1, -1, -1, -1, 1, 1, 1, 1], [6, -4, 0, 0, 0, 1, 1, 1, 1], [10000, -5003, -5000, -5000, -4997, 5000, 5000, 5000, 5000]]
theorem cert00 : check pts00 0 0 = true := by decide +kernel
#print axioms cert00

def pts02 : List (List Int) := [[1, 0, 0, 0, 0, 0, 0, 0, 0], [1, -6, -6, -6, -6, -6, -6, 0, 36], [1, -30, -1, -1, -1, -1, -1, -1, 36], [1, -36, 0, 0, 0, 0, 0, 0, 36], [1, -30, -30, 10, 10, 10, 10, 10, 10], [5, -2, -2, -2, -2, -2, -2, 0, 12], [6, -1, -1, -1, -1, -1, -1, 0, 6], [6, -20, -20, 3, 3, 3, 3, 3, 25], [1, -10, -8, -8, -8, -8, -8, 25, 25], [6, -20, -16, -16, -16, 17, 17, 17, 17], [6, -7, -7, -7, -3, -3, 9, 9, 9]]
theorem cert02 : check pts02 0 2 = true := by decide +kernel
#print axioms cert02

def pts22 : List (List Int) := [[1, -36, -36, 12, 12, 12, 12, 12, 12], [1, -36, 0, 0, 0, 0, 0, 0, 36], [6, -1, -1, -1, -1, -1, -1, 0, 6], [3, -20, -20, 2, 2, 2, 2, 2, 30], [4, -20, -20, 3, 3, 3, 3, 3, 25], [6, -3, -3, -3, -3, -3, 5, 5, 5], [4, -3, -3, -3, -3, -3, 5, 5, 5], [6, -4, -4, -4, -1, -1, -1, -1, 16], [1, -1, -1, -1, -1, 1, 1, 1, 1], [6, -1, -1, -1, -1, 0, 0, 0, 4], [6, -7, -7, -7, -3, -3, 9, 9, 9]]
theorem cert22 : check pts22 2 2 = true := by decide +kernel
#print axioms cert22

def pts23 : List (List Int) := [[1, -36, -36, 12, 12, 12, 12, 12, 12], [6, -1, -1, -1, -1, -1, -1, 0, 6], [3, -20, -20, 3, 3, 3, 3, 3, 25], [1, -20, -20, 4, 4, 4, 4, 4, 20], [6, -3, -3, -3, -3, -3, 5, 5, 5], [4, -3, -3, -3, -3, -3, 5, 5, 5], [6, -4, -4, -4, -1, -1, -1, -1, 16], [5, -8, -8, -8, 2, 2, 2, 2, 16], [4, -5, -5, -5, -5, 4, 4, 4, 8], [1, -1, -1, -1, -1, 1, 1, 1, 1], [6, -1, -1, -1, -1, 0, 0, 0, 4]]
theorem cert23 : check pts23 2 3 = true := by decide +kernel
#print axioms cert23

def pts33 : List (List Int) := [[6, -1, -1, -1, -1, -1, -1, 0, 6], [3, -20, -20, 3, 3, 3, 3, 3, 25], [6, -3, -3, -3, -3, -3, 5, 5, 5], [2, -8, -8, -8, 3, 3, 3, 3, 12], [3, -16, -16, -16, 6, 6, 6, 6, 24], [6, -4, -4, -4, -1, -1, -1, -1, 16], [4, -4, -4, -4, 1, 1, 1, 1, 8], [1, -1, -1, -1, -1, 1, 1, 1, 1], [6, -1, -1, -1, -1, 0, 0, 0, 4], [10000, -5003, -5000, -5000, -4997, 5000, 5000, 5000, 5000], [0, -10000, -10000, 0, 0, 0, 1, 9999, 10000]]
theorem cert33 : check pts33 3 3 = true := by decide +kernel
#print axioms cert33

def pts34 : List (List Int) := [[4, -20, -20, 3, 3, 3, 3, 3, 25], [6, -3, -3, -3, -3, -3, 5, 5, 5], [3, -16, -16, -16, 6, 6, 6, 6, 24], [4, -20, -20, -20, 9, 9, 9, 9, 24], [3, -1, -1, -1, -1, 0, 0, 0, 4], [4, -4, -4, -4, 1, 1, 1, 1, 8], [1, -1, -1, -1, -1, 1, 1, 1, 1], [6, -1, -1, -1, -1, 0, 0, 0, 4], [31, -46, -46, -45, 8, 9, 10, 10, 100], [0, -10000, -10000, 0, 0, 0, 1, 9999, 10000], [33, -14, -13, -13, -13, -13, 22, 22, 22]]
theorem cert34 : check pts34 3 4 = true := by decide +kernel
#print axioms cert34

def pts44 : List (List Int) := [[-139142, -210293, -36899, -36899, -36899, 78697, 78697, 80277, 83319], [-244646, -286490, -75035, -75035, -75035, 126426, 127022, 127022, 131125], [-207496, -1310113, -228367, -228367, -225843, -225843, 739511, 739511, 739511], [-23416, -69667, -6759, -6759, -6427, -5497, 31703, 31703, 31703], [-2, -1, -1, -1, -1, 1, 1, 1, 1], [0, -1, -1, 0, 0, 0, 0, 1, 1], [-60550, -43447, -43447, -43447, 25343, 25807, 25807, 25807, 27577], [-158, -3861, -3861, -709, -631, -631, 3231, 3231, 3231]]
theorem cert44 : check pts44 4 4 = true := by decide +kernel
#print axioms cert44

theorem bernProduct (a b s : Rat) :
    ((1-s)*a+s*b)^2 = (1-s)^2*a^2 + 2*s*(1-s)*a*b+s^2*b^2 := by grind
#print axioms bernProduct

theorem bernLinear (a b s : Rat) :
    (1-s)*a+s*b = (1-s)^2*a+2*s*(1-s)*((a+b)/2)+s^2*b := by grind
#print axioms bernLinear

end PairMix44
