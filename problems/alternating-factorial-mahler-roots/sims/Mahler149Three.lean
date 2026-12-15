import Std

namespace Mahler149Three

/-- The extra 3-adic path comes from the quadratic coefficient of the
    p-step ratio. These are exact symbolic integer polynomial checks. -/
def ratio3 (r x : Int) : Int :=
  -((3*r+1+9*x)*(3*r+2+9*x)*(3*r+4+9*x)*(3*r+5+9*x)*(3*r+7+9*x)*(3*r+8+9*x))

theorem ratio3_0_div (x : Int) : (27 : Int) ∣ ratio3 0 x - 1 := by
  refine ⟨(-19683)*x^6 + (-59049)*x^5 + (-69255)*x^4 + (-40095)*x^3 + (-11862)*x^2 + (-1656)*x + (-83),?_⟩
  unfold ratio3
  grind

theorem ratio3_0_diff (x : Int) : (81 : Int) ∣ ratio3 0 (x+1)-ratio3 0 x := by
  refine ⟨(-39366)*x^5 + (-196830)*x^4 + (-420390)*x^3 + (-473850)*x^2 + (-278124)*x + (-67200),?_⟩
  unfold ratio3
  grind

theorem ratio3_0_second (x : Int) :
    (729 : Int) ∣ ratio3 0 (x+2)-2*ratio3 0 (x+1)+ratio3 0 x-243 := by
  refine ⟨(-21870)*x^4 + (-131220)*x^3 + (-315090)*x^2 + (-354780)*x + (-156507),?_⟩
  unfold ratio3
  grind

theorem ratio3_1_div (x : Int) : (27 : Int) ∣ ratio3 1 x - 1 := by
  refine ⟨(-19683)*x^6 + (-98415)*x^5 + (-200475)*x^4 + (-212625)*x^3 + (-123642)*x^2 + (-37320)*x + (-4563),?_⟩
  unfold ratio3
  grind

theorem ratio3_1_diff (x : Int) : (81 : Int) ∣ ratio3 1 (x+1)-ratio3 1 x := by
  refine ⟨(-39366)*x^5 + (-262440)*x^4 + (-726570)*x^3 + (-1040040)*x^2 + (-765744)*x + (-230720),?_⟩
  unfold ratio3
  grind

theorem ratio3_1_second (x : Int) :
    (729 : Int) ∣ ratio3 1 (x+2)-2*ratio3 1 (x+1)+ratio3 1 x-243 := by
  refine ⟨(-21870)*x^4 + (-160380)*x^3 + (-460890)*x^2 + (-611820)*x + (-314907),?_⟩
  unfold ratio3
  grind

theorem ratio3_2_div (x : Int) : (27 : Int) ∣ ratio3 2 x - 1 := by
  refine ⟨(-19683)*x^6 + (-137781)*x^5 + (-397305)*x^4 + (-603855)*x^3 + (-510012)*x^2 + (-226884)*x + (-41523),?_⟩
  unfold ratio3
  grind

theorem ratio3_2_diff (x : Int) : (81 : Int) ∣ ratio3 2 (x+1)-ratio3 2 x := by
  refine ⟨(-39366)*x^5 + (-328050)*x^4 + (-1120230)*x^3 + (-1956150)*x^2 + (-1742604)*x + (-631840),?_⟩
  unfold ratio3
  grind

theorem ratio3_2_second (x : Int) :
    (729 : Int) ∣ ratio3 2 (x+2)-2*ratio3 2 (x+1)+ratio3 2 x-243 := by
  refine ⟨(-21870)*x^4 + (-189540)*x^3 + (-635850)*x^2 + (-975780)*x + (-576267),?_⟩
  unfold ratio3
  grind

theorem ratio3_first (r x : Int) (hr : 0 ≤ r) (hr' : r<3) :
    (27 : Int) ∣ ratio3 r x-1 := by
  have hc : r=0 ∨ r=1 ∨ r=2 := by omega
  rcases hc with h0 | h1 | h2
  · rw [h0]; exact ratio3_0_div x
  · rw [h1]; exact ratio3_1_div x
  · rw [h2]; exact ratio3_2_div x

theorem ratio3_diff (r x : Int) (hr : 0 ≤ r) (hr' : r<3) :
    (81 : Int) ∣ ratio3 r (x+1)-ratio3 r x := by
  have hc : r=0 ∨ r=1 ∨ r=2 := by omega
  rcases hc with h0 | h1 | h2
  · rw [h0]; exact ratio3_0_diff x
  · rw [h1]; exact ratio3_1_diff x
  · rw [h2]; exact ratio3_2_diff x

theorem ratio3_second (r x : Int) (hr : 0 ≤ r) (hr' : r<3) :
    (729 : Int) ∣ ratio3 r (x+2)-2*ratio3 r (x+1)+ratio3 r x-243 := by
  have hc : r=0 ∨ r=1 ∨ r=2 := by omega
  rcases hc with h0 | h1 | h2
  · rw [h0]; exact ratio3_0_second x
  · rw [h1]; exact ratio3_1_second x
  · rw [h2]; exact ratio3_2_second x

/-- If f(x+1)=P(x)f(x), its third relative difference is
    P(x)P(x+1)P(x+2)-3P(x)P(x+1)+3P(x)-1. -/
theorem ratio3_third_relative
    (r x : Int) (hr : 0 ≤ r) (hr' : r<3) :
    (729 : Int) ∣
       ratio3 r x*ratio3 r (x+1)*ratio3 r (x+2) -
       3*ratio3 r x*ratio3 r (x+1)+3*ratio3 r x-1-243 := by
  obtain ⟨a,ha⟩ := ratio3_first r x hr hr'
  obtain ⟨b,hb⟩ := ratio3_first r (x+1) hr hr'
  obtain ⟨c,hc⟩ := ratio3_first r (x+2) hr hr'
  obtain ⟨d,hd⟩ := ratio3_second r x hr hr'
  refine ⟨d + a*c+b*c-2*a*b + 27*a*b*c,?_⟩
  grind

#print axioms ratio3_first
#print axioms ratio3_diff
#print axioms ratio3_second
#print axioms ratio3_third_relative

end Mahler149Three
