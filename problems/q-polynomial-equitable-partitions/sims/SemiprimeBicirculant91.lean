import Std

namespace SemiprimeBicirculant91

-- Exact integral divisibility gates for distinct odd primes.  Coprimality
-- of the two primes and of the relevant prime with 2 is the only use
-- of primality here.
theorem cancelCoprime (a b z : Int)
    (h : Nat.Coprime a.natAbs b.natAbs) (hd : a ∣ b*z) :
    a ∣ z := by
  apply Int.natAbs_dvd_natAbs.mp
  apply Nat.Coprime.dvd_of_dvd_mul_left h
  have hh := Int.natAbs_dvd_natAbs.mpr hd
  simpa only [Int.natAbs_mul] using hh

theorem smallDvd (a z : Int) (ha : 3 ≤ a)
    (hz : -2 ≤ z ∧ z ≤ 2) (hd : a ∣ z) : z = 0 := by
  by_cases hn : z = 0
  · exact hn
  have hp : 0 < z.natAbs := by
    have hne : z.natAbs ≠ 0 := fun he => hn (Int.natAbs_eq_zero.mp he)
    omega
  have hh := Nat.le_of_dvd hp (Int.natAbs_dvd_natAbs.mpr hd)
  omega

theorem noTraceCollision (p q u v : Int)
    (hp : 3 ≤ p)
    (hc : Nat.Coprime p.natAbs q.natAbs)
    (hu : -2 ≤ u ∧ u ≤ 2)
    (he : q*u = p*v) : u = 0 ∧ v = 0 := by
  have hdiv : p ∣ q*u := by
    rw [he]
    exact Int.dvd_mul_right p v
  have hu0 := smallDvd p u hp hu (cancelCoprime p q u hc hdiv)
  have he0 : p*v = 0 := by simpa [hu0] using he.symm
  exact ⟨hu0, (Int.mul_eq_zero.mp he0).resolve_left (by omega)⟩

-- The two unequal nonprimitive trace offsets rule out each possible
-- nonconstant +/-1 binary-difference tensor ratio.
theorem noRatioOne (p q u v : Int)
    (hp : 3 ≤ p)
    (hc : Nat.Coprime p.natAbs q.natAbs)
    (hu : -2 ≤ u ∧ u ≤ 2) (hv : v ≠ 0)
    (he : q*u = 2*p*v) : False := by
  have hdiv : p ∣ q*u := by
    rw [he]
    exact ⟨2*v, by simp only [Int.mul_comm, Int.mul_left_comm]⟩
  have hu0 := smallDvd p u hp hu (cancelCoprime p q u hc hdiv)
  have h0 : 2*p*v = 0 := by simpa [hu0] using he.symm
  have := (Int.mul_eq_zero.mp h0).resolve_left (by
    exact Int.mul_ne_zero (by decide) (by omega))
  exact hv this

theorem noRatioZeroAxis (p q u v : Int)
    (hq : 3 ≤ q)
    (hc : Nat.Coprime q.natAbs p.natAbs)
    (h2 : Nat.Coprime q.natAbs 2)
    (hv : -2 ≤ v ∧ v ≤ 2) (hv0 : v ≠ 0)
    (he : q*(q-1)*u = (q-2)*p*v) : False := by
  have h1 : q ∣ (q-2)*p*v := by
    rw [← he]
    exact ⟨(q-1)*u, by rw [Int.mul_assoc]⟩
  have h3 : q ∣ q*(p*v) := Int.dvd_mul_right q (p*v)
  have h4 : q ∣ q*(p*v) - (q-2)*p*v := Int.dvd_sub h3 h1
  have h5 : q*(p*v) - (q-2)*p*v = 2*(p*v) := by
    rw [Int.mul_assoc (q-2) p v, Int.sub_mul]
    omega
  rw [h5] at h4
  have h6 := cancelCoprime q 2 (p*v) (by simpa using h2) h4
  exact hv0 (smallDvd q v hq hv (cancelCoprime q p v hc h6))

theorem noRatioOpposite (p q u v : Int)
    (hq : 3 ≤ q)
    (hc : Nat.Coprime q.natAbs p.natAbs)
    (h2 : Nat.Coprime q.natAbs 2)
    (hv : -2 ≤ v ∧ v ≤ 2) (hv0 : v ≠ 0)
    (he : q*(q-2)*u = (q-4)*p*v) : False := by
  have h1 : q ∣ (q-4)*p*v := by
    rw [← he]
    exact ⟨(q-2)*u, by rw [Int.mul_assoc]⟩
  have h3 : q ∣ q*(p*v) := Int.dvd_mul_right q (p*v)
  have h4 : q ∣ q*(p*v) - (q-4)*p*v := Int.dvd_sub h3 h1
  have h5 : q*(p*v) - (q-4)*p*v = 2*(2*(p*v)) := by
    rw [Int.mul_assoc (q-4) p v, Int.sub_mul]
    omega
  rw [h5] at h4
  have h6 := cancelCoprime q 2 (2*(p*v)) (by simpa using h2) h4
  have h7 := cancelCoprime q 2 (p*v) (by simpa using h2) h6
  exact hv0 (smallDvd q v hq hv (cancelCoprime q p v hc h7))

-- The two-step periodicity used around each odd additive cycle.
theorem oddPeriodFixed {α : Type} (f : Nat → α)
    (period : ∀ i, f (i+2) = f i) (k : Nat)
    (closure : f (2*k+1) = f 0) : f 1 = f 0 := by
  have h : ∀ n : Nat, f (2*n+1) = f 1 := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      have e : 2*(n+1)+1 = (2*n+1)+2 := by omega
      rw [e, period, ih]
  exact (h k).symm.trans closure

-- Only cancellativity, commutativity and injectivity of doubling are
-- needed for the four-point log-modulus argument.  This formulation
-- applies to the real additive group without any finite approximation.
theorem fourPointBalance {α : Type} (add : α → α → α)
    (comm : ∀ a b, add a b = add b a)
    (cancel : ∀ a b c, add a b = add a c → b = c)
    (dbl : ∀ a b, add a a = add b b → a = b)
    (a b c d : α)
    (h12_23 : add a b = add b c)
    (h23_34 : add b c = add c d)
    (h13_24 : add a c = add b d) : a = b ∧ b = c ∧ c = d := by
  have hac : a = c := cancel b a c ((comm b a).trans h12_23)
  have hbd : b = d := cancel c b d ((comm c b).trans h23_34)
  have hab : a = b := dbl a b (by simpa only [← hac, ← hbd] using h13_24)
  exact ⟨hab, hab.symm.trans hac, (hab.symm.trans hac).symm.trans hbd⟩

-- Sizes of the three nonzero unit orbits of F_p × F_q are
-- distinct superincreasing weights after ordering p<q.
theorem weightSeparation (a b : Int) (ha : 2 ≤ a) (hb : 4 ≤ b) :
    a+b < a*b := by
  have h : 0 < (a-1)*(b-1) := Int.mul_pos (by omega) (by omega)
  have h1 : 3 ≤ (a-1)*(b-1) := by
    calc
      3 = 1*3 := by decide
      _ ≤ (a-1)*3 := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
      _ ≤ (a-1)*(b-1) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  rw [Int.mul_sub, Int.sub_mul, Int.sub_mul] at h1
  simp at h1
  omega

def bit (b : Bool) : Int := if b then 1 else 0
theorem subsetWeightsInjective (a b c : Int)
    (ha : 0 < a) (hb : a < b) (hc : a+b < c)
    (x y z x' y' z' : Bool)
    (he : bit x*a + bit y*b + bit z*c =
          bit x'*a + bit y'*b + bit z'*c) :
    x = x' ∧ y = y' ∧ z = z' := by
  cases x <;> cases y <;> cases z <;> cases x' <;> cases y' <;> cases z' <;>
    simp [bit] at he ⊢ <;> omega

-- In the order-three exceptional scalar block, a column with two
-- +/-1 interior differences and a {-1,0,1} axis difference of
-- total zero has zero axis difference.
theorem threeColumn (a b c : Int)
    (ha : a = -1 ∨ a = 1) (hb : b = -1 ∨ b = 1)
    (hc : -1 ≤ c ∧ c ≤ 1) (hs : a+b+c = 0) :
    c = 0 ∧ a = -b := by omega

-- Strict Parseval inequality, with q=5 included.
theorem parsevalGap (q : Int) (hq : 5 ≤ q) :
    (q+3)*(q+3)+9*(q-1) ≤ 4*q*q := by
  have h : 0 ≤ 3*q*(q-5) := Int.mul_nonneg
    (Int.mul_nonneg (by decide) (by omega)) (by omega)
  have eq : 4*q*q - ((q+3)*(q+3)+9*(q-1)) = 3*q*(q-5) := by
    simp only [Int.mul_add, Int.add_mul, Int.mul_sub, Int.mul_assoc]
    omega
  omega

#print axioms cancelCoprime
#print axioms smallDvd
#print axioms noTraceCollision
#print axioms noRatioOne
#print axioms noRatioZeroAxis
#print axioms noRatioOpposite
#print axioms oddPeriodFixed
#print axioms fourPointBalance
#print axioms weightSeparation
#print axioms subsetWeightsInjective
#print axioms threeColumn
#print axioms parsevalGap
end SemiprimeBicirculant91
