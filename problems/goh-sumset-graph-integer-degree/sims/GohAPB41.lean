import Std

namespace GohAPB41

abbrev Frac := Nat × Nat

def best (p : Nat) : Frac :=
  let m := (p+1)/2
  (List.range (m/3)).foldl (fun (N,D) i =>
    let d := i+1
    let n := d*(m-2*d)
    let den := p-2*d
    if n*D > N*den then (n,den) else (N,D)) (0,1)

/-- The five relaxed multicomponent branches, at the maximal allowable b. -/
def caps (p d : Nat) : List (Nat × Nat × Nat) :=
  let h := (d+1)/2
  let b₀ := min ((p+2-2*d-h)/3) ((2*p+6-5*d-2*h)/6)
  let b₁ := (p+3-2*d)/5
  let b₂ := (p+3-2*d-(d+2)/2)/4
  let b₃ := min ((p-2*d)/4) ((p+2-4*d)/2)
  let b₄ := min ((2*p+6-5*d)/8) ((p+2-2*d)/4)
  [(0,b₀,3*b₀+d+h-2), (1,b₁,5*b₁+d-3),
   (2,b₂,4*b₂+d+(d+2)/2-3), (3,b₃,3*b₃+d-1), (4,b₄,4*b₄+d-2)]

def residuals (p : Nat) : List (Nat × Nat × Nat × Nat × Nat) :=
  let (N,D) := best p
  ((List.range (p-2)).flatMap fun i =>
    let d := i+3
    (caps p d).filterMap fun (kind,b,s) =>
      if b ≥ 2 && D*b*d ≥ N*s then some (p,kind,b,d,s) else none)

def checkRange (start n : Nat) : Bool :=
  (List.range n).all fun i =>
    let p := start+2*i
    residuals p == (if p == 29 then [(29,4,3,8,18)] else [])

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite29to69 : checkRange 29 21 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite71to129 : checkRange 71 30 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite131to199 : checkRange 131 35 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite201to259 : checkRange 201 30 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite261to329 : checkRange 261 35 = true := by decide

theorem residual29 : residuals 29 = [(29,4,3,8,18)] := by decide
theorem target29 : best 29 = (28,21) := by decide
theorem pollard29 : 5 * (2*9-5) > 5*(29-18)+9*(9-8) := by decide

#print axioms finite29to69
#print axioms finite71to129
#print axioms finite131to199
#print axioms finite201to259
#print axioms finite261to329
#print axioms residual29
#print axioms target29
#print axioms pollard29
end GohAPB41
