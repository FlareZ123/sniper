import Lean
namespace PolynomialPair15
set_option maxHeartbeats 100000
set_option maxRecDepth 100000

def peval : List Int → Int → Int
  | [], _ => 0
  | a :: as, t => a+t*peval as t

def deval : List Int → Int → Int
  | [], _ => 0
  | _ :: as, t => peval as t+t*deval as t

theorem taylor (cs : List Int) (t h : Int) :
    ∃ z : Int, peval cs (t+h) = peval cs t + h*deval cs t + h*h*z := by
  induction cs with
  | nil => exact ⟨0, by simp [peval,deval]⟩
  | cons a as ih =>
    obtain ⟨z,hz⟩ := ih
    refine ⟨deval as t+(t+h)*z, ?_⟩
    simp only [peval,deval,hz]
    grind

theorem cube_change27 (a d k z : Int) :
    (a+3*k*d+9*z)^3 % 27 = (a^3+9*k*a^2*d)%27 := by
  have H : (a+3*k*d+9*z)^3 = a^3+9*k*a^2*d+27*(a^2*z+a*(k*d+3*z)^2+(k*d+3*z)^3) := by grind
  rw [H]
  omega

theorem square_unit3 (a : Int) (ha : a%3≠0) : a^2%3=1 := by
  rw [Int.pow_succ,Int.pow_one,Int.mul_emod]
  have H : a%3=1 ∨ a%3=2 := by omega
  rcases H with h|h <;> simp [h]

theorem square_zero3 (a : Int) (ha : a^2%3=0) : a%3=0 := by
  by_cases h : a%3=0
  · exact h
  · have := square_unit3 a h
    omega

theorem weighted3 (a d : Int) (ha : a%3≠0) : (a^2*d)%3=d%3 := by
  rw [Int.mul_emod,square_unit3 a ha]
  simp

theorem norm_zero3 (a b x y : Int) (ha : a%3≠0) (hab : a%3=b%3)
    (H : (a*x^2+b*y^2)%3=0) : x%3=0 ∧ y%3=0 := by
  have hX : x^2%3=0 ∨ x^2%3=1 := by
    by_cases h : x%3=0
    · left; rw [Int.pow_succ,Int.pow_one,Int.mul_emod,h]; simp
    · exact Or.inr (square_unit3 x h)
  have hY : y^2%3=0 ∨ y^2%3=1 := by
    by_cases h : y%3=0
    · left; rw [Int.pow_succ,Int.pow_one,Int.mul_emod,h]; simp
    · exact Or.inr (square_unit3 y h)
  rw [Int.add_emod,Int.mul_emod a,Int.mul_emod b,←hab] at H
  have hA : a%3=1 ∨ a%3=2 := by omega
  rcases hA with hA|hA <;> rcases hX with hX|hX <;> rcases hY with hY|hY <;> rw [hA,hX,hY] at H <;> try contradiction
  all_goals exact ⟨square_zero3 x hX,square_zero3 y hY⟩

theorem unit_mul_cancel3 (a b : Int) (ha : a%3≠0) (h : (a*b)%3=0) : b%3=0 := by
  rw [Int.mul_emod] at h
  have hA : a%3=1 ∨ a%3=2 := by omega
  have hB : b%3=0 ∨ b%3=1 ∨ b%3=2 := by omega
  rcases hA with hA|hA <;> rcases hB with hB|hB|hB <;> rw [hA,hB] at h <;> omega

-- Local parity obstruction: a pair of like unit coefficients is anisotropic at 3.
-- No nonzero primitive integral slope if the remaining coefficient has valuation one.
theorem primitive_val_one (a b c x y z : Int)
    (ha3 : a%3=0) (ha9 : a%9≠0) (hb : b%3≠0) (hbc : b%3=c%3)
    (H : a*x^2+b*y^2+c*z^2=0) : x%3=0 ∧ y%3=0 ∧ z%3=0 := by
  have E := congrArg (fun t : Int => t%3) H
  change (a*x^2+b*y^2+c*z^2)%3=0 at E
  rw [Int.add_emod (a*x^2+b*y^2),Int.add_emod (a*x^2),Int.mul_emod a,ha3] at E
  simp at E
  have H0 : (b*y^2+c*z^2)%3=0 := by
    rw [Int.add_emod]
    omega
  obtain ⟨hy,hz⟩ := norm_zero3 b c y z hb hbc H0
  have ey : y=3*(y/3) := by omega
  have ez : z=3*(z/3) := by omega
  have ea : a=3*(a/3) := by omega
  have hA : (a/3)%3≠0 := by intro h; omega
  have H1 : (a/3)*x^2=3*(-b*(y/3)^2-c*(z/3)^2) := by grind (splits := 0)
  have h0 : ((a/3)*x^2)%3=0 := by rw [H1]; omega
  exact ⟨square_zero3 x (unit_mul_cancel3 _ _ hA h0),hy,hz⟩

-- If the conic is isotropic with first coefficient nonzero, its discriminant
-- cannot be a square when the norm Q has 3-adic valuation one. The following
-- induction proves the norm obstruction over integers, without a valuation API.
theorem odd_norm_no (b c q x y s : Int)
    (hb : b%3≠0) (hbc : b%3=c%3) (hq3 : q%3=0) (hq9 : q%9≠0)
    (H : s^2=b*c*q*(b*x^2+c*y^2)) : x=0 ∧ y=0 := by
  by_cases hz : x=0 ∧ y=0
  · exact hz
  have hq : q=3*(q/3) := by omega
  have hqu : (q/3)%3≠0 := by intro h; omega
  have Hs : s^2%3=0 := by
    rw [H,Int.mul_emod (b*c*q),Int.mul_emod (b*c) q,hq3]
    simp
  have hs : s%3=0 := square_zero3 s Hs
  have es : s=3*(s/3) := by omega
  have H1 : b*c*(q/3)*(b*x^2+c*y^2)=3*(s/3)^2 := by grind (splits := 0)
  have H2 : (b*c*(q/3)*(b*x^2+c*y^2))%3=0 := by rw [H1]; omega
  have H3 : (b*x^2+c*y^2)%3=0 := by
    rw [Int.mul_assoc (b*c) (q/3),Int.mul_assoc b c] at H2
    have H2' := unit_mul_cancel3 b _ hb H2
    have hc : c%3≠0 := by omega
    exact unit_mul_cancel3 (q/3) _ hqu (unit_mul_cancel3 c _ hc H2')
  obtain ⟨hx,hy⟩ := norm_zero3 b c x y hb hbc H3
  have ex : x=3*(x/3) := by omega
  have ey : y=3*(y/3) := by omega
  have H4 : (s/3)^2=b*c*q*(b*(x/3)^2+c*(y/3)^2) := by grind (splits := 0)
  have eX : x.natAbs=3*(x/3).natAbs := by
    have H := congrArg Int.natAbs ex
    simpa [Int.natAbs_mul] using H
  have eY : y.natAbs=3*(y/3).natAbs := by
    have H := congrArg Int.natAbs ey
    simpa [Int.natAbs_mul] using H
  have pos : 0 < x.natAbs+y.natAbs := by omega
  have small : (x/3).natAbs+(y/3).natAbs < x.natAbs+y.natAbs := by omega
  obtain ⟨hX,hY⟩ := odd_norm_no b c q (x/3) (y/3) (s/3) hb hbc hq3 hq9 H4
  omega
termination_by x.natAbs+y.natAbs

theorem conic_square_no_odd_Q (a b c q x y z s : Int)
    (ha : a≠0) (hb : b%3≠0) (hbc : b%3=c%3)
    (hq3 : q%3=0) (hq9 : q%9≠0)
    (H : a*x^2+b*y^2+c*z^2=0)
    (hs : s^2= -(a*b*c*q)) : x=0 ∧ y=0 ∧ z=0 := by
  have HH : (s*x)^2=b*c*q*(b*y^2+c*z^2) := by grind (splits := 0)
  obtain ⟨hy,hz⟩ := odd_norm_no b c q y z (s*x) hb hbc hq3 hq9 HH
  rw [hy,hz] at H
  simp at H
  have hX2 : x^2=0 := (Int.mul_eq_zero.mp H).resolve_left ha
  have hx : x=0 := by
    by_cases h : x=0
    · exact h
    · exact False.elim (Int.pow_ne_zero h hX2)
  exact ⟨hx,hy,hz⟩

-- The purely integral Taylor contradiction. Values at t and t+3k, with
-- k a unit mod 3, are related by first derivatives and integer remainders.
theorem mod27_add {a b c d : Int} (h : a%27=c%27) (j : b%27=d%27) : (a+b)%27=(c+d)%27 := by
  rw [Int.add_emod a b,Int.add_emod c d,h,j]

theorem derivative_step (a b c da db dc za zb zc k alpha n q q' : Int)
    (ha : a%9=0) (ha' : (a+3*k*da+9*za)%9=0)
    (hb : b%3≠0) (hc : c%3≠0)
    (hk : k%3≠0) (hd : (da+db+dc)%3=0)
    (hq : q%9=0) (hq' : q'%9=0)
    (hN : 4*n=a^3+b^3+c^3+3*q)
    (hN' : 4*(n+9*k*alpha)=(a+3*k*da+9*za)^3+(b+3*k*db+9*zb)^3+(c+3*k*dc+9*zc)^3+3*q') : alpha%3=0 := by
  rw [Int.mul_assoc 3 k da] at ha'
  have Hda : (k*da)%3=0 := by omega
  have hda : da%3=0 := unit_mul_cancel3 k da hk Hda
  have hds : (db+dc)%3=0 := by omega
  have H := mod27_add (mod27_add (mod27_add (cube_change27 a da k za) (cube_change27 b db k zb)) (cube_change27 c dc k zc)) (rfl : (3*q')%27=(3*q')%27)
  rw [← hN'] at H
  have hW : (a^2*da+b^2*db+c^2*dc)%3=0 := by
    have ha3 : a%3=0 := by omega
    have ha2 : a^2%3=0 := by rw [Int.pow_succ,Int.pow_one,Int.mul_emod,ha3]; simp
    rw [Int.add_emod,Int.add_emod (a^2*da),Int.mul_emod (a^2),ha2,weighted3 b db hb,weighted3 c dc hc]
    simp only [Int.zero_mul,Int.zero_emod,Int.zero_add]
    omega
  have HH : a^3+9*k*a^2*da+(b^3+9*k*b^2*db)+(c^3+9*k*c^2*dc)+3*q' = 4*n+9*(k*(a^2*da+b^2*db+c^2*dc))+3*(q'-q) := by
    have E : a^3+9*k*a^2*da+(b^3+9*k*b^2*db)+(c^3+9*k*c^2*dc)+3*q' = (a^3+b^3+c^3+3*q)+9*(k*(a^2*da+b^2*db+c^2*dc))+3*(q'-q) := by
      clear H hN hN' ha ha' hb hc hk hd hq hq' Hda hda hds hW
      grind (splits := 0)
    rw [E,← hN]
  rw [HH] at H
  have Hk : (k*(a^2*da+b^2*db+c^2*dc))%3=0 := by rw [Int.mul_emod,hW]; simp
  have Halpha : (k*alpha)%3=0 := by
    rw [Int.mul_assoc 9 k alpha] at H
    omega
  exact unit_mul_cancel3 k alpha hk Halpha

#print axioms taylor
#print axioms cube_change27
#print axioms norm_zero3
#print axioms primitive_val_one
#print axioms odd_norm_no
#print axioms conic_square_no_odd_Q
#print axioms derivative_step
end PolynomialPair15
