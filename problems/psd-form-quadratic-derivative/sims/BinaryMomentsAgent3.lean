import Std

/-! Kernel arithmetic for the binary prescribed-output moment lifts.
The real separation, Fourier/Toeplitz, Jacobi orthogonality and Sonin
arguments are written in the manuscript; this checks finite certificates
and the exact scalar inequalities for its uniform regimes. -/

def rising (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => rising a n * (a+n)
def falling (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => falling a n * (a-n)
def rho (k j : Nat) : Rat := falling k j / rising (k+1 : Nat) j

def toeplitz (r k : Nat) (b : Rat) : List (List Rat) :=
  (List.range (k+1)).map fun i =>
    (List.range (k+1)).map fun j =>
      let d := (i-j)+(j-i)
      if d == 1 then b else if d ≤ r then rho r d / rho k d else 0

def ldlLoop : Nat → List (List Rat) → Bool
  | 0, _ => true
  | _+1, [] => false
  | n+1, first::rows =>
      let p := first.head!
      if p ≤ 0 then false else
        let M := rows.map fun row =>
          List.zipWith (fun z v => z-row.head!*v/p) row.tail first.tail
        ldlLoop n M

def ldlPositive (r k : Nat) (b : Rat) : Bool :=
  ldlLoop (k+1) (toeplitz r k b)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem octic7 : ldlPositive 4 7 (3/4) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem octic8 : ldlPositive 4 8 (27/32) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem octic9 : ldlPositive 4 9 (3/4) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem octic10 : ldlPositive 4 10 (3/4) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem octic11 : ldlPositive 4 11 (3/4) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem octic12 : ldlPositive 4 12 (3/4) = true := by decide +kernel

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, j+1 => choose n j + choose n (j+1)

def bernstein (p : List Rat) (lo hi : Rat) (r i : Nat) : Rat :=
  ((List.range (i+1)).map fun j =>
    let c := ((List.range (r+1)).filter (fun l => j ≤ l)).map fun l =>
      p[l]! * (choose l j : Rat) * lo^(l-j) * (hi-lo)^j
    c.foldl (· + ·) 0 * (choose i j : Rat) / (choose r j : Rat)).foldl (· + ·) 0

def bernPositive (p : List Rat) (n r : Nat) : Bool :=
  (List.range n).all fun j =>
    let lo : Rat := -1+2*(j : Rat)/n
    let hi : Rat := -1+2*((j+1 : Nat) : Rat)/n
    (List.range (r+1)).all fun i => 0 < bernstein p lo hi r i

-- The coefficients of h^i in the cleared octic density, h=k-13.
-- Multiply by 35 to obtain integer lists. Check their positivity independently.
def octicTailCoeffs : List (List Rat × Nat) := [
  ([10920,-85680,836640,1075200,456960],4),
  ([12928,10692,307056,323200,118544],2),
  ([3112,6246,40512,35968,11512],2),
  ([272,612,2304,1760,496],2),
  ([8,18,48,32,8],2)]

theorem octicTail : octicTailCoeffs.all (fun (p,n) => bernPositive p n 4) = true := by decide +kernel

def linearRegime (C a r0 : Rat) : Prop :=
  (C-1)^2/C > 4*(1-a)/a ∧ 2-1/(2*a)>0 ∧
  4*(a*a+a*(1-a)/C)/r0^2 < (1-2*a)^2

theorem linear8 : linearRegime 8 (2/5) 5 := by unfold linearRegime; decide +kernel
theorem linear7 : linearRegime 7 (9/20) 10 := by unfold linearRegime; decide +kernel
theorem linear6 : linearRegime 6 (49/100) 54 := by unfold linearRegime; decide +kernel

theorem soninIdentity (A Ap B lam f g h : Rat) :
  2*lam*f*g+Ap*g^2+2*A*g*h-(Ap-2*B)*g^2 =
    2*g*(A*h+B*g+lam*f) := by grind

theorem odeCoefficientIdentity (r k l : Rat) :
  r*(k+1)-l*(l+k-r+1)=(r-l)*(k+1+l) := by grind

theorem twoAxisIndex (r j : Nat) (_hr : 0 < r) (hj : j < 2*r) :
    (if j < r then 1 else 0)+(if r ≤ j ∧ j-r < r then 1 else 0)=1 := by
  split <;> split <;> omega

#print axioms octic7
#print axioms octic8
#print axioms octic9
#print axioms octic10
#print axioms octic11
#print axioms octic12
#print axioms octicTail
#print axioms linear8
#print axioms linear7
#print axioms linear6
#print axioms soninIdentity
#print axioms odeCoefficientIdentity
#print axioms twoAxisIndex
