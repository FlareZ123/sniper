import Std

namespace WeakOscillation142

-- All natural-number statements below are cross-multiplied versions of
-- the real/rational scalar bounds used in the written oscillation proof.
def sumN (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_le (f g : Nat → Nat) (n : Nat)
    (h : ∀ i, i<n → f i≤g i) : sumN f n≤sumN g n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    rw [sumN,sumN]
    exact Nat.add_le_add (ih (fun i hi => h i (by omega))) (h n (by omega))

theorem sumN_const (c n : Nat) : sumN (fun _ => c) n = c*n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumN,ih,Nat.mul_succ]

theorem sumN_add (f g : Nat → Nat) (n : Nat) :
    sumN (fun i => f i+g i) n = sumN f n+sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN,ih]; omega

theorem sumN_mul (c : Nat) (f : Nat → Nat) (n : Nat) :
    sumN (fun i => c*f i) n = c*sumN f n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumN,ih,Nat.mul_add]

-- If at most an a/b fraction of children are bad, and all good children
-- lose at most a/b of the common mean M, total deficit is at most 2a/b.
-- Bad is an indicator; x_i can be any nonnegative scaled child masses.
theorem weak_deficit (x bad : Nat → Nat) (m a b M : Nat)
    (hcount : b*sumN bad m≤a*m)
    (hgood : ∀ i, i<m → bad i=0 → b*(M-x i)≤a*M) :
    b*sumN (fun i => M-x i) m≤2*a*M*m := by
  have H := sumN_le (fun i => b*(M-x i))
      (fun i => a*M+(b*M)*bad i) m (by
        intro i hi
        by_cases h : bad i=0
        · simpa [h] using hgood i hi h
        · have h1 : M-x i≤M := Nat.sub_le _ _
          have h2 : b*(M-x i)≤b*M := Nat.mul_le_mul_left _ h1
          have h3 : b*M≤(b*M)*bad i := by
            simpa using Nat.mul_le_mul_left (b*M) (show 1≤bad i by omega)
          omega)
  rw [sumN_mul,sumN_add,sumN_const,sumN_mul] at H
  have h4 : (b*M)*sumN bad m≤(a*M)*m := by
    simpa only [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using Nat.mul_le_mul_left M hcount
  rw [show 2*a*M*m=(a*M)*m+(a*M)*m by grind]
  omega

-- A boundary node has at most one boundary child after the first level.
-- The following is the uniform 5/8 mass contraction when b >= 16a, m >= 2.
theorem boundary_contraction (a b m P Q : Nat)
    (ha : 16*a≤b) (hm : 2≤m)
    (h : b*m*Q≤(b+2*a*m)*P) : 8*b*m*Q≤5*b*m*P := by
  have h1 : 16*a*m≤b*m := Nat.mul_le_mul_right m ha
  have h2 : 2*b≤b*m := by
    simpa [Nat.mul_comm] using Nat.mul_le_mul_left b hm
  have h3 : 8*(b+2*a*m)≤5*b*m := by
    rw [Nat.mul_add,show 8*(2*a*m)=16*a*m by ac_rfl]
    have he : 8*b≤4*(b*m) := by
      simpa only [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using Nat.mul_le_mul_left 4 h2
    rw [show 5*b*m=4*(b*m)+b*m by grind]
    omega
  calc
    8*b*m*Q = 8*(b*m*Q) := by ac_rfl
    _ ≤ 8*((b+2*a*m)*P) := Nat.mul_le_mul_left 8 h
    _ = (8*(b+2*a*m))*P := by ac_rfl
    _ ≤ (5*b*m)*P := Nat.mul_le_mul_right P h3
    _ = 5*b*m*P := rfl

theorem boundary_contraction_cancel (a b m P Q : Nat)
    (hb : 0<b) (ha : 16*a≤b) (hm : 2≤m)
    (h : b*m*Q≤(b+2*a*m)*P) : 8*Q≤5*P := by
  have H := boundary_contraction a b m P Q ha hm h
  have hp : 0<b*m := Nat.mul_pos hb (by omega)
  apply Nat.le_of_mul_le_mul_left _ hp
  simpa only [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using H

def seg (p : Nat → Nat) (s : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => p s+seg p (s+1) n

-- Summing a geometrically shrinking boundary avoids a logarithmic loss.
theorem geometric_boundary (p : Nat → Nat)
    (h : ∀ j, 8*p (j+1)≤5*p j) (s n : Nat) :
    3*seg p s n≤8*p s := by
  induction n generalizing s with
  | zero => simp [seg]
  | succ n ih =>
    rw [seg,Nat.mul_add]
    have H := ih (s+1)
    have H' := h s
    omega

-- Root and first-layer boundary masses are each <= M. The remaining
-- boundary sum is <= (8/3) M. Terminal error <= (a/b) M.
theorem transport_constant (a b M P0 tail leaf err : Nat)
    (h0 : P0≤M) (ht : 3*tail≤8*M) (hl : b*leaf≤a*M)
    (he : b*err≤2*a*(P0+tail)+b*leaf) : b*err≤9*a*M := by
  have hsum : 3*(P0+tail)≤11*M := by omega
  have H := Nat.mul_le_mul_left (2*a) hsum
  have H' : 3*(2*a*(P0+tail))≤22*a*M := by
    simpa only [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using H
  rw [Nat.mul_assoc 22 a M] at H'
  rw [Nat.mul_assoc 9 a M]
  omega

-- At a stopped child, a balanced binary split has child length >=1/3
-- of its parent. The parent had not yet crossed 4alpha, so overshoot <=8alpha.
theorem stop_overshoot (a b M P D E : Nat)
    (ha : 12*a≤b) (hP : P≤M+D) (hD : b*D≤4*a*M)
    (hE : b*E≤3*a*P) : b*(D+E)≤8*a*M := by
  have h1 : 12*a*D≤b*D := Nat.mul_le_mul_right D ha
  rw [Nat.mul_assoc 12 a D] at h1
  rw [Nat.mul_assoc 4 a M] at hD
  have h2 : 3*(a*D)≤a*M := by omega
  have h3 := Nat.mul_le_mul_left (3*a) hP
  rw [Nat.mul_add, Nat.mul_assoc 3 a M, Nat.mul_assoc 3 a D, Nat.mul_assoc 3 a P] at h3
  rw [Nat.mul_assoc 3 a P] at hE
  rw [Nat.mul_add, Nat.mul_assoc 8 a M]
  omega

-- The first stopping intervals occupy at most a quarter of the parent.
theorem stop_fraction (a b M n L V : Nat)
    (ha : 0<a) (hM : 0<M)
    (hl : 4*a*M*L≤b*V) (hv : b*V≤a*M*n) : 4*L≤n := by
  have H : (a*M)*(4*L)≤(a*M)*n := by
    have H' : 4*a*M*L≤a*M*n := Nat.le_trans hl hv
    simpa only [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using H'
  exact Nat.le_of_mul_le_mul_left H (Nat.mul_pos ha hM)

-- The normalized L2 norm of generation ell decays by at most 3/4
-- since each stopped mean grows by <=1+8alpha and length shrinks by 1/4.
theorem l2_ratio (a b : Nat) (h : 16*a≤b) : 2*(b+8*a)≤3*b := by omega

theorem geometric_l2 (p : Nat → Nat)
    (h : ∀ j, 4*p (j+1)≤3*p j) (s n : Nat) :
    seg p s n≤4*p s := by
  induction n generalizing s with
  | zero => simp [seg]
  | succ n ih =>
    rw [seg]
    have H := ih (s+1)
    have H' := h s
    omega

-- With alpha=18eta, L2 deviation <=32alpha; the Hellinger
-- loss is bounded by half the variance, i.e. 165888 eta^2.
theorem hellinger_constant (a : Nat) : (32*(18*a))^2 = 2*165888*a^2 := by grind

theorem small_eta_constant (a b : Nat) (h : 1000*a≤b) :
    2*165888*a^2≤b^2 := by
  have H := Nat.mul_le_mul h h
  have H' : 1000000*a^2≤b^2 := by simpa [Nat.pow_succ,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using H
  exact Nat.le_trans (Nat.mul_le_mul_right _ (by decide)) H'

#print axioms weak_deficit
#print axioms boundary_contraction
#print axioms boundary_contraction_cancel
#print axioms geometric_boundary
#print axioms transport_constant
#print axioms stop_overshoot
#print axioms stop_fraction
#print axioms l2_ratio
#print axioms geometric_l2
#print axioms hellinger_constant
#print axioms small_eta_constant

end WeakOscillation142
