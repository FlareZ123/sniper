import Std

namespace CompositeRadix46

-- At a frequency 2^R times the old denominator, an atom with
-- new denominator ratio 2^v*d (d odd) gives a zero cosine iff
-- 2^(R+1)*c = (2*m+1)*2^v*d.  Either enough twos or too
-- large an odd part excludes it.  v here is the valuation of
-- the entire ratio, not necessarily a single radix.
theorem noHalfRatio (v d R c m : Nat)
    (hc : 0 < c) (hodd : d % 2 = 1) (hcop : d.Coprime 2)
    (h : v ≤ R ∨ c < d) :
    2^(R+1)*c ≠ (2*m+1)*(2^v*d) := by
  intro heq
  rcases h with hn | hf
  · have hp : 2^(v+1) ∣ 2^(R+1) := Nat.pow_dvd_pow 2 (by omega)
    have hp' : 2^(v+1) ∣ 2^(R+1)*c :=
      Nat.dvd_trans hp (Nat.dvd_mul_right _ _)
    rw [heq, Nat.pow_succ] at hp'
    have hr : (2*m+1)*(2^v*d) = 2^v*((2*m+1)*d) := by ac_rfl
    rw [hr] at hp'
    have hd := Nat.dvd_of_mul_dvd_mul_left (Nat.pow_pos (by decide : 0 < 2)) hp'
    have hm := Nat.dvd_iff_mod_eq_zero.mp hd
    rw [Nat.mul_mod, hodd] at hm
    omega
  · have hd : d ∣ (2*m+1)*(2^v*d) :=
      Nat.dvd_trans (Nat.dvd_mul_left d (2^v)) (Nat.dvd_mul_left _ _)
    rw [← heq] at hd
    have hd' := (hcop.pow_right (R+1)).dvd_of_dvd_mul_left hd
    exact (Nat.not_lt_of_ge (Nat.le_of_dvd hc hd')) hf

-- A fixed base with a nontrivial odd part. D is the cutoff for
-- its possible odd divisors of the bounded numerator; R is vD.
theorem noHalfFixedBase (v d R c m h D C : Nat)
    (hc : 0 < c) (hC : c ≤ C) (hodd : d % 2 = 1)
    (hcop : d.Coprime 2) (hpow : C < d^(D+1))
    (hR : v*D ≤ R) (hd : 1 < d) :
    2^(R+1)*c ≠ (2*m+1)*(2^v*d)^h := by
  have hodd' : d^h % 2 = 1 := by
    rw [Nat.pow_mod, hodd, Nat.one_pow]
  have hcop' := hcop.pow_left h
  have hn : v*h ≤ R ∨ c < d^h := by
    by_cases hh : h ≤ D
    · exact Or.inl (Nat.le_trans (Nat.mul_le_mul_left v hh) hR)
    · have hp : d^(D+1) ≤ d^h := by
        apply Nat.le_of_dvd (Nat.pow_pos (by omega))
        exact Nat.pow_dvd_pow d (by omega)
      exact Or.inr (by omega)
  have hz := noHalfRatio (v*h) (d^h) R c m hc hodd' hcop' hn
  rwa [Nat.pow_mul, ← Nat.mul_pow] at hz

-- If an already full fiber has two different prefix groups of
-- cardinalities k and 1, adding any new distinct row is impossible.
theorem saturatedExtra (k transferred extra : Nat)
    (hfull : k+1 ≤ transferred) (hcap : transferred+extra ≤ k+1) :
    extra = 0 := by omega

-- At a high point with q>=5, discarding the two complemented
-- anchor rows still leaves at least three distinct prefix groups.
theorem removeTwoHigh (q : Nat) (h : 5 ≤ q) : 3 ≤ q-2 := by omega

-- At a minimum high point, the shared atom is in exactly two
-- rows. Its deletion creates the low 1+k group split; the
-- alternatives in the large group force at least one representation
-- containing that atom after a second deletion.
theorem nextSharedBit (k q g : Nat)
    (hk : 5 ≤ k) (hq : q = k ∨ q = k+1)
    (hzero : k-1 = g) : 1 ≤ q-g ∧ q-g ≤ 2 := by omega

#print axioms noHalfRatio
#print axioms noHalfFixedBase
#print axioms saturatedExtra
#print axioms removeTwoHigh
#print axioms nextSharedBit

end CompositeRadix46
