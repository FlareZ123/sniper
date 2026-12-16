import Std
namespace Phase11MinimumCore33

theorem diagonal_first (E x y m : Int) (hE : E≤846)
    (hx : 0≤x ∧ x≤E) (hy : 0≤y ∧ y≤E)
    (h : 2307*(x+1)+130*(y+1)=4224*m) :
    (E=845 ∨ E=846) ∧ ((x=843 ∧ y=845) ∨ (x=845 ∧ y=842)) := by
  let X := (x+1)/2
  have hX : x+1=2*X := by dsimp [X]; omega
  have H : 2307*X+65*(y+1)=2112*m := by omega
  have H' : 3*X+(y+1)=2112*(65*m-71*X-2*(y+1)) := by
    clear h
    omega
  clear h H
  have hh : 3*X+(y+1)=2112 := by omega
  clear H'
  omega

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem diagonal_last : ∀ (e y : Fin 2) (z : Fin 847),
    (2437*(z.val:Int)-2307*(845+(e.val:Int))-(130*(842+3*(y.val:Int))+2307))%4224=0 →
      e.val=1 ∧ y.val=0 ∧ z.val=845 := by decide

theorem ordinary_slack_impossible (x y m : Int) (hx : 0≤x) (hy : 0≤y)
    (hs : x+y≤845) (h : 130*x-2307*y=1943+4224*m) : False := by
  let j := y/2
  have hj : y=2*j+1 := by dsimp [j]; omega
  have H : 65*x-2307*j-2125=2112*m := by omega
  have H' : x-3*j-845=2112*(65*m-2*x+71*j+65) := by omega
  omega

theorem early_impossible (k s0 t0 s1 t1 s2 t2 q0 r0 r1 r2 : Int)
    (hk : k≤173) (h0 : 0≤s0 ∧ 0≤t0 ∧ s0+t0≤k)
    (h1 : 0≤s1 ∧ 0≤t1 ∧ s1+t1≤k)
    (h2 : 0≤s2 ∧ 0≤t2 ∧ s2+t2≤k)
    (hr : 0≤r0 ∧ 0≤r1 ∧ 0≤r2 ∧ s0+t0+r0≤k)
    (hm0 : 11*s0+12*t0-(11*s1+12*t1)=2073+4224*q0)
    (hm2 : (11*s2+12*t2-(11*s1+12*t1))%4224=2047)
    (hcoord : 2761*s0+324*t0+4224*r0+1=2761*s2+324*t2+4224*r2-1) : False := by
  have hn0 : 11*s0+12*t0-(11*s1+12*t1)=2073 := by omega
  have hn1 : s1=0 ∧ t1=0 := by omega
  have hst0 : s0=3 ∧ t0=170 := by omega
  have hn2 : 11*s2+12*t2=2047 := by omega
  omega

theorem invariant (s t p q : Int) :
  130*(33*s+2340*t+4224*p)-2307*(1430*s+1560*t+4224*q) =
  4224*(-780*(s+t)+130*p-2307*q) := by omega

theorem third (s t r : Int) :
  2761*s+324*t+4224*r=1787*(11*s+12*t)+4224*(r-4*s-5*t) := by omega

theorem inverse_third : (1787:Nat)*2099=4224*888+1 := by decide

abbrev E := Int × Int × Int
def inPower (a : E) (k : Int) : Prop :=
  ∃ s t p q r : Int, 0≤s ∧ 0≤t ∧ 0≤p ∧ 0≤q ∧ 0≤r ∧ s+t+p+q+r=k ∧
  33*s+2340*t+4224*p≤a.1 ∧ 1430*s+1560*t+4224*q≤a.2.1 ∧ 2761*s+324*t+4224*r≤a.2.2

def ray (m : Int) : E := (397898+4224*m,270335,67588)

theorem ray_nonmember (m : Int) (_hm : 0≤m) : ¬ inPower (ray m) (174+m) := by
  intro h
  rcases h with ⟨s,t,p,q,r,hs,ht,hp,hq,hr,hlen,hx,hy,hz⟩
  change 33*s+2340*t+4224*p≤397898+4224*m at hx
  change 1430*s+1560*t+4224*q≤270335 at hy
  change 2761*s+324*t+4224*r≤67588 at hz
  let x := 397898+4224*m-(33*s+2340*t+4224*p)
  let y := 270335-(1430*s+1560*t+4224*q)
  have hxx : 0≤x := by dsimp [x]; omega
  have hyy : 0≤y := by dsimp [y]; omega
  have hsum : x+y≤845 := by dsimp [x,y]; omega
  have H : 130*x-2307*y=1943+4224*(130*m-135402+780*(s+t)-130*p+2307*q) := by
    dsimp [x,y]
    omega
  exact ordinary_slack_impossible x y _ hxx hyy hsum H

theorem hit_x (m : Int) (hm : 0≤m) : inPower (397899+4224*m,270335,67588) (174+m) := by
  refine ⟨3,170,m,0,1,by omega,by omega,hm,by omega,by omega,by omega,?_,?_,?_⟩ <;> simp <;> omega
theorem hit_y (m : Int) (hm : 0≤m) : inPower (397898+4224*m,270336,67588) (174+m) := by
  refine ⟨0,0,94+m,64,16,by omega,by omega,by omega,by omega,by omega,by omega,?_,?_,?_⟩ <;> simp <;> omega
theorem hit_z (m : Int) (hm : 0≤m) : inPower (397898+4224*m,270335,67589) (174+m) := by
  refine ⟨5,166,2+m,1,0,by omega,by omega,by omega,by omega,by omega,by omega,?_,?_,?_⟩ <;> simp <;> omega
theorem ray_defect (m : Int) : (ray m).1+(ray m).2.1+(ray m).2.2-4224*(174+m)+1=846 := by
  simp [ray]; omega

def ray852 (m : Int) : E := (21125+4224*m,17743,12671)
set_option maxRecDepth 10000 in
theorem ray852_table : ∀ (s : Fin 5) (t : Fin 12),
    1430*(s.val:Int)+1560*(t.val:Int)≤17743 →
    2761*(s.val:Int)+324*(t.val:Int)≤12671 →
    (s.val:Int)+(t.val:Int)+(21125-33*(s.val:Int)-2340*(t.val:Int))/4224+
      (17743-1430*(s.val:Int)-1560*(t.val:Int))/4224+
      (12671-2761*(s.val:Int)-324*(t.val:Int))/4224≤11 := by decide

theorem ray852_nonmember (m : Int) (_hm : 0≤m) : ¬inPower (ray852 m) (12+m) := by
  intro h
  rcases h with ⟨s,t,p,q,r,hs,ht,hp,hq,hr,hlen,hx,hy,hz⟩
  change 33*s+2340*t+4224*p≤21125+4224*m at hx
  change 1430*s+1560*t+4224*q≤17743 at hy
  change 2761*s+324*t+4224*r≤12671 at hz
  let S : Fin 5 := ⟨s.toNat,(Int.toNat_lt hs).2 (by omega)⟩
  let T : Fin 12 := ⟨t.toNat,(Int.toNat_lt ht).2 (by omega)⟩
  have se : (S.val:Int)=s := Int.toNat_of_nonneg hs
  have te : (T.val:Int)=t := Int.toNat_of_nonneg ht
  have H := ray852_table S T
  rw [se,te] at H
  have H' := H (by omega) (by omega)
  have hp' : p-m ≤ (21125-33*s-2340*t)/4224 :=
    (Int.le_ediv_iff_mul_le (by decide : (0:Int)<4224)).2 (by omega)
  have hq' : q ≤ (17743-1430*s-1560*t)/4224 :=
    (Int.le_ediv_iff_mul_le (by decide : (0:Int)<4224)).2 (by omega)
  have hr' : r ≤ (12671-2761*s-324*t)/4224 :=
    (Int.le_ediv_iff_mul_le (by decide : (0:Int)<4224)).2 (by omega)
  omega

theorem ray852_x (m : Int) (hm : 0≤m) : inPower (21126+4224*m,17743,12671) (12+m) := by
  refine ⟨2,9,m,0,1,by omega,by omega,hm,by omega,by omega,by omega,?_,?_,?_⟩ <;> simp <;> omega
theorem ray852_y (m : Int) (hm : 0≤m) : inPower (21125+4224*m,17744,12671) (12+m) := by
  refine ⟨4,5,2+m,1,0,by omega,by omega,by omega,by omega,by omega,by omega,?_,?_,?_⟩ <;> simp <;> omega
theorem ray852_z (m : Int) (hm : 0≤m) : inPower (21125+4224*m,17743,12672) (12+m) := by
  refine ⟨0,0,5+m,4,3,by omega,by omega,by omega,by omega,by omega,by omega,?_,?_,?_⟩ <;> simp <;> omega
theorem ray852_defect (m : Int) : (ray852 m).1+(ray852 m).2.1+(ray852 m).2.2-4224*(12+m)+1=852 := by
  simp [ray852]; omega

end Phase11MinimumCore33

#print axioms Phase11MinimumCore33.diagonal_first
#print axioms Phase11MinimumCore33.diagonal_last
#print axioms Phase11MinimumCore33.ordinary_slack_impossible
#print axioms Phase11MinimumCore33.early_impossible
#print axioms Phase11MinimumCore33.invariant
#print axioms Phase11MinimumCore33.third
#print axioms Phase11MinimumCore33.inverse_third
#print axioms Phase11MinimumCore33.ray_nonmember
#print axioms Phase11MinimumCore33.hit_x
#print axioms Phase11MinimumCore33.hit_y
#print axioms Phase11MinimumCore33.hit_z
#print axioms Phase11MinimumCore33.ray_defect
#print axioms Phase11MinimumCore33.ray852_nonmember
#print axioms Phase11MinimumCore33.ray852_x
#print axioms Phase11MinimumCore33.ray852_y
#print axioms Phase11MinimumCore33.ray852_z
#print axioms Phase11MinimumCore33.ray852_defect
