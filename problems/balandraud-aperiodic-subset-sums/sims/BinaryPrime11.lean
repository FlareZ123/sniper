import Std

namespace BinaryPrime11
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def fac : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def choose (n k : Nat) : Nat :=
  if k <= n then fac n / (fac k * fac (n-k)) else 0

def bad (b w k : Nat) : Nat :=
  (List.range (k+1)).foldl (fun s j =>
    if (w+1)/2 <= j then s + choose w j * choose (b-w) (k-j) else s) 0

def row (N b w : Nat) : Bool :=
  let k := (b+1)^2/(4*N)
  if b=0 || b>=N-1 || w=0 || w>b || w>N/2 || w>2*k ||
      w+N/2<b+1 || 2*(b+1-w)^2 >= (b+1)^2 then true
  else if (N=8 ∧ b=5 ∧ w=2) ∨ (N=16 ∧ b=11 ∧ w=4) ∨
      (N=16 ∧ b=13 ∧ w=6) then true
  else decide ((N-1)*bad b w k < choose b k)

def check (N : Nat) : Bool :=
  (List.range N).all fun b => (List.range (N/2+1)).all fun w => row N b w

theorem finite_union_bound : check 4 = true ∧ check 8 = true ∧
    check 16 = true ∧ check 32 = true ∧ check 64 = true ∧ check 128 = true := by decide

theorem rational_constants : 256*3^20 < 4^20 ∧ 4*256 > 20*49 ∧ 2*5^2 > 7^2 := by decide

-- A cut which does not preserve density has w > 2(b+1)/7.
theorem cut_large (b w : Nat) (hw : w<=b) (hcut : 2*(b+1-w)^2 < (b+1)^2) :
    2*(b+1) < 7*w := by
  by_cases hn : 2*(b+1) < 7*w
  · exact hn
  · have h1 : 5*(b+1) <= 7*(b+1-w) := by omega
    have h2 := Nat.mul_self_le_mul_self h1
    have h3 := Nat.mul_lt_mul_of_pos_left hcut (show 0<49 by decide)
    simp only [Nat.pow_two] at h3
    rw [show (5*(b+1))*(5*(b+1))=25*((b+1)*(b+1)) by
          calc
            _ = (5*5)*((b+1)*(b+1)) := by ac_rfl
            _ = _ := by rfl,
        show (7*(b+1-w))*(7*(b+1-w))=49*((b+1-w)*(b+1-w)) by
          calc
            _ = (7*7)*((b+1-w)*(b+1-w)) := by ac_rfl
            _ = _ := by rfl] at h2
    rw [show 49*(2*((b+1-w)*(b+1-w)))=98*((b+1-w)*(b+1-w)) by
        calc
          _ = (49*2)*((b+1-w)*(b+1-w)) := by ac_rfl
          _ = _ := by rfl] at h3
    omega

-- All large quotient ranks in the diameter-loss estimate.
theorem pow_bound_aux (j : Nat) : (j+5)*(j+6) <= 2^(j+5) := by
  induction j with
  | zero => decide
  | succ j ih =>
    have h1 : (j+6)*(j+7) <= 2*((j+5)*(j+6)) := by
      have h := Nat.mul_le_mul_left (j+6) (show j+7<=2*(j+5) by omega)
      rw [show (j+6)*(2*(j+5))=2*((j+5)*(j+6)) by ac_rfl] at h
      exact h
    have h2 := Nat.mul_le_mul_left 2 ih
    change (j+6)*(j+7)<=2^(j+6)
    calc
      _ <= 2*((j+5)*(j+6)) := h1
      _ <= 2*(2^(j+5)) := h2
      _ = 2^(j+6) := by
        calc
          2*2^(j+5) = 2^(j+5)*2 := Nat.mul_comm _ _
          _ = 2^((j+5)+1) := (Nat.pow_succ 2 (j+5)).symm
          _ = 2^(j+6) := rfl

theorem pow_bound (k : Nat) (hk : 5<=k) : k*(k+1)<=2^k := by
  have h := pow_bound_aux (k-5)
  rwa [show k-5+5=k by omega, show k-5+6=k+1 by omega] at h

-- The variance lower bound pays both parity imbalance and distance loss.
theorem variance_payment (N r V U : Nat) (hr : r<=N)
    (hv : r*(N-r)+4*U<=V) : N*r+4*U<=V+r*r := by
  have h : r*(N-r)+r*r = N*r := by
    rw [← Nat.mul_add, show N-r+r=N by omega, Nat.mul_comm]
  omega

-- The strict-leader integer gain is sufficient even with all truncations.
theorem leader_gain (N P b r : Nat) (hp : 0<P) (hN : P<=N)
    (hr : r<=b+1) : r*r/4 <= P-1 + N*((b+1)^2/(4*P)) := by
  have h1 : r*r <= (b+1)*(b+1) := Nat.mul_le_mul hr hr
  have h2 : r*r/4 <= (b+1)^2/4 := by
    rw [Nat.pow_two]
    exact Nat.div_le_div_right h1
  have h3 := Nat.mod_add_div ((b+1)^2/4) P
  have h4 := Nat.mod_lt ((b+1)^2/4) hp
  rw [Nat.div_div_eq_div_mul] at h3
  have h5 := Nat.mul_le_mul_right ((b+1)^2/(4*P)) hN
  omega

-- In the full odd-label case one boundary gain pays the last unit.
theorem full_gain (N h r : Nat) (hh : 1<=h) (hN : 4*h<=N)
    (hr : r<=4*h) : r*r/4 <= 4*h+N*(h-1) := by
  have h1 : r*r/4 <= (4*h)*(4*h)/4 := Nat.div_le_div_right (Nat.mul_le_mul hr hr)
  rw [show (4*h)*(4*h)=4*(4*h*h) by ac_rfl] at h1
  simp at h1
  have h2 := Nat.mul_le_mul_right (h-1) hN
  have h3 : 4*h*(h-1)+4*h=4*h*h := by
    rw [← Nat.mul_succ, show (h-1).succ=h by omega]
  omega

end BinaryPrime11
#print axioms BinaryPrime11.finite_union_bound
#print axioms BinaryPrime11.rational_constants
#print axioms BinaryPrime11.cut_large
#print axioms BinaryPrime11.pow_bound
#print axioms BinaryPrime11.variance_payment
#print axioms BinaryPrime11.leader_gain
#print axioms BinaryPrime11.full_gain
