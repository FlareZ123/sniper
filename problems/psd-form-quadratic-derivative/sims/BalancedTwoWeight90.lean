import Std

/- Exact coefficient certificate for the balanced two-level binary 2x9 grid.
   All arithmetic is rational; the moment-cone interpretation and real interval
   argument are in the accompanying proof. No native_decide or sorry. -/
namespace BalancedTwoWeight90

abbrev Poly := List Rat

def padd : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::padd p q

def pscale (a : Rat) (p : Poly) : Poly := p.map (a * ·)
def pmul : Poly → Poly → Poly
  | [], _ => []
  | a::p, q => padd (pscale a q) (0::pmul p q)
def ppow (p : Poly) : Nat → Poly
  | 0 => [1]
  | n+1 => pmul p (ppow p n)

structure P where
  cs : Poly
  deriving Repr
instance : OfNat P n where ofNat := ⟨[(n : Rat)]⟩
instance : Add P where add a b := ⟨padd a.cs b.cs⟩
instance : Sub P where sub a b := ⟨padd a.cs (pscale (-1) b.cs)⟩
instance : Mul P where mul a b := ⟨pmul a.cs b.cs⟩
instance : HPow P Nat P where hPow a n := ⟨ppow a.cs n⟩
def c (v : Rat) : P := ⟨[v]⟩
def r : P := ⟨[0,1]⟩

def trim (p : Poly) : Poly := (p.reverse.dropWhile (· == 0)).reverse

def hom (lo hi : Rat) (p : P) : Poly :=
  let q := trim p.cs
  let n := q.length - 1
  let h := (q.zipIdx).foldl (fun acc (ak,k) =>
    padd acc (pscale ak (pmul (ppow [lo,hi] k) (ppow [1,1] (n-k))))) []
  (List.range (n+1)).map (fun i => h.getD i 0)

-- Polynomial certificates are computed from the formulas in the proof,
-- not from a pasted table of numerical coefficients.
def polys (m : Nat) (high : Bool) : List P :=
  let l := 9-m
  let M := c (m : Rat)
  let N := c (l : Rat)
  let x := if high then 1 else (c ((l-1 : Nat) : Rat) + r) * c (1/(l : Rat))
  let B := M+N*x
  let T := M+N*x*r
  let W := M+N*x*r^2
  let a := T + (if high then B-8 else (B-8*x)*r)
  let rho := 16-B
  let sig := 16*x-B
  let S := if high then sig else 1
  let L := a-T+8-B
  let H := a-T+(8*x-B)*r
  let v := r*(4+c (5/8)*r)
  let C := rho*(6*a-2*T+4-B-N*x*v)-L^2
  let E := S*((6*a-2*T)*r+(4*x-B)*r^2-M*v)-(if high then H^2 else 0)
  let D := 4*(M-1)*(N-1)*r*(1+r)*rho^2*S^2
  let R := 15*W*a*D
    - M*(N-1)*r*(1+r)*S^2*(4*(M-1)*rho+C)^2
    - 4*(M-1)*(N-1)*r*rho^2*S^2*M*N*x*((1+r)^2+v)^2
    - N*(M-1)*(1+r)*rho^2*(4*r^2*(N-1)*x*S+E)^2
    - 4*(M-1)*(N-1)*r*(1+r)*S^2*M*L^3
    - 4*(M-1)*(N-1)*r*(1+r)*rho^2*N*x*H^3
  [C,E,R,rho,sig]

def check (m : Nat) (high : Bool) : Bool :=
  let lo : Rat := if high then 1/16 else 0
  let hi : Rat := if high || m ≤ 5 then 1 else 1/8
  (polys m high).all fun p =>
    let h := hom lo hi p
    h.all (0 ≤ ·) && (0 < h.getLastD 0) && (!high || (0 < h.headD 0))

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem c2 : check 2 false = true := by decide +kernel
theorem c3 : check 3 false = true := by decide +kernel
theorem c4 : check 4 false = true := by decide +kernel
theorem c5 : check 5 false = true := by decide +kernel
theorem c6lo : check 6 false = true := by decide +kernel
theorem c7lo : check 7 false = true := by decide +kernel
theorem c6hi : check 6 true = true := by decide +kernel
theorem c7hi : check 7 true = true := by decide +kernel

#print axioms c2
#print axioms c3
#print axioms c4
#print axioms c5
#print axioms c6lo
#print axioms c7lo
#print axioms c6hi
#print axioms c7hi
end BalancedTwoWeight90
