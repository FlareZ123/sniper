import Std

/-! Arithmetic of adding a dominated vertex u to a clique K of size k
    and one exceptional vertex w. t=|N(w)∩K|, s=k-t;
    a=|N(u)∩N(w)∩K|, b=|N(u)∩(K\N(w))|, r=a+b.
    Integers avoid truncated subtraction. The geometric counting argument is
    supplied separately in the manuscript. These definitions are exact integer
    expressions for the gains in Sz and W, split by edge classes. -/
namespace SzegedException

def cliqueGain (k t a b : Int) : Int :=
  (a+b)*(k-a-b) + (t-a)*b

def oldSpokeGain (k t a : Int) (c : Bool) : Int :=
  if c then (t-a)*(1+k-t) else if 0 < a then a else t

def newSpokeSum (k a b : Int) (c : Bool) : Int :=
  (a+b)*(1+k-a-b) +
  (if c then b*(1+k-a-b) else if 0 < a then a else b)

def bridgeSum (t a b : Int) (c : Bool) : Int :=
  if c then (1+b)*(1+t-a) else 0

def uwDist (a : Int) (c : Bool) : Int :=
  if c then 1 else if 0 < a then 2 else 3

def etaGain (k t a b : Int) (c : Bool) : Int :=
  cliqueGain k t a b + oldSpokeGain k t a c + newSpokeSum k a b c +
  bridgeSum t a b c - (2*k-a-b+uwDist a c)

theorem gain_link (k t a b : Int) :
    etaGain k t a b true =
      2*(a+b-1)*(k-a-b)+(t-a)*(k-t+2)+b*(2+k-a-b)+2*b*(t-a) := by
  simp [etaGain, cliqueGain, oldSpokeGain, newSpokeSum, bridgeSum, uwDist]
  grind

theorem gain_dist_two (k t a b : Int) (ha : 0 < a) :
    etaGain k t a b false = 2*(a+b-1)*(k-a-b)+(t-a)*b+2*a-2 := by
  simp [etaGain, cliqueGain, oldSpokeGain, newSpokeSum, bridgeSum, uwDist, ha]
  grind

theorem gain_dist_three (k t b : Int) :
    etaGain k t 0 b false = 2*(b-1)*(k-b)+t*b+t+b-3 := by
  simp [etaGain, cliqueGain, oldSpokeGain, newSpokeSum, bridgeSum, uwDist]
  grind

theorem inner_product (k r : Int) (h1 : 2 ≤ r) (h2 : r ≤ k-1) :
    k-2 ≤ (r-1)*(k-r) := by
  have h : 0 ≤ (r-2)*(k-r-1) := Int.mul_nonneg (by omega) (by omega)
  grind

/-- The excluded parameter patterns give the two exceptional graphs again.
    This theorem proves the stronger deletion bound for all other patterns.
    k≥4 is enough; in the application k=n−2≥8. -/
theorem gain_ge_k (k t a b : Int) (c : Bool)
    (hk : 4 ≤ k) (ht : t = 2 ∨ t = k-1)
    (ha0 : 0 ≤ a) (hat : a ≤ t) (hb0 : 0 ≤ b) (hbs : b ≤ k-t)
    (hdeg : 2 ≤ a+b + if c then 1 else 0)
    (hdom : c = true → 1 ≤ a)
    (hex1 : ¬ (c = false ∧ a+b = k ∧ t = 2))
    (hex2 : ¬ (c = true ∧ a+b = k ∧ t = k-1)) :
    k ≤ etaGain k t a b c := by
  have hr : a+b ≤ k := by omega
  have ht2 : 2 ≤ t := by omega
  have hs : 1 ≤ k-t := by omega
  cases c with
  | false =>
    simp at hdeg
    by_cases ha : 0 < a
    · rw [gain_dist_two k t a b ha]
      by_cases hfull : a+b = k
      · have ht' : t = k-1 := by
          rcases ht with h | h
          · exfalso; exact hex1 ⟨rfl,hfull,h⟩
          · exact h
        have ha' : a = t := by omega
        have hb' : b = k-t := by omega
        rw [ha',hb',ht']
        grind
      · have hp := inner_product k (a+b) (by omega) (by omega)
        have hp' : 0 ≤ (t-a)*b := Int.mul_nonneg (by omega) hb0
        grind
    · have haz : a = 0 := by omega
      subst a
      rw [gain_dist_three]
      have hp := inner_product k b (by omega) (by omega)
      have hp' : 0 ≤ t*b := Int.mul_nonneg (by omega) hb0
      grind
  | true =>
    have ha : 1 ≤ a := hdom rfl
    rw [gain_link]
    by_cases hfull : a+b = k
    · have ht' : t = 2 := by
        rcases ht with h | h
        · exact h
        · exfalso; exact hex2 ⟨rfl,hfull,h⟩
      have ha' : a = t := by omega
      have hb' : b = k-t := by omega
      rw [ha',hb',ht']
      grind
    · by_cases hone : a+b = 1
      · have ha' : a = 1 := by omega
        have hb' : b = 0 := by omega
        rw [ha',hb']
        rcases ht with h | h <;> rw [h] <;> grind
      · have hp := inner_product k (a+b) (by omega) (by omega)
        have hp1 : 0 ≤ (t-a)*(k-t+2) := Int.mul_nonneg (by omega) (by omega)
        have hp2 : 0 ≤ b*(2+k-a-b) := Int.mul_nonneg hb0 (by omega)
        have hp3 : 0 ≤ b*(t-a) := Int.mul_nonneg hb0 (by omega)
        grind

/-- Cross-block strengthening: a single nonuniversal gluing vertex suffices
    to rule out equality, without the newer paper's cross-block lemma. -/
theorem irreducible_cut_bound (n sumGap cross m c : Int)
    (hgap : 2*n-4 ≤ sumGap) (hm : 5 ≤ m) (hc : 2 ≤ c)
    (hcross : (m-2)*c+2 ≤ cross) : 2*n < sumGap+cross := by
  have h : 6 ≤ (m-2)*c := by
    have h₁ : 3*c ≤ (m-2)*c := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    omega
  omega

#print axioms gain_link
#print axioms gain_dist_two
#print axioms gain_dist_three
#print axioms gain_ge_k
#print axioms irreducible_cut_bound
end SzegedException
