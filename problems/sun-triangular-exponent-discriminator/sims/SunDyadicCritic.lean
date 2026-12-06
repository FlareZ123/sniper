import Std.Tactic

namespace SunDyadicCritic
set_option maxHeartbeats 0

private theorem odd_pow (a : Int) (ha : a % 2 = 1) (e : Nat) : a^e % 2 = 1 := by
  induction e with
  | zero => simp
  | succ e ih => rw [Int.pow_succ, Int.mul_emod, ih, ha]; decide

-- Cancel an odd multiplier modulo any power of two, including negative values.
theorem odd_cancel (x y : Int) (hx : x % 2 = 1) (k : Nat) :
    (2:Int)^k ∣ x*y ↔ (2:Int)^k ∣ y := by
  constructor
  · induction k generalizing y with
    | zero => simp
    | succ k ih =>
      intro h
      have hd : (2:Int) ∣ x*y := by
        apply Int.dvd_trans _ h
        rw [Int.pow_succ, Int.mul_comm]
        exact Int.dvd_mul_right _ _
      have hy : y % 2 = 0 := by
        have hh := Int.emod_eq_zero_of_dvd hd
        rw [Int.mul_emod, hx, Int.one_mul, Int.emod_emod] at hh
        exact hh
      obtain ⟨z,hz⟩ := Int.dvd_of_emod_eq_zero hy
      rw [hz, Int.pow_succ] at h
      have h' : (2:Int)^k ∣ x*z := by
        apply (Int.mul_dvd_mul_iff_right (by decide : (2:Int) ≠ 0)).mp
        rw [show x*z*2=x*(2*z) by grind]
        exact h
      have hh := ih z h'
      rw [hz, Int.pow_succ, Int.mul_comm ((2:Int)^k) 2]
      exact Int.mul_dvd_mul_left 2 hh
  · intro h
    exact Int.dvd_mul_of_dvd_right h

-- Exact dyadic lifting, retaining the odd quotient rather than only a bound.
theorem exact_lift (a : Int) (ha : a%8=3 ∨ a%8=5) (k : Nat) :
    ∃ b : Int, b%2=1 ∧ a^(2^(k+1)) = 1 + (2:Int)^(k+3)*b := by
  induction k with
  | zero =>
    have hm : a^2 % 16 = 9 := by
      rw [Int.pow_succ, Int.pow_one, Int.mul_emod]
      have hb : a%16=3 ∨ a%16=5 ∨ a%16=11 ∨ a%16=13 := by omega
      rcases hb with h|h|h|h <;> rw [h] <;> decide
    refine ⟨(a^2-1)/8, ?_, ?_⟩
    · omega
    · simp only [Nat.zero_add, Int.reducePow, Nat.reducePow]
      omega
  | succ k ih =>
    obtain ⟨b,hb,he⟩ := ih
    refine ⟨b + (2:Int)^(k+2)*b*b, ?_, ?_⟩
    · have hp : (2:Int)^(k+2) % 2 = 0 := by
        rw [show k+2=k+1+1 by omega, Int.pow_succ, Int.mul_emod]
        simp
      have hz : ((2:Int)^(k+2)*b)%2=0 := by rw [Int.mul_emod, hp]; simp
      have hz2 : ((2:Int)^(k+2)*b*b)%2=0 := by rw [Int.mul_emod, hz]; simp
      rw [Int.add_emod, hz2, hb]; decide
    · rw [show k+1+1=k+1+1 by rfl, Nat.pow_succ, Int.pow_mul, he]
      rw [show k+1+3=k+3+1 by omega, Int.pow_succ]
      have hp : (2:Int)^(k+3) = (2:Int)^(k+2)*2 := by rw [← Int.pow_succ]
      rw [hp]
      grind

-- If x=1 mod an even B, then raising to arbitrary t is linear mod 2B.
private theorem linear_power (B b : Int) (hB : B%2=0) (t : Nat) :
    2*B ∣ (1+B*b)^t - (1+B*b*(t:Int)) := by
  induction t with
  | zero => simp
  | succ t ih =>
    obtain ⟨z,hz⟩ := ih
    obtain ⟨w,hw⟩ := Int.dvd_of_emod_eq_zero hB
    refine ⟨z*(1+B*b)+w*b*b*(t:Int), ?_⟩
    rw [Int.pow_succ, Int.natCast_succ]
    grind

-- Base parity criterion at modulus 8, valid for signed integer bases.
private theorem mod8_pow (a : Int) (ha : a%8=3 ∨ a%8=5) (e : Nat) :
    a^e%8 = (if e%2=0 then 1 else a%8) := by
  induction e with
  | zero => simp
  | succ e ih =>
    rw [Int.pow_succ, Int.mul_emod, ih]
    by_cases h : e%2=0
    · have h' : (e+1)%2≠0 := by omega
      simp [h,h']
    · have h' : (e+1)%2=0 := by omega
      simp only [h,h',ite_false,ite_true]
      rcases ha with h|h <;> rw [h] <;> decide

-- Exact order relation: this concerns the literal integer powers, not an
-- assumed abstract multiplicative order or a finite-domain computation.
theorem exact_order (a : Int) (ha : a%8=3 ∨ a%8=5) (k e : Nat) :
    (2:Int)^(k+3) ∣ a^e-1 ↔ 2^(k+1) ∣ e := by
  induction k with
  | zero =>
    have hh := mod8_pow a ha e
    simp only [Nat.zero_add, Int.reducePow, Nat.reducePow]
    rw [Int.dvd_iff_emod_eq_zero, Nat.dvd_iff_mod_eq_zero]
    omega
  | succ k ih =>
    constructor
    · intro h
      have hsmall : (2:Int)^(k+3) ∣ a^e-1 := by
        apply Int.dvd_trans _ h
        rw [show k+1+3=k+3+1 by omega, Int.pow_succ (2:Int) (k+3)]
        exact Int.dvd_mul_right _ _
      obtain ⟨t,ht⟩ := ih.mp hsmall
      obtain ⟨b,hb,he⟩ := exact_lift a ha k
      rw [ht, Int.pow_mul, he] at h
      let B : Int := (2:Int)^(k+3)
      have hB : B%2=0 := by
        dsimp [B]; rw [show k+3=k+2+1 by omega, Int.pow_succ, Int.mul_emod]; simp
      have hp : (2:Int)^(k+1+3)=2*B := by
        dsimp [B]; rw [show k+1+3=k+3+1 by omega, Int.pow_succ, Int.mul_comm]
      rw [hp] at h
      change 2*B ∣ (1+B*b)^t-1 at h
      have hlin := linear_power B b hB t
      have hh : 2*B ∣ B*b*(t:Int) := by
        have hd := Int.dvd_sub h hlin
        rw [show B*b*(t:Int) = (1+B*b)^t-1-((1+B*b)^t-(1+B*b*(t:Int))) by grind]
        exact hd
      have hBn : B ≠ 0 := by dsimp [B]; exact Int.pow_ne_zero (by decide)
      have hh' : (2:Int) ∣ b*(t:Int) := by
        apply (Int.mul_dvd_mul_iff_left hBn).mp
        rw [Int.mul_comm B 2, ← Int.mul_assoc]
        exact hh
      have hpar : (2:Int) ∣ (t:Int) := (odd_cancel b (t:Int) hb 1).mp (by simpa using hh')
      have htpar : t%2=0 := by
        have hz := Int.emod_eq_zero_of_dvd hpar
        omega
      obtain ⟨u,hu⟩ := Nat.dvd_of_mod_eq_zero htpar
      refine ⟨u,?_⟩
      rw [ht,hu,Nat.pow_succ]
      grind
    · rintro ⟨t,ht⟩
      obtain ⟨b,hb,he⟩ := exact_lift a ha (k+1)
      rw [ht, Int.pow_mul, he]
      let B : Int := (2:Int)^(k+1+3)
      change B ∣ (1+B*b)^t-1
      have aux : ∀ s : Nat, B ∣ (1+B*b)^s-1 := by
        intro s
        induction s with
        | zero => simp
        | succ s ih =>
          obtain ⟨z,hz⟩ := ih
          refine ⟨z+b+z*B*b,?_⟩
          rw [Int.pow_succ]
          grind
      exact aux t

-- Literal source exponent, indexed from one.
def tri (i : Nat) : Nat := i*(i-1)/2

theorem tri_double (i : Nat) : 2*tri i = i*(i-1) := by
  have h : (i*(i-1))%2=0 := by
    rw [Nat.mul_mod]
    by_cases h : i%2=0
    · simp [h]
    · have h' : (i-1)%2=0 := by omega
      simp [h']
  unfold tri
  omega

theorem tri_identity (i j : Nat) (hi : 1 ≤ i) (hij : i < j) :
    2*((tri j:Int)-(tri i:Int)) = ((j:Int)-i)*((j:Int)+i-1) := by
  have hj : 1 ≤ j := by omega
  have he (x : Nat) (hx : 1 ≤ x) : 2*(tri x:Int) = (x:Int)*((x:Int)-1) := by
    have h := congrArg (fun t : Nat => (t:Int)) (tri_double x)
    simpa [Int.natCast_mul, Int.natCast_sub hx] using h
  have h1 := he i hi
  have h2 := he j hj
  grind

theorem tri_strict (i j : Nat) (hi : 1 ≤ i) (hij : i < j) : tri i < tri j := by
  have h := tri_identity i j hi hij
  have h1 : 0 < (j:Int)-i := by omega
  have h2 : 0 < (j:Int)+i-1 := by omega
  have hp := Int.mul_pos h1 h2
  omega

-- All dyadic triangular residue sequences are injective through their period.
theorem dyadic_tri_injective (k i j : Nat) (hi : 1 ≤ i) (hij : i < j)
    (hj : j ≤ 2^k) : ¬ (2:Int)^k ∣ ((tri j:Int)-(tri i:Int)) := by
  intro h
  have hh : (2:Int)^(k+1) ∣ ((j:Int)-i)*((j:Int)+i-1) := by
    rw [←tri_identity i j hi hij, Int.pow_succ, Int.mul_comm ((2:Int)^k) 2]
    exact Int.mul_dvd_mul_left 2 h
  have hp : (j:Int)-i > 0 := by omega
  have hq : (j:Int)+i-1 > 0 := by omega
  have hcast : ((2^k:Nat):Int) = (2:Int)^k := by simp
  have hpow : (2:Int)^(k+1) = 2*((2^k:Nat):Int) := by rw [hcast,Int.pow_succ,Int.mul_comm]
  have hpl : (j:Int)-i < (2:Int)^(k+1) := by rw [hpow]; omega
  have hql : (j:Int)+i-1 < (2:Int)^(k+1) := by rw [hpow]; omega
  have hn (z : Int) (hz : 0<z) (hl : z < (2:Int)^(k+1)) : ¬ (2:Int)^(k+1) ∣ z := by
    intro hd
    have hpos : 0 < (2:Int)^(k+1) := Int.pow_pos (by decide)
    have he := Int.le_of_dvd hz hd
    omega
  by_cases ho : ((j:Int)-i)%2=1
  · exact hn _ hq hql ((odd_cancel _ _ ho (k+1)).mp hh)
  · have hodd : ((j:Int)+i-1)%2=1 := by omega
    rw [Int.mul_comm] at hh
    exact hn _ hp hpl ((odd_cancel _ _ hodd (k+1)).mp hh)

-- Literal residues for all signed integer bases, not just Nat bases.
def distinguishes (a : Int) (n m : Nat) : Prop :=
  ∀ i j : Nat, 1 ≤ i → i < j → j ≤ n → a^(tri i) % (m:Int) ≠ a^(tri j) % (m:Int)

theorem endpoint_good (a : Int) (ha : a%8=3 ∨ a%8=5) (k : Nat) :
    distinguishes a (2^(k+1)) (2^(k+3)) := by
  intro i j hi hij hj h
  have hm : (2:Int)^(k+3) ∣ a^(tri j)-a^(tri i) := by
    rw [Int.dvd_iff_emod_eq_zero, ←show ((2^(k+3):Nat):Int)=(2:Int)^(k+3) by simp]
    exact Int.emod_eq_emod_iff_emod_sub_eq_zero.mp h.symm
  have htri := tri_strict i j hi hij
  obtain ⟨e,he⟩ := Nat.exists_eq_add_of_le (Nat.le_of_lt htri)
  rw [he] at hm
  have hm' : (2:Int)^(k+3) ∣ a^(tri i)*(a^e-1) := by
    rw [Int.mul_sub, Int.mul_one, ←Int.pow_add]
    simpa [Int.pow_add] using hm
  have hodd : a%2=1 := by omega
  have hdiv := (odd_cancel (a^(tri i)) (a^e-1) (odd_pow a hodd _) (k+3)).mp hm'
  have hediv := (exact_order a ha k e).mp hdiv
  have hh : (2:Int)^(k+1) ∣ ((tri j:Int)-(tri i:Int)) := by
    obtain ⟨t,ht⟩ := hediv
    refine ⟨(t:Int),?_⟩
    rw [he,ht]
    simp [Int.natCast_add,Int.natCast_mul]
    omega
  exact dyadic_tri_injective (k+1) i j hi hij hj hh

#print axioms odd_cancel
#print axioms exact_lift
#print axioms exact_order
#print axioms tri_identity
#print axioms dyadic_tri_injective
#print axioms endpoint_good

private theorem weaker_lift (a : Int) (ha : a%8=1 ∨ a%8=7) (k : Nat) :
    ∃ b : Int, a^(2^(k+1)) = 1 + (2:Int)^(k+4)*b := by
  induction k with
  | zero =>
    have hm : a^2 % 16 = 1 := by
      rw [Int.pow_succ, Int.pow_one, Int.mul_emod]
      have hb : a%16=1 ∨ a%16=7 ∨ a%16=9 ∨ a%16=15 := by omega
      rcases hb with h|h|h|h <;> rw [h] <;> decide
    refine ⟨(a^2-1)/16, ?_⟩
    simp only [Nat.zero_add, Int.reducePow, Nat.reducePow]
    omega
  | succ k ih =>
    obtain ⟨b,he⟩ := ih
    refine ⟨b+(2:Int)^(k+3)*b*b,?_⟩
    rw [Nat.pow_succ, Int.pow_mul, he]
    rw [show k+1+4=k+4+1 by omega, Int.pow_succ (2:Int) (k+4)]
    have hp : (2:Int)^(k+4) = (2:Int)^(k+3)*2 := by rw [←Int.pow_succ]
    rw [hp]
    grind

private theorem tri_succ (i : Nat) (hi : 1 ≤ i) : tri (i+1) = tri i+i := by
  have h := tri_identity i (i+1) hi (by omega)
  have he : ((i+1:Nat):Int)-(i:Int)=1 := by omega
  rw [he, Int.one_mul] at h
  omega

private theorem endpoint_bad_odd (a : Int) (ha : a%8=1 ∨ a%8=7) (k : Nat) :
    ¬ distinguishes a (2^(k+2)) (2^(k+4)) := by
  intro h
  let i : Nat := 2^(k+1)
  have hi : 1 ≤ i := Nat.pow_pos (by decide)
  have hj : i+1 ≤ 2^(k+2) := by
    rw [show k+2=k+1+1 by omega, Nat.pow_succ]
    change i+1 ≤ i*2
    omega
  have hdiff : (2:Int)^(k+4) ∣ a^i-1 := by
    obtain ⟨b,hb⟩ := weaker_lift a ha k
    refine ⟨b,?_⟩
    dsimp [i]
    rw [hb]
    omega
  have hd : (2:Int)^(k+4) ∣ a^(tri (i+1))-a^(tri i) := by
    rw [tri_succ i hi, Int.pow_add a (tri i) i]
    have he : a^(tri i)*a^i-a^(tri i)=a^(tri i)*(a^i-1) := by grind
    rw [he]
    exact Int.dvd_mul_of_dvd_right hdiff
  have hm := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd hd)
  have hh := h i (i+1) hi (by omega) hj
  apply hh
  simpa using hm.symm

private theorem tri_ge (i : Nat) (hi : 3 ≤ i) : i ≤ tri i := by
  have h := tri_double i
  have hp : 2*i ≤ i*(i-1) := by
    have hh := Nat.mul_le_mul_left i (show 2≤i-1 by omega)
    simpa [Nat.mul_comm] using hh
  omega

private theorem enough_indices (k : Nat) (hk : 1 ≤ k) : k+5 ≤ 2^(k+2) := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases hz : k=0
    · subst k; decide
    · have h := ih (by omega)
      rw [show k+1+2=k+2+1 by omega, Nat.pow_succ]
      omega

private theorem endpoint_bad_even (a : Int) (ha : a%2=0) (k : Nat) (hk : 1 ≤ k) :
    ¬ distinguishes a (2^(k+2)) (2^(k+4)) := by
  intro h
  obtain ⟨b,hb⟩ := Int.dvd_of_emod_eq_zero ha
  have hz (e : Nat) (he : k+4≤e) : a^e % ((2^(k+4):Nat):Int)=0 := by
    apply Int.emod_eq_zero_of_dvd
    rw [hb, Int.mul_pow, show ((2^(k+4):Nat):Int)=(2:Int)^(k+4) by simp]
    apply Int.dvd_mul_of_dvd_left
    obtain ⟨t,ht⟩ := Nat.exists_eq_add_of_le he
    rw [ht,Int.pow_add (2:Int) (k+4) t]
    exact Int.dvd_mul_right _ _
  have hi : k+4 ≤ tri (k+4) := tri_ge _ (by omega)
  have hj : k+4 ≤ tri (k+5) := Nat.le_trans (by omega) (tri_ge _ (by omega))
  exact h (k+4) (k+5) (by omega) (by omega) (enough_indices k hk) ((hz _ hi).trans (hz _ hj).symm)

-- The exact endpoint iff for n=2^s, all s>=3 and all signed integer bases.
theorem endpoint_iff (a : Int) (k : Nat) (hk : 1 ≤ k) :
    distinguishes a (2^(k+2)) (2^(k+4)) ↔ a%8=3 ∨ a%8=5 := by
  constructor
  · intro h
    by_cases hn : a%8=3 ∨ a%8=5
    · exact hn
    · exfalso
      by_cases he : a%2=0
      · exact endpoint_bad_even a he k hk h
      · have ho : a%8=1 ∨ a%8=7 := by omega
        exact endpoint_bad_odd a ho k h
  · intro h
    exact endpoint_good a h (k+1)

#print axioms endpoint_iff
end SunDyadicCritic
