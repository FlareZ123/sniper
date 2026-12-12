import Std

namespace GohHalfHull41

/-- The arithmetic-progression witness indexed by d in a cyclic group of odd order p. -/
def witness (p d : Nat) : Nat × Nat :=
  let m := (p+1)/2
  (d*(m-2*d), p-2*d)

def best (p : Nat) : Nat × Nat :=
  (List.range ((p+1)/6)).foldl (fun (N,D) i =>
    let (n,s) := witness p (i+1)
    if n*D > N*s then (n,s) else (N,D)) (0,1)

/-- Upper caps from the split ordinary-clique C branch and the short-B branch. -/
def caps (p d : Nat) : List (Nat × Nat × Nat) :=
  let m := (p+1)/2
  let b₀ := m+1-3*d
  let b₁ := min (d-1) (m-2*d)
  [(0,b₀,2*b₀+d), (1,b₁,3*b₁+d-1)]

def residuals (p : Nat) : List (Nat × Nat × Nat × Nat × Nat) :=
  let (N,D) := best p
  ((List.range (p-1)).flatMap fun i =>
    let d := i+2
    (caps p d).filterMap fun (kind,b,s) =>
      if b ≥ 2 && D*b*d ≥ N*s then some (p,kind,b,d,s) else none)

def expected (p : Nat) : List (Nat × Nat × Nat × Nat × Nat) :=
  if p == 29 then [(29,0,4,4,12)]
  else if p == 31 then [(31,0,5,4,14)] else []

def checkRange (start n : Nat) : Bool :=
  (List.range n).all fun i =>
    let p := start+2*i
    residuals p == expected p

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite29to69 : checkRange 29 21 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite71to129 : checkRange 71 30 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite131to199 : checkRange 131 35 = true := by decide

theorem best29 : best 29 = (28,21) := by decide
theorem best31 : best 31 = (30,21) := by decide
theorem split29_is_equality : 21*4*4 = 28*12 := by decide
theorem split31_is_equality : 21*5*4 = 30*14 := by decide

/-- If m is divisible by 3, its endpoint e=m/3 cannot maximize for e≥5. -/
theorem endpoint_not_max (e : Nat) (he : e ≥ 5) :
    (e*e)*(4*e+1) < ((e-1)*(e+2))*(4*e-1) := by
  have h : ∃ k : Nat, e = k+5 := ⟨e-5, by omega⟩
  obtain ⟨k, rfl⟩ := h
  have h₁ : k+5-1 = k+4 := by omega
  have h₂ : 4*(k+5)-1 = 4*k+19 := by omega
  rw [h₁,h₂]
  grind


#print axioms finite29to69
#print axioms finite71to129
#print axioms finite131to199
#print axioms best29
#print axioms best31
#print axioms split29_is_equality
#print axioms split31_is_equality
#print axioms endpoint_not_max
end GohHalfHull41
