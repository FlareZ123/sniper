import Std

namespace LdpSpeed49

def Eventually (p : Nat → Prop) : Prop := ∃ N, ∀ n ≥ N, p n

def Frequently (p : Nat → Prop) : Prop := ∀ N, ∃ n ≥ N, p n

theorem freq_event {p q : Nat → Prop} (hp : Frequently p) (hq : Eventually q) :
    Frequently (fun n => p n ∧ q n) := by
  intro N
  obtain ⟨M, hM⟩ := hq
  obtain ⟨n, hn, hpn⟩ := hp (max N M)
  exact ⟨n, by omega, hpn, hM n (by omega)⟩

-- Necessary threshold implications for an LDP. The cuts cL<t<cH straddle
-- a separating rate threshold t, and low x means I(x)<t. If all rates
-- on F are >=t then eventually its costs exceed cL; if some rate on G
-- is <t then eventually its costs are below cH. This formulation permits
-- an extended-real cost carrier, including zero-probability events.
theorem nested_cost_gap {X R : Type} [LE R] [LT R]
    (incompatible : ∀ a b : R, a ≤ b → ¬ b < a)
    {F G : X → Prop} (nested : ∀ x, F x → G x) (low : X → Prop)
    (costF costG : Nat → R) (cL cH : R)
    (closedUpper : (∀ x, F x → ¬ low x) → Eventually (fun n => cL < costF n))
    (openLower : (∃ x, G x ∧ low x) → Eventually (fun n => costG n < cH))
    (highProb : Frequently (fun n => costF n ≤ cL))
    (lowProb : Frequently (fun n => cH ≤ costG n)) : False := by
  by_cases h : ∃ x, F x ∧ low x
  · obtain ⟨x, hx, hl⟩ := h
    have H := freq_event lowProb (openLower ⟨x, nested x hx, hl⟩)
    obtain ⟨n, _, hn, hn'⟩ := H 0
    exact incompatible _ _ hn hn'
  · have H := freq_event highProb (closedUpper (by
      intro x hx hl
      exact h ⟨x, hx, hl⟩))
    obtain ⟨n, _, hn, hn'⟩ := H 0
    exact incompatible _ _ hn hn'

-- Order/algebra form of the speed rescaling lemma. The costs and factors
-- can inhabit a real or extended nonnegative-real carrier. Monotonicity
-- is only invoked at nonnegative arguments as indicated by its hypotheses.
theorem rescaled_crossings {R : Type} [LE R] [Mul R] [OfNat R 0]
    (trans : ∀ {a b c : R}, a ≤ b → b ≤ c → a ≤ c)
    (mulLeft : ∀ {a b c : R}, a ≤ b → 0 ≤ c → c*a ≤ c*b)
    (mulRight : ∀ {a b c : R}, a ≤ b → 0 ≤ c → a*c ≤ b*c)
    (r f g : Nat → R) (l u bLo bHi cL cH : R)
    (rnonneg : ∀ n, 0 ≤ r n) (loNonneg : 0 ≤ bLo) (hiNonneg : 0 ≤ bHi)
    (separateLow : l*bHi ≤ cL) (separateHigh : cH ≤ u*bLo)
    (visitLow : Frequently (fun n => r n ≤ l))
    (visitHigh : Frequently (fun n => u ≤ r n))
    (inner : Eventually (fun n => f n ≤ bHi))
    (outer : Eventually (fun n => bLo ≤ g n)) :
    Frequently (fun n => r n * f n ≤ cL) ∧
    Frequently (fun n => cH ≤ r n * g n) := by
  constructor
  · intro N
    obtain ⟨n, hn, hr, hf⟩ := freq_event visitLow inner N
    exact ⟨n, hn, trans (mulLeft hf (rnonneg n))
      (trans (mulRight hr hiNonneg) separateLow)⟩
  · intro N
    obtain ⟨n, hn, hr, hg⟩ := freq_event visitHigh outer N
    exact ⟨n, hn, trans separateHigh (trans
      (mulRight hr loNonneg) (mulLeft hg (rnonneg n)))⟩

-- Concrete rational specialization, using the core Rat order laws.
theorem rational_crossings (r f g : Nat → Rat) (l u bLo bHi cL cH : Rat)
    (rnonneg : ∀ n, 0 ≤ r n) (loNonneg : 0 ≤ bLo) (hiNonneg : 0 ≤ bHi)
    (separateLow : l*bHi ≤ cL) (separateHigh : cH ≤ u*bLo)
    (visitLow : Frequently (fun n => r n ≤ l))
    (visitHigh : Frequently (fun n => u ≤ r n))
    (inner : Eventually (fun n => f n ≤ bHi))
    (outer : Eventually (fun n => bLo ≤ g n)) :
    Frequently (fun n => r n * f n ≤ cL) ∧
    Frequently (fun n => cH ≤ r n * g n) :=
  rescaled_crossings Rat.le_trans Rat.mul_le_mul_of_nonneg_left
    Rat.mul_le_mul_of_nonneg_right r f g l u bLo bHi cL cH
    rnonneg loNonneg hiNonneg separateLow separateHigh visitLow visitHigh inner outer

-- The actual oscillatory-speed obstruction combines the two lemmas.
theorem no_scaled_ldp {X R : Type} [LE R] [LT R] [Mul R] [OfNat R 0]
    (trans : ∀ {a b c : R}, a ≤ b → b ≤ c → a ≤ c)
    (incompatible : ∀ a b : R, a ≤ b → ¬ b < a)
    (mulLeft : ∀ {a b c : R}, a ≤ b → 0 ≤ c → c*a ≤ c*b)
    (mulRight : ∀ {a b c : R}, a ≤ b → 0 ≤ c → a*c ≤ b*c)
    {F G : X → Prop} (nested : ∀ x, F x → G x) (low : X → Prop)
    (r f g : Nat → R) (l u bLo bHi cL cH : R)
    (rnonneg : ∀ n, 0 ≤ r n) (loNonneg : 0 ≤ bLo) (hiNonneg : 0 ≤ bHi)
    (separateLow : l*bHi ≤ cL) (separateHigh : cH ≤ u*bLo)
    (visitLow : Frequently (fun n => r n ≤ l))
    (visitHigh : Frequently (fun n => u ≤ r n))
    (inner : Eventually (fun n => f n ≤ bHi))
    (outer : Eventually (fun n => bLo ≤ g n))
    (closedUpper : (∀ x, F x → ¬ low x) → Eventually (fun n => cL < r n*f n))
    (openLower : (∃ x, G x ∧ low x) → Eventually (fun n => r n*g n < cH)) : False := by
  obtain ⟨hF,hG⟩ := rescaled_crossings trans mulLeft mulRight r f g l u bLo bHi cL cH
    rnonneg loNonneg hiNonneg separateLow separateHigh visitLow visitHigh inner outer
  exact nested_cost_gap incompatible nested low (fun n => r n*f n) (fun n => r n*g n)
    cL cH closedUpper openLower hF hG

#print axioms freq_event
#print axioms nested_cost_gap
#print axioms rescaled_crossings
#print axioms rational_crossings
#print axioms no_scaled_ldp
end LdpSpeed49
