import Std

namespace MixedPrimaryMiddle87

/-- The first off-center digit is an integer multiple of the previous modulus. -/
theorem centered_digit (p d q T : Int) (hp : p % 2 = 1) (hd : d % 2 = 1)
    (hT : T = q*d + (d-1)/2) :
    (p*d-1)/2 - T = ((p-1)/2-q)*d := by
  have hp' : p = 2*((p-1)/2)+1 := by omega
  have hd' : d = 2*((d-1)/2)+1 := by omega
  have h : p*d-1 = 2*(((p-1)/2)*d+(d-1)/2) := by
    calc
      p*d-1 = (2*((p-1)/2)+1)*d-1 := by rw [← hp']
      _ = 2*(((p-1)/2)*d+(d-1)/2) := by
        simp only [Int.add_mul, Int.mul_assoc, Int.one_mul, Int.mul_add]
        omega
  rw [h, Int.mul_ediv_cancel_left _ (by decide : (2:Int) ≠ 0), hT]
  rw [Int.sub_mul]
  omega

/-- Cubic growth is dominated by the exponential once the gap is six. -/
theorem cubic_exp (D : Nat) (hD : 6 ≤ D) : 27 * D^3 ≤ 8 * 3^D := by
  induction D with
  | zero => omega
  | succ d ih =>
    by_cases hd : 6 ≤ d
    · have hlin : 6*(d+1) ≤ 7*d := by omega
      have hc := Nat.pow_le_pow_left hlin 3
      simp only [Nat.mul_pow] at hc
      have hc' : 216 * (d+1)^3 ≤ 343 * d^3 := by simpa using hc
      have hmul : 343*d^3 ≤ 648*d^3 := Nat.mul_le_mul_right _ (by decide)
      have hcancel : (d+1)^3 ≤ 3*d^3 := by
        apply Nat.le_of_mul_le_mul_left (c:=216) _ (by decide)
        simpa [← Nat.mul_assoc] using Nat.le_trans hc' hmul
      calc
        27*(d+1)^3 ≤ 27*(3*d^3) := Nat.mul_le_mul_left _ hcancel
        _ = 3*(27*d^3) := by ac_rfl
        _ ≤ 3*(8*3^d) := Nat.mul_le_mul_left _ (ih hd)
        _ = 8*3^(d+1) := by rw [Nat.pow_succ]; ac_rfl
    · have hd' : d=5 := by omega
      subst d
      decide

/-- A second factor in the central-binomial ratio. -/
theorem ten_nine (D : Nat) (hD : 6 ≤ D) : 3*9^D ≤ 2*10^D := by
  induction D with
  | zero => omega
  | succ d ih =>
    by_cases hd : 6 ≤ d
    · rw [Nat.pow_succ, Nat.pow_succ]
      calc
        3*(9^d*9) = (3*9^d)*9 := by ac_rfl
        _ ≤ (2*10^d)*9 := Nat.mul_le_mul_right _ (ih hd)
        _ ≤ (2*10^d)*10 := Nat.mul_le_mul_left _ (by decide)
        _ = 2*(10^d*10) := by ac_rfl
    · have hd' : d=5 := by omega
      subst d
      decide

/-- Chain of central-binomial ratios. C(n)=binom(2n,n) satisfies the
    hypothesis since C(n+1)/C(n)=4-2/(n+1). -/
theorem central_chain (C : Nat → Nat)
    (hC : ∀ n, 2 ≤ n → 10*C n ≤ 3*C (n+1))
    (a D : Nat) (ha : 2 ≤ a) : 10^D*C a ≤ 3^D*C (a+D) := by
  induction D with
  | zero => simp
  | succ d ih =>
    rw [Nat.pow_succ, Nat.pow_succ]
    calc
      (10^d*10)*C a = 10*(10^d*C a) := by ac_rfl
      _ ≤ 10*(3^d*C (a+d)) := Nat.mul_le_mul_left _ ih
      _ = 3^d*(10*C (a+d)) := by ac_rfl
      _ ≤ 3^d*(3*C (a+d+1)) := Nat.mul_le_mul_left _ (hC (a+d) (by omega))
      _ = (3^d*3)*C (a+d.succ) := by rw [Nat.mul_assoc]; rfl

/-- For M>=9 and D>=2M/3 the exact ratio exceeds 3M^3/2. -/
theorem central_ratio (C : Nat → Nat)
    (hC : ∀ n, 2 ≤ n → 10*C n ≤ 3*C (n+1))
    (a D M : Nat) (ha : 2 ≤ a) (hD : 6 ≤ D) (hMD : 2*M ≤ 3*D) :
    3*M^3*C a ≤ 2*C (a+D) := by
  have h1 := Nat.pow_le_pow_left hMD 3
  simp only [Nat.mul_pow] at h1
  have h2 : 8*M^3 ≤ 27*D^3 := by simpa using h1
  have h3 : 8*M^3 ≤ 8*3^D := Nat.le_trans h2 (cubic_exp D hD)
  have h4 : M^3 ≤ 3^D := Nat.le_of_mul_le_mul_left h3 (by decide)
  have hx : 3*(M^3*C a)*3^D ≤ 2*C (a+D)*3^D := by
    calc
      3*(M^3*C a)*3^D ≤ 3*(3^D*C a)*3^D :=
        Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ h4))
      _ = (3*9^D)*C a := by
        rw [show (9:Nat)=3*3 by decide, Nat.mul_pow]
        ac_rfl
      _ ≤ (2*10^D)*C a := Nat.mul_le_mul_right _ (ten_nine D hD)
      _ = 2*(10^D*C a) := by ac_rfl
      _ ≤ 2*(3^D*C (a+D)) := Nat.mul_le_mul_left _ (central_chain C hC a D ha)
      _ = 2*C (a+D)*3^D := by ac_rfl
  have hh : 3*M^3*C a ≤ 2*C (a+D) := by
    apply Nat.le_of_mul_le_mul_left (c:=3^D) _ (Nat.pow_pos (by decide))
    calc
      3^D*(3*M^3*C a) = 3*(M^3*C a)*3^D := by ac_rfl
      _ ≤ 2*C (a+D)*3^D := hx
      _ = 3^D*(2*C (a+D)) := by ac_rfl
  exact hh

/-- Complete arithmetic margin for the first outside quotient, M>=16.
    X,Y are the two double central binomials and S,T the single ones.
    The preceding ratio lemma gives 3*M^3*Y<=2*X; Vandermonde gives
    S^2<=X and T^2<=Y. -/
theorem main_margin (p M X Y S T : Nat)
    (hp : 3 ≤ p) (hM : 16 ≤ M) (hpM : p*p ≤ M)
    (hS : 48 ≤ S) (hT : 2 ≤ T)
    (hr : 3*M^3*Y ≤ 2*X) (hv1 : S*S ≤ X) (hv2 : T*T ≤ Y) :
    (1+9*M)*p*Y + 6*S + 24*M*p*p*T < X := by
  have h3p : 3*p ≤ M := Nat.le_trans (Nat.mul_le_mul_right p hp) hpM
  have hlin : 1+9*M ≤ 10*M := by omega
  have h27 : 80 ≤ 9*M := by omega
  have ha : 8*((1+9*M)*p) ≤ 3*M^3 := by
    apply Nat.le_of_mul_le_mul_left (c:=3) _ (by decide)
    calc
      3*(8*((1+9*M)*p)) ≤ 3*(8*((10*M)*p)) :=
        Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hlin))
      _ = 80*M*(3*p) := by ac_rfl
      _ ≤ 80*M*M := Nat.mul_le_mul_left _ h3p
      _ = 80*(M*M) := by ac_rfl
      _ ≤ (9*M)*(M*M) := Nat.mul_le_mul_right _ h27
      _ = 3*(3*M^3) := by simp [Nat.pow_succ]; ac_rfl
  have hA : 8*((1+9*M)*p*Y) ≤ 2*X := by
    calc
      8*((1+9*M)*p*Y) = (8*((1+9*M)*p))*Y := by ac_rfl
      _ ≤ (3*M^3)*Y := Nat.mul_le_mul_right _ ha
      _ ≤ 2*X := hr
  have hB : 8*(6*S) ≤ X := by
    calc
      8*(6*S) = 48*S := by omega
      _ ≤ S*S := Nat.mul_le_mul_right _ hS
      _ ≤ X := hv1
  have h2T : 2*T ≤ Y := Nat.le_trans (Nat.mul_le_mul_right _ hT) hv2
  have h48 : 48 ≤ 3*M := by omega
  have hc : 48*M*p*p*T ≤ 3*M^3*T := by
    calc
      48*M*p*p*T = (48*M)*(p*p)*T := by ac_rfl
      _ ≤ (48*M)*M*T := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hpM)
      _ = 48*(M*M)*T := by ac_rfl
      _ ≤ (3*M)*(M*M)*T := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ h48)
      _ = 3*M^3*T := by simp [Nat.pow_succ]; ac_rfl
  have hc' : 2*(3*M^3*T) ≤ 2*X := by
    calc
      2*(3*M^3*T) = (3*M^3)*(2*T) := by ac_rfl
      _ ≤ (3*M^3)*Y := Nat.mul_le_mul_left _ h2T
      _ ≤ 2*X := hr
  have hC : 8*(24*M*p*p*T) ≤ 4*X := by
    have hh : 3*M^3*T ≤ X := by omega
    have hh' : 48*M*p*p*T ≤ X := Nat.le_trans hc hh
    calc
      8*(24*M*p*p*T) = 4*(48*M*p*p*T) := by ac_rfl
      _ ≤ 4*X := Nat.mul_le_mul_left _ hh'
  have hX : 0 < X := by
    have hh : 0 < S*S := Nat.mul_pos (by omega) (by omega)
    omega
  omega

/-- Exact exceptional binomial margin: p=3,M=9. -/
theorem margin_nine : (1+9*9)*3*6 + 6*70 + 24*9*3*3*2 < 12870 := by decide

/-- At the final quotient, the double binomial dominates a single one. -/
theorem terminal_margin (X S : Nat) (hs : 2 ≤ S) (hv : S*S ≤ X) : S < X := by
  have hm : 2*S ≤ X := Nat.le_trans (Nat.mul_le_mul_right _ hs) hv
  omega

/-- Geometric series on integer weighted tails, ratio at most 1/9. -/
inductive Falling : List Nat → Prop where
  | nil : Falling []
  | one (x : Nat) : Falling [x]
  | step {x y : Nat} {ys : List Nat} : 9*y ≤ x → Falling (y::ys) → Falling (x::y::ys)

theorem geometric {xs : List Nat} (h : Falling xs) :
    8*xs.sum ≤ 9*xs.headD 0 := by
  induction h with
  | nil => simp
  | one x => simp; omega
  | @step x y ys hxy hy ih =>
    simp only [List.sum_cons, List.headD_cons] at *
    omega

/-- Alternating triangular residue values in the only small rank case. -/
def residueSmall (ell i v : Nat) : Bool := i+v ≤ ell && ell < i+v+3

theorem exceptional_rank_two :
    residueSmall 1 0 0 ≠ residueSmall 1 2 0 ∧
    residueSmall 2 0 2 ≠ residueSmall 2 1 2 ∧
    residueSmall 3 0 0 ≠ residueSmall 3 1 0 := by decide

#print axioms centered_digit
#print axioms cubic_exp
#print axioms ten_nine
#print axioms central_chain
#print axioms central_ratio
#print axioms main_margin
#print axioms margin_nine
#print axioms terminal_margin
#print axioms geometric
#print axioms exceptional_rank_two
end MixedPrimaryMiddle87
