import Std
namespace QuintuplePunctured22
-- The correction has five, four, three, two, one equations of each multiplier.
theorem event_cap (a b c d e : Nat) (ha:a<=3) (hb:b<=2) (hc:c<=2) (hd:d<=1) (he:e<=1) : a+b+c+d+e<=9 := by omega
theorem event_cap_odd (a b c d e : Nat) (ha:a<=2) (hb:b<=2) (hc:c<=1) (hd:d<=1) (he:e<=1) : a+b+c+d+e<=7 := by omega
theorem odd_mass_cut3 (n s B : Nat) (hs:3*s<=n) (hB:B<=20+s) (hn:n<=B+6) : n<=39 := by omega
theorem odd_mass_cut9 (n s B : Nat) (hs:9*s<=n) (hB:B<=38+s) (hn:n<=B+18) : n<=63 := by omega
theorem odd_constant_cut3 (n s B : Nat) (hs:3*s<=n) (hB:B<=20+s) (hn:n<=B+2) : n<=33 := by omega
theorem odd_constant_cut1 (n s B : Nat) (hs:5*s<=n) (hB:B<=14+s) (hn:n<=B+2) : n<=20 := by omega
-- All comparison margins multiplied by 8.
theorem even_margin2 (n u : Nat) (hn:56<n) (hu:u<=4) : 2*u+72 < 2*(n-16) := by omega
theorem even_margin4 (n u : Nat) (hn:56<n) (hu:u<=16) : 2*u+72 < 4*(n-16) := by omega
theorem even_margin_large (n q u : Nat) (hn:56<n) (hq:8<=q) (hu:u<=n) : 2*u+72 < q*(n-16) := by
  have h : 8*(n-16) <= q*(n-16) := Nat.mul_le_mul_right (n-16) hq
  omega
#print axioms event_cap
#print axioms event_cap_odd
#print axioms odd_mass_cut3
#print axioms odd_mass_cut9
#print axioms odd_constant_cut3
#print axioms odd_constant_cut1
#print axioms even_margin2
#print axioms even_margin4
#print axioms even_margin_large
end QuintuplePunctured22
