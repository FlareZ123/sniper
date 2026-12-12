import Std
namespace CriticalForcedPair6
theorem base_bounds (k q m L h : Nat)
    (hk : k >= 9) (hmq : m <= q) (hqk : q <= k)
    (hL : 2*L + 2*q = 2*k+1+m) (hh : m = L+h) (hp : h >= 1) :
    m >= 2*h+1 ∧ L >= h+1 ∧ q >= h+5 ∧ q >= 7 := by omega
theorem h1_exception (k q m L : Nat)
    (hqk : q <= k) (_hmq : m <= q) (hL : 2*L+2*q = 2*k+1+m)
    (hh : m = L+1) (hsmall : L <= 2) : m=3 ∧ L=2 ∧ q=k := by omega
theorem p1_budget (k q l r E : Nat)
    (hk : k >= 9) (hqk : q <= k) (hq : q=l+1) (hr : r<=1)
    (hn : 2*k+1=l+2+r+2*E) : E>=4 := by omega
theorem p2_budget (k q l r E : Nat)
    (hk : k >= 9) (hqk : q <= k) (hq : q=l+2) (hr : r<=2)
    (hn : 2*k+1=l+4+r+2*E) : E>=3 := by omega
theorem high_layer (k q m L h : Nat)
    (hk : k>=9) (hmq : m<=q) (_hqk : q<=k)
    (hm : m>=2*h+1) (hh : m=L+h) (hp : h>=2)
    (hn : 2*L+2*q=2*k+1+m) : h+3<=m ∧ h+3<q := by omega
theorem B_domain (k m h a D : Nat)
    (hk : k>=9) (hmk : m<=k) (hm : m>=2*h+1) (ha : a+1<=h)
    (hD : a+D+9=2*k+1) : D>=h+4 ∨ (k=9 ∧ h=4 ∧ a=3 ∧ D=7) := by
  by_cases hb : D>=h+4
  · exact Or.inl hb
  · exact Or.inr (by omega)
theorem short_domain_cases (k h m a D w : Nat)
    (hk : k>=9) (hh : h>=2) (hm : m>=2*h+1) (hmk : m<=k)
    (ha : a<h) (hw : w=9 ∨ w=10) (hd : a+D+w=2*k+1) (hs : D<h+5) :
    (h=3 ∧ D=7 ∧ a=2) ∨
    (h=4 ∧ D=6 ∧ a=3) ∨
    (h=4 ∧ D=7 ∧ a=3) ∨
    (h=4 ∧ D=7 ∧ a=2) ∨
    (h=4 ∧ D=8 ∧ a=2) ∨
    (h=4 ∧ D=8 ∧ a=1) ∨
    (h=4 ∧ D=8 ∧ a=3) ∨
    (h=5 ∧ D=9 ∧ a=4) := by
  have hw10 : w<=10 := by omega
  have hk6 : k<=h+6 := by omega
  have hh345 : h=3 ∨ h=4 ∨ h=5 := by omega
  rcases hh345 with rfl | rfl | rfl
  · exact Or.inl (by omega)
  · have hk910 : k=9 ∨ k=10 := by omega
    rcases hk910 with rfl | rfl
    · rcases hw with rfl | rfl
      · have ha23 : a=2 ∨ a=3 := by omega
        rcases ha23 with rfl | rfl
        · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by omega)))))
        · exact Or.inr (Or.inr (Or.inl (by omega)))
      · have ha123 : a=1 ∨ a=2 ∨ a=3 := by omega
        rcases ha123 with rfl | rfl | rfl
        · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by omega))))))
        · exact Or.inr (Or.inr (Or.inr (Or.inl (by omega))))
        · exact Or.inr (Or.inl (by omega))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by omega)))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by omega)))))))
theorem late_domain (k m h w d D : Nat)
    (hk : k>=9) (hm : m>=2*h+1) (hmk : m<=k) (hh : h>=2)
    (hw : w<=9) (hd : d+2<=h) (hD : w+d+D=2*k+1) :
    D>=2*h+1 ∨ (k=9 ∧ h=4 ∧ w=9 ∧ d=2 ∧ D=8) := by
  by_cases hb : D>=2*h+1
  · exact Or.inl hb
  · exact Or.inr (by omega)
theorem intersect_late (k m h d D : Nat)
    (hk : k>=9) (hm : m>=2*h+1) (hmk : m<=k) (_hh : h>=2)
    (hd : d+2<=h) (hD : 8+d+D=2*k+1) : D>=2*h+1 := by omega
theorem star_domain (k m h a D : Nat)
    (hk : k>=9) (hm : m>=2*h+1) (hmk : m<=k) (_hh : h>=2)
    (ha : a+1<=h) (hD : 9+a+D=2*k+1) : D>=h+2 := by omega

-- At k=8 only the already checked extra two-reservoir core is needed.
theorem k8_low_mass (q m l p r E : Nat)
    (hmq : m<=q) (hqk : q<=8) (hp : p>=2) (hq : q=p+l) (hm : m=r+l)
    (hn : 17=l+2*p+r+2*E) (ht : 2*p+r+2*E<12) :
    q=8 ∧ l=6 ∧ p=2 ∧ r=1 ∧ E=3 := by omega
theorem k8_bounds (q m L h : Nat)
    (hmq : m<=q) (hqk : q<=8) (hL : 2*L+2*q=17+m)
    (hh : m=L+h) (hp : h>=1) :
    m>=2*h+1 ∧ L>=h+1 ∧ q>=h+5 ∧ q>=7 ∧ h<=3 := by omega
theorem k8_p1 (q l r E : Nat)
    (hqk : q<=8) (hq : q=l+1) (hr : r<=1) (hn : 17=l+2+r+2*E) : E>=4 := by omega
theorem k8_p2 (q l r E : Nat)
    (hqk : q<=8) (hq : q=l+2) (hr : r<=2) (hn : 17=l+4+r+2*E) : E>=3 := by omega
theorem k8_B (h a D : Nat) (hh : h<=3) (ha : a+1<=h) (hD : a+D+9=17) :
    D>=h+4 ∨ (h=3 ∧ a=2 ∧ D=6) := by omega
theorem k8_short (h a D w : Nat)
    (hh : 2<=h ∧ h<=3) (ha : a<h) (hw : w=9 ∨ w=10)
    (hD : a+D+w=17) (hs : D<h+5) :
    (h=2 ∧ D=6 ∧ a=1) ∨ (h=3 ∧ D=7 ∧ a=1) ∨
    (h=3 ∧ D=6 ∧ a=2) ∨ (h=3 ∧ D=7 ∧ a=0) ∨
    (h=3 ∧ D=6 ∧ a=1) ∨ (h=3 ∧ D=5 ∧ a=2) := by
  have hh23 : h=2 ∨ h=3 := by omega
  rcases hh23 with rfl | rfl
  · exact Or.inl (by omega)
  · rcases hw with rfl | rfl
    · have ha12 : a=1 ∨ a=2 := by omega
      rcases ha12 with rfl | rfl
      · exact Or.inr (Or.inl (by omega))
      · exact Or.inr (Or.inr (Or.inl (by omega)))
    · have ha012 : a=0 ∨ a=1 ∨ a=2 := by omega
      rcases ha012 with rfl | rfl | rfl
      · exact Or.inr (Or.inr (Or.inr (Or.inl (by omega))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by omega)))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by omega)))))
theorem k8_late (h w d D : Nat) (hh : 2<=h ∧ h<=3)
    (hw : w<=9) (hd : d+2<=h) (hD : w+d+D=17) : D>=2*h+1 := by omega
theorem k8_star (h a D : Nat) (hh : 2<=h ∧ h<=3)
    (ha : a+1<=h) (hD : 9+a+D=17) : D>=h+2 := by omega
#print axioms base_bounds
#print axioms h1_exception
#print axioms p1_budget
#print axioms p2_budget
#print axioms high_layer
#print axioms B_domain
#print axioms short_domain_cases
#print axioms late_domain
#print axioms intersect_late
#print axioms star_domain
#print axioms k8_low_mass
#print axioms k8_bounds
#print axioms k8_p1
#print axioms k8_p2
#print axioms k8_B
#print axioms k8_short
#print axioms k8_late
#print axioms k8_star
end CriticalForcedPair6
