import Std
namespace TUCapacity19
set_option maxHeartbeats 10000000

-- All maximal minors and all smaller minors of the exact example.
def A (i j : Fin 3) : Int :=
  match i.val, j.val with
  | 0, 0 => -1 | 0, 1 => -1 | 0, 2 => 1
  | 1, 0 => -1 | 1, 1 => 0 | 1, 2 => 1
  | 2, 0 => 0 | 2, 1 => -1 | 2, 2 => 1
  | _, _ => 0

def det2 (i j k l : Fin 3) : Int := A i k * A j l - A i l * A j k

def det3 : Int := A 0 0*(A 1 1*A 2 2-A 1 2*A 2 1)-A 0 1*(A 1 0*A 2 2-A 1 2*A 2 0)+A 0 2*(A 1 0*A 2 1-A 1 1*A 2 0)

theorem exampleTU :
  (∀ i j : Fin 3, -1 ≤ A i j ∧ A i j ≤ 1) ∧
  (∀ i j k l : Fin 3, -1 ≤ det2 i j k l ∧ det2 i j k l ≤ 1) ∧
  det3 = -1 := by decide

theorem allRowsMixed : ∀ i : Fin 3, (∃ j : Fin 3, A i j = -1) ∧ A i 2 = 1 := by decide

-- At b=(-1,0,0) the nonnegative integer fiber is exactly one point.
theorem fiberUnique (x y z : Int) (h1 : -x-y+z = -1) (h2 : -x+z=0) (h3 : -y+z=0) :
    x=1 ∧ y=1 ∧ z=1 := by omega

theorem fiberExists : (-1: Int)-1+1 = -1 ∧ (-1: Int)+1=0 ∧ (-1: Int)+1=0 := by decide

-- The positive evaluation u=(8,1/4,1/4) makes every geometric ratio 1/2,
-- and u^b=1/8. This upper-bounds every truncation's capacity by 64.
theorem testPoint : (1/(8*(1/4)):Rat)=1/2 ∧ (1/(8*(1/4)):Rat)=1/2 ∧ (8*(1/4)*(1/4):Rat)=1/2 ∧ (1/8:Rat)>0 := by grind

def geometric : Nat → Rat
  | 0 => 1
  | k+1 => geometric k + (1/2:Rat)^(k+1)

theorem geometricFormula (k : Nat) : geometric k = 2-(1/2:Rat)^k := by
  induction k with
  | zero => simp [geometric]; grind
  | succ k ih =>
    rw [geometric, ih, Rat.pow_succ]
    grind

theorem halfPowPositive (k : Nat) : 0 < (1/2:Rat)^k := by
  induction k with
  | zero => simp only [Rat.pow_zero]; grind
  | succ k ih => rw [Rat.pow_succ]; exact Rat.mul_pos ih (by grind)

theorem geometricBounds (k : Nat) : 0 ≤ geometric k ∧ geometric k ≤ 2 := by
  constructor
  · induction k with
    | zero => decide
    | succ k ih => rw [geometric]; have h := halfPowPositive (k+1); grind
  · rw [geometricFormula]; have h := halfPowPositive k; grind

theorem uniformCapacityBound (k l m : Nat) : geometric k*geometric l*geometric m / (1/8) ≤ 64 := by
  obtain ⟨hk0,hk⟩ := geometricBounds k
  obtain ⟨hl0,hl⟩ := geometricBounds l
  obtain ⟨hm0,hm⟩ := geometricBounds m
  have hkl := Rat.mul_le_mul_of_nonneg_right hk hl0
  have h2l := Rat.mul_le_mul_of_nonneg_left hl (show (0:Rat)≤2 by grind)
  have h4 : geometric k*geometric l ≤ 4 := by grind
  have h4m := Rat.mul_le_mul_of_nonneg_right h4 hm0
  have h8 := Rat.mul_le_mul_of_nonneg_left hm (show (0:Rat)≤4 by grind)
  grind

-- F(d)=d^d/(d+1)^(d+1), convention F(0)=1.
def F (d : Nat) : Rat := ((d:Rat)/((d:Rat)+1))^d / ((d:Rat)+1)

theorem powUnitInterval (x : Rat) (hx : 0≤x) (hx1 : x≤1) (n : Nat) : 0≤x^n ∧ x^n≤1 := by
  induction n with
  | zero => simp only [Rat.pow_zero]; grind
  | succ n ih =>
    rw [Rat.pow_succ]
    have h0 := Rat.mul_nonneg ih.1 hx
    have h1 := Rat.mul_le_mul_of_nonneg_right ih.2 hx
    grind

theorem Fbound (d : Nat) : 0 ≤ F d ∧ F d ≤ 1/((d:Rat)+1) := by
  have hd : (0:Rat)≤(d:Rat) := by exact_mod_cast Nat.zero_le d
  have hden : 0<(d:Rat)+1 := by grind
  have hi : 0<((d:Rat)+1)⁻¹ := Rat.inv_pos.mpr hden
  have hdiv0 : 0≤(d:Rat)/((d:Rat)+1) := by rw [Rat.div_def]; exact Rat.mul_nonneg hd (Rat.le_of_lt hi)
  have heq : ((d:Rat)+1)*((d:Rat)+1)⁻¹=1 := Rat.mul_inv_cancel _ (by grind)
  have hle := Rat.mul_le_mul_of_nonneg_right (show (d:Rat)≤(d:Rat)+1 by grind) (Rat.le_of_lt hi)
  have hdiv1 : (d:Rat)/((d:Rat)+1)≤1 := by rw [Rat.div_def]; grind
  obtain ⟨hp0,hp1⟩ := powUnitInterval _ hdiv0 hdiv1 d
  unfold F
  rw [Rat.div_def, Rat.div_def]
  constructor
  · exact Rat.mul_nonneg hp0 (Rat.le_of_lt hi)
  · have hh := Rat.mul_le_mul_of_nonneg_right hp1 (Rat.le_of_lt hi)
    grind

theorem reciprocalAntitone (x y : Rat) (hx : 0<x) (hxy : x≤y) : 1/y≤1/x := by
  have hy : 0<y := by grind
  have hix := Rat.inv_pos.mpr hx
  have hiy := Rat.inv_pos.mpr hy
  have h1 := Rat.mul_le_mul_of_nonneg_right hxy (Rat.le_of_lt hiy)
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt hix)
  have ex := Rat.mul_inv_cancel x (by grind)
  have ey := Rat.mul_inv_cancel y (by grind)
  grind

theorem mixedLastFactor (d e : Nat) (N : Rat) (hN : 0<N)
    (hd : N≤(d:Rat)+1) (he : N≤(e:Rat)+1) : max (F d) (F e) ≤ 1/N := by
  have h1 := (Fbound d).2
  have h2 := (Fbound e).2
  have h3 := reciprocalAntitone N ((d:Rat)+1) hN hd
  have h4 := reciprocalAntitone N ((e:Rat)+1) hN he
  grind

-- With a capacity bound of 64, one vanishing directional factor is enough.
theorem zeroLimitCertificate (C G : Rat) (d e : Nat) (N : Rat)
    (hc0 : 0≤C) (hc : C≤64) (_hg0 : 0≤G) (hg : G≤1) (hN : 0<N)
    (hd : N≤(d:Rat)+1) (he : N≤(e:Rat)+1) : C*G*max (F d) (F e) ≤ 64/N := by
  have hf := mixedLastFactor d e N hN hd he
  have hf0 : 0≤max (F d) (F e) := by have h := (Fbound d).1; grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hg hc0
  have h2 : C*G≤64 := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right h2 hf0
  have h4 := Rat.mul_le_mul_of_nonneg_left hf (show (0:Rat)≤64 by grind)
  grind

#print axioms exampleTU
#print axioms allRowsMixed
#print axioms fiberUnique
#print axioms fiberExists
#print axioms testPoint
#print axioms uniformCapacityBound
#print axioms Fbound
#print axioms mixedLastFactor
#print axioms zeroLimitCertificate
end TUCapacity19
