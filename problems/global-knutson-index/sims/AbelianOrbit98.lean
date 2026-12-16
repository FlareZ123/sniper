import Std

/- Arithmetic portion of the abelian orbit-height theorem.
   The group-theoretic proof supplies the dimensions, the flag inequalities,
   and the extremal lifted complement. No group formalization is claimed. -/
namespace AbelianOrbit98

def tot (f : List Nat) : Nat := f.sum

-- A list of triples (ambient flag dimension, socle dimension, disjoint
-- subgroup flag dimension), one for each height. Pointwise disjointness
-- implies the aggregate dimension bound.
def R (f : List (Nat × Nat × Nat)) : Nat := (f.map fun x => x.1).sum
def S (f : List (Nat × Nat × Nat)) : Nat := (f.map fun x => x.2.1).sum
def K (f : List (Nat × Nat × Nat)) : Nat := (f.map fun x => x.2.2).sum

theorem flag_bound (f : List (Nat × Nat × Nat))
    (hf : ∀ x ∈ f, x.2.1 + x.2.2 ≤ x.1) : S f + K f ≤ R f := by
  induction f with
  | nil => simp [R,S,K]
  | cons a f ih =>
    have ha := hf a (by simp)
    have ht := ih (fun x hx => hf x (by simp [hx]))
    simp [R,S,K] at ht ⊢
    omega

-- Splitting every flag dimension as s+k makes the bound sharp.
theorem flag_equality (f : List (Nat × Nat × Nat))
    (hf : ∀ x ∈ f, x.2.1 + x.2.2 = x.1) : S f + K f = R f := by
  induction f with
  | nil => simp [R,S,K]
  | cons a f ih =>
    have ha := hf a (by simp)
    have ht := ih (fun x hx => hf x (by simp [hx]))
    simp [R,S,K] at ht ⊢
    omega

-- If |P|=p^r, |H|=p^h, S=s, and the disjoint subgroup has order p^k,
-- the free-orbit multiplier is p^(r-h-k). Every such exponent is >= s-h.
theorem exponent_lower (r h s k : Nat) (hs : h ≤ s) (hk : s+k ≤ r) :
    s-h ≤ r-h-k := by omega
theorem exponent_attained (r h s k : Nat) (hs : h ≤ s) (hk : s+k = r) :
    r-h-k = s-h := by omega

-- Express divisibility by an explicit witness, not a prime-factorization
-- oracle. This also applies to p=0,1 although only primes occur in the proof.
theorem pow_multiple (p a b : Nat) (h : a ≤ b) : p^a ∣ p^b := by
  refine ⟨p^(b-a), ?_⟩
  rw [← Nat.pow_add]
  have he : a+(b-a)=b := by omega
  rw [he]

theorem row_multiplier_divisible (p r h s k : Nat)
    (hs : h ≤ s) (hk : s+k ≤ r) : p^(s-h) ∣ p^(r-h-k) :=
  pow_multiple p _ _ (exponent_lower r h s k hs hk)

-- Every row exponent is bounded by the total ambient higher-height rank.
-- The first height dimension of H[p] is <= log_p |H|.
theorem row_le_table (s1 sTail rTail h : Nat)
    (hh : s1 ≤ h) (ht : sTail ≤ rTail) : s1+sTail-h ≤ rTail := by omega

-- The socle row H=P[p] realizes the bound exactly, including trivial P.
theorem socle_realizes_table (r1 rTail : Nat) : r1+rTail-r1 = rTail := by omega

-- Free-orbit coordinates for arbitrary signed virtual combinations are
-- divisible by the predicted multiplier, even if other coordinates cancel.
theorem signed_sum_dvd (d : Int) (xs : List (Int × Int))
    (h : ∀ x ∈ xs, d ∣ x.2) : d ∣ (xs.map (fun x => x.1*x.2)).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    have hm : d ∣ a.1*a.2 := by
      obtain ⟨b,hb⟩ := ha
      refine ⟨a.1*b, ?_⟩
      rw [hb]
      ac_rfl
    simpa using Int.dvd_add hm ht

#print axioms flag_bound
#print axioms flag_equality
#print axioms exponent_lower
#print axioms exponent_attained
#print axioms pow_multiple
#print axioms row_multiplier_divisible
#print axioms row_le_table
#print axioms socle_realizes_table
#print axioms signed_sum_dvd
end AbelianOrbit98
