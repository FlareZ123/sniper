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
theorem no_orbits_14821 : NoOrbitCase 4937 23 := by decide
theorem no_orbits_18097 : NoOrbitCase 6029 25 := by decide
theorem no_orbits_18301 : NoOrbitCase 6097 27 := by decide
theorem no_orbits_19687 : NoOrbitCase 6559 30 := by decide
theorem no_orbits_20029 : NoOrbitCase 6673 27 := by decide
theorem no_orbits_30241 : NoOrbitCase 10077 33 := by decide
theorem no_orbits_41761 : NoOrbitCase 13917 39 := by decide

theorem no_divisor_of_case (r0 n : Nat) (hcase : NoOrbitCase r0 n) (i : Fin n) :
    ¬ (exists d, d ∣ (r0-4*i.val) /\ 1<=d /\ d<=4+6*i.val /\ (r0-4*i.val)/d<=3+6*i.val) := by
  intro hd
  have hallowed := (allowed_iff_divisor (r0-4*i.val) (4+6*i.val)).2 hd
  rcases hallowed with ⟨b,hb⟩
  have hbr : b < 5+6*i.val := by have := hb.2.1; omega
  have hbad := hcase i ⟨b,hbr⟩
  have hdec : decide (Allowed (r0-4*i.val) (4+6*i.val) b) = false := by
    simpa only [Bool.not_eq_true] using hbad
  exact (of_decide_eq_false hdec) hb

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

theorem odd_handshaking_even_order (a r : Nat) (hdiv : 2 ∣ a*r)
    (hr : r%2=1) : a%2=0 := by omega

theorem s_mod_six (p a : Nat) (hp : p%6=1) (ha : a%2=0)
    (hpa : p+1<=3*a) : (3*a-p-1)%6=4 := by omega

theorem no_cut_with_m_ge3 (p K m a r : Nat)
    (hp : p=m*a+r) (hr : r+1<=a) (hm : 3<=m)
    (hcut : m*a<K) (hbound : 4*K<=3*(p+1)) : False := by
  have hx : 3*a<=m*a := Nat.mul_le_mul_right a hm
  omega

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
theorem range_14821 (a r : Nat) (hp : 14821=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<9976) : 4942<=a /\ a<=4986 := by omega
theorem range_18097 (a r : Nat) (hp : 18097=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<12168) : 6034<=a /\ a<=6082 := by omega
theorem range_18301 (a r : Nat) (hp : 18301=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<12312) : 6102<=a /\ a<=6154 := by omega
theorem range_19687 (a r : Nat) (hp : 19687=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<13248) : 6564<=a /\ a<=6622 := by omega
theorem range_20029 (a r : Nat) (hp : 20029=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<13464) : 6678<=a /\ a<=6730 := by omega
theorem range_30241 (a r : Nat) (hp : 30241=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<20296) : 10082<=a /\ a<=10146 := by omega
theorem range_41761 (a r : Nat) (hp : 41761=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<28000) : 13922<=a /\ a<=13998 := by omega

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
theorem exclude_low_14821 (a r b : Nat) (hp : 14821=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<9976) (h : Allowed r (3*a-14822) b) : False := by
  obtain ⟨hlo,hhi⟩ := range_14821 a r hp hr he hc
  have hhi' : a<=4942+2*(23-1) := by omega
  have hEq : 3*a-14822 = 3*a-14821-1 := by omega
  rw [hEq] at h
  exact no_low_candidate_from_orbits 14821 4942 4937 23 a r b
    (by decide) (by decide) (by decide) hp hr he hlo hhi' h no_orbits_14821 (by decide)
theorem exclude_low_18097 (a r b : Nat) (hp : 18097=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<12168) (h : Allowed r (3*a-18098) b) : False := by
  obtain ⟨hlo,hhi⟩ := range_18097 a r hp hr he hc
  have hhi' : a<=6034+2*(25-1) := by omega
  have hEq : 3*a-18098 = 3*a-18097-1 := by omega
  rw [hEq] at h
  exact no_low_candidate_from_orbits 18097 6034 6029 25 a r b
    (by decide) (by decide) (by decide) hp hr he hlo hhi' h no_orbits_18097 (by decide)
theorem exclude_low_18301 (a r b : Nat) (hp : 18301=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<12312) (h : Allowed r (3*a-18302) b) : False := by
  obtain ⟨hlo,hhi⟩ := range_18301 a r hp hr he hc
  have hhi' : a<=6102+2*(27-1) := by omega
  have hEq : 3*a-18302 = 3*a-18301-1 := by omega
  rw [hEq] at h
  exact no_low_candidate_from_orbits 18301 6102 6097 27 a r b
    (by decide) (by decide) (by decide) hp hr he hlo hhi' h no_orbits_18301 (by decide)
theorem exclude_low_19687 (a r b : Nat) (hp : 19687=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<13248) (h : Allowed r (3*a-19688) b) : False := by
  obtain ⟨hlo,hhi⟩ := range_19687 a r hp hr he hc
  have hhi' : a<=6564+2*(30-1) := by omega
  have hEq : 3*a-19688 = 3*a-19687-1 := by omega
  rw [hEq] at h
  exact no_low_candidate_from_orbits 19687 6564 6559 30 a r b
    (by decide) (by decide) (by decide) hp hr he hlo hhi' h no_orbits_19687 (by decide)
theorem exclude_low_20029 (a r b : Nat) (hp : 20029=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<13464) (h : Allowed r (3*a-20030) b) : False := by
  obtain ⟨hlo,hhi⟩ := range_20029 a r hp hr he hc
  have hhi' : a<=6678+2*(27-1) := by omega
  have hEq : 3*a-20030 = 3*a-20029-1 := by omega
  rw [hEq] at h
  exact no_low_candidate_from_orbits 20029 6678 6673 27 a r b
    (by decide) (by decide) (by decide) hp hr he hlo hhi' h no_orbits_20029 (by decide)
theorem exclude_low_30241 (a r b : Nat) (hp : 30241=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<20296) (h : Allowed r (3*a-30242) b) : False := by
  obtain ⟨hlo,hhi⟩ := range_30241 a r hp hr he hc
  have hhi' : a<=10082+2*(33-1) := by omega
  have hEq : 3*a-30242 = 3*a-30241-1 := by omega
  rw [hEq] at h
  exact no_low_candidate_from_orbits 30241 10082 10077 33 a r b
    (by decide) (by decide) (by decide) hp hr he hlo hhi' h no_orbits_30241 (by decide)
theorem exclude_low_41761 (a r b : Nat) (hp : 41761=2*a+r) (hr : r+1<=a)
    (he : a%2=0) (hc : 2*a<28000) (h : Allowed r (3*a-41762) b) : False := by
  obtain ⟨hlo,hhi⟩ := range_41761 a r hp hr he hc
  have hhi' : a<=13922+2*(39-1) := by omega
  have hEq : 3*a-41762 = 3*a-41761-1 := by omega
  rw [hEq] at h
  exact no_low_candidate_from_orbits 41761 13922 13917 39 a r b
    (by decide) (by decide) (by decide) hp hr he hlo hhi' h no_orbits_41761 (by decide)
theorem prime_3049 : forall d : Fin 56, 2<=d.val -> 3049%d.val != 0 := by decide
theorem prime_3229 : forall d : Fin 57, 2<=d.val -> 3229%d.val != 0 := by decide
theorem prime_3517 : forall d : Fin 60, 2<=d.val -> 3517%d.val != 0 := by decide
theorem prime_4441 : forall d : Fin 67, 2<=d.val -> 4441%d.val != 0 := by decide
theorem prime_4483 : forall d : Fin 67, 2<=d.val -> 4483%d.val != 0 := by decide
theorem prime_5119 : forall d : Fin 72, 2<=d.val -> 5119%d.val != 0 := by decide
theorem prime_5209 : forall d : Fin 73, 2<=d.val -> 5209%d.val != 0 := by decide
theorem prime_6619 : forall d : Fin 82, 2<=d.val -> 6619%d.val != 0 := by decide
theorem prime_7459 : forall d : Fin 87, 2<=d.val -> 7459%d.val != 0 := by decide
theorem prime_14821 : forall d : Fin 122, 2<=d.val -> 14821%d.val != 0 := by decide
theorem prime_18097 : forall d : Fin 135, 2<=d.val -> 18097%d.val != 0 := by decide
theorem prime_18301 : forall d : Fin 136, 2<=d.val -> 18301%d.val != 0 := by decide
theorem prime_19687 : forall d : Fin 141, 2<=d.val -> 19687%d.val != 0 := by decide
theorem prime_20029 : forall d : Fin 142, 2<=d.val -> 20029%d.val != 0 := by decide
theorem prime_30241 : forall d : Fin 174, 2<=d.val -> 30241%d.val != 0 := by decide
theorem prime_41761 : forall d : Fin 205, 2<=d.val -> 41761%d.val != 0 := by decide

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
theorem witness_arithmetic_extra :
  (3*14821-2=(3*58-1)*(3*86-1) /\ 2*(58*86)+(58-1)*(86-1)=14821 /\ 2*(58*86)=9976) /\
  (3*18097-2=(3*78-1)*(3*78-1) /\ 2*(78*78)+(78-1)*(78-1)=18097 /\ 2*(78*78)=12168) /\
  (3*18301-2=(3*54-1)*(3*114-1) /\ 2*(54*114)+(54-1)*(114-1)=18301 /\ 2*(54*114)=12312) /\
  (3*19687-2=(3*48-1)*(3*138-1) /\ 2*(48*138)+(48-1)*(138-1)=19687 /\ 2*(48*138)=13248) /\
  (3*20029-2=(3*66-1)*(3*102-1) /\ 2*(66*102)+(66-1)*(102-1)=20029 /\ 2*(66*102)=13464) /\
  (3*30241-2=(3*86-1)*(3*118-1) /\ 2*(86*118)+(86-1)*(118-1)=30241 /\ 2*(86*118)=20296) /\
  (3*41761-2=(3*100-1)*(3*140-1) /\ 2*(100*140)+(100-1)*(140-1)=41761 /\ 2*(100*140)=28000) := by decide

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
theorem witness_connectedness_extra :
  (2*(58-1)*(86-1)>58*86 /\ (58-2)*(86-2)>0) /\
  (2*(78-1)*(78-1)>78*78 /\ (78-2)*(78-2)>0) /\
  (2*(54-1)*(114-1)>54*114 /\ (54-2)*(114-2)>0) /\
  (2*(48-1)*(138-1)>48*138 /\ (48-2)*(138-2)>0) /\
  (2*(66-1)*(102-1)>66*102 /\ (66-2)*(102-2)>0) /\
  (2*(86-1)*(118-1)>86*118 /\ (86-2)*(118-2)>0) /\
  (2*(100-1)*(140-1)>100*140 /\ (100-2)*(140-2)>0) := by decide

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
theorem edge_orbit_separation_extra :
  2*(58*86)+(58-2)*(86-2)>2*(58-1)*(86-1) /\
  2*(78*78)+(78-2)*(78-2)>2*(78-1)*(78-1) /\
  2*(54*114)+(54-2)*(114-2)>2*(54-1)*(114-1) /\
  2*(48*138)+(48-2)*(138-2)>2*(48-1)*(138-1) /\
  2*(66*102)+(66-2)*(102-2)>2*(66-1)*(102-1) /\
  2*(86*118)+(86-2)*(118-2)>2*(86-1)*(118-1) /\
  2*(100*140)+(100-2)*(140-2)>2*(100-1)*(140-1) := by decide

  55^2<3049 /\ 3049<56^2 /\ 56^2<3229 /\ 3229<57^2 /\
  59^2<3517 /\ 3517<60^2 /\ 66^2<4441 /\ 4441<67^2 /\
  66^2<4483 /\ 4483<67^2 /\ 71^2<5119 /\ 5119<72^2 /\
  72^2<5209 /\ 5209<73^2 /\ 81^2<6619 /\ 6619<82^2 /\
  86^2<7459 /\ 7459<87^2 := by decide

#print axioms no_orbits_3049
theorem prime_square_bounds_extra :
  121^2<14821 /\ 14821<122^2 /\
  134^2<18097 /\ 18097<135^2 /\
  135^2<18301 /\ 18301<136^2 /\
  140^2<19687 /\ 19687<141^2 /\
  141^2<20029 /\ 20029<142^2 /\
  173^2<30241 /\ 30241<174^2 /\
  204^2<41761 /\ 41761<205^2 := by decide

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
#print axioms no_orbits_14821
#print axioms range_14821
#print axioms exclude_low_14821
#print axioms prime_14821
#print axioms no_orbits_18097
#print axioms range_18097
#print axioms exclude_low_18097
#print axioms prime_18097
#print axioms no_orbits_18301
#print axioms range_18301
#print axioms exclude_low_18301
#print axioms prime_18301
#print axioms no_orbits_19687
#print axioms range_19687
#print axioms exclude_low_19687
#print axioms prime_19687
#print axioms no_orbits_20029
#print axioms range_20029
#print axioms exclude_low_20029
#print axioms prime_20029
#print axioms no_orbits_30241
#print axioms range_30241
#print axioms exclude_low_30241
#print axioms prime_30241
#print axioms no_orbits_41761
#print axioms range_41761
#print axioms exclude_low_41761
#print axioms prime_41761
#print axioms odd_handshaking_even_order
#print axioms s_mod_six
#print axioms no_cut_with_m_ge3
#print axioms no_low_candidate_from_orbits
#print axioms witness_arithmetic
#print axioms witness_connectedness
#print axioms edge_orbit_separation
#print axioms prime_square_bounds
#print axioms witness_arithmetic_extra
#print axioms witness_connectedness_extra
#print axioms edge_orbit_separation_extra
#print axioms prime_square_bounds_extra
end OrbitPrimeCases43
