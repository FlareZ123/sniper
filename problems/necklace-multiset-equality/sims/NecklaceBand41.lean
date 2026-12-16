import Std

namespace NecklaceBand41

-- The growth-versus-size estimate for three or more prime factors.
theorem pow_four_gt_cube (d : Nat) (hd : 2 ≤ d) :
    d*d*(d+1) < 4^d := by
  obtain ⟨e, he⟩ : ∃ e, d = e+2 := ⟨d-2, by omega⟩
  subst d
  induction e with
  | zero => decide
  | succ e ih =>
    have hstep : (e+3)*(e+3)*(e+4) ≤ 4*((e+2)*(e+2)*(e+3)) := by
      grind
    have hmul := Nat.mul_lt_mul_of_pos_left (ih (by omega)) (by decide : 0 < 4)
    rw [Nat.add_comm (e+1) 2]
    have hpow : 4^(2+(e+1)) = 4*4^(e+2) := by
      rw [show 2+(e+1)=e+2+1 by omega, Nat.pow_succ]
      ac_rfl
    rw [hpow]
    apply Nat.lt_of_le_of_lt _ hmul
    simpa [Nat.succ_eq_add_one, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using hstep

-- If a two-prime cancellation is possible, its prime gap is small.
theorem pow_gap (P d : Nat) (hP : 4 ≤ P) (hd : 1 ≤ d) :
    (P+1)*d ≤ P^d+1 := by
  obtain ⟨e, he⟩ : ∃ e, d = e+1 := ⟨d-1, by omega⟩
  subst d
  induction e with
  | zero => simp
  | succ e ih =>
    have h1 : P+1 ≤ P^(e+1)+1 := by
      have hp : P ≤ P^(e+1) := by
        rw [Nat.pow_succ]
        exact Nat.le_mul_of_pos_left P (Nat.pow_pos (by omega))
      omega
    have h2 : (P+1)*(e+1+1) ≤ 2*(P^(e+1)+1) := by
      rw [Nat.mul_add]
      omega
    have h3 : 2*(P^(e+1)+1) ≤ P^(e+1)*P+1 := by
      have hpos : 1 ≤ P^(e+1) := Nat.pow_pos (by omega)
      have hmul := Nat.mul_le_mul_left (P^(e+1)) hP
      rw [Nat.mul_comm (P^(e+1)) 4] at hmul
      omega
    rw [show e+1+1=e+1+1 by rfl, Nat.pow_succ]
    exact Nat.le_trans h2 h3

theorem small_gap (P d p : Nat) (hP : 4 ≤ P) (hd : 1 ≤ d)
    (h : P^d < p+d-1) : P*d < p := by
  have h0 := pow_gap P d hP hd
  have hd0 : 1 ≤ p+d := by omega
  rw [Nat.add_mul, Nat.one_mul] at h0
  omega

-- Semiprime cancellation, abstracting the two Lucas congruences.
theorem semiprime_no_cancel (p l X Y Z : Nat) (hp : 0 < p)
    (hmod : Y % p = Z % p) (hX : X % p ≠ 0)
    (hEq : X + (l-1)*Z = (l-1)*Y) : False := by
  have h := congrArg (fun n : Nat => n % p) hEq
  change (X+(l-1)*Z)%p = ((l-1)*Y)%p at h
  rw [Nat.add_mod X ((l-1)*Z) p, Nat.mul_mod (l-1) Y p, Nat.mul_mod (l-1) Z p, hmod] at h
  let a := X % p
  let b := ((l-1)%p * (Z%p))%p
  have ha : a < p := Nat.mod_lt _ hp
  have hb : b < p := Nat.mod_lt _ hp
  have hn : a ≠ 0 := hX
  have he : (a+b)%p = b := h
  by_cases hh : a+b < p
  · rw [Nat.mod_eq_of_lt hh] at he
    omega
  · have hlt : a+b-p < p := by omega
    have hs : a+b = (a+b-p)+p := by omega
    rw [hs, Nat.add_mod_right, Nat.mod_eq_of_lt hlt] at he
    omega

-- Positive lower tail dominates the sole negative 2-adic layer.
theorem dyadic_tail (T U L w : Nat) (hw : 0 < w) (h : 2*T < U) :
    2*w*T < L+w*U := by
  have hm := Nat.mul_lt_mul_of_pos_left h hw
  calc
    2*w*T = w*(2*T) := by ac_rfl
    _ < w*U := hm
    _ ≤ L+w*U := by omega

def rise (m : Nat) : Nat → Nat
  | 0 => 1
  | j+1 => (m+j)*rise m j

def fact : Nat → Nat
  | 0 => 1
  | j+1 => (j+1)*fact j

def weak (m j : Nat) : Nat := rise m j / fact j

def numer (a t m : Nat) (e : Int) : Int :=
  2*Int.ofNat (weak m (a+t)) + Int.ofNat (weak m t) +
  e * Int.ofNat (weak (m/2) (t/2))

def den (t m : Nat) : Int := Int.ofNat (m*weak m t)

def constants : List (Nat × Nat × Int × Nat) := [
 (2,0,0,2),(2,1,0,10),(3,0,0,6),(3,0,1,12),
 (3,1,0,36),(3,2,0,108),(3,2,1,336),(3,2,-1,96),
 (4,0,0,24),(4,1,0,168),(4,2,0,600),(4,3,0,1560)]

def valid (a t m : Nat) (e : Int) : Bool :=
  decide (m ≥ 2*a+t ∧ Nat.gcd a (Nat.gcd m t)=1 ∧
    ((e ≠ 0) ↔ Nat.gcd m (2*a+t)%2=0))

def records : List (Nat × Nat × Int × Nat × Int) :=
  constants.flatMap fun (a,t,e,C) =>
    ((List.range (C+1)).filter fun m =>
      m != 0 && C % m == 0 && valid a t m e && numer a t m e % den t m == 0).map
      fun m => (a,t,e,m,numer a t m e / den t m)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem small_overlap_census : records = [(2,1,0,5,3),(3,1,0,18,37),(4,1,0,21,241)] := by
  decide

theorem new_example_small : numer 4 1 21 0 = 241 * den 1 21 ∧
    Nat.gcd 964 (Nat.gcd 5061 2169)=241 := by decide

theorem new_example_large : numer 11 6 377 0 = 322064556546137 * den 6 377 ∧
    Nat.gcd 3542710122007507 (Nat.gcd 121418337817893649 9017807583291836)=322064556546137 := by decide

#print axioms dyadic_tail
#print axioms small_overlap_census
#print axioms new_example_small
#print axioms new_example_large
#print axioms pow_four_gt_cube
#print axioms pow_gap
#print axioms small_gap
#print axioms semiprime_no_cancel
end NecklaceBand41
