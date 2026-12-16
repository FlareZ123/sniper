import Std

namespace Marginal50

-- The exact arithmetic preventing a cancellation at s=1. The transfer and
-- graph-to-coefficient bridges are proved in the analytic manuscript.
theorem pow2_ge_succ (n : Nat) : n+1 <= 2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ]
    omega

theorem pow2_ge_square (d : Nat) (hd : 4 <= d) : d*d <= 2^d := by
  induction d with
  | zero => omega
  | succ d ih =>
    by_cases h : d=3
    · subst d; decide
    have hd' : 4 <= d := by omega
    have h1 := ih hd'
    have h2 : (d+1)*(d+1) <= 2*(d*d) := by
      have hd3 : 3 <= d := by omega
      have h3 := Nat.mul_le_mul_left d hd3
      simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
      omega
    rw [Nat.pow_succ]
    omega

theorem half_power_gap (e u : Nat) (he : 2 <= e) (hu : u <= e-1) :
    2^(e-2) + u <= 2^(e-1) := by
  have p := pow2_ge_succ (e-2)
  have he' : e-1 = (e-2)+1 := by omega
  rw [he', Nat.pow_add]
  omega

theorem first_no_cancel (M r x y A : Nat)
    (hM : 2 <= M) (_hr : 1 <= r) (hx : 1 <= x) (hy : y <= M)
    (hA : 2^r * 2^(M-1) <= A) :
    y*(2^r-1) < x*(A+1) := by
  have hp := pow2_ge_succ (M-1)
  have hm : M <= 2^(M-1) := by omega
  have h1 := Nat.mul_le_mul_left (2^r) hm
  have h2 := Nat.mul_le_mul_right (2^r) hy
  have h3 : y*(2^r-1) <= y*2^r := Nat.mul_le_mul_left y (Nat.sub_le _ _)
  have h4 := Nat.mul_le_mul_right (A+1) hx
  simp only [Nat.one_mul] at h4
  rw [Nat.mul_comm (2^r) M] at h1
  omega

-- The crucial integer divisibility lemma is written using integer signed
-- excess C. P=2^(h-e+1), B=2^(e-1), so P*B=2^h.
theorem second_no_cancel_core (P B u C s d : Int)
    (hP : 2 <= P) (hB : 2 <= B) (hu : 1 <= u)
    (hgap : 2*u <= B) (hClo : -1 <= C)
    (hCupper : C < d*d) (hpow : 2*(d*d) <= P*B)
    (eq : C = P*(B*s-u)) : False := by
  have hs : 1 <= s := by
    by_cases hn : 1 <= s
    · exact hn
    · have hs0 : s <= 0 := by omega
      have h2 := Int.mul_le_mul_of_nonneg_left hs0 (show 0 <= B by omega)
      rw [Int.mul_zero] at h2
      have h3 : B*s-u <= -1 := by omega
      have h4 := Int.mul_le_mul_of_nonneg_left h3 (show 0 <= P by omega)
      rw [Int.mul_neg_one] at h4
      omega
  have h5 := Int.mul_le_mul_of_nonneg_left hs (show 0 <= B by omega)
  simp only [Int.mul_one] at h5
  have h6 := Int.mul_le_mul_of_nonneg_left (show B <= 2*(B*s-u) by omega) (show 0 <= P by omega)
  rw [← Int.mul_assoc, Int.mul_comm P 2, Int.mul_assoc] at h6
  omega

-- Exact dyadic equation, after all graph hypotheses give the integer bounds.
theorem second_dyadic (d e o h y z beta : Nat)
    (hde : d = e+o) (hd : 4 <= d) (he : 2 <= e) (ho : 1 <= o)
    (hy : 1 <= y) (hyO : y <= o) (hz : y < z) (hzE : z <= e)
    (hb : beta <= y*(o-1)) (hh : d+1 <= h)
    (eq : ((z-y : Nat) : Int) * ((2^(h-e+1) : Nat) : Int) * (((2^(d-2) : Nat) : Int)-1) + (z : Int)
       = (y : Int)*(d-2 : Nat)*(1+((2^h : Nat) : Int)) + beta) : False := by
  let P : Int := (2^(h-e+1) : Nat)
  let B : Int := (2^(e-1) : Nat)
  let u : Int := (z-y : Nat)
  let C : Int := (y : Int)*(d-2 : Nat)+beta-z
  let s : Int := u*((2^(o-1) : Nat) : Int) - (y : Int)*(d-2 : Nat)
  have hPB : P*B = ((2^h : Nat) : Int) := by
    dsimp [P,B]
    rw [← Int.pow_add]
    have hx : h-e+1+(e-1)=h := by omega
    rw [hx]
  have hBO : B*((2^(o-1) : Nat) : Int) = ((2^(d-2) : Nat) : Int) := by
    dsimp [B]
    rw [← Int.pow_add]
    have hx : e-1+(o-1)=d-2 := by omega
    rw [hx]
  have hP : 2 <= P := by
    dsimp [P]
    exact Int.ofNat_le.mpr (Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 1 <= h-e+1))
  have hB : 2 <= B := by
    dsimp [B]
    exact Int.ofNat_le.mpr (Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 1 <= e-1))
  have hu : 1 <= u := by dsimp [u]; omega
  have hgap : 2*u <= B := by
    have p := pow2_ge_succ (e-2)
    have hE : e-1 = (e-2)+1 := by omega
    have hU : z-y <= e-1 := by omega
    have hN : 2*(z-y) <= 2^(e-1) := by
      have hG := half_power_gap e (z-y) he hU
      omega
    dsimp [u,B]
    have hI := Int.ofNat_le.mpr hN
    simpa [Int.natCast_mul, Int.natCast_pow] using hI
  have hlo : -1 <= C := by
    have hD : 1 <= d-2 := by omega
    have hm := Nat.mul_le_mul_right (d-2) hy
    simp only [Nat.one_mul] at hm
    dsimp [C]
    rw [← Int.natCast_mul]
    omega
  have hcup : C < (d : Int)*(d : Int) := by
    have hy2 : 2*y <= d-1 := by omega
    have hoD : d-2+(o-1) <= 2*d-3 := by omega
    have hA := Nat.mul_le_mul_left y hoD
    have hB' := Nat.mul_le_mul_right (2*d-3) hy2
    have hC' : 2*(y*(d-2)+beta) <= (d-1)*(2*d-3) := by
      rw [Nat.mul_add] at hA
      rw [Nat.mul_assoc] at hB'
      omega
    have hD' : (d-1)*(2*d-3) < 2*(d*d) := by
      calc
        (d-1)*(2*d-3) < d*(2*d-3) := Nat.mul_lt_mul_of_pos_right (by omega) (by omega)
        _ <= d*(2*d) := Nat.mul_le_mul_left d (by omega)
        _ = 2*(d*d) := by grind
    dsimp [C]
    rw [← Int.natCast_mul, ← Int.natCast_mul]
    omega
  have hpow : 2*((d : Int)*(d : Int)) <= P*B := by
    rw [hPB, ← Int.natCast_mul]
    have hm := pow2_ge_square d hd
    have hm2 := Nat.pow_le_pow_right (by decide : 0 < 2) hh
    rw [Nat.pow_succ] at hm2
    omega
  have heq : C = P*(B*s-u) := by
    dsimp [C,s]
    have heq' : u*P*(B*((2^(o-1) : Nat) : Int)-1)+z = (y : Int)*(d-2 : Nat)*(1+P*B)+beta := by
      rw [hBO,hPB]
      exact eq
    -- Distribute, commute, and cancel exact integer products.
    grind
  exact second_no_cancel_core P B u C s d hP hB hu hgap hlo hcup hpow heq

#print axioms pow2_ge_succ
#print axioms pow2_ge_square
#print axioms half_power_gap
#print axioms first_no_cancel
#print axioms second_no_cancel_core
#print axioms second_dyadic
end Marginal50
