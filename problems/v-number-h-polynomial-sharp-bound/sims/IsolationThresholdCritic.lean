import Lean

theorem deletion_stability (D c r v v' : Int)
    (hD : D ≤ 2) (hc : c ≤ D) (hr : 0 ≤ r)
    (h : 8*(v'-v) ≤ D+2*c-r) : v' ≤ v := by omega

theorem zero_deletion_saves (c r v v' : Int)
    (hc : c ≤ 0) (hr : 1 ≤ r)
    (h : 8*(v'-v) ≤ 2*c-r) : v' ≤ v-1 := by omega

theorem small_good_load (a s z h D : Int)
    (ha : 1 ≤ a) (hs : 0 ≤ s) (hz : 0 ≤ z)
    (hh : h = 4*z-s) (hn : 0 ≤ h) (hrel : s ≤ a*z)
    (hd : a+2*h ≤ D) (hD : D ≤ 3) : s=0 ∧ z=0 ∧ h=0 := by
  have hc : a=1 ∨ a=2 ∨ a=3 := by omega
  rcases hc with h1 | h2 | h3
  · subst a; omega
  · subst a; omega
  · subst a; omega

theorem small_deficit_tight (D lower gap : Int)
    (hD : D ≤ 3) (hl : 1 ≤ lower) (hg : 0 ≤ gap)
    (he : D=lower+8*gap) : gap=0 := by omega

theorem pure_small (D d j p c n pos : Int)
    (hD : 1 ≤ D) (hD3 : D ≤ 3) (hd : 4 ≤ d)
    (hj : 0 ≤ j) (hbudget : d-3+j ≤ D)
    (hp : p=3*d-5+j-D)
    (hcap4 : d=4 → c≤4) (hcap5 : d=5 → c≤6)
    (hcap6 : d=6 → c≤9)
    (hn : n≤d+1+8*c-3*p+pos) (hpos : pos≤19*j) : n≤19*D := by
  have hc : d=4 ∨ d=5 ∨ d=6 := by omega
  rcases hc with h4 | h5 | h6
  · have hh := hcap4 h4; omega
  · have hh := hcap5 h5; omega
  · have hh := hcap6 h6; omega

theorem good_small (D a m x j p c n pos : Int)
    (hD : 1 ≤ D) (hD3 : D ≤ 3) (ha : 1 ≤ a)
    (hm : 0 ≤ m) (hx : 0 ≤ x) (hj : 0 ≤ j)
    (hbudget : a+m+x+j ≤ D)
    (hp : p=a+m+3*x+j-D)
    (h0 : x=0 → c=0) (h1 : x=1 → c≤a)
    (h2 : x=2 → c≤2)
    (hconn : x=0 → a=1 → j=0)
    (hn : n≤3*a+3*m+x+8*c-3*p+pos)
    (hpos : pos≤19*j) : n≤19*D := by
  have hc : x=0 ∨ x=1 ∨ x=2 := by omega
  rcases hc with hx0 | hx1 | hx2
  · have hh := h0 hx0
    by_cases h : a=1
    · have hhh := hconn hx0 h; omega
    · omega
  · have hh := h1 hx1; omega
  · have hh := h2 hx2; omega

theorem four_threshold (n v t R : Int)
    (ht : t=0 ∨ t=1)
    (he : n=4+t+2*R)
    (hD : 3*n-8*v≥4) : R-t≤4*(R+1-v) := by omega

#print axioms deletion_stability
#print axioms zero_deletion_saves
#print axioms small_good_load
#print axioms small_deficit_tight
#print axioms pure_small
#print axioms good_small
#print axioms four_threshold

theorem pure_ratio (k d : Int) (hk : k≥5) (hd : d≥4) :
    (11*d+1)*(3*k-13) ≤ 45*((k-3)*d-k-1) := by
  have hp : 0 ≤ (12*k+8)*(d-4) := Int.mul_nonneg (by omega) (by omega)
  simp [Int.mul_add, Int.mul_sub, Int.add_mul, Int.sub_mul, Int.mul_comm,
    Int.mul_left_comm, Int.mul_assoc] at hp ⊢
  have h12 : k*(d*12)=12*(k*d) := by ac_rfl
  have h33 : k*(d*33)=33*(k*d) := by ac_rfl
  have h45 : k*(d*45)=45*(k*d) := by ac_rfl
  omega

theorem good_large_case_one (k : Int) (hk : k≥9) :
    2*(k-3)^2 ≤ (2*(k-3)-3)*(k-1) := by
  simp [Int.pow_succ, Int.mul_sub, Int.sub_mul,
    Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]
  omega

#print axioms pure_ratio
#print axioms good_large_case_one
