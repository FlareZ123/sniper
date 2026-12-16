import Std
set_option warningAsError true
namespace TransferCutoff3

-- The cyclic scalar test behind the short-height cutoff.  A p^j-torsion
-- value in Z/p^e is a multiple of p^(e-j).
theorem pow_divisible_iff (p : Int) (hp : 0 < p) (e j : Nat)
    (hj : j <= e) (x : Int) : p^e ∣ p^j*x ↔ p^(e-j) ∣ x := by
  have hpow : p^e=p^j*p^(e-j) := by
    rw [← Int.pow_add]
    congr 1
    omega
  rw [hpow]
  exact Int.mul_dvd_mul_iff_left (Int.ne_of_gt (Int.pow_pos hp))

-- Purely logical dual-separation implication.  The hypotheses express the
-- finite abelian group fact that a nonzero element of B/pB is detected by
-- a character of E/pB, and the annihilation equivalence for scalar values.
theorem separating_cutoff {C : Type} (small deep : C -> Prop)
    (Bzero : Prop) (hgood : Bzero -> ∀ c, small c -> deep c)
    (hbad : ¬ Bzero -> ∃ c, small c ∧ ¬ deep c) :
    (∀ c, small c -> deep c) ↔ Bzero := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro hn
    obtain ⟨c,hc,hd⟩ := hbad hn
    exact hd (h c hc)
  · exact hgood

-- The transfer values on an index-p kernel are the p-powers of the
-- outside-coset elements, minus the distinguished p-power z.
theorem transfer_annihilation (q z : Int) (N : List Int) :
    (q*z = 0 ∧ ∀ x ∈ N, q*x=0) ↔
    (q*z = 0 ∧ ∀ x ∈ N, q*(x+z)=0) := by
  constructor
  · rintro ⟨hz,hN⟩
    refine ⟨hz,?_⟩
    intro x hx
    have h := hN x hx
    grind
  · rintro ⟨hz,hN⟩
    refine ⟨hz,?_⟩
    intro x hx
    have h := hN x hx
    grind

-- Residue multiplication in the coinduced module.  This is the coordinate
-- equality for a short c and a long augmentation-ideal coordinate m.
theorem shear_identity (u c m w : Int) :
    u*(w*c+(u-1)*m)=w*c+(u-1)*(u*m+w*c) := by grind

-- Exact scalar norm count: once a diagonal short value has been fixed,
-- the long-coordinate choices are unrestricted.
theorem fixed_short_count (c : α) (xs : List β) :
    (xs.map (fun x => (c,x))).length=xs.length := by simp

-- Positive chart with a larger base A multiple of b.  The polynomial
-- (E-1)/(p^b-1) has integral nonnegative coefficients.
theorem base_multiple (p : Nat) (b m : Nat) (h : 1 <= p) :
    p^b-1 ∣ p^(b*m)-1 := by
  have hp : 1 <= p^b := Nat.one_le_pow b p (by omega)
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Nat.mul_succ, Nat.pow_add]
    have hm : 1 <= p^(b*m) := Nat.one_le_pow (b*m) p (by omega)
    have he : p^(b*m)*p^b-1 = (p^(b*m)-1)*p^b+(p^b-1) := by
      rw [Nat.sub_mul]
      have hh : p^b <= p^(b*m)*p^b := by
        simpa using Nat.mul_le_mul_right (p^b) hm
      simp only [Nat.one_mul]
      omega
    rw [he]
    exact Nat.dvd_add (Nat.dvd_trans ih (Nat.dvd_mul_right _ _)) (Nat.dvd_refl _)

-- Exact elementary-rank budget: a nonzero projected line makes every
-- long-module fixed subgroup have rank at most one.  This is at most
-- the full kernel rank p*d for p>=2 and d>=1.
theorem active_rank_budget (p d : Nat) (hp : 2 <= p) (hd : 1 <= d) :
    d+1 <= p*d := by
  have h : 2*d <= p*d := Nat.mul_le_mul_right d hp
  omega

theorem short_kernel_rank (p d : Nat) (hp : 1 <= p) :
    (p-1)*d+d=p*d := by
  rw [Nat.sub_mul]
  have h : d <= p*d := by simpa using Nat.mul_le_mul_right d hp
  simp only [Nat.one_mul]
  omega

-- If the exact carry already has the desired first length, the exponent
-- p^e threshold is satisfied throughout the binary schedule.
theorem extraspecial_length_budget (p a i : Nat) (_hp : 2 <= p) (ha : 2 <= a) :
    2*(p-1) <= (p-1)*a+1+a*(2^i-1) := by
  have h : (p-1)*2 <= (p-1)*a := Nat.mul_le_mul_left (p-1) ha
  omega

#print axioms pow_divisible_iff
#print axioms separating_cutoff
#print axioms transfer_annihilation
#print axioms shear_identity
#print axioms fixed_short_count
#print axioms base_multiple
#print axioms active_rank_budget
#print axioms short_kernel_rank
#print axioms extraspecial_length_budget
end TransferCutoff3
