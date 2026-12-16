import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace JacobiWitness76

def fac : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def fall (N n : Nat) : Nat := ((List.range n).map fun i => N-i).prod

def rise (A D j n : Nat) : Nat :=
  ((List.range (n-j)).map fun i => A+D*(j+i)).prod

def M : Nat := 20

def scale (N D H : Nat) : Int := Int.ofNat ((N*D*H)^M*(fac M)^4)

def coeff (A B N D H j k : Nat) : Int :=
  let n := j+k
  Int.ofNat (fall N n * rise A D j n * rise B D k n *
    (N*D*H)^(M-n) * (fac M / fac n)^2 *
    (fac M / fac j) * (fac M / fac k))

def dPow (u : Int) (j r : Nat) : Int :=
  if j < r then 0 else Int.ofNat (fall j r)*u^(j-r)

def jet (A B N D H : Nat) (u v : Int) (r : Nat) : Int :=
  (((List.range (M+1)).map fun n =>
    (((List.range (n+1)).map fun j =>
      let k := n-j
      let a := coeff A B N D H j k
      if r=0 then a*dPow u j 0*dPow v k 0
      else if r=1 then a*(Int.ofNat H)*(dPow u j 1*dPow v k 0+dPow u j 0*dPow v k 1)
      else a*(Int.ofNat H)^2*(dPow u j 2*dPow v k 0+2*dPow u j 1*dPow v k 1+dPow u j 0*dPow v k 2)).sum)).sum)

def J1 (r : Nat) := jet 840 1220 50000 1000 10000 (-11233) (-18172) r

def J2 (r : Nat) := jet 880 1149 1000 1000 10000 (-12095) (-17049) r

def S1 := scale 50000 1000 10000

def S2 := scale 1000 1000 10000

theorem witness1 : 0 < S1 ∧ S1 < 200000*J1 0 ∧
  -S1 < 20000*J1 1 ∧ 20000*J1 1 < S1 ∧ 3*S1 < 8*J1 2 := by decide

theorem witness2 : 0 < S2 ∧ S2 < 8000*J2 0 ∧
  -S2 < 2000*J2 1 ∧ 2000*J2 1 < S2 ∧ 3*S2 < 8*J2 2 := by decide

theorem tail_bound : 2*21^2*22^2*8^21*10^14 < (fac 21)^2 := by decide

#print axioms witness1
#print axioms witness2
#print axioms tail_bound

end JacobiWitness76
