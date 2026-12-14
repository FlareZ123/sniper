import Lean
import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace HexLeakPhase63

def area (a b c d e f : Int) :=
  a*b+a*c-a*e-a*f+b*c+b*d-b*f+c*d+c*e+d*e+d*f+e*f

-- At a hexagon with three alternating clip sides, closure forces the
-- opposite nonclip-minus-clip discrepancies to be equal.
theorem threeclip_closure (s0 t1 s2 t0 s1 t2 : Int)
    (h1 : s0-s2-t0+t2=0) (h2 : t1+s2-s1-t2=0) :
    s0-t0=s1-t1 ∧ s1-t1=s2-t2 := by omega

theorem threeclip_area (a b c l : Int) :
    area (a+l) b (c+l) a (b+l) c = (l+a+b+c)^2-a^2-b^2-c^2 := by
  simp [area]; grind

-- The midpoint hexagon has four short sides, two nonclip face sides.
-- Its closure is equivalent to equality of endpoint short-side sums
-- and a common alternating opposite-side difference.
theorem edge_closure (a b c d s t : Int)
    (h1 : c-t-b+s=0) (h2 : d+t-a-s=0) :
    a+b=c+d ∧ b-c=s-t ∧ d-a=s-t := by omega

theorem edge_area (a b c d s t : Int)
    (h1 : c-t-b+s=0) (h2 : d+t-a-s=0) :
    2*area c d t b a s = (b+c)*(a+d)+(s+t)*(a+b+c+d)-(s-t)^2 := by
  have h3 : c=b-s+t := by omega
  have h4 : d=a+s-t := by omega
  rw [h3,h4]; simp [area]; grind

theorem sq_mod4 (x : Int) : x*x%4 = if x%2=0 then 0 else 1 := by
  let q := x/2
  by_cases h : x%2=0
  · have hx : x=2*q := by omega
    have he : x*x=4*(q*q) := by grind
    rw [he,ite_eq_left h]; omega
  · have hx : x=2*q+1 := by omega
    have he : x*x=4*(q*q+q)+1 := by grind
    rw [he,ite_eq_right h]; omega

theorem pent_clip_parity (A x y t : Int) (h : A=2*x*y-t*t) : A%2=t%2 := by
  have ht := sq_mod4 t
  by_cases ht0 : t%2=0
  · rw [ite_eq_left ht0] at ht
    have he : t*t=4*(t*t/4) := by omega
    have ha : A=2*(x*y-2*(t*t/4)) := by grind
    omega
  · rw [ite_eq_right ht0] at ht
    have he : t*t=4*(t*t/4)+1 := by omega
    have ha : A=2*(x*y-2*(t*t/4))-1 := by grind
    omega

theorem odd_pent_radials (A x y t : Int) (hA : A%4=1)
    (h : A=2*x*y-t*t) : x%2=1 ∧ y%2=1 ∧ t%2=1 := by
  have htp := pent_clip_parity A x y t h
  have ht : t%2=1 := by omega
  have hs := sq_mod4 t
  have hn : t%2≠0 := by omega
  rw [ite_eq_right hn] at hs
  have h' : A=2*(x*y)-t*t := by grind
  have hp : (x*y)%2=1 := by omega
  have hm := Int.mul_emod x y 2
  have hx : x%2=0 ∨ x%2=1 := by omega
  have hy : y%2=0 ∨ y%2=1 := by omega
  rcases hx with hx|hx <;> rcases hy with hy|hy <;> simp [hx,hy] at hm <;> omega

-- If the H3 tile and its three pentagons have common area A,
-- the square relation excludes A=2 or 3 mod 4; for A=1 mod 4
-- all the H3 nonclip sides are even.
theorem face_parity (A t0 t1 t2 q : Int)
    (hp0 : t0%2=A%2) (hp1 : t1%2=A%2) (hp2 : t2%2=A%2)
    (h : q*q=A+t0*t0+t1*t1+t2*t2) :
    A%4=0 ∨ (A%4=1 ∧ q%2=0) := by
  have hs0 := sq_mod4 t0
  have hs1 := sq_mod4 t1
  have hs2 := sq_mod4 t2
  have hq := sq_mod4 q
  by_cases ha : A%2=0
  · have h0 : t0%2=0 := by omega
    have h1 : t1%2=0 := by omega
    have h2 : t2%2=0 := by omega
    simp [h0] at hs0; simp [h1] at hs1; simp [h2] at hs2
    by_cases hqq : q%2=0 <;> simp [hqq] at hq <;> omega
  · have h0 : t0%2≠0 := by omega
    have h1 : t1%2≠0 := by omega
    have h2 : t2%2≠0 := by omega
    simp [h0] at hs0; simp [h1] at hs1; simp [h2] at hs2
    by_cases hqq : q%2=0 <;> simp [hqq] at hq <;> omega

theorem all_even_area (a b c d e f : Int)
    (ha : a%2=0) (hb : b%2=0) (hc : c%2=0)
    (hd : d%2=0) (he : e%2=0) (hf : f%2=0) :
    area a b c d e f %4=0 := by
  have h1 : a=2*(a/2) := by omega
  have h2 : b=2*(b/2) := by omega
  have h3 : c=2*(c/2) := by omega
  have h4 : d=2*(d/2) := by omega
  have h5 : e=2*(e/2) := by omega
  have h6 : f=2*(f/2) := by omega
  have hh : area a b c d e f=4*area (a/2) (b/2) (c/2) (d/2) (e/2) (f/2) := by
    simp [area]; grind
  rw [hh]; omega

#print axioms threeclip_closure
#print axioms threeclip_area
#print axioms edge_closure
#print axioms edge_area
#print axioms pent_clip_parity
#print axioms odd_pent_radials
#print axioms face_parity
#print axioms all_even_area
end HexLeakPhase63
