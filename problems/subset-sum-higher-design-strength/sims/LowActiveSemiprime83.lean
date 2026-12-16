import Std

namespace LowActiveSemiprime83

set_option maxRecDepth 100000
set_option maxHeartbeats 0

private structure Q where
  n : Int
  d : Nat
  deriving DecidableEq
private def qnorm (n : Int) (d : Nat) : Q :=
  let g := Nat.gcd n.natAbs d
  ⟨n / Int.ofNat g, d/g⟩
private def qint (n : Int) : Q := ⟨n,1⟩
private def qnat (n : Nat) : Q := qint (Int.ofNat n)
private def qadd (a b : Q) : Q := qnorm (a.n * Int.ofNat b.d + b.n * Int.ofNat a.d) (a.d*b.d)
private def qneg (a : Q) : Q := ⟨-a.n,a.d⟩
private def qmul (a b : Q) : Q := qnorm (a.n*b.n) (a.d*b.d)
private def qinv (a : Q) : Q := ⟨if a.n<0 then -Int.ofNat a.d else Int.ofNat a.d,a.n.natAbs⟩
private def qpow (a : Q) : Nat → Q
  | 0 => qnat 1
  | n+1 => qmul a (qpow a n)
private instance : OfNat Q n := ⟨qnat n⟩
private instance : Add Q := ⟨qadd⟩
private instance : Sub Q := ⟨fun a b => qadd a (qneg b)⟩
private instance : Mul Q := ⟨qmul⟩
private instance : Div Q := ⟨fun a b => qmul a (qinv b)⟩
private instance : HPow Q Nat Q := ⟨qpow⟩
private def binom : Nat -> Nat -> Nat
  | 0, k => if k=0 then 1 else 0
  | _n+1, 0 => 1
  | n+1, k+1 => binom n k + binom n (k+1)
private def secant (h : Nat) : Int :=
  ([1,-1,5,-61,1385,-50521,2702765,-199360981] : List Int)[h]?.getD 0
private def qsum (xs : List Q) : Q := xs.foldl (· + ·) 0
private def harmonic (m j : Nat) : Q :=
  qsum ((List.range m).map fun i => (1 / qnat (2*i+1))^j)
private def moment (m : Nat) (a B G : Q) (j : Nat) : Q :=
  qsum ((List.range m).map fun i =>
    let l := qnat (2*i+1)
    qsum ((List.range ((j+1)/2)).map fun h =>
      qsum ((List.range (j-2*h)).map fun v =>
        if (j-2*h-v)%2 = 1 then
          qnat (binom j (2*h)) * qint (secant h) * G^h *
          qnat (binom (j-2*h) v) * B^(v/2) * (1/l)^(2*h+v) *
          (a/l-1)^(j-2*h-v)
        else 0)))
private def num (r : Q) : Nat := r.n.natAbs
private def gcdAll (xs : List Nat) : Nat := xs.foldl Nat.gcd 0
private def row (m : Nat) : Nat × Nat × Nat × Nat :=
  let H1 := harmonic m 1
  let H2 := harmonic m 2
  let H3 := harmonic m 3
  let H4 := harmonic m 4
  let a := qnat m/H1
  let V := a*H2-H1
  let D3 := a*H3-H2
  let N3 := a^3*H3-3*a^2*H2+2*qnat m
  let g := N3/(3*D3)
  let gc := if g=0 then 0 else gcdAll ([5,7,9,11,13,15].map fun j => num (moment m a 0 g j))
  let D4 := a*H4-H3
  let F4 := qsum ((List.range m).map fun i => let l := qnat (2*i+1); (a/l-1)^3/l)
  let B := (F4/D4-3*g)/2
  let G := B+g
  let gn := gcdAll (num V :: ([5,6,7,8,9,10].map fun j => num (moment m a B G j)))
  (Nat.gcd (num D3) (num N3), gc, Nat.gcd (num V) (num D4), gn)

theorem row2 : row 2 = (4,0,1,1) := by decide

theorem row26 : row 26 = (4,29601,1,1) := by decide +kernel

theorem centered_first : (moment 2 (3/2) 0 0 3) = 0 := by decide

theorem signed_margin (p q : Int) (hp : 37 <= p) (hq : 5 <= q) :
    2*(3*q-1+p) < p*(q-1) := by
  have h := Int.mul_le_mul_of_nonneg_left hq (show 0 <= p-6 by omega)
  have he : (p-6)*q = p*q - 6*q := by rw [Int.sub_mul]
  rw [he] at h
  have he' : (p-6)*5 = 5*p-30 := by omega
  rw [he'] at h
  rw [Int.mul_sub]
  omega

#print axioms row2
#print axioms row26
#print axioms centered_first
#print axioms signed_margin
end LowActiveSemiprime83
