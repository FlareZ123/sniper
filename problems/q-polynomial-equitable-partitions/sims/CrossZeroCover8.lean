import Lean

/-! Discrete arithmetic certificate for Agent 8's arbitrary-odd cover-two
primitive-cross-zero obstruction. The graph/Fourier arguments and enumeration
of the possible order table are proved in the companion manuscript. -/
namespace CrossZeroCover8

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- The diagonal strongly-regular-row identity becomes a close-factor equation. -/
theorem factor_identity (n r s l c : Int)
    (hc : c = 2*r-s+s*l)
    (h : (r-s)*(2*r-s-l) = n*c) :
    (c-s*(l+1))*(c-l*(s+1)) = 2*n*c := by
  grind

/-- Both discriminants of the close-factor equation are squares. -/
theorem discriminants (n c x y d s : Int)
    (hxy : x*y = 2*n*c) (hd : d = x-y)
    (hs : c-x = s*(s+d+1)) :
    (x+y)*(x+y) = d*d+8*n*c ∧
    (2*s+d+1)*(2*s+d+1) = (d+1)*(d+1)+4*(c-x) := by
  constructor <;> grind

/-- The universal order bound after writing the row identity as a close-factor equation. -/
theorem sharp_order_bound (n c a x y : Int)
    (hc : 1 ≤ c) (hca : c ≤ a*a*a*a)
    (hxy : x*y = 2*n*c) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hxmax : x ≤ c+a*a) (hymax : y ≤ c+a*a) :
    2*n ≤ (a*a+1)*(a*a+1) := by
  have h1 := Int.mul_le_mul_of_nonneg_right hxmax hy
  have h2 := Int.mul_le_mul_of_nonneg_left hymax (by omega : 0 ≤ c+a*a)
  have h3 := Int.mul_nonneg (by omega : 0 ≤ c-1) (by omega : 0 ≤ a*a*a*a-c)
  have h4 : 2*n*c ≤ c*((a*a+1)*(a*a+1)) := by grind
  have h5 : 2*n*c ≤ ((a*a+1)*(a*a+1))*c := by grind
  exact Int.le_of_mul_le_mul_right h5 (by omega)

/-- Fixed-depth bisection. The certificate checks the root's defining
inequalities on each finite input, so it does not rely on the algorithm's
correctness or any opaque/native square-root implementation. -/
def rootAux (z lo hi : Nat) : Nat → Nat
  | 0 => lo
  | fuel+1 =>
    let mid := (lo+hi)/2
    if mid*mid ≤ z then rootAux z mid hi fuel
    else rootAux z lo mid fuel

def root (z : Nat) : Nat := rootAux z 0 262144 18

/-- Test the defining root interval for 2nc, then all close even factors x.
For each admissible pair x*y=2nc with d=x-y, test all sigma in [-a,a).
This deliberately uses no graph-specific extra restrictions. -/
def excludeC (a n c : Nat) : Bool :=
  let z := 2*n*c
  let h := root z
  (h*h ≤ z && z < (h+1)*(h+1)) &&
  (List.range (4*a+1)).all fun i =>
    let x := h+i-2*a
    if x = 0 || x % 2 != 0 || z % x != 0 then true else
    let y := z/x
    let d := (x : Int)-(y : Int)
    if d = 0 || d ≤ -(2*a : Nat) || (2*a : Nat) ≤ d then true else
    (List.range (2*a)).all fun si =>
      let s := (si : Int)-a
      s*(s+d+1) != (c : Int)-x

/-- All c and signed differences in their exact finite ranges are excluded. -/
def excludeOrder (a n : Nat) : Bool :=
  let q := a*(a-1)
  let bound := (2*q+a)*(4*q+2*a)
  (List.range (bound/n)).all fun ci => excludeC a n (ci+1)

-- The exact order table has 28 entries (3 to 8 distinct odd prime factors).
theorem orders3 : [105].all (excludeOrder 4) = true := by decide
theorem orders4 : [1155,1365,1785,1995].all (excludeOrder 8) = true := by decide
theorem orders5 : [15015,19635,21945,23205,25935,26565,31395].all (excludeOrder 16) = true := by decide
theorem orders6 : [255255,285285,345345,373065,435435,440895,451605,465465,504735].all (excludeOrder 32) = true := by decide
theorem orders7 : [4849845,5870865,6561555,7402395,7912905,8273265].all (excludeOrder 64) = true := by decide
theorem orders8 : [111546435].all (excludeOrder 128) = true := by decide

/-- The sharp bound is already below the odd nine-prime primorial. -/
theorem nine_prime_cutoff : (256*256+1)^2 < 2*3234846615 := by decide

/-- The bound grows by less than sixteen when a doubles. -/
theorem cutoff_growth (a : Int) :
    ((2*a)*(2*a)+1)*((2*a)*(2*a)+1) ≤ 16*((a*a+1)*(a*a+1)) := by
  have h := Int.sq_nonneg a
  grind

#print axioms factor_identity
#print axioms discriminants
#print axioms sharp_order_bound
#print axioms orders3
#print axioms orders4
#print axioms orders5
#print axioms orders6
#print axioms orders7
#print axioms orders8
#print axioms nine_prime_cutoff
#print axioms cutoff_growth
end CrossZeroCover8
