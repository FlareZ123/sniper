import MixedPrimaryMiddle87

namespace MixedMiddleFourier87

/-- The arithmetic progression identity used when averaging generator lifts. -/
def twiceLiftSum (p a : Int) : Nat → Int
  | 0 => 0
  | n+1 => twiceLiftSum p a n + 2*(a+p*(n:Int))

theorem lift_sum (p a : Int) (n : Nat) :
    twiceLiftSum p a n = (n:Int)*(2*a+p*((n:Int)-1)) := by
  induction n with
  | zero => simp [twiceLiftSum]
  | succ n ih =>
    rw [twiceLiftSum, ih]
    change (n:Int)*(2*a+p*((n:Int)-1))+2*(a+p*(n:Int)) = ((n:Int)+1)*(2*a+p*(((n:Int)+1)-1))
    grind

/-- Odd length and odd step preserve one alternating sign. -/
def sign (n : Nat) : Int := if n%2=0 then 1 else -1

def altLiftSum (p a : Nat) : Nat → Int
  | 0 => 0
  | n+1 => altLiftSum p a n + sign (a+p*n)

theorem alt_lift_sum (p a n : Nat) (hp : p%2=1) :
    altLiftSum p a n = if n%2=0 then 0 else sign a := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [altLiftSum, ih]
    unfold sign
    have hpar : (a+p*n)%2 = (a%2+n%2)%2 := by
      rw [Nat.add_mod, Nat.mul_mod, hp, Nat.one_mul, Nat.mod_mod]
    omega

/-- When p divides r, l -> l+r preserves the unit residues of p^i*r. -/
theorem shift_units (p i r l : Nat) (hr : p ∣ r) :
    Nat.Coprime (l+r) (p^i*r) ↔ Nat.Coprime l (p^i*r) := by
  have hR : Nat.Coprime (l+r) r ↔ Nat.Coprime l r := by
    simp [Nat.Coprime]
  rw [Nat.coprime_mul_iff_right, Nat.coprime_mul_iff_right]
  constructor
  · rintro ⟨_,h⟩
    have h' := hR.mp h
    exact ⟨(h'.coprime_dvd_right hr).pow_right i,h'⟩
  · rintro ⟨_,h⟩
    have h' := hR.mpr h
    exact ⟨(h'.coprime_dvd_right hr).pow_right i,h'⟩

/-- A cubic-exponential ratio, using only the ordinary central-binomial growth
    C(n+1)>=3*C(n) for n>=1. -/
theorem growth_chain (C : Nat → Nat)
    (hC : ∀ n, 1 ≤ n → 3*C n ≤ C (n+1))
    (a D : Nat) (ha : 1 ≤ a) : 3^D*C a ≤ C (a+D) := by
  induction D with
  | zero => simp
  | succ d ih =>
    rw [Nat.pow_succ]
    calc
      (3^d*3)*C a = 3*(3^d*C a) := by ac_rfl
      _ ≤ 3*C (a+d) := Nat.mul_le_mul_left _ ih
      _ ≤ C (a+d+1) := hC _ (by omega)
      _ = C (a+d.succ) := rfl

theorem cubic_ratio (C : Nat → Nat)
    (hC : ∀ n, 1 ≤ n → 3*C n ≤ C (n+1))
    (a D M : Nat) (ha : 1 ≤ a) (hD : 6 ≤ D) (hMD : 2*M ≤ 3*D) :
    M^3*C a ≤ C (a+D) := by
  have h1 := Nat.pow_le_pow_left hMD 3
  simp only [Nat.mul_pow] at h1
  have h2 : 8*M^3 ≤ 27*D^3 := by simpa using h1
  have h3 := Nat.le_trans h2 (MixedPrimaryMiddle87.cubic_exp D hD)
  have h4 : M^3 ≤ 3^D := Nat.le_of_mul_le_mul_left h3 (by decide)
  exact Nat.le_trans (Nat.mul_le_mul_right _ h4) (growth_chain C hC a D ha)

/-- The M/r=1 primitive cyclic layer, where C(0)=1 and C(1)=2. -/
theorem primitive_ratio (C : Nat → Nat)
    (hC : ∀ n, 1 ≤ n → 3*C n ≤ C (n+1))
    (h8 : 9^3 ≤ C 8) (M : Nat) (hM : 9 ≤ M) : M^3 ≤ C (M-1) := by
  induction M with
  | zero => omega
  | succ m ih =>
    by_cases hm : 9 ≤ m
    · have hlin : 9*(m+1) ≤ 10*m := by omega
      have hc := Nat.pow_le_pow_left hlin 3
      simp only [Nat.mul_pow] at hc
      have hc' : 729*(m+1)^3 ≤ 1000*m^3 := by simpa using hc
      have hmul : 1000*m^3 ≤ 2187*m^3 := Nat.mul_le_mul_right _ (by decide)
      have hcub : (m+1)^3 ≤ 3*m^3 := by
        apply Nat.le_of_mul_le_mul_left (c:=729) _ (by decide)
        simpa [← Nat.mul_assoc] using Nat.le_trans hc' hmul
      have h := Nat.le_trans hcub (Nat.mul_le_mul_left 3 (ih hm))
      have h' := Nat.le_trans h (hC (m-1) (by omega))
      simpa [show m-1+1=m by omega] using h'
    · have hm' : m=8 := by omega
      subst m
      simpa using h8

/-- Leading even plus the entire odd and even tail is smaller than the
    leading odd term. X and Y are double central binomials, S is single. -/
theorem all_mixed_tail_margin (M X Y S : Nat)
    (hM : 9 ≤ M) (hX : 0 < X) (hS : 3*S ≤ X) (hXY : M^3*Y ≤ X) :
    S+2*M*M*Y < X := by
  have hh : 9*(M*M*Y) ≤ X := by
    calc
      9*(M*M*Y) ≤ M*(M*M*Y) := Nat.mul_le_mul_right _ hM
      _ = M^3*Y := by simp [Nat.pow_succ]; ac_rfl
      _ ≤ X := hXY
  have hrewrite : 2*M*M*Y = 2*(M*M*Y) := by ac_rfl
  rw [hrewrite]
  omega

/-- Parseval lower bound for the sawtooth against the alternating trivial
    upper bound; strict for p>=5, including the small M=3 tail. -/
theorem strict_norm_margin (p : Nat) (hp : 5 ≤ p) :
    3*(p-1)^2 < p*p*(p-2) := by
  have hs : p-1 < p := by omega
  have hpp : (p-1)^2 < p*p := by
    rw [Nat.pow_two]
    exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_left _ (Nat.le_of_lt hs))
      (Nat.mul_lt_mul_of_pos_right hs (by omega))
  calc
    3*(p-1)^2 < 3*(p*p) := Nat.mul_lt_mul_of_pos_left hpp (by decide)
    _ ≤ (p-2)*(p*p) := Nat.mul_le_mul_right _ (by omega)
    _ = p*p*(p-2) := by ac_rfl

/-- Exact small-index margins M=5 and M=7; M=3 uses strict_norm_margin. -/
theorem small_index_margin : 6+5*4 < 70 ∧ 20+7*6 < 924 := by decide

/-- The three possible primitive order-three denominator sums. -/
def ramanujan3 (x : Nat) : Int := if x%3=0 then 2 else -1

theorem b3_bound (x : Nat) : -2 ≤ -ramanujan3 (x+1) ∧ -ramanujan3 (x+1) ≤ 2 := by
  unfold ramanujan3
  split <;> omega

#print axioms lift_sum
#print axioms alt_lift_sum
#print axioms shift_units
#print axioms growth_chain
#print axioms cubic_ratio
#print axioms primitive_ratio
#print axioms all_mixed_tail_margin
#print axioms strict_norm_margin
#print axioms small_index_margin
#print axioms b3_bound
end MixedMiddleFourier87
