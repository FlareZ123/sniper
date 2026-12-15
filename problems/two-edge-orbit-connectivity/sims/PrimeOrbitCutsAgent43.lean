import Std
namespace OrbitPrimeCases43
set_option maxRecDepth 100000

def Allowed (r s b : Nat) : Prop := 1 <= b /\ b <= s /\ r / Nat.gcd r b <= s - 1
instance (r s b : Nat) : Decidable (Allowed r s b) := by
  unfold Allowed
  infer_instance

def NoOrbitCase (r0 n : Nat) : Prop :=
  forall i : Fin n, forall b : Fin (5 + 6 * i.val),
    decide (Allowed (r0 - 4*i.val) (4+6*i.val) b.val) = false
instance (r0 n : Nat) : Decidable (NoOrbitCase r0 n) := by
  unfold NoOrbitCase
  infer_instance

theorem no_orbits_3049 : NoOrbitCase 1013 11 := by decide
theorem no_orbits_3229 : NoOrbitCase 1073 11 := by decide
theorem no_orbits_3517 : NoOrbitCase 1169 11 := by decide
theorem no_orbits_4441 : NoOrbitCase 1477 13 := by decide
theorem no_orbits_4483 : NoOrbitCase 1491 12 := by decide
theorem no_orbits_5119 : NoOrbitCase 1703 14 := by decide
theorem no_orbits_5209 : NoOrbitCase 1733 13 := by decide
theorem no_orbits_6619 : NoOrbitCase 2203 16 := by decide
theorem no_orbits_7459 : NoOrbitCase 2483 16 := by decide

theorem even_interval_index (a a0 n : Nat) (hlo : a0 <= a)
    (hhi : a <= a0 + 2*(n-1)) (heven : a%2=0) (h0 : a0%2=0) (hn : 0<n) :
    exists i : Fin n, a = a0 + 2*i.val := by
  have hdiff : (a-a0)%2=0 := by omega
  let j := (a-a0)/2
  have hdiv : a-a0 = 2*j := by
    dsimp [j]
    have h := Nat.mod_add_div (a-a0) 2
    omega
  have hlt : a-a0 < n*2 := by omega
  have hjq : (a-a0)/2 < n := (Nat.div_lt_iff_lt_mul (by omega)).2 hlt
  have hj : j < n := by simpa [j] using hjq
  have heq : a = a0 + 2*j := by
    have h := Nat.sub_add_cancel hlo
    rw [hdiv] at h
    omega
  exact ⟨⟨j,hj⟩, by simpa using heq⟩

theorem no_low_candidate_from_orbits
    (p a0 r0 n a r b : Nat)
    (hp0 : p=2*a0+r0) (hs0 : 3*a0-p-1=4) (h0 : a0%2=0)
    (hp : p=2*a+r) (hr : r+1<=a) (heven : a%2=0)
    (hlo : a0<=a) (hhi : a<=a0+2*(n-1))
    (hallowed : Allowed r (3*a-p-1) b)
    (hcase : NoOrbitCase r0 n) (hn : 0<n) : False := by
  obtain ⟨i,hi⟩ := even_interval_index a a0 n hlo hhi heven h0 hn
  have hr' : r = r0 - 4*i.val := by omega
  have hs' : 3*a-p-1 = 4+6*i.val := by omega
  have hb : b < 5+6*i.val := by have := hallowed.2.1; omega
  have hbad := hcase i ⟨b,hb⟩
  have hdec : decide (Allowed (r0-4*i.val) (4+6*i.val) b) = false := by
    simpa only [Bool.not_eq_true] using hbad
  have hnot : ¬ (Allowed (r0-4*i.val) (4+6*i.val) b) := of_decide_eq_false hdec
  exact hnot (by simpa [hr',hs'] using hallowed)

theorem range_3049 (a r : Nat) (hp : 3049=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<2080) : 1018<=a /\ a<=1038 := by omega
theorem range_3229 (a r : Nat) (hp : 3229=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<2200) : 1078<=a /\ a<=1098 := by omega
theorem range_3517 (a r : Nat) (hp : 3517=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<2392) : 1174<=a /\ a<=1194 := by omega
theorem range_4441 (a r : Nat) (hp : 4441=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<3016) : 1482<=a /\ a<=1506 := by omega
theorem range_4483 (a r : Nat) (hp : 4483=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<3040) : 1496<=a /\ a<=1518 := by omega
theorem range_5119 (a r : Nat) (hp : 5119=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<3472) : 1708<=a /\ a<=1734 := by omega
theorem range_5209 (a r : Nat) (hp : 5209=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<3528) : 1738<=a /\ a<=1762 := by omega
theorem range_6619 (a r : Nat) (hp : 6619=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<4480) : 2208<=a /\ a<=2238 := by omega
theorem range_7459 (a r : Nat) (hp : 7459=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<5040) : 2488<=a /\ a<=2518 := by omega

theorem exclude_low_3049 (a r b : Nat) (hp : 3049=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<2080) (h : Allowed r (3*a-3050) b) : False := by
  obtain ⟨hlo,hhi⟩ := range_3049 a r hp hr he hc
  have hhi' : a<=1018+2*(11-1) := by omega
  have hEq : 3*a-3050 = 3*a-3049-1 := by omega
  rw [hEq] at h
  exact no_low_candidate_from_orbits 3049 1018 1013 11 a r b
    (by decide) (by decide) (by decide) hp hr he hlo hhi' h no_orbits_3049 (by decide)
theorem exclude_low_3229 (a r b : Nat) (hp : 3229=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<2200) (h : Allowed r (3*a-3230) b) : False := by
  obtain ⟨hlo,hhi⟩ := range_3229 a r hp hr he hc
  have hhi' : a<=1078+2*(11-1) := by omega
  have hEq : 3*a-3230 = 3*a-3229-1 := by omega
  rw [hEq] at h
  exact no_low_candidate_from_orbits 3229 1078 1073 11 a r b
    (by decide) (by decide) (by decide) hp hr he hlo hhi' h no_orbits_3229 (by decide)
theorem exclude_low_3517 (a r b : Nat) (hp : 3517=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<2392) (h : Allowed r (3*a-3518) b) : False := by
  obtain ⟨hlo,hhi⟩ := range_3517 a r hp hr he hc
  have hhi' : a<=1174+2*(11-1) := by omega
  have hEq : 3*a-3518 = 3*a-3517-1 := by omega
  rw [hEq] at h
  exact no_low_candidate_from_orbits 3517 1174 1169 11 a r b
    (by decide) (by decide) (by decide) hp hr he hlo hhi' h no_orbits_3517 (by decide)
theorem exclude_low_4441 (a r b : Nat) (hp : 4441=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<3016) (h : Allowed r (3*a-4442) b) : False := by
  obtain ⟨hlo,hhi⟩ := range_4441 a r hp hr he hc
  have hhi' : a<=1482+2*(13-1) := by omega
  have hEq : 3*a-4442 = 3*a-4441-1 := by omega
  rw [hEq] at h
  exact no_low_candidate_from_orbits 4441 1482 1477 13 a r b
    (by decide) (by decide) (by decide) hp hr he hlo hhi' h no_orbits_4441 (by decide)
theorem exclude_low_4483 (a r b : Nat) (hp : 4483=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<3040) (h : Allowed r (3*a-4484) b) : False := by
  obtain ⟨hlo,hhi⟩ := range_4483 a r hp hr he hc
  have hhi' : a<=1496+2*(12-1) := by omega
  have hEq : 3*a-4484 = 3*a-4483-1 := by omega
  rw [hEq] at h
  exact no_low_candidate_from_orbits 4483 1496 1491 12 a r b
    (by decide) (by decide) (by decide) hp hr he hlo hhi' h no_orbits_4483 (by decide)
theorem exclude_low_5119 (a r b : Nat) (hp : 5119=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<3472) (h : Allowed r (3*a-5120) b) : False := by
  obtain ⟨hlo,hhi⟩ := range_5119 a r hp hr he hc
  have hhi' : a<=1708+2*(14-1) := by omega
  have hEq : 3*a-5120 = 3*a-5119-1 := by omega
  rw [hEq] at h
  exact no_low_candidate_from_orbits 5119 1708 1703 14 a r b
    (by decide) (by decide) (by decide) hp hr he hlo hhi' h no_orbits_5119 (by decide)
theorem exclude_low_5209 (a r b : Nat) (hp : 5209=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<3528) (h : Allowed r (3*a-5210) b) : False := by
  obtain ⟨hlo,hhi⟩ := range_5209 a r hp hr he hc
  have hhi' : a<=1738+2*(13-1) := by omega
  have hEq : 3*a-5210 = 3*a-5209-1 := by omega
  rw [hEq] at h
  exact no_low_candidate_from_orbits 5209 1738 1733 13 a r b
    (by decide) (by decide) (by decide) hp hr he hlo hhi' h no_orbits_5209 (by decide)
theorem exclude_low_6619 (a r b : Nat) (hp : 6619=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<4480) (h : Allowed r (3*a-6620) b) : False := by
  obtain ⟨hlo,hhi⟩ := range_6619 a r hp hr he hc
  have hhi' : a<=2208+2*(16-1) := by omega
  have hEq : 3*a-6620 = 3*a-6619-1 := by omega
  rw [hEq] at h
  exact no_low_candidate_from_orbits 6619 2208 2203 16 a r b
    (by decide) (by decide) (by decide) hp hr he hlo hhi' h no_orbits_6619 (by decide)
theorem exclude_low_7459 (a r b : Nat) (hp : 7459=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<5040) (h : Allowed r (3*a-7460) b) : False := by
  obtain ⟨hlo,hhi⟩ := range_7459 a r hp hr he hc
  have hhi' : a<=2488+2*(16-1) := by omega
  have hEq : 3*a-7460 = 3*a-7459-1 := by omega
  rw [hEq] at h
  exact no_low_candidate_from_orbits 7459 2488 2483 16 a r b
    (by decide) (by decide) (by decide) hp hr he hlo hhi' h no_orbits_7459 (by decide)

-- Exact trial-division certificates through floor(sqrt(p)).
theorem prime_3049 : forall d : Fin 56, 2<=d.val -> 3049%d.val != 0 := by decide
theorem prime_3229 : forall d : Fin 57, 2<=d.val -> 3229%d.val != 0 := by decide
theorem prime_3517 : forall d : Fin 60, 2<=d.val -> 3517%d.val != 0 := by decide
theorem prime_4441 : forall d : Fin 67, 2<=d.val -> 4441%d.val != 0 := by decide
theorem prime_4483 : forall d : Fin 67, 2<=d.val -> 4483%d.val != 0 := by decide
theorem prime_5119 : forall d : Fin 72, 2<=d.val -> 5119%d.val != 0 := by decide
theorem prime_5209 : forall d : Fin 73, 2<=d.val -> 5209%d.val != 0 := by decide
theorem prime_6619 : forall d : Fin 82, 2<=d.val -> 6619%d.val != 0 := by decide
theorem prime_7459 : forall d : Fin 87, 2<=d.val -> 7459%d.val != 0 := by decide

theorem witness_arithmetic :
  (3*3049-2=(3*20-1)*(3*52-1) /\ 2*(20*52)+(20-1)*(52-1)=3049 /\ 2*(20*52)=2080) /\
  (3*3229-2=(3*22-1)*(3*50-1) /\ 2*(22*50)+(22-1)*(50-1)=3229 /\ 2*(22*50)=2200) /\
  (3*3517-2=(3*26-1)*(3*46-1) /\ 2*(26*46)+(26-1)*(46-1)=3517 /\ 2*(26*46)=2392) /\
  (3*4441-2=(3*26-1)*(3*58-1) /\ 2*(26*58)+(26-1)*(58-1)=4441 /\ 2*(26*58)=3016) /\
  (3*4483-2=(3*38-1)*(3*40-1) /\ 2*(38*40)+(38-1)*(40-1)=4483 /\ 2*(38*40)=3040) /\
  (3*5119-2=(3*28-1)*(3*62-1) /\ 2*(28*62)+(28-1)*(62-1)=5119 /\ 2*(28*62)=3472) /\
  (3*5209-2=(3*42-1)*(3*42-1) /\ 2*(42*42)+(42-1)*(42-1)=5209 /\ 2*(42*42)=3528) /\
  (3*6619-2=(3*32-1)*(3*70-1) /\ 2*(32*70)+(32-1)*(70-1)=6619 /\ 2*(32*70)=4480) /\
  (3*7459-2=(3*42-1)*(3*60-1) /\ 2*(42*60)+(42-1)*(60-1)=7459 /\ 2*(42*60)=5040) := by decide

theorem witness_connectedness :
  2*(20-1)*(52-1)>20*52 /\ (20-2)*(52-2)>0 /\
  2*(22-1)*(50-1)>22*50 /\ (22-2)*(50-2)>0 /\
  2*(26-1)*(46-1)>26*46 /\ (26-2)*(46-2)>0 /\
  2*(26-1)*(58-1)>26*58 /\ (26-2)*(58-2)>0 /\
  2*(38-1)*(40-1)>38*40 /\ (38-2)*(40-2)>0 /\
  2*(28-1)*(62-1)>28*62 /\ (28-2)*(62-2)>0 /\
  2*(42-1)*(42-1)>42*42 /\ (42-2)*(42-2)>0 /\
  2*(32-1)*(70-1)>32*70 /\ (32-2)*(70-2)>0 /\
  2*(42-1)*(60-1)>42*60 /\ (42-2)*(60-2)>0 := by decide

theorem edge_orbit_separation :
  2*(20*52)+(20-2)*(52-2)>2*(20-1)*(52-1) /\
  2*(22*50)+(22-2)*(50-2)>2*(22-1)*(50-1) /\
  2*(26*46)+(26-2)*(46-2)>2*(26-1)*(46-1) /\
  2*(26*58)+(26-2)*(58-2)>2*(26-1)*(58-1) /\
  2*(38*40)+(38-2)*(40-2)>2*(38-1)*(40-1) /\
  2*(28*62)+(28-2)*(62-2)>2*(28-1)*(62-1) /\
  2*(42*42)+(42-2)*(42-2)>2*(42-1)*(42-1) /\
  2*(32*70)+(32-2)*(70-2)>2*(32-1)*(70-1) /\
  2*(42*60)+(42-2)*(60-2)>2*(42-1)*(60-1) := by decide

theorem prime_square_bounds :
  55^2<3049 /\ 3049<56^2 /\ 56^2<3229 /\ 3229<57^2 /\
  59^2<3517 /\ 3517<60^2 /\ 66^2<4441 /\ 4441<67^2 /\
  66^2<4483 /\ 4483<67^2 /\ 71^2<5119 /\ 5119<72^2 /\
  72^2<5209 /\ 5209<73^2 /\ 81^2<6619 /\ 6619<82^2 /\
  86^2<7459 /\ 7459<87^2 := by decide

#print axioms no_orbits_3049
#print axioms range_3049
#print axioms exclude_low_3049
#print axioms prime_3049
#print axioms no_orbits_3229
#print axioms range_3229
#print axioms exclude_low_3229
#print axioms prime_3229
#print axioms no_orbits_3517
#print axioms range_3517
#print axioms exclude_low_3517
#print axioms prime_3517
#print axioms no_orbits_4441
#print axioms range_4441
#print axioms exclude_low_4441
#print axioms prime_4441
#print axioms no_orbits_4483
#print axioms range_4483
#print axioms exclude_low_4483
#print axioms prime_4483
#print axioms no_orbits_5119
#print axioms range_5119
#print axioms exclude_low_5119
#print axioms prime_5119
#print axioms no_orbits_5209
#print axioms range_5209
#print axioms exclude_low_5209
#print axioms prime_5209
#print axioms no_orbits_6619
#print axioms range_6619
#print axioms exclude_low_6619
#print axioms prime_6619
#print axioms no_orbits_7459
#print axioms range_7459
#print axioms exclude_low_7459
#print axioms prime_7459
#print axioms even_interval_index
#print axioms no_low_candidate_from_orbits
#print axioms witness_arithmetic
#print axioms witness_connectedness
#print axioms edge_orbit_separation
#print axioms prime_square_bounds
end OrbitPrimeCases43
