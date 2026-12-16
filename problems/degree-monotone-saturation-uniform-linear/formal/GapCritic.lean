import Std
set_option warningAsError true

-- The variables are integers; Q is twice a component's half-integral charge.
theorem charge_bound (M D H Q : Int)
    (hm : 1 <= M) (hd : 0 <= D)
    (hh : H <= (3*M+1)*D+M)
    (hq : 1 <= Q) (hqd : 2*D-4 <= Q) :
    2*(H+D) <= (14*M+8)*Q := by
  by_cases hs : D <= 2
  · have h1 := Int.mul_le_mul_of_nonneg_left hs (show 0 <= 3*M+1 by omega)
    have h2 := Int.mul_le_mul_of_nonneg_left hq (show 0 <= 14*M+8 by omega)
    simp [Int.add_mul, Int.mul_add, Int.mul_assoc] at h1 h2 hh ⊢
    omega
  · have h1 : 2*D <= 3*Q := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0 <= 3*M+2 by omega)
    have h3 := Int.mul_le_mul_of_nonneg_left hq (show 0 <= 2*M by omega)
    have h4 : 0 <= M*Q := Int.mul_nonneg (by omega) (by omega)
    simp [Int.add_mul, Int.mul_add, Int.mul_assoc] at h2 h3 hh ⊢
    rw [Int.mul_left_comm M 3 Q, Int.mul_left_comm M 2 D] at h2
    omega

theorem exception_bound (M D H Q : Int)
    (hm : 1 <= M) (hd : 0 <= D) (hs : D <= 2)
    (hh : H <= (3*M+1)*D+M) (hq : -4 <= Q) :
    2*(H+D) <= (14*M+8)*(Q+5) := by
  have h1 := Int.mul_le_mul_of_nonneg_left hs (show 0 <= 3*M+1 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left (show 1 <= Q+5 by omega)
    (show 0 <= 14*M+8 by omega)
  simp [Int.add_mul, Int.mul_add, Int.mul_assoc] at h1 h2 hh ⊢
  omega

theorem sum_bound (C : Int) (xs : List (Int × Int))
    (h : ∀ x ∈ xs, 2*x.1 <= C*x.2) :
    2*(xs.map Prod.fst).sum <= C*(xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (by intro x hx; exact h x (by simp [hx]))
    simp [Int.mul_add] at *
    omega

theorem global_bound (C n p S Q I L : Int)
    (hc : 1 <= C) (hcharge : 2*S <= C*(Q+5))
    (hdefect : Q = 2*p+2*I+4*L)
    (hsize : 2*S = n+p+2*L)
    (hexception : 2*I+4*L <= 4) (hleaf : 0 <= L) :
    n-9*C <= (2*C-1)*p := by
  have h1 := Int.mul_le_mul_of_nonneg_left hexception (show 0 <= C by omega)
  rw [hdefect] at hcharge
  simp [Int.mul_add, Int.mul_assoc, Int.sub_mul] at h1 hcharge ⊢
  rw [Int.mul_left_comm C 2 I, Int.mul_left_comm C 4 L] at h1
  rw [Int.mul_left_comm C 2 p, Int.mul_left_comm C 2 I, Int.mul_left_comm C 4 L] at hcharge
  omega

theorem seven_constant (n e : Int)
    (h : n-1836 <= 407*(4*e-5*n)) :
    n-1836 <= 1628*e-2035*n := by omega

theorem seven_strict (n e f : Int)
    (hn : 237896 < n)
    (h : n-1836 <= 1628*e-2035*n)
    (hf : 4*f <= 5*n+580) : f < e := by omega

#print axioms charge_bound
#print axioms exception_bound
#print axioms sum_bound
#print axioms global_bound
#print axioms seven_constant
#print axioms seven_strict
