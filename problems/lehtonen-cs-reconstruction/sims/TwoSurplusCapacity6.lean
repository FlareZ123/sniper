import Std
namespace TwoSurplus6
theorem base_bounds (k q m L h : Nat)
    (hk : k >= 7) (hmq : m <= q) (hqk : q <= k)
    (hL : 2*L + 2*q = 2*k+2+m) (hh : m = L+h) (hp : h >= 1) :
    m >= 2*h+2 ∧ L >= h+2 ∧ q >= h+5 ∧ q >= 6 := by omega
theorem low_mass (k q m l p r E : Nat)
    (hk : k >= 7) (hmq : m <= q) (hqk : q <= k)
    (hp : p >= 2) (hql : q = p+l) (hml : m = r+l)
    (hMass : 2*k+2 = l+2*p+r+2*E)
    (hSmall : 2*p+r+2*E < 12) :
    k = 7 ∧ q = 7 ∧ l = 5 ∧ p = 2 ∧ r = 1 ∧ E = 3 := by omega
theorem one_reservoir (k q l r E : Nat)
    (hk : k >= 7) (hq : q <= k) (hql : q = l+1) (hr : r <= 1)
    (hm : 2*k+2 = l+2+r+2*E) : E >= 4 := by omega
theorem two_reservoirs (k q l r E : Nat)
    (hk : k >= 7) (hq : q <= k) (hql : q = l+2) (hr : r <= 2)
    (hm : 2*k+2 = l+4+r+2*E) : E >= 3 := by omega
theorem B_domain (k m h a D : Nat)
    (hk : k >= 7) (hm : m <= k) (hh : m >= 2*h+2)
    (ha : a+1 <= h) (hd : a+D+9 = 2*k+2) : D >= h+4 := by
  have hs : k >= h+5 := by
    by_cases h7 : k = 7 <;> omega
  omega
theorem short_domain_cases (k h m a D w : Nat)
    (hk : k >= 7) (hh : h >= 2) (hm : 2*h+2 <= m) (hmk : m <= k)
    (ha : a < h) (hw : w = 9 ∨ w = 10)
    (hd : a+D+w = 2*k+2) (hs : D < h+5) :
    (h = 2 ∧ D = 5 ∧ a = 1) ∨
    (h = 2 ∧ D = 6 ∧ a = 0) ∨
    (h = 2 ∧ D = 6 ∧ a = 1) ∨
    (h = 3 ∧ D = 6 ∧ a = 2) ∨
    (h = 3 ∧ D = 7 ∧ a = 1) ∨
    (h = 3 ∧ D = 7 ∧ a = 2) := by
  have hw10 : w <= 10 := by omega
  have hk5 : k <= h+5 := by omega
  have hc : h = 2 ∨ h = 3 := by omega
  rcases hc with rfl | rfl
  · have hk7 : k = 7 := by omega
    subst k
    rcases hw with rfl | rfl
    · have ha1 : a = 1 := by omega
      subst a
      exact Or.inr (Or.inr (Or.inl (by omega)))
    · have ha01 : a = 0 ∨ a = 1 := by omega
      rcases ha01 with rfl | rfl
      · exact Or.inr (Or.inl (by omega))
      · exact Or.inl (by omega)
  · have hk8 : k = 8 := by omega
    subst k
    rcases hw with rfl | rfl
    · have ha2 : a = 2 := by omega
      subst a
      exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by omega)))))
    · have ha12 : a = 1 ∨ a = 2 := by omega
      rcases ha12 with rfl | rfl
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by omega)))))
      · exact Or.inr (Or.inr (Or.inr (Or.inl (by omega))))
theorem double_domain (h a C D : Nat)
    (_hh : h >= 2) (hc : C >= 2*h+2) (ha : a <= h) (hd : a+D = C) :
    D >= h+2 := by omega
theorem late_domain (k h m w d D : Nat)
    (hk : k >= 7) (_hh : h >= 2) (hm : m >= 2*h+2) (hmk : m <= k)
    (hw : w <= 9) (hd : d+2 <= h) (hD : w+d+D = 2*k+2) :
    D >= 2*h+2 := by omega
theorem intersect_late_domain (k h m d D : Nat)
    (hk : k >= 7) (_hh : h >= 2) (hm : m >= 2*h+2) (hmk : m <= k)
    (hd : d+1 <= h) (hD : 8+d+D = 2*k+2) : D >= 2*h+2 := by omega
theorem star_domain (k h m a D : Nat)
    (hk : k >= 7) (_hh : h >= 2) (hm : m >= 2*h+2) (hmk : m <= k)
    (ha : a+1 <= h) (hd : D+a+9 = 2*k+2) : D >= h+2 := by omega
#print axioms base_bounds
#print axioms low_mass
#print axioms one_reservoir
#print axioms two_reservoirs
#print axioms B_domain
#print axioms short_domain_cases
#print axioms double_domain
#print axioms late_domain
#print axioms intersect_late_domain
#print axioms star_domain
end TwoSurplus6
