import Std

namespace ExactRank106

/-- An orbit label which is a faithful action cannot be fixed by a nonidentity
precomposition. This is the actual freeness implication used on core/twist orbits. -/
theorem faithful_precomp {G A : Type} (alpha : G → A)
    (ha : Function.Injective alpha) (sigma : G → G)
    (hfix : ∀ g, alpha (sigma g) = alpha g) : ∀ g, sigma g = g := by
  intro g
  exact ha (hfix g)

/-- The same argument applies to the induced automorphism on a characteristic quotient;
its stabilizer lies in the kernel of the quotient-automorphism map. -/
theorem quotient_stabilizer {G P A : Type} (pi : G → P)
    (hs : Function.Surjective pi) (beta : P → A)
    (hb : Function.Injective beta) (sigma : G → G) (tau : P → P)
    (hc : ∀ g, pi (sigma g) = tau (pi g))
    (hfix : ∀ g, beta (pi (sigma g)) = beta (pi g)) : ∀ x, tau x = x := by
  intro x
  obtain ⟨g, hg⟩ := hs x
  have h := hb (hfix g)
  rw [hc g, hg] at h
  exact h

/-- The discrete antiderivative of a constant on a cyclic p-orbit, in residue
coordinates. This is why a fixed vector of a regular module lies in (c-1)F. -/
theorem cyclic_antiderivative (p a i : Nat) :
    (((i+1)%p)*a)%p = (i*a+a)%p := by
  calc
    (((i+1)%p)*a)%p = ((i+1)*a)%p := Nat.mod_mul_mod ..
    _ = (i*a+a)%p := by rw [Nat.add_mul, Nat.one_mul]

/-- Rank-nullity plus the regular restriction to a subgroup of order p.
Here m is the number of cycles in one regular copy, and fixedQ is dim Q^C. -/
theorem nonfaithful_cocycle_dim (m t s h z fixedQ : Nat)
    (hm : 0 < m) (hfix : fixedQ = m*s) (hemb : fixedQ ≤ m*h)
    (hz : z+s=t+h) : t ≤ z := by
  have hh : m*s ≤ m*h := by simpa [hfix] using hemb
  have hs : s ≤ h := by
    exact Nat.le_of_mul_le_mul_left hh hm
  omega

/-- The old sharp module bound, in division form. -/
theorem rank_rounding (n r e : Nat) (hn : 0 < n)
    (he : (n-1)*r ≤ n*e) : r-r/n ≤ e := by
  have hd := Nat.mod_add_div r n
  have hm := Nat.mod_lt r hn
  have hn' : n-1+1=n := by omega
  have hnr : n*r = (n-1)*r+r := by
    calc
      n*r = (n-1+1)*r := by rw [hn']
      _ = _ := by simp [Nat.add_mul]
  by_cases h : r-r/n ≤ e
  · exact h
  · exfalso
    have h1 : e+1+r/n ≤ r := by omega
    have h2 := Nat.mul_le_mul_left n h1
    simp only [Nat.mul_add, Nat.mul_one] at h2
    omega

/-- If every unfaithful stratum has z >= t, the entire core/twist orbit is
at least p^r, with the orbit-size exponent represented by e. -/
theorem unfaithful_orbit (r t z e : Nat) (hz : t ≤ z)
    (he : e+t=r+z) : r ≤ e := by omega

/-- Divisibility of an orbit size follows from the exponent inequality. -/
theorem power_divisor (p k e : Nat) (h : k ≤ e) : p^k ∣ p^e := by
  refine ⟨p^(e-k), ?_⟩
  rw [← Nat.pow_add, show k+(e-k)=e by omega]

/-- Every faithful block contains a multiple of the automorphism-group p-part
orbits of a single size. -/
theorem faithful_block (p k c e a : Nat) (he : k ≤ e) (ha : p^c ∣ a) :
    p^(k+c) ∣ a*p^e := by
  obtain ⟨b,hb⟩ := ha
  obtain ⟨d,hd⟩ := power_divisor p k e he
  refine ⟨b*d, ?_⟩
  rw [hb, hd, Nat.pow_add]
  ac_rfl

/-- A sum of blocks all divisible by the same number is divisible. -/
theorem dvd_sum (d : Nat) (xs : List Nat) (h : ∀ x ∈ xs, d ∣ x) : d ∣ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.sum_cons]
    apply Nat.dvd_add (h a (by simp))
    exact ih (fun x hx => h x (by simp [hx]))

/-- Combine faithful and unfaithful parts, with no hypothesis on cancellation. -/
theorem combine_blocks (p r k c A B : Nat)
    (hA : p^(k+c) ∣ A) (hB : p^r ∣ B) : p^(min r (k+c)) ∣ A+B := by
  apply Nat.dvd_add
  · exact Nat.dvd_trans (power_divisor p _ _ (Nat.min_le_right ..)) hA
  · exact Nat.dvd_trans (power_divisor p _ _ (Nat.min_le_left ..)) hB

/-- A leading exact valuation is unchanged by a higher p-power term. -/
theorem exact_leading (p k u v : Nat) (hp : 0 < p) (hu : ¬ p ∣ u) :
    p^k ∣ p^k*u + p^(k+1)*v ∧ ¬ p^(k+1) ∣ p^k*u+p^(k+1)*v := by
  have hk : 0 < p^k := Nat.pow_pos hp
  rw [Nat.pow_succ, Nat.mul_assoc, ← Nat.mul_add]
  constructor
  · exact Nat.dvd_mul_right ..
  · intro h
    have h' : p ∣ u+p*v := (Nat.mul_dvd_mul_iff_left hk).mp h
    exact hu ((Nat.dvd_add_iff_left (Nat.dvd_mul_right p v)).mpr h')

/-- The numerical residue-module dimension and exact cocycle exponent. -/
theorem residue_module_dimension (n L s r f q h z : Nat)
    (hn : 0 < n) (_hs : 0 < s) (hsn : s < n)
    (hr : r = n*L+s) (hf : f=n*(L+1)) (hq : q=n-s)
    (hker : r+q=f) (hh : h=1) (hz : z+(L+1)=r+h) :
    r/n=L ∧ z=r-r/n := by
  have hd : (n*L+s)/n=L := by
    rw [Nat.mul_add_div hn, Nat.div_eq_of_lt hsn, Nat.add_zero]
  rw [hr] at *
  constructor
  · exact hd
  · rw [hd]; omega

/-- In a semidirect product with base contained in L+1 regular copies, a
nontrivial elementary subgroup projecting to m elements has rank no greater
than Ln+s when s>0. Here j is its projection rank; j+1<=m. -/
theorem semidirect_rank (n m L s f j : Nat)
    (hm : 2 ≤ m) (hmn : m ≤ n) (hL : 1 ≤ L) (hs : 1 ≤ s)
    (hj : j+1 ≤ m) (hf : m*f ≤ (L+1)*n) : f+j ≤ L*n+s := by
  have hjm : m*j ≤ m*(m-1) := Nat.mul_le_mul_left m (by omega)
  have hA : (m-2)*m ≤ (m-2)*n := Nat.mul_le_mul_left _ hmn
  have hC : m ≤ m*s := by
    simpa using Nat.mul_le_mul_left m hs
  have hLn : n ≤ L*n := by
    simpa using Nat.mul_le_mul_right n hL
  have hmon : (m-1)*n ≤ (m-1)*(L*n) := Nat.mul_le_mul_left _ hLn
  have h1 : m*(L*n)=(m-1)*(L*n)+L*n := by
    calc
      _ = ((m-1)+1)*(L*n) := by rw [show m-1+1=m by omega]
      _ = _ := by rw [Nat.add_mul, Nat.one_mul]
  have h2 : (m-1)*n=(m-2)*n+n := by
    calc
      _ = ((m-2)+1)*n := by rw [show m-2+1=m-1 by omega]
      _ = _ := by rw [Nat.add_mul, Nat.one_mul]
  have h3 : (L+1)*n=L*n+n := by rw [Nat.add_mul, Nat.one_mul]
  have h4 : m*(m-1)=(m-2)*m+m := by
    calc
      _ = (m-1)*m := Nat.mul_comm ..
      _ = ((m-2)+1)*m := by rw [show m-2+1=m-1 by omega]
      _ = _ := by rw [Nat.add_mul, Nat.one_mul]
  have hleft : m*(f+j) ≤ m*(L*n+s) := by
    rw [Nat.mul_add, Nat.mul_add]
    omega
  exact Nat.le_of_mul_le_mul_left hleft (by omega)

#print axioms faithful_precomp
#print axioms quotient_stabilizer
#print axioms cyclic_antiderivative
#print axioms nonfaithful_cocycle_dim
#print axioms rank_rounding
#print axioms unfaithful_orbit
#print axioms power_divisor
#print axioms faithful_block
#print axioms dvd_sum
#print axioms combine_blocks
#print axioms exact_leading
#print axioms residue_module_dimension
#print axioms semidirect_rank

end ExactRank106
