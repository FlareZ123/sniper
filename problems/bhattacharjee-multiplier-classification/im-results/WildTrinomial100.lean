import Std

namespace WildTrinomial100

-- The dominance range p^b <= 2^a forces b/a < 2/3 for p >= 3.
-- This exact integer estimate is the reason the wild approximation can be
-- carried out strictly below p-adic precision 1, with no numerical logarithms.
theorem dominance_bound (p a b : Nat) (hp : 3 ≤ p) (ha : 0 < a)
    (h : p^b ≤ 2^a) : 3*b < 2*a := by
  have h1 : 3^b ≤ 2^a := Nat.le_trans (Nat.pow_le_pow_left hp b) h
  have h2 : (3^b)^3 ≤ (2^a)^3 := Nat.pow_le_pow_left h1 3
  have h3 : 3^(3*b) ≤ 8^a := by
    calc
      3^(3*b) = (3^b)^3 := by rw [Nat.mul_comm 3 b, Nat.pow_mul]
      _ ≤ (2^a)^3 := h2
      _ = 8^a := by rw [← Nat.pow_mul, Nat.mul_comm a 3, Nat.pow_mul]
  have h4 : 8^a < 9^a := Nat.pow_lt_pow_left (by decide) (by omega)
  have h5 : 3^(3*b) < 3^(2*a) := by
    calc
      3^(3*b) ≤ 8^a := h3
      _ < 9^a := h4
      _ = 3^(2*a) := by rw [Nat.pow_mul]
  by_cases hh : 3*b < 2*a
  · exact hh
  · have hh' : 3^(2*a) ≤ 3^(3*b) := Nat.pow_le_pow_right (by decide) (by omega)
    omega

-- C = qb/(a(q-1)) < 1 and C < b/a + 2b/(aq).
-- The first follows from 3b<2a and q>=3; the second is equivalent to q>2.
theorem precision_bounds (q a b : Nat) (hq : 3 ≤ q) (_hb : 0 < b)
    (h : 3*b < 2*a) : b*q < a*(q-1) ∧ q < 2*(q-1) := by
  have h1 := Nat.mul_lt_mul_of_pos_right h (show 0 < q by omega)
  have h2 : 2*q ≤ 3*(q-1) := by omega
  have h3 := Nat.mul_le_mul_right a h2
  have h4 : 3*(b*q) < 3*(a*(q-1)) := by
    simp only [Nat.mul_assoc] at h1
    have h3' : 2*(a*q) ≤ 3*(a*(q-1)) := by
      simpa only [Nat.mul_assoc, Nat.mul_comm q a, Nat.mul_comm (q-1) a] using h3
    omega
  omega

-- G_j = 1+q+...+q^j, so the approximation exponents are
-- b G_j/q^(j+1) (in units of the tame uniformizer's valuation).
def geom (q : Nat) : Nat → Nat
  | 0 => 1
  | j+1 => q * geom q j + 1

theorem geom_identity (q j : Nat) (hq : 1 ≤ q) :
    (q-1) * geom q j + 1 = q^(j+1) := by
  induction j with
  | zero => simp [geom]; omega
  | succ j ih =>
    rw [geom, Nat.pow_succ]
    have he : (q-1)+1=q := by omega
    calc
      (q-1) * (q * geom q j + 1) + 1
          = q * ((q-1)*geom q j+1) := by grind
      _ = q^(j+1) * q := by rw [ih, Nat.mul_comm]

theorem geom_recurrence (q j : Nat) :
    geom q (j+1) = q^(j+1)+geom q j := by
  induction j with
  | zero => simp [geom]
  | succ j ih =>
    calc
      geom q (j+1+1) = q*geom q (j+1)+1 := rfl
      _ = q*(q^(j+1)+geom q j)+1 := by rw [ih]
      _ = q^(j+1+1)+(q*geom q j+1) := by rw [Nat.pow_succ]; grind
      _ = q^(j+1+1)+geom q (j+1) := rfl

theorem geom_mod_one (p q j : Nat) (hp : 1 < p) (hq : p ∣ q) :
    geom q j % p = 1 := by
  cases j with
  | zero => exact Nat.mod_eq_of_lt hp
  | succ j =>
    rw [geom, Nat.add_mod, Nat.mul_mod, Nat.mod_eq_zero_of_dvd hq]
    simp [Nat.mod_eq_of_lt hp]

theorem geom_coprime (q j : Nat) : Nat.Coprime q (geom q j) := by
  cases j with
  | zero => exact Nat.coprime_one_right q
  | succ j =>
    rw [geom, Nat.coprime_iff_gcd_eq_one]
    rw [Nat.gcd_rec]
    -- gcd q (q G+1) = gcd ((q G+1) mod q) q, except q=0 or 1
    by_cases hq : 1 < q
    · have hmod : (q * geom q j + 1) % q = 1 := by
        rw [Nat.add_mod, Nat.mul_mod]
        simp [Nat.mod_eq_of_lt hq]
      rw [hmod, Nat.gcd_one_left]
    · have hq' : q = 0 ∨ q = 1 := by omega
      rcases hq' with rfl | rfl <;> simp

-- The valuation equation is scaled by a common denominator to integers.
-- If min(q z, B+z)=B+u and u is below the balance point d=B/(q-1),
-- necessarily z<d, the q-th-power term uniquely wins, and qz=B+u.
theorem valuation_balance (q B d u z : Int) (hq : 1 < q)
    (hd : (q-1)*d = B) (hu : u < d)
    (hm : min (q*z) (B+z) ≤ B+u)
    (hexact : q*z < B+z → q*z = B+u) :
    z < d ∧ q*z = B+u ∧ q*z < B+z := by
  have hqp : 0 < q := by omega
  have hq1p : 0 < q-1 := by omega
  by_cases hz : z < d
  · have hh := Int.mul_lt_mul_of_pos_left hz hq1p
    have hlt : q*z < B+z := by grind
    exact ⟨hz, hexact hlt, hlt⟩
  · have hz' : d ≤ z := by omega
    have hh := Int.mul_le_mul_of_nonneg_left hz' (Int.le_of_lt hqp)
    have h1 : B+d ≤ q*z := by grind
    have h2 : B+d ≤ B+z := by omega
    have hh' : B+d ≤ min (q*z) (B+z) := Int.le_min.mpr ⟨h1,h2⟩
    omega

-- Exact denominator cancellation using a coprime numerator: if the new
-- correction has valuation with denominator p^(d+v), that prime power
-- must divide the absolute ramification index E.
theorem denominator_detects (p d v n E c : Nat)
    (hco : Nat.Coprime p n)
    (hval : p^(d+v)*c = E*n) : p^(d+v) ∣ E := by
  have hdvd : p^(d+v) ∣ E*n := ⟨c, hval.symm⟩
  exact (hco.symm.pow_right (d+v)).symm.dvd_of_dvd_mul_right hdvd

-- If the compositum was formed after a tame base change and then by a
-- radical extension of degree at most p^d, the p-adic denominator gain
-- forces a full p^v factor in the original ramification index.  We encode
-- the auxiliary ramification index as p^j times a p-coprime integer,
-- j<=d; the tame factor is included in that coprime integer.
theorem ramification_gain (p d v j e c : Nat) (hp : 0 < p)
    (hj : j ≤ d) (hc : Nat.Coprime p c)
    (h : p^(d+v) ∣ e * (p^j*c)) : p^v ∣ e := by
  have h1 : p^(d+v) ∣ (e*p^j)*c := by simpa [Nat.mul_assoc] using h
  have h2 := (hc.symm.pow_right (d+v)).symm.dvd_of_dvd_mul_right h1
  have hpow : p^(j+v) ∣ p^(d+v) := by
    have hl : j+v ≤ d+v := by omega
    refine ⟨p^((d+v)-(j+v)), ?_⟩
    rw [← Nat.pow_add]
    congr 1 <;> omega
  have h3 := Nat.dvd_trans hpow h2
  rw [Nat.pow_add, Nat.mul_comm e (p^j)] at h3
  exact Nat.dvd_of_mul_dvd_mul_left (Nat.pow_pos hp) h3

-- Sum-of-degrees rigidity in a Hensel cluster: a single factor uses the
-- whole degree if each nonzero factor degree is at least the cluster size.
theorem cluster_single (D : Nat) (hD : 0 < D) (l : List Nat)
    (hpos : ∀ x ∈ l, D ≤ x) (hs : l.sum = D) : l = [D] := by
  cases l with
  | nil => simp at hs; omega
  | cons x xs =>
    have hx : D ≤ x := hpos x (by simp)
    rw [List.sum_cons] at hs
    have hxD : x = D := by omega
    have hxs : xs.sum = 0 := by omega
    cases xs with
    | nil => simp [hxD]
    | cons y ys =>
      have hy : D ≤ y := hpos y (by simp)
      rw [List.sum_cons] at hxs
      omega

-- Frobenius approximation telescoping, in the additive group of the
-- truncated valuation ring where the q-th power map is additive.  Both
-- the Frobenius and multiplication-by-A maps preserve addition; no
-- field or local ramification result is postulated here.
structure AddOps (G : Type) where
  add : G → G → G
  assoc : ∀ a b c, add (add a b) c = add a (add b c)

def partialSum {G : Type} (o : AddOps G) (t : Nat → G) : Nat → G
  | 0 => t 0
  | j+1 => o.add (partialSum o t j) (t (j+1))

theorem additive_telescoping {G : Type} (o : AddOps G) (F M : G → G)
    (hF : ∀ x y, F (o.add x y) = o.add (F x) (F y))
    (hM : ∀ x y, M (o.add x y) = o.add (M x) (M y))
    (t : Nat → G) (c : G) (h0 : F (t 0) = c)
    (hs : ∀ j, F (t (j+1)) = M (t j)) : ∀ j,
    o.add (F (partialSum o t j)) (M (t j)) = o.add c (M (partialSum o t j)) := by
  intro j
  induction j with
  | zero => simp [partialSum, h0]
  | succ j ih =>
    rw [partialSum, hF, hs, ih, hM, o.assoc]

-- Exact p-primary denominator of the geometric approximation, expressed
-- as an integral valuation equality.  b = p^t * b0, q = p^v,
-- d = v*(j+1)-t, and the next correction has numerator b*G_(j+1)
-- and denominator a*q^(j+2). The a factor need not be cancelled to
-- detect the p-primary denominator.
theorem correction_denominator (p v t j d b0 a E c : Nat)
    (hp : 0 < p) (hv : 0 < v) (hbd : Nat.Coprime p b0)
    (hindex : v*(j+1)=t+d)
    (hval : a*(p^v)^(j+2)*c = E*(p^t*b0*geom (p^v) (j+1))) :
    p^(d+v) ∣ E := by
  have hpq : p ∣ p^v := by
    have hv' : v = 1+(v-1) := by omega
    rw [hv', Nat.pow_add, Nat.pow_one]
    exact Nat.dvd_mul_right p _
  have hg := (geom_coprime (p^v) (j+1)).coprime_dvd_left hpq
  have hnum := hbd.mul_right hg
  have hexp : v*(j+2) = t+(d+v) := by
    have hs : j+2 = (j+1)+1 := by omega
    rw [hs, Nat.mul_add, Nat.mul_one, hindex]
    omega
  rw [← Nat.pow_mul, hexp, Nat.pow_add] at hval
  have he : p^t * (p^(d+v)*(a*c)) = p^t * (E*(b0*geom (p^v) (j+1))) := by
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hval
  have he' : p^(d+v)*(a*c) = E*(b0*geom (p^v) (j+1)) := by
    exact Nat.eq_of_mul_eq_mul_left (Nat.pow_pos hp) he
  exact denominator_detects p d v _ E (a*c) hnum he'

#print axioms dominance_bound
#print axioms precision_bounds
#print axioms geom_identity
#print axioms geom_recurrence
#print axioms geom_mod_one
#print axioms geom_coprime
#print axioms valuation_balance
#print axioms denominator_detects
#print axioms ramification_gain
#print axioms cluster_single
#print axioms additive_telescoping
#print axioms correction_denominator

end WildTrinomial100
