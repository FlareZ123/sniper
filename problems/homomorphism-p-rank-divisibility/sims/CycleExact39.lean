import Lean

/-! Independent kernel-checked arithmetic for the M=8 cyclic subgroup witness.
    `Prime` below is the literal factorization definition, not an assumed
    Mathlib constant. No native_decide or opaque external computation. -/
namespace CycleExact39
set_option maxRecDepth 20000
set_option maxHeartbeats 0

def Prime (n : Nat) : Prop := 2 <= n ∧ forall a b : Nat, a * b = n -> a = 1 ∨ b = 1

def trial (n B : Nat) : Bool :=
  (List.range (B+1)).all fun d => if d < 2 then true else n % d != 0

theorem prime_of_trial {n B : Nat} (hn : 2 <= n)
    (hB : n < (B+1)*(B+1)) (h : trial n B = true) : Prime n := by
  refine ⟨hn, ?_⟩
  intro a b hab
  by_cases ha : a = 1
  · exact Or.inl ha
  by_cases hb : b = 1
  · exact Or.inr hb
  have ha0 : a ≠ 0 := by intro h0; simp [h0] at hab; omega
  have hb0 : b ≠ 0 := by intro h0; simp [h0] at hab; omega
  have ha2 : 2 <= a := by omega
  have hb2 : 2 <= b := by omega
  have hsmall : a <= B ∨ b <= B := by
    by_cases h1 : a <= B
    · exact Or.inl h1
    by_cases h2 : b <= B
    · exact Or.inr h2
    exfalso
    have hmul := Nat.mul_le_mul (show B+1 <= a by omega) (show B+1 <= b by omega)
    rw [hab] at hmul
    omega
  unfold trial at h
  have hall := List.all_eq_true.mp h
  exfalso
  rcases hsmall with hs | hs
  · have hh := hall a (List.mem_range.mpr (by omega))
    have hz : n % a = 0 := Nat.mod_eq_zero_of_dvd ⟨b, hab.symm⟩
    simp [show ¬ a < 2 by omega, hz] at hh
  · have hh := hall b (List.mem_range.mpr (by omega))
    have hz : n % b = 0 := Nat.mod_eq_zero_of_dvd ⟨a, by rw [Nat.mul_comm]; exact hab.symm⟩
    simp [show ¬ b < 2 by omega, hz] at hh

-- Scan successive modular powers once: the final power must be one,
-- and none of the preceding positive powers may be one.
def periodCheck (a m : Nat) : Nat -> Nat -> Bool
  | 0, z => z == 1
  | n+1, z => (z != 1) && periodCheck a m n ((z * (a % m)) % m)

theorem periodCheck_spec (a m k n : Nat)
    (h : periodCheck a m n (a^k % m) = true) :
    a^(k+n) % m = 1 ∧ forall d : Nat, d < n -> a^(k+d) % m ≠ 1 := by
  induction n generalizing k with
  | zero =>
    refine ⟨?_, ?_⟩
    · simpa [periodCheck] using h
    · intro d hd; omega
  | succ n ih =>
    have hh := Bool.and_eq_true_iff.mp h
    have hne := bne_iff_ne.mp hh.1
    have hstep : (a^k % m * (a % m)) % m = a^(k+1) % m := by
      rw [← Nat.mul_mod, ← Nat.pow_succ]
    have htail : periodCheck a m n (a^(k+1) % m) = true := by
      rw [← hstep]
      exact hh.2
    obtain ⟨hfinal,hrest⟩ := ih (k+1) htail
    refine ⟨?_, ?_⟩
    · rw [show k+(n+1)=k+1+n by omega]; exact hfinal
    · intro d hd
      by_cases hz : d=0
      · subst d; simpa using hne
      · have hd1 : d-1 < n := by omega
        rw [show k+d=k+1+(d-1) by omega]
        exact hrest (d-1) hd1

def IsOrder (a m e : Nat) : Prop :=
  0 < e ∧ a^e % m = 1 ∧ forall d : Nat, 0 < d -> d < e -> a^d % m ≠ 1

def orderTrial (a m e : Nat) : Bool :=
  if e=0 then false else periodCheck a m (e-1) (a%m)

theorem order_of_trial {a m e : Nat} (he : 0 < e) (h : orderTrial a m e = true) :
    IsOrder a m e := by
  unfold orderTrial at h
  simp [show e ≠ 0 by omega] at h
  have h' : periodCheck a m (e-1) (a^1 % m) = true := by simpa using h
  obtain ⟨hf,hr⟩ := periodCheck_spec a m 1 (e-1) h'
  refine ⟨he, ?_, ?_⟩
  · rwa [show 1+(e-1)=e by omega] at hf
  · intro d hd hlt
    have ht := hr (d-1) (by omega)
    rwa [show 1+(d-1)=d by omega] at ht

-- Literal primality and order claims, independently checked in core Lean.
theorem prime17 : Prime 17 := prime_of_trial (B:=4) (by decide) (by decide) (by decide)
theorem prime137 : Prime 137 := prime_of_trial (B:=11) (by decide) (by decide) (by decide)
theorem prime55249 : Prime 55249 := prime_of_trial (B:=235) (by decide) (by decide) (by decide)
theorem scalar_order : IsOrder 16 137 17 := order_of_trial (by decide) (by decide)
theorem o_pq : IsOrder 17 55249 1151 := order_of_trial (by decide) (by decide)
theorem o_qr : IsOrder 55249 137 17 := order_of_trial (by decide) (by decide)
theorem o_rp : IsOrder 137 17 1 := order_of_trial (by decide) (by decide)
theorem o_qp : IsOrder 55249 17 2 := order_of_trial (by decide) (by decide)
theorem o_rq : IsOrder 137 55249 4604 := order_of_trial (by decide) (by decide)
theorem o_pr : IsOrder 17 137 68 := order_of_trial (by decide) (by decide)

-- All six alternating-tree weights, computed from the actual orders.
def weights (pq qr rp qp rq pr : Nat) : List Nat :=
  [Nat.lcm pq pr, Nat.lcm qp qr, Nat.lcm rp rq, qp*rp, pq*rq, pr*qr]
theorem treeWeights : weights 1151 17 1 2 4604 68 = [78268,34,4604,2,5299204,1156] := by decide
theorem ideal8 : (weights 1151 17 1 2 4604 68).foldl Nat.gcd 8 = 2 := by decide

-- The exact cubic log coefficient, with ALL section counts included.
def geom (q : Nat) : Nat -> Nat
  | 0 => 0
  | n+1 => geom q n + q^n

def lambdaExact (p q r f : Nat) : Int :=
  let c_p : Int := (r : Int) * (q : Int)^((p-1)*f)
  let c_q : Int := geom q (p*f)
  let c_r : Int := (q : Int)^(p*f)
  let c_pq : Int := c_p * (geom q f : Int)
  -- c_pr, c_qr, c_pqr are all zero in the semidirect construction.
  2*c_p*c_q*c_r - c_pq*c_r

theorem corrected_exact (p q r f : Nat) :
    lambdaExact p q r f = (r : Int) * (q : Int)^((p-1)*f + p*f) *
      (2*(geom q (p*f) : Int) - (geom q f : Int)) := by
  unfold lambdaExact
  rw [Int.pow_add]
  simp only [Int.mul_sub]
  ac_rfl

-- Kernel-check the residue from the exact factorization without evaluating
-- huge group cardinalities. We use modular exponentiation with proved spec.
theorem geom_mod_one {q m n : Nat} (hq : q % m = 1) (hm : 1 < m) :
    geom q n % m = n % m := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [geom, Nat.add_mod, ih, Nat.pow_mod, hq, Nat.one_pow]
    have h1 : 1 % m = 1 := Nat.mod_eq_of_lt hm
    rw [h1]
    rw [Nat.add_mod n 1 m, h1]

/-- Actual corrected coefficient is a unit whenever f=p and all primes
    are 1 modulo m. This checks the precise integer expression, including
    the previously omitted scalar-section factor. -/
theorem corrected_residue {p q r m : Nat} (hm : 1 < m)
    (hp : p % m = 1) (hq : q % m = 1) (hr : r % m = 1) :
    lambdaExact p q r p % (m : Int) = 1 := by
  have h1 : 1 % m = 1 := Nat.mod_eq_of_lt hm
  have hpp : (p*p) % m = 1 := by rw [Nat.mul_mod, hp, Nat.one_mul, h1]
  have hpow : q^((p-1)*p+p*p) % m = 1 := by
    rw [Nat.pow_mod, hq, Nat.one_pow, h1]
  have hgp : geom q (p*p) % m = 1 := (geom_mod_one hq hm).trans hpp
  have hg : geom q p % m = 1 := (geom_mod_one hq hm).trans hp
  have hri : (r : Int) % (m : Int) = 1 := by exact_mod_cast hr
  have hpi : (q : Int)^((p-1)*p+p*p) % (m : Int) = 1 := by
    rw [← Int.natCast_pow, ← Int.natCast_emod, hpow]; rfl
  have hgpi : (geom q (p*p) : Int) % (m : Int) = 1 := by exact_mod_cast hgp
  have hgi : (geom q p : Int) % (m : Int) = 1 := by exact_mod_cast hg
  have hi : (1 : Int) % (m : Int) = 1 := Int.emod_eq_of_lt (by decide) (by omega)
  have htwo : ((2 : Int) * (geom q (p*p) : Int)) % (m : Int) = 2 % (m : Int) := by
    rw [Int.mul_emod, hgpi, Int.mul_one, Int.emod_emod]
  have hbr : (2*(geom q (p*p) : Int) - (geom q p : Int)) % (m : Int) = 1 := by
    calc
      _ = (2 % (m : Int) - 1 % (m : Int)) % (m : Int) := by
        rw [Int.sub_emod, htwo, hgi, hi]
      _ = (2-1) % (m : Int) := (Int.sub_emod 2 1 (m : Int)).symm
      _ = 1 := hi
  have hprod : ((r : Int) * (q : Int)^((p-1)*p+p*p)) % (m : Int) = 1 := by
    rw [Int.mul_emod, hri, hpi, Int.one_mul, hi]
  rw [corrected_exact, Int.mul_emod, hprod, hbr, Int.one_mul, hi]

theorem actualM8 : lambdaExact 17 55249 137 17 % 8 = 1 :=
    corrected_residue (by decide) (by decide) (by decide) (by decide)

#print axioms corrected_residue
#print axioms actualM8
#print axioms prime_of_trial
#print axioms prime55249
#print axioms order_of_trial
#print axioms o_rq
#print axioms ideal8
#print axioms corrected_exact
#print axioms geom_mod_one
end CycleExact39
