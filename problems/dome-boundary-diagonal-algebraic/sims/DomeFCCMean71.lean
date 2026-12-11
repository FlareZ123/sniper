import Std.Tactic

theorem sample_sum71 :
  (1770887431076116955136 : Nat) + 446032252896587744512 - 26603289594510027520 =
  2190316394378194672128 := by decide

theorem sample_denominator71 :
  (1024 : Nat) * 512 * 12 * (4 * 16384)^3 = 1770887431076116955136 := by decide

theorem quadrature_bound71 :
  (2190316394378194672128 : Rat) / 1770887431076116955136 +
  (8/5) * ((22/7)/(4*1024)+(22/7)/(8*512)+(5/2)/16384) < 31/25 := by grind

theorem matched_budget71 (n L : Nat) (h : 25*L ≤ 31*n) :
  (3*(n+L)+1)/2 ≤ (84*n+24)/25 := by omega

theorem inner_exception71 (n : Nat) (h : 3≤n) : 25*3≤31*n := by omega

#print axioms sample_sum71
#print axioms sample_denominator71
#print axioms quadrature_bound71
#print axioms matched_budget71
#print axioms inner_exception71
