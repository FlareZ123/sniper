import Std

namespace SignedBound120

-- A tail with a negative last term has backwards linear upper bounds.
theorem iter_step (x : Nat → Int) (s : Int) (m : Nat)
    (hstep : ∀ j, j<m → x (j+1) ≥ x j-s) (t d : Nat) (hd : t+d≤m) :
    x t ≤ x (t+d)+(d:Int)*s := by
  induction d with
  | zero => simp
  | succ d ih =>
    have h := ih (by omega)
    have hh := hstep (t+d) (by omega)
    have hi : ((d+1:Nat):Int) = (d:Int)+1 := by omega
    rw [hi, Int.add_mul, Int.one_mul, show t+(d+1)=t+d+1 by omega]
    omega

theorem linear_cap (x : Nat → Int) (s : Int) (m : Nat)
    (hstep : ∀ j, j<m → x (j+1) ≥ x j-s) (hbad : x m<0)
    (t : Nat) (ht : t≤m) : x t < ((m-t:Nat):Int)*s := by
  have h := iter_step x s m hstep t (m-t) (by omega)
  have he : t+(m-t)=m := by omega
  rw [he] at h
  omega

-- If the second nonzero lag is ell, a run of ell values at least s propagates.
theorem second_lag_cap (x : Nat → Int) (s : Int) (m ell : Nat) (hs : 0<s) (he : 0<ell)
    (hstep : ∀ j, j<m → x (j+1) ≥ x j-s)
    (hlag : ∀ j, ell≤j → j≤m → x j ≥ x (j-1)+x (j-ell)-s)
    (hbad : x m<0) (t : Nat) (ht : t≤m) : x t < (ell:Int)*s := by
  by_cases hh : x t < (ell:Int)*s
  · exact hh
  · have hall : ∀ j : Nat, t≤j → j≤m → s≤x j := by
      intro j
      induction j using Nat.strongRecOn with
      | ind j ih =>
        intro hj hjm
        by_cases hshort : j<t+ell
        · have hb := iter_step x s m hstep t (j-t) (by omega)
          have heq : t+(j-t)=j := by omega
          rw [heq] at hb
          have hmul := Int.mul_le_mul_of_nonneg_right (show ((j-t:Nat):Int)+1 ≤ (ell:Int) by omega) (by omega : 0≤s)
          rw [Int.add_mul,Int.one_mul] at hmul
          omega
        · have hprev := ih (j-1) (by omega) (by omega) (by omega)
          have hprevell := ih (j-ell) (by omega) (by omega) (by omega)
          have h := hlag j (by omega) hjm
          omega
    have := hall m ht (by omega)
    omega

theorem cap_from_tail (N s b x : Int) (a : Nat) (hs : 0<s) (hsN : s<N)
    (hx : x<(a:Int)*s) (hrec : N*b-s≤x) : b≤(a:Int) := by
  by_cases hh : b≤(a:Int)
  · exact hh
  · have hmul := Int.mul_le_mul_of_nonneg_left (show (a:Int)+1≤b by omega) (by omega : 0≤N)
    have hmul2 := Int.mul_le_mul_of_nonneg_left (show s≤N by omega) (show (a:Int)≥0 by omega)
    rw [Int.mul_add,Int.mul_one] at hmul
    rw [Int.mul_comm (a:Int) N] at hmul2
    rw [Int.mul_comm (a:Int) s] at hmul2 hx
    omega

-- The elementary lower bound from T_(j+1)=2*T_j-b_j and b_j<=m-j.
def shifted (T : Nat → Int) (m j : Nat) : Int := T j-((m:Int)-(j:Int)-1)

theorem shifted_iter (T b : Nat → Int) (m : Nat)
    (hrec : ∀ j, j<m → T (j+1)=2*T j-b j)
    (hcap : ∀ j, j<m → b j≤(m:Int)-(j:Int)) (t d : Nat) (hd : t+d≤m) :
    (2^(d):Int)*shifted T m t ≤ shifted T m (t+d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    have h := ih (by omega)
    have hr := hrec (t+d) (by omega)
    have hc := hcap (t+d) (by omega)
    have hh : 2*shifted T m (t+d) ≤ shifted T m (t+d+1) := by
      unfold shifted
      omega
    have hmul := Int.mul_le_mul_of_nonneg_left h (by decide : (0:Int)≤2)
    rw [← Int.mul_assoc,← Int.pow_succ'] at hmul
    rw [show t+(d+1)=t+d+1 by omega]
    exact Int.le_trans hmul hh

def poly (m : Nat) : Nat := 64+9*m^5+12*m^4+33*m^3
def expbound (q r : Nat) : Nat := 16*2^(3*q+r-1)*(q^2+8-(3*q+2*r))

theorem poly_step (m : Nat) (hm : 8≤m) : poly (m+4)<8*poly m := by
  have h := show 2*(m+4)≤3*m by omega
  have h3 := Nat.pow_le_pow_left h 3
  have h4 := Nat.pow_le_pow_left h 4
  have h5 := Nat.pow_le_pow_left h 5
  rw [Nat.mul_pow,Nat.mul_pow] at h3 h4 h5
  change 8*(m+4)^3≤27*m^3 at h3
  change 16*(m+4)^4≤81*m^4 at h4
  change 32*(m+4)^5≤243*m^5 at h5
  unfold poly
  omega

theorem exp_step (q r : Nat) (hq : 6≤q) : 8*expbound q r≤expbound (q+1) r := by
  have hb : q^2+8-(3*q+2*r) ≤ (q+1)^2+8-(3*(q+1)+2*r) := by
    simp only [Nat.pow_succ,Nat.pow_zero,Nat.one_mul,Nat.add_mul,Nat.mul_add]
    omega
  have he : 3*(q+1)+r-1=(3*q+r-1)+3 := by omega
  unfold expbound
  rw [he,Nat.pow_add]
  change 8*(16*2^(3*q+r-1)*(q^2+8-(3*q+2*r))) ≤
    16*(2^(3*q+r-1)*8)*((q+1)^2+8-(3*(q+1)+2*r))
  have hh := Nat.mul_le_mul_left (16*(2^(3*q+r-1)*8)) hb
  simpa only [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using hh

theorem exp_dominates (q r : Nat) (hq : 6≤q) (hr : r≤3) (hm : 25≤4*q+r) :
    poly (4*q+r)<expbound q r := by
  induction q with
  | zero => omega
  | succ q ih =>
    by_cases hbase : q+1=6
    · have hq' : q=5 := by omega
      subst q
      have hrs : r=1 ∨ r=2 ∨ r=3 := by omega
      rcases hrs with rfl | rfl | rfl <;> decide
    · have hq' : 6≤q := by omega
      by_cases hsmall : 4*q+r<25
      · have hq6 : q=6 := by omega
        have hr0 : r=0 := by omega
        subst q; subst r; decide
      · have hi := ih hq' (by omega)
        have hp := poly_step (4*q+r) (by omega)
        have he := exp_step q r hq'
        have hindex : 4*(q+1)+r=(4*q+r)+4 := by omega
        rw [hindex]
        omega

-- Stronger cutoff after proving the second nonzero lag is at most four.
theorem constant_cap_iter (T b : Nat → Int) (m : Nat)
    (hrec : ∀ j, j<m → T (j+1)=2*T j-b j)
    (hcap : ∀ j, j<m → b j≤4) (t d : Nat) (hd : t+d≤m) :
    (2^d:Int)*(T t-4)≤T (t+d)-4 := by
  induction d with
  | zero => simp
  | succ d ih =>
    have h := ih (by omega)
    have hr := hrec (t+d) (by omega)
    have hc := hcap (t+d) (by omega)
    have hh : 2*(T (t+d)-4)≤T (t+d+1)-4 := by omega
    have hmul := Int.mul_le_mul_of_nonneg_left h (by decide : (0:Int)≤2)
    rw [← Int.mul_assoc,← Int.pow_succ'] at hmul
    rw [show t+(d+1)=t+d+1 by omega]
    exact Int.le_trans hmul hh

def poly4 (m : Nat) : Nat := 48*m^2+16*m+2

theorem poly4_step (m : Nat) (hm : 3≤m) : poly4 (m+1)<2*poly4 m := by
  have h := Nat.mul_le_mul_right m hm
  unfold poly4
  simp only [Nat.pow_succ,Nat.pow_zero,Nat.one_mul,Nat.add_mul,Nat.mul_add]
  omega

theorem exp4_dominates (m : Nat) (hm : 15≤m) : poly4 m<3*2^(m-3) := by
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases hbase : m+1=15
    · have h14 : m=14 := by omega
      subst m; decide
    · have hm' : 15≤m := by omega
      have hp := poly4_step m (by omega)
      have he := ih hm'
      rw [show m+1-3=(m-3)+1 by omega,Nat.pow_succ]
      omega

#print axioms iter_step
#print axioms linear_cap
#print axioms second_lag_cap
#print axioms cap_from_tail
#print axioms shifted_iter
#print axioms poly_step
#print axioms exp_step
#print axioms exp_dominates
#print axioms constant_cap_iter
#print axioms poly4_step
#print axioms exp4_dominates

end SignedBound120
