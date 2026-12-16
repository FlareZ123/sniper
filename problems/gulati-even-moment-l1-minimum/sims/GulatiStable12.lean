import Std

namespace GulatiStable12

-- A rational polynomial root-sign certificate for the consecutive-power
-- special case. For arbitrary real exponents the prose proof uses the
-- generalized-polynomial zero-count theorem instead of this product.
def rootProduct (rs : List Rat) (t : Rat) : Rat :=
  (rs.map (fun r => r-t)).prod

theorem rootProductPositive (rs : List Rat) (t : Rat)
    (h : ∀ r ∈ rs, t < r) : 0 < rootProduct rs t := by
  induction rs with
  | nil =>
    change (0 : Rat) < 1
    decide
  | cons r rs ih =>
    have hr := h r (by simp)
    have ht : ∀ s ∈ rs, t < s := by
      intro s hs
      exact h s (by simp [hs])
    have hpos : 0 < r-t := by grind
    change 0 < (r-t) * rootProduct rs t
    exact Rat.mul_pos hpos (ih ht)

theorem rootProductParity (rs : List Rat) (t : Rat)
    (h : ∀ r ∈ rs, r < t) :
    (rs.length % 2 = 0 → 0 < rootProduct rs t) ∧
    (rs.length % 2 = 1 → rootProduct rs t < 0) := by
  induction rs with
  | nil => simp [rootProduct]; decide
  | cons r rs ih =>
    have hr := h r (by simp)
    have ht : ∀ s ∈ rs, s < t := by
      intro s hs
      exact h s (by simp [hs])
    have hneg : r-t < 0 := by grind
    have ih' := ih ht
    simp only [List.length_cons]
    change ((rs.length+1)%2=0 → 0 < (r-t)*rootProduct rs t) ∧
      ((rs.length+1)%2=1 → (r-t)*rootProduct rs t < 0)
    constructor
    · intro he
      have ho : rs.length%2=1 := by omega
      have hp := ih'.2 ho
      have h1 : 0 < -(r-t) := by grind
      have h2 : 0 < -rootProduct rs t := by grind
      have h3 := Rat.mul_pos h1 h2
      grind
    · intro ho
      have he : rs.length%2=0 := by omega
      have hp := ih'.1 he
      have h1 : 0 < -(r-t) := by grind
      have h2 := Rat.mul_pos h1 hp
      grind

-- Exact removal of one root and its coefficient at that root. The product
-- formula makes the sign of the first-order coefficient literal.
theorem rootFactor (before after : List Rat) (a t : Rat) :
    rootProduct (before ++ a::after) t =
      (a-t)*rootProduct before t*rootProduct after t := by
  induction before with
  | nil =>
    change (a-t)*rootProduct after t = (a-t)*1*rootProduct after t
    grind
  | cons r rs ih =>
    change (r-t)*rootProduct (rs ++ a::after) t = (a-t)*((r-t)*rootProduct rs t)*rootProduct after t
    rw [ih]
    grind

theorem repeatedRootSlope (before after : List Rat) (a : Rat)
    (hb : ∀ r ∈ before, r < a) (ha : ∀ r ∈ after, a < r)
    (ho : before.length % 2 = 1) :
    0 < -(rootProduct before a * rootProduct after a) := by
  have hn := (rootProductParity before a hb).2 ho
  have hp := rootProductPositive after a ha
  have hnp : 0 < -rootProduct before a := by grind
  have hm := Rat.mul_pos hnp hp
  grind

theorem endpointNegative (rs : List Rat) (h : ∀ r ∈ rs, r < 1)
    (ho : rs.length % 2 = 1) : rootProduct rs 1 < 0 :=
  (rootProductParity rs 1 h).2 ho

theorem initialPositive (rs : List Rat) (h : ∀ r ∈ rs, 0 < r) :
    0 < rootProduct rs 0 := rootProductPositive rs 0 h

-- The root insertion rule before a repeated center always gives an odd
-- number of earlier roots; after that center the count is even.
def beforeRepeat (c : Nat) : Nat := if c%2=0 then c+1 else c

theorem beforeRepeatOdd (c : Nat) : beforeRepeat c % 2 = 1 := by
  unfold beforeRepeat
  split <;> omega

theorem afterRepeatEven (c : Nat) : (beforeRepeat c+1)%2 = 0 := by
  have h := beforeRepeatOdd c
  omega

-- Exact local stability absorption. H is the sum of nonnegative dust
-- moment, repeated-node squared shifts, and endpoint deficits; W is the
-- singleton squared shifts; U is the absolute sum of center shifts.
-- All inequalities in the prose proof reduce to these rational identities
-- and positive-order multiplication (with analytic constants supplied).
theorem absorbSingleton (D H W U K eps : Rat)
    (_hK : 0 ≤ K) (he : 0 ≤ eps) (hsmall : 2*eps*K ≤ 1)
    (hU : U ≤ K*(D+H+W)) (hW : W ≤ eps*U) (hW0 : 0 ≤ W) :
    W ≤ 2*eps*K*(D+H) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hU he
  have h2 : W ≤ eps*K*(D+H+W) := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right hsmall hW0
  grind

theorem absorbCertificate (D H W U K L B c eps : Rat)
    (_hD : 0 ≤ D) (hH : 0 ≤ H) (hW0 : 0 ≤ W)
    (hK : 0 ≤ K) (hL : 0 ≤ L) (he : 0 ≤ eps)
    (hs : 2*eps*K ≤ 1) (hs2 : 4*L*eps*K ≤ c)
    (hU : U ≤ K*(D+H+W)) (hW : W ≤ eps*U)
    (hcert : c*H ≤ B*D+L*W) :
    c*H ≤ (2*B+4*L*eps*K)*D := by
  have hw := absorbSingleton D H W U K eps hK he hs hU hW hW0
  have hl := Rat.mul_le_mul_of_nonneg_left hw hL
  have hc := Rat.mul_le_mul_of_nonneg_right hs2 hH
  grind

-- Dust interpolation in the original exponents. These are the algebraic
-- consequences of the two Cauchy--Schwarz inequalities, not separate
-- unproved assertions of the inequalities themselves.
theorem originalDustCost (S H L T : Rat)
    (hS : 0 < S) (hT : 0 ≤ T) (hL : 0 ≤ L)
    (h1 : S^2 ≤ L*T) (h2 : T^2 ≤ S*H) : S^3 ≤ L^2*H := by
  have hs2 : 0 ≤ S^2 := Rat.pow_nonneg (by grind)
  have hLT : 0 ≤ L*T := Rat.mul_nonneg hL hT
  have ha := Rat.mul_le_mul_of_nonneg_right h1 hs2
  have hb := Rat.mul_le_mul_of_nonneg_left h1 hLT
  have hc : S^4 ≤ L^2*T^2 := by grind
  have hl2 : 0 ≤ L^2 := Rat.pow_nonneg hL
  have hd := Rat.mul_le_mul_of_nonneg_left h2 hl2
  have he : S^4 ≤ S*(L^2*H) := by grind
  by_cases hn : S^3 ≤ L^2*H
  · exact hn
  · have hh : L^2*H < S^3 := by grind
    have hf := Rat.mul_lt_mul_of_pos_left hh hS
    grind

#print axioms rootProductPositive
#print axioms rootProductParity
#print axioms rootFactor
#print axioms repeatedRootSlope
#print axioms endpointNegative
#print axioms initialPositive
#print axioms beforeRepeatOdd
#print axioms afterRepeatEven
#print axioms absorbSingleton
#print axioms absorbCertificate
#print axioms originalDustCost

end GulatiStable12
