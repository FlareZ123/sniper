import Std
namespace ResolventPlateau10

theorem sq_nonneg (x : Rat) : 0<=x*x := by
  by_cases h : 0<=x
  · exact Rat.mul_nonneg h h
  · have hn : 0<=-x := by grind
    have := Rat.mul_nonneg hn hn
    grind

-- A sum-of-squares Hessian lower bound: cross term controlled by q''.
theorem cross_square (b h x y : Rat) :
    b*b*y*y-8*b*h*x*y+16*h*h*x*x=(b*y-4*h*x)^2 := by grind

theorem hessian_cross_bound (b h q g Q2 : Rat)
    (hq : 0<=q) (hQ2 : 0<=Q2) (hc : g*g<=4*q*Q2) :
    -16*q*h*h<=4*b*h*g+b*b*Q2 := by
  by_cases hz : Q2=0
  · subst Q2
    simp at hc
    have hg : g=0 := by
      by_cases hg0 : g=0
      · exact hg0
      · by_cases hp : 0<g
        · have := Rat.mul_pos hp hp
          grind
        · have hn : 0 < -g := by grind
          have := Rat.mul_pos hn hn
          grind
    subst g
    have hh := sq_nonneg h
    have := Rat.mul_nonneg hq hh
    grind
  · have hpos : 0<Q2 := by grind
    have hs := sq_nonneg (b*Q2+2*h*g)
    have hh := sq_nonneg h
    have hm := Rat.mul_nonneg hh (show 0<=4*q*Q2-g*g by grind)
    have ht : 0<=(4*b*h*g+b*b*Q2+16*q*h*h)*Q2 := by grind
    by_cases hgoal : -16*q*h*h<=4*b*h*g+b*b*Q2
    · exact hgoal
    · have hn' : 0< -(4*b*h*g+b*b*Q2+16*q*h*h) := by grind
      have := Rat.mul_pos hn' hpos
      grind

theorem hessian_bound (b h q g R2 Q2 : Rat)
    (hb : -1/3<=b) (hq : 0<=q) (hq1 : q<=1)
    (hR2 : 0<=R2) (hQ2 : 0<=Q2)
    (hh : h*h<=(2/3)*R2) (hc : g*g<=4*q*Q2) :
    (3/8)*R2 <= (1+b*q/8)*R2 + q*h*h/8 + b*h*g/4 + b*b*Q2/16 := by
  have hcross := hessian_cross_bound b h q g Q2 hq hQ2 hc
  have h1 := Rat.mul_nonneg (show 0<=b+1/3 by grind) hq
  have h2 := Rat.mul_nonneg (show 0<=1-q by grind) (show (0:Rat)<=1/3 by decide +kernel)
  have h3 := Rat.mul_nonneg (show 0<=b*q+1/3 by grind) hR2
  have h4 := Rat.mul_nonneg (show 0<=1-q by grind) (sq_nonneg h)
  grind

theorem resolvent_score_gap (a a' p p' q q' : Rat)
    (ha : a'<=a) (hp : -(a-a')/24<=p-p')
    (hq : 0<=q') (hq1 : q'<=1) :
    (23/24)*(a-a')+p*(q-q') <= (a+p*q)-(a'+p'*q') := by
  have h1 := Rat.mul_nonneg (show 0<=p-p'+(a-a')/24 by grind) hq
  have h2 := Rat.mul_nonneg (show 0<=(a-a')/24 by grind) (show 0<=1-q' by grind)
  grind

theorem penalty_lipschitz (r s c : Rat)
    (hr0 : 1<=r) (hr1 : r<=4/3) (hs0 : 1<=s) (hs1 : s<=4/3)
    (hc0 : 1<=c) (hc1 : c<=4/3) (hsr : s<=r) :
    - (r-s)/24 <= ((r-c)^2-(s-c)^2)/16 ∧
    ((r-c)^2-(s-c)^2)/16 <= (r-s)/24 := by
  have h1 := Rat.mul_nonneg (show 0<=r-s by grind) (show 0<=r+s-2*c+2/3 by grind)
  have h2 := Rat.mul_nonneg (show 0<=r-s by grind) (show 0<=2/3-(r+s-2*c) by grind)
  grind

theorem cut_lip_constant : (4:Rat)/9+(1/24)*(4/9)+4/144<1 := by decide +kernel

theorem neighborhood_hessian_bound (b h q g R2 Q2 : Rat)
    (hb : -1<=b) (hq : 0<=q) (hq1 : q<=16)
    (hR2 : 0<=R2) (hQ2 : 0<=Q2)
    (hh : h*h<=R2) (hc : g*g<=4*q*Q2) :
    R2/2 <= (1+b*q/256)*R2 + q*h*h/256 + b*h*g/128 + b*b*Q2/512 := by
  have hcross := hessian_cross_bound b h q g Q2 hq hQ2 hc
  have h1 := Rat.mul_nonneg (show 0<=b+1 by grind) hq
  have h2 := Rat.mul_nonneg (show 0<=16-q by grind) hR2
  have h3 := Rat.mul_nonneg (show 0<=b*q+16 by grind) hR2
  have h4 := Rat.mul_nonneg (show 0<=16-q by grind) (sq_nonneg h)
  grind

theorem small_penalty_bound (r s c : Rat)
    (hr0 : 1<=r) (hr1 : r<=4/3) (hs0 : 1<=s) (hs1 : s<=4/3)
    (hc0 : 1<=c) (hc1 : c<=4/3) (hsr : s<=r) :
    -(r-s)/768 <= ((r-c)^2-(s-c)^2)/512 ∧
    ((r-c)^2-(s-c)^2)/512 <= (r-s)/768 := by
  have h := penalty_lipschitz r s c hr0 hr1 hs0 hs1 hc0 hc1 hsr
  grind

#print axioms neighborhood_hessian_bound
#print axioms small_penalty_bound
#print axioms sq_nonneg
#print axioms cross_square
#print axioms hessian_cross_bound
#print axioms hessian_bound
#print axioms resolvent_score_gap
#print axioms penalty_lipschitz
#print axioms cut_lip_constant
end ResolventPlateau10
