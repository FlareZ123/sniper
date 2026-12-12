import Std

namespace BinaryCollision113

def F (m : Nat) := 1 + (m+1)*(m+1)/4

def deficit (h m d : Int) : Int :=
  4*h+(m-d)*(m-d)+2*h*(m-d)-m*m-2*m-4

-- The rational-corner bound avoids any approximate square root or real
-- arithmetic in the normalized extraction deficit.
theorem corner (h m d p q r s : Int)
    (hh : 1 < h) (hm : 0 ≤ m) (_hd : 0 ≤ d) (hdm : d ≤ m)
    (hq : 0 < q) (hs : 0 < s) (hp : p ≤ 2*q)
    (hD : q*d ≤ p*h) (hE : s*d ≤ r*m)
    (hC : 2*q*s ≤ h*(2*q*s-2*p*s-2*q*r+p*r)) :
    0 < deficit h m d := by
  have h1 : 0 ≤ p*h-q*d := by omega
  have h2 : 0 ≤ 2*m-d := by omega
  have h3 : 0 ≤ 2*q-p := by omega
  have h4 : 0 ≤ r*m-s*d := by omega
  have hn1 := Int.mul_nonneg (by omega : 0 ≤ s) (Int.mul_nonneg h1 h2)
  have hn2 := Int.mul_nonneg (by omega : 0 ≤ h) (Int.mul_nonneg h3 h4)
  have he : q*s*deficit h m d =
      s*((p*h-q*d)*(2*m-d)) + h*((2*q-p)*(r*m-s*d)) +
      m*(h*(2*q*s-2*p*s-2*q*r+p*r)-2*q*s) + q*s*(4*h-4) := by
    unfold deficit
    grind
  have hn3 : 0 ≤ m*(h*(2*q*s-2*p*s-2*q*r+p*r)-2*q*s) :=
    Int.mul_nonneg hm (by omega)
  have hp4 : 0 < q*s*(4*h-4) := Int.mul_pos (Int.mul_pos hq hs) (by omega)
  have hpos : 0 < q*s*deficit h m d := by omega
  have hqs : 0 < q*s := Int.mul_pos hq hs
  by_cases hneg : 0 < deficit h m d
  · exact hneg
  · have hn : deficit h m d ≤ 0 := by omega
    have := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0 ≤ q*s) hn
    omega

theorem pair_tail (h m d : Int) (hh : 64 ≤ h) (hm : 0 ≤ m)
    (hd : 0 ≤ d) (hD : 64*d ≤ 17*h) (hE : 4*d ≤ 3*m) :
    0 < deficit h m d := by
  apply corner h m d 17 64 3 4 <;> omega

theorem basis_tail_qge3 (h m d : Int) (hh : 256 ≤ h) (hm : 0 ≤ m)
    (hd : 0 ≤ d) (hD : 16*d ≤ 3*h) (hE : 6*d ≤ 5*m) :
    0 < deficit h m d := by
  apply corner h m d 3 16 5 6 <;> omega

theorem basis_tail_q2 (h m d : Int) (hh : 512 ≤ h) (hm : 0 ≤ m)
    (hd : 0 ≤ d) (hD : 60*d ≤ 7*h) (hE : 15*d ≤ 14*m) :
    0 < deficit h m d := by
  apply corner h m d 7 60 14 15 <;> omega

-- Closed finite scalar ranges.  The search includes every possible root.
def sqRoot (n : Nat) : Nat := (List.range 33).foldl (fun a j => if j*j ≤ n then j else a) 0
def rootCorrect (n : Nat) : Bool :=
  let r := sqRoot n
  r*r ≤ n && n < (r+1)*(r+1)

def pairRow (h : Nat) : Bool :=
  let d := sqRoot (4*h-5)+1
  if h≥8 && h<64 && h%2==0 then
    rootCorrect (4*h-5) && d<h-1 && 0<deficit (Int.ofNat h) 64 (Int.ofNat d)
  else true

def basisRow (h r : Nat) : Bool :=
  let k := 2^r
  if 8≤k && k≤h && h<256 && h%k==0 then
    let a := if h==k then 0 else min (h-k) (sqRoot (4*h-5)-1)
    let d := a+2*r
    rootCorrect (4*h-5) && d<h-1 && 0<deficit (Int.ofNat h) 64 (Int.ofNat d)
  else true

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_pair : ∀ h : Fin 64, pairRow h.val = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_basis : ∀ h : Fin 256, ∀ r : Fin 8, basisRow h.val r.val = true := by decide

-- Finite exceptions whose origin credit repairs the continuous deficit.
theorem h4_a1 (m : Int) : deficit 4 m 3 = -3 := by unfold deficit; grind
theorem h6_a3 (m : Int) : deficit 6 m 5 = -15 := by unfold deficit; grind

theorem deficit_monotone (h m d t : Int) (ht : 0 ≤ t) (hd : d+1 ≤ h) :
    deficit h m d ≤ deficit h (m+t) d := by
  have e : deficit h (m+t) d = deficit h m d + 2*t*(h-d-1) := by
    unfold deficit; grind
  have hn := Int.mul_nonneg (by omega : 0 ≤ 2*t) (by omega : 0 ≤ h-d-1)
  omega

-- The density/collision inequalities imply that a nonzero overlap
-- is larger than half the set. u=m-2*d_j is twice the matching deficit.
theorem overlap_large (m M u : Int) (hm : 64 ≤ m) (_hu : 0 ≤ u)
    (hDense : 28*M < 8*(m*m+2*m+5))
    (hCollision : m*m+u*u < 4*M) :
    2*u < m := by
  by_cases h : 2*u < m
  · exact h
  · have hh : m ≤ 2*u := by omega
    have hn := Int.mul_nonneg (by omega : 0 ≤ 2*u-m) (by omega : 0 ≤ 2*u+m)
    have he : (2*u-m)*(2*u+m) = 4*(u*u)-m*m := by grind
    have hm2 := Int.mul_nonneg (by omega : 0 ≤ m-64) (by omega : 0 ≤ 3*m+128)
    have he2 : (m-64)*(3*m+128) = 3*(m*m)-64*m-8192 := by grind
    omega

-- Pair-budget arithmetic: d_j>m/4 for every nonzero direction in K.
theorem direction_count (m K sum : Nat) (hm : 0<m)
    (hK : 0<K) (hLower : (K-1)*m < 4*sum)
    (hUpper : 2*sum ≤ m*(m-1)) : K<2*m := by
  by_cases h : K<2*m
  · exact h
  · have hh : 2*m-1 ≤ K-1 := by omega
    have hmul := Nat.mul_le_mul_right m hh
    have h1 : (2*m-1)*m = 2*(m*(m-1))+m := by
      have e : 2*m-1 = 2*(m-1)+1 := by omega
      rw [e,Nat.add_mul,Nat.one_mul,Nat.mul_assoc,Nat.mul_comm (m-1) m]
    omega

#print axioms corner
#print axioms pair_tail
#print axioms basis_tail_qge3
#print axioms basis_tail_q2
#print axioms finite_pair
#print axioms finite_basis
#print axioms h4_a1
#print axioms h6_a3
#print axioms deficit_monotone
#print axioms overlap_large
#print axioms direction_count
end BinaryCollision113
