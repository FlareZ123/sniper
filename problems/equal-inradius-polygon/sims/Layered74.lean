import Std

namespace Layered74

-- The rational-function inversion step, expressed using cleared identities.
-- x=z^a, f=1-z^(-a), S=sum c_l/f_l, C=sum c_l.
theorem inversion_ratio (x f S C : Rat)
    (hx : x ≠ 0) (hf : f ≠ 0) (hfx : x*f=x-1)
    (hs : f*S=(1-x)*(C-S)) : f*S=C := by
  have h1 : f*(S-x*(S-C))=0 := by grind
  have h2 : S-x*(S-C)=0 := by
    rcases (Rat.mul_eq_zero.mp h1) with h|h
    · exact False.elim (hf h)
    · exact h
  have h3 : x*(f*S-C)=0 := by grind
  rcases (Rat.mul_eq_zero.mp h3) with h|h
  · exact False.elim (hx h)
  · grind

-- The small-parameter coefficient relation propagates equality of all
-- positive step counts once the first is their average.
theorem first_mean (p L k K : Int) (hp : 0 < p)
    (h : (p*L)*k=p*K) : K=L*k := by
  have hh : p*(K-L*k)=0 := by grind
  rcases Int.mul_eq_zero.mp hh with hz|hz
  · omega
  · omega

theorem next_mean (p delta L k K j pref kj : Int)
    (hp : 0 < p) (hd : 0 < delta) (hL : 0 < L) (hj : 0 ≤ j)
    (hK : K=L*k) (hpre : pref=j*k)
    (h : (p*L+delta*j)*kj=p*K+delta*pref) : kj=k := by
  have hc : 0 < p*L+delta*j := by
    have := Int.mul_pos hp hL
    have := Int.mul_nonneg (by omega : 0 ≤ delta) hj
    omega
  have hz : (p*L+delta*j)*(kj-k)=0 := by grind
  rcases Int.mul_eq_zero.mp hz with he|he <;> omega

-- Exact total count after L=m(q-p) equal layers and k identical net steps.
theorem count_quantization (p q L k m C N : Int)
    (hL : L=m*(q-p)) (hC : C=m*p)
    (hN : N=k*L*(2*C+L)) : N=k*m*m*(q*q-p*p) := by grind

-- The area-rigidity step: the sum of nonnegative weighted deficits is zero
-- only when every deficit vanishes. Integer model of ordered-ring algebra.
theorem nonnegative_sum (xs : List (Int × Int))
    (h : ∀ a ∈ xs, 0 ≤ a.1 ∧ 0 ≤ a.2) :
    0 ≤ (xs.map (fun a => a.1*a.2)).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (fun z hz => h z (by simp [hz]))
    simp only [List.map_cons,List.sum_cons]
    have hh := Int.mul_nonneg ha.1 ha.2
    omega

theorem weighted_deficits_zero (xs : List (Int × Int))
    (h : ∀ a ∈ xs, 0 < a.1 ∧ 0 ≤ a.2)
    (hz : (xs.map (fun a => a.1*a.2)).sum=0) :
    ∀ a ∈ xs, a.2=0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ z ∈ xs, 0 < z.1 ∧ 0 ≤ z.2 := fun z hz => h z (by simp [hz])
    have hb := nonnegative_sum xs (fun z hz => ⟨by have := (ht z hz).1; omega, (ht z hz).2⟩)
    have hp := Int.mul_nonneg (by omega : 0 ≤ a.1) ha.2
    simp only [List.map_cons,List.sum_cons] at hz
    have hzA : a.1*a.2=0 := by omega
    have hzT : (xs.map (fun a => a.1*a.2)).sum=0 := by omega
    have ha2 : a.2=0 := by
      rcases Int.mul_eq_zero.mp hzA with hh|hh <;> omega
    intro z hmem
    rcases List.mem_cons.mp hmem with he|he
    · simpa [he] using ha2
    · exact ih ht hzT z he

-- Once both endpoint counts sum to the triangle budget, the integer
-- ratio forces exactly the two primitive counts (coprimality via Bezout).
theorem primitive_counts (p q k l m n J : Int)
    (hp : 0 < p) (_hq : 0 < q) (hk : 0 < k) (hl : 0 < l)
    (hBez : m*p+n*q=1) (hRatio : p*l=q*k) (hN : k+l ≤ J) (hJ : J ≤ p+q) :
    k=p ∧ l=q ∧ J=p+q := by
  let s := m*k+n*l
  have hs1 : k=p*s := by dsimp [s]; grind
  have hs2 : l=q*s := by dsimp [s]; grind
  have hspos : 0 < s := by
    by_cases h : s ≤ 0
    · have hh := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0 ≤ p) h
      omega
    · omega
  have hsle : s ≤ 1 := by
    by_cases h : s ≤ 1
    · exact h
    · have hh : 0 < (p+q)*(s-1) := Int.mul_pos (by omega) (by omega)
      have he : (p+q)*(s-1)=k+l-p-q := by grind
      omega
  have hs : s=1 := by omega
  simp [hs] at hs1 hs2
  omega

-- Integer coefficient divisibility excludes an identically zero
-- Laurent polynomial in the primitive nonadjacent-ratio case.
theorem no_laurent_identity (p delta u v c : Int)
    (hd : 1 < delta) (hBez : u*p+v*delta=1) (hCoeff : p=delta*c) : False := by
  have h : delta*(u*c+v)=1 := by grind
  by_cases hh : u*c+v ≤ 0
  · have := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0 ≤ delta) hh
    omega
  · have hpos : 0 ≤ (delta-1)*(u*c+v) := Int.mul_nonneg (by omega) (by omega)
    have hEq : delta*(u*c+v)=(delta-1)*(u*c+v)+(u*c+v) := by grind
    have hstrict : 0 < (delta-1)*(u*c+v) := Int.mul_pos (by omega) (by omega)
    omega

#print axioms inversion_ratio
#print axioms first_mean
#print axioms next_mean
#print axioms count_quantization
#print axioms nonnegative_sum
#print axioms weighted_deficits_zero
#print axioms primitive_counts
#print axioms no_laurent_identity
end Layered74
