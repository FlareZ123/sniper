import Lean
namespace StrongCutoff33
theorem sq_nonneg (x : Rat) : 0 ≤ x^2 := by
  rcases Rat.le_total (a:=0) (b:=x) with h | h
  · exact Rat.pow_nonneg (n:=2) h
  · have hn : 0 ≤ -x := Rat.neg_le_neg h
    have hp := Rat.pow_nonneg (n:=2) hn
    have hid : (-x)^2 = x^2 := by grind
    rw [← hid]
    exact hp
def c : Rat := 17/10
def z : Rat := 32/(81*c^3)
def leading : Rat := 6*c^4/((c^2+1)*(c^2+4))
def e6 : Rat := (14/3)/c^2
def e9 : Rat := (1657/720)/c^5
def e12 : Rat := (1129/1260)/c^8
def e15 : Rat := (26896321/87091200)/c^11
def e18 : Rat := (35475299/359251200)/c^14
def tail : Rat := (8192/729)/(c^16*(1-z))
theorem z_exact : z = 32000/397953 := by unfold z c; grind
theorem z_lt_half : z < 1/2 := by unfold z c; grind
theorem leading_exact : leading = 501126/268021 := by unfold leading c; grind
theorem e6_exact : e6 = 1400/867 := by unfold e6 c; grind
theorem e9_exact : e9 = 2071250/12778713 := by unfold e9 c; grind
theorem e12_exact : e12 = 5645000000/439472718783 := by unfold e12 c; grind
theorem e15_exact : e15 = 52531876953125/58296495619283733 := by unfold e15 c; grind
theorem e18_exact : e18 = 554301546875000000/9451552538258852347557 := by unfold e18 c; grind
theorem tail_exact : tail = 81920000000000000000/32621490403884237266649 := by unfold tail z c; grind
theorem cutoff_margin : leading > e6+e9+e12+e15+e18+tail := by unfold leading e6 e9 e12 e15 e18 tail z c; grind
theorem improves_9_5 : c < 9/5 := by unfold c; grind
theorem r2_over_B3 (r : Rat) (hr : 0 ≤ r) : 27*r^2 ≤ 4*(1+r)^3 := by
  have hs := sq_nonneg (r-2)
  have hp : 0 ≤ 4*r+1 := Rat.add_nonneg (Rat.mul_nonneg (by grind) hr) (by grind)
  have hprod := Rat.mul_nonneg hs hp
  have hid : 4*(1+r)^3-27*r^2=(r-2)^2*(4*r+1) := by grind
  apply (Rat.le_iff_sub_nonneg _ _).2
  rw [hid]
  exact hprod
theorem r6_over_B7 (r : Rat) (hr : 0 ≤ r) : 16*r^6 ≤ (1+r)^7 := by
  have hs := sq_nonneg (r-9/2)
  have hq : 0 ≤ (r-9/2)^2+3/4 := Rat.add_nonneg hs (by grind)
  have hr5 : 0 ≤ r^5 := Rat.pow_nonneg (n:=5) hr
  have h1 := Rat.mul_nonneg hr5 hq
  have h2 : 0 ≤ 35*r^4 := Rat.mul_nonneg (by grind) (Rat.pow_nonneg (n:=4) hr)
  have h3 : 0 ≤ 35*r^3 := Rat.mul_nonneg (by grind) (Rat.pow_nonneg (n:=3) hr)
  have h4 : 0 ≤ 21*r^2 := Rat.mul_nonneg (by grind) (Rat.pow_nonneg (n:=2) hr)
  have h5 : 0 ≤ 7*r := Rat.mul_nonneg (by grind) hr
  have h6 : 0 ≤ (1:Rat) := by grind
  have hpos := Rat.add_nonneg h1 (Rat.add_nonneg h2 (Rat.add_nonneg h3 (Rat.add_nonneg h4 (Rat.add_nonneg h5 h6))))
  have hid : (1+r)^7-16*r^6 = r^5*((r-9/2)^2+3/4)+(35*r^4+(35*r^3+(21*r^2+(7*r+1)))) := by grind
  apply (Rat.le_iff_sub_nonneg _ _).2
  rw [hid]
  exact hpos
#print axioms cutoff_margin
#print axioms r2_over_B3
#print axioms r6_over_B7
end StrongCutoff33
