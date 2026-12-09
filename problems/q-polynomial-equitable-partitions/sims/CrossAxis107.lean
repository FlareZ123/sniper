import Std

namespace CrossAxis107

theorem strictProduct (terms : List (Nat × Nat))
    (h : ∀ t ∈ terms, t.2 + 1 <= t.1) :
    (terms.map Prod.snd).sum + terms.length <= (terms.map Prod.fst).sum := by
  induction terms with
  | nil => simp
  | cons t ts ih =>
    have ht := h t (by simp)
    have hts : ∀ u ∈ ts, u.2 + 1 <= u.1 := by intro u hu; exact h u (by simp [hu])
    have hh := ih hts
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    omega

theorem strictReduction (x y i s : Nat)
    (hi : i <= y) (hs : s + 1 <= i) :
    (x + s) + (y - i) + 1 <= x + y := by omega

theorem paddedReverseBound (m q i s : Nat)
    (hi : i <= q) (hs : s + 1 <= i) :
    (q - i) + (m + s) + 1 <= m + q := by omega

theorem paddingEnough (p l r : Nat)
    (hl : l <= r) (hr : r <= p) : p - r <= p - l := by omega

theorem noMutualStrictGrowth (x y : Nat)
    (_hx : x > 0) (hy : y > 0) (h1 : 2*y <= x) (h2 : 2*x <= y) : False := by omega

theorem halfDensityGate (a b p q : Nat)
    (hab : b <= a) (hp : 2*p <= b) (hq : 2*q <= a) : p+q <= a := by omega

theorem survivingVariation (a b p l q s : Nat)
    (hlp : l <= p) (hpb : p <= b) (hsq : s <= q) (hqa : q <= a)
    (ha1 : a < q + (p-l)) (ha2 : a < (a-s) + (p-l))
    (hb1 : b < p + (q-s)) (hb2 : b < (b-l) + (q-s)) :
    a + 2 <= (q-s) + 2*(p-l) ∧
    b + 2 <= (p-l) + 2*(q-s) := by omega

theorem degreeSpread (a b p l rMax rMin : Nat)
    (hl : l < p) (_hp : p <= b)
    (hmax : a + 1 <= rMax + p)
    (hmin : a + 1 <= rMin + (b-l))
    (hdisj : rMax + rMin <= a) : a + 2 <= b + (p-l) := by omega

#print axioms strictProduct
#print axioms strictReduction
#print axioms paddedReverseBound
#print axioms paddingEnough
#print axioms noMutualStrictGrowth
#print axioms halfDensityGate
#print axioms survivingVariation
#print axioms degreeSpread
end CrossAxis107
