import Std

set_option warningAsError true
set_option maxHeartbeats 800000

namespace Heart62

def heart (x y : Nat) : Nat := x*y % (x+y)

theorem square_remainder (x y : Nat) :
    ∃ k : Int, 4*(heart x y : Int)+((y:Int)-(x:Int))^2 = k*((x:Int)+(y:Int)) := by
  have h := Nat.mod_add_div (x*y) (x+y)
  change heart x y + (x+y)*(x*y/(x+y)) = x*y at h
  have H : (heart x y : Int) + ((x:Int)+(y:Int))*(x*y/(x+y):Nat) = (x:Int)*(y:Int) := by exact_mod_cast h
  refine ⟨(x:Int)+(y:Int)-4*(x*y/(x+y):Nat), ?_⟩
  grind

theorem saturated_support_gap (p a b d r g a1 b1 g1 a2 b2 : Nat)
    (hp : 1<p) (hs : p ∣ a+b) (hd : p ∣ d)
    (hr : r = (d*a*b)%(a+b))
    (hg : Nat.Coprime p g) (hg1 : Nat.Coprime p g1)
    (_hb : b = g*a1) (hr1 : r = g*b1) (hb1 : b1 = g1*a2)
    (hc1 : Nat.Coprime a1 b1) (hc2 : Nat.Coprime a2 b2) :
    ¬ p∣a1+b1 ∧ ¬ p∣a2+b2 := by
  have hpr : p∣r := by
    rw [hr, Nat.dvd_mod_iff hs]
    exact Nat.dvd_mul_right_of_dvd (Nat.dvd_mul_right_of_dvd hd _) _
  rw [hr1] at hpr
  have hb' : p∣b1 := hg.dvd_of_dvd_mul_left hpr
  have ha' : p∣a2 := hg1.dvd_of_dvd_mul_left (hb1 ▸ hb')
  constructor
  · intro hh
    have ha1 : p∣a1 := (Nat.dvd_add_iff_left hb').mpr hh
    have one := Nat.gcd_eq_one_iff.mp hc1 p ha1 hb'
    omega
  · intro hh
    have hb2 : p∣b2 := (Nat.dvd_add_iff_right ha').mpr hh
    have one := Nat.gcd_eq_one_iff.mp hc2 p ha' hb2
    omega

theorem heart_congruence {p x y : Nat} (h : p∣x+y) :
    (p:Int) ∣ (x:Int)*y-(heart x y:Int) := by
  have h1 := Int.dvd_self_sub_emod (x:=(x:Int)*y) (m:=(x+y:Nat))
  have he : ((x:Int)*y)%((x+y:Nat):Int) = (heart x y:Int) := by simp [heart]
  rw [he] at h1
  exact Int.dvd_trans (Int.natCast_dvd_natCast.mpr h) h1

theorem unit_odd_support_gap (p x y z w : Nat)
    (hp : 2<p) (hy : 0<y) (hc : Nat.Coprime p y)
    (hxy : p∣x+y) (hyz : p∣y+z) (hzw : p∣z+w)
    (hz : z=heart x y) (hw : w=heart y z) : False := by
  have h1 := heart_congruence hxy
  have h2 := heart_congruence hyz
  rw [←hz] at h1
  rw [←hw] at h2
  have hxyI : (p:Int)∣(x:Int)+y := by exact_mod_cast hxy
  have hyzI : (p:Int)∣(y:Int)+z := by exact_mod_cast hyz
  have hzwI : (p:Int)∣(z:Int)+w := by exact_mod_cast hzw
  have h3 := Int.dvd_sub (Int.dvd_mul_of_dvd_left (c:=(y:Int)) hxyI) (Int.dvd_add h1 hyzI)
  have h4 : (p:Int)∣(y:Int)*((y:Int)-1) := by
    have E : ((x:Int)+y)*y - ((x:Int)*y-z+((y:Int)+z)) = (y:Int)*((y:Int)-1) := by grind
    rwa [E] at h3
  have h5 : p∣y*(y-1) := by
    have H : ((y*(y-1):Nat):Int)=(y:Int)*((y:Int)-1) := by rw [Int.natCast_mul, Int.ofNat_sub (by omega : 1≤y)]; simp
    rw [←H] at h4
    exact Int.natCast_dvd_natCast.mp h4
  have h6 := hc.dvd_of_dvd_mul_left h5
  have h7 : (p:Int)∣(y:Int)-1 := by
    have H := Int.natCast_dvd_natCast.mpr h6
    rwa [Int.ofNat_sub (by omega : 1≤y)] at H
  have hz1 : (p:Int)∣(z:Int)+1 := by
    have H := Int.dvd_sub hyzI h7
    have E : ((y:Int)+z) - ((y:Int)-1) = (z:Int)+1 := by omega
    rwa [E] at H
  have h8 : (p:Int)∣(z:Int)-(w:Int) := by
    have H := Int.dvd_sub h2 (Int.dvd_mul_of_dvd_left (c:=(z:Int)) h7)
    have E : (y:Int)*z-w - ((y:Int)-1)*z = (z:Int)-w := by grind
    rwa [E] at H
  have h9 : (p:Int)∣(2:Int) := by
    have H := Int.dvd_sub (Int.dvd_mul_of_dvd_left (c:=2) hz1) (Int.dvd_add h8 hzwI)
    have E : ((z:Int)+1)*2 - (((z:Int)-w)+((z:Int)+w))=2 := by omega
    rwa [E] at H
  have h10 : p∣2 := Int.natCast_dvd_natCast.mp h9
  have := Nat.le_of_dvd (by decide : 0<2) h10
  omega

theorem two_saturated_cover_impossible (a b c d e f : Nat)
    (h1 : a+b+c≤1) (h2 : d+e+f≤1)
    (h3 : 1≤a+d) (h4 : 1≤b+e) (h5 : 1≤c+f) : False := by omega

theorem mixed_cover_forces_equalities (a b c d e f : Nat)
    (h1 : a+b+c≤2) (h2 : d+e+f≤1)
    (h3 : 1≤a+d) (h4 : 1≤b+e) (h5 : 1≤c+f) :
    a+b+c=2 ∧ d+e+f=1 ∧ a+d=1 ∧ b+e=1 ∧ c+f=1 := by omega

theorem quadratic_linear_coeff (A B b bn c m : Int)
    (_hm : b*b=2*A*m)
    (h : 4*(B+b+bn)+2*b*c=(2+m)*(2*B+b)) :
    2*b*c=m*(2*B+b)-2*b-4*bn := by grind

theorem quadratic_const_coeff (C c cn m : Int)
    (h : 4*(C+c+cn)+c*c=(2+m)*(2*C+c)) :
    2*m*C=c*c+(2-m)*c+4*cn := by grind

theorem scaled_phase_divisibility (x h j k B : Int)
    (he : x*x*B=x*x*(-k*k*x*x+2*k*h*h+8*k*h+4*k)+4*(h*h-4*j-5)) :
    x*x ∣ 4*(h*h-4*j-5) := by
  refine ⟨B-(-k*k*x*x+2*k*h*h+8*k*h+4*k), ?_⟩
  grind

theorem large_slope_forces_odd_ratio (x h j : Int)
    (hx : 4∣x) (hd : x*x∣4*(h*h-4*j-5)) : ¬ 2∣h := by
  intro he
  obtain ⟨a,ha⟩ := hx
  obtain ⟨b,hb⟩ := he
  obtain ⟨c,hc⟩ := hd
  have H : 4*(h*h-4*j-5)=16*(a*a*c) := by grind
  have E : 4∣h*h-4*j-5 := by
    refine ⟨a*a*c, ?_⟩
    omega
  have H2 : h*h-4*j-5=4*(b*b-j-2)+3 := by grind
  obtain ⟨t,ht⟩ := E
  omega

theorem high_slope_forces_second_half (x h j : Int)
    (hx : 8∣x) (hh : h=1 ∨ h= -1)
    (hd : x*x∣4*(h*h-4*j-5))
    (hj : 2∣j ∨ j=1 ∨ j= -1) : j= -1 := by
  obtain ⟨a,ha⟩ := hx
  obtain ⟨b,hb⟩ := hd
  have H : 4*(h*h-4*j-5)=64*(a*a*b) := by grind
  have hhs : h*h=1 := by rcases hh with hh|hh <;> simp [hh]
  have H2 : -1-j=4*(a*a*b) := by rw [hhs] at H; omega
  rcases hj with hj|hj|hj
  · obtain ⟨c,hc⟩ := hj; omega
  · omega
  · exact hj

theorem constant_amplitude_impossible (k h j l : Int)
    (hk : 0<k) (hh : h=2 ∨ h= -2) (hj : j=2 ∨ j= -2)
    (hl : l=2 ∨ l= -2)
    (he : 2*k*h*h+4*(h*h-4*j-5)=2*k*(j+2)*(j+2)+4*(j*j-4*l-5)) : False := by
  rcases hh with hh|hh <;> rcases hj with hj|hj <;> rcases hl with hl|hl <;> simp [hh,hj,hl] at he <;> omega

theorem consistency_clearing (x y h j l k BX BY : Int)
    (hx : x*x*BX=x*x*(-k*k*x*x+2*k*h*h+8*k*h+4*k)+4*(h*h-4*j-5))
    (hy : y*y*BY=y*y*(-k*k*y*y+2*k*j*j+8*k*j+4*k)+4*(j*j-4*l-5))
    (hd : BY-BX= -8*k*(1+h)) :
    k*k*(y*y-x*x)*x*x*y*y+2*k*h*h*x*x*y*y+4*(h*h-4*j-5)*y*y =
    2*k*(j+2)*(j+2)*x*x*y*y+4*(j*j-4*l-5)*x*x := by
  have H1 := congrArg (fun z : Int => z*(y*y)) hx
  have H2 := congrArg (fun z : Int => z*(x*x)) hy
  have H3 := congrArg (fun z : Int => z*(x*x*y*y)) hd
  grind

#print axioms square_remainder
#print axioms saturated_support_gap
#print axioms unit_odd_support_gap
#print axioms two_saturated_cover_impossible
#print axioms mixed_cover_forces_equalities
#print axioms quadratic_linear_coeff
#print axioms quadratic_const_coeff
#print axioms scaled_phase_divisibility
#print axioms large_slope_forces_odd_ratio
#print axioms high_slope_forces_second_half
#print axioms constant_amplitude_impossible
#print axioms consistency_clearing

end Heart62
