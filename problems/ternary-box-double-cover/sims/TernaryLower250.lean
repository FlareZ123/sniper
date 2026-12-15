import Std
import Lean.Elab.Tactic.Omega

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace Ternary250

-- All numbers are raw counts; a is x_0/2.
def base (a b c d : Nat) : Nat := 614*a+262*b+204*c+120*d

def low (a b c : Nat) : Bool := decide (
  (a+b+2*c)%4=3 ∧ 3*a+b ≥ 3 ∧
  (3*a+b=3 → c≥12+2*a) ∧ (3*a+b=5 → c≥10) ∧
  (3*a+b=7 → c≥5) ∧ (3*a+b=7 → a=2 → c≥6) ∧
  36*a+12*b+6*c≥108 ∧ 78*a+22*b+12*c≥210)

def middle (a b c d : Nat) : Bool := decide (
  462*a+198*b+148*c+72*d≥4158 ∧
  462*a+222*b+164*c+72*d≥4410)

def upper (a b c d e : Nat) : Bool := decide (
  504*a+264*b+268*c+240*d+144*e≥13608 ∧
  (a+b+2*c+4*d+8*e)%16=11)

def test (a b c d : Nat) : Bool :=
  let m := (7553-base a b c d)/48
  !(low a b c && middle a b c d &&
    (upper a b c d m || (decide (m>0) && upper a b c d (m-1))))

-- Only enumerate prefixes permitted by the hypothesized objective violation.
def checked : Bool := (List.range (7553/614+1)).all fun a =>
  (List.range ((7553-614*a)/262+1)).all fun b =>
    (List.range ((7553-614*a-262*b)/204+1)).all fun c =>
      if low a b c then
        (List.range ((7553-614*a-262*b-204*c)/120+1)).all fun d => test a b c d
      else true

theorem checked_true : checked = true := by decide

/-- Integer-profile implication for the new seven-dimensional slice cut.
  The only use of high-size counts is their vanishing in volume modulo 32. -/
theorem cut7 (a b c d e f g h : Nat)
    (vol : 2*a + 2*b + 4*c + 8*d + 16*e + 32*f + 64*g + 128*h = 4374)
    (par : (a+b+2*c)%4 = 3)
    (slo : 3*a+b ≥ 3)
    (c0 : 3*a+b=3 → c≥12+2*a)
    (c2 : 3*a+b=5 → c≥10)
    (c4 : 3*a+b=7 → c≥5)
    (c4a : 3*a+b=7 → a=2 → c≥6)
    (e5 : 504*a+264*b+268*c+240*d+144*e≥13608)
    (h6 : 462*a+198*b+148*c+72*d≥4158)
    (h6b : 462*a+222*b+164*c+72*d≥4410)
    (e7 : 36*a+12*b+6*c≥108)
    (h7 : 78*a+22*b+12*c≥210)
    : 614*a+262*b+204*c+120*d+48*e≥7554 := by
  by_cases hn : 614*a+262*b+204*c+120*d+48*e≥7554
  · exact hn
  · exfalso
    have W : base a b c d + 48*e ≤ 7553 := by unfold base; omega
    have la : a < 7553/614+1 := by unfold base at W; omega
    have lb : b < (7553-614*a)/262+1 := by unfold base at W; omega
    have lc : c < (7553-614*a-262*b)/204+1 := by unfold base at W; omega
    have ld : d < (7553-614*a-262*b-204*c)/120+1 := by unfold base at W; omega
    have L : low a b c = true := by
      unfold low
      exact decide_eq_true ⟨par,slo,c0,c2,c4,c4a,e7,h7⟩
    have M : middle a b c d = true := by
      unfold middle
      exact decide_eq_true ⟨h6,h6b⟩
    have cert := checked_true
    unfold checked at cert
    have ha := List.all_eq_true.mp cert a (List.mem_range.mpr la)
    have hb := List.all_eq_true.mp ha b (List.mem_range.mpr lb)
    have hc := List.all_eq_true.mp hb c (List.mem_range.mpr lc)
    rw [L] at hc
    simp only [ite_true] at hc
    have hd := List.all_eq_true.mp hc d (List.mem_range.mpr ld)
    let m := (7553-base a b c d)/48
    have me : e ≤ m := by dsimp [m]; omega
    have vc : (a+b+2*c+4*d+8*e)%16=11 := by omega
    change !(low a b c && middle a b c d &&
        (upper a b c d m || (decide (m>0) && upper a b c d (m-1)))) = true at hd
    rw [L,M] at hd
    by_cases hm : (a+b+2*c+4*d+8*m)%16=11
    · have U : upper a b c d m = true := by
        unfold upper
        exact decide_eq_true ⟨by omega,hm⟩
      rw [U] at hd
      simp at hd
    · have ml : e < m := by omega
      have pos : m>0 := by omega
      have vcm : (a+b+2*c+4*d+8*(m-1))%16=11 := by omega
      have U : upper a b c d (m-1) = true := by
        unfold upper
        exact decide_eq_true ⟨by omega,vcm⟩
      have P : decide (m>0)=true := decide_eq_true pos
      rw [P,U] at hd
      simp at hd

/-- The nonnegative rational dual, with denominators cleared.
    Raw eight-dimensional profile counts x_0,...,x_8. -/
theorem lower8 (a b c d e f g h i : Nat)
    (vol : a+2*b+4*c+8*d+16*e+32*f+64*g+128*h+256*i=13122)
    (h4 : 245*a+350*b+480*c+620*d+728*e+720*f+480*g≥130410)
    (h6 : 77*a+84*b+78*c+56*d+24*e≥4410)
    (e7 : 12*a+10*b+7*c+3*d≥216)
    (n7 : 8*a+9*b+10*c+11*d+12*e+13*f+14*g+15*h+16*i≥3216)
    (o8 : 3*a+2*b≥6)
    (h8 : 45*a+34*b+12*c≥282)
    (new7 : 307*a+306*b+284*c+228*d+144*e+60*f≥22662)
    : a+b+c+d+e+f+g+h+i≥250 := by
  have q := Nat.add_le_add (Nat.mul_le_mul_left 54 h4) (Nat.mul_le_mul_left 360 h6)
  have q := Nat.add_le_add q (Nat.mul_le_mul_left 2208 e7)
  have q := Nat.add_le_add q (Nat.mul_le_mul_left 51840 n7)
  have q := Nat.add_le_add q (Nat.mul_le_mul_left 4448 o8)
  have q := Nat.add_le_add q (Nat.mul_le_mul_left 1403 h8)
  have q := Nat.add_le_add q (Nat.mul_le_mul_left 432 new7)
  clear h4 h6 e7 n7 o8 h8 new7
  have bound : 725760*(a+b+c+d+e+f+g+h+i) ≥ 180722016 := by omega
  clear q vol
  omega

end Ternary250
#print axioms Ternary250.checked_true
#print axioms Ternary250.cut7

#print axioms Ternary250.lower8
