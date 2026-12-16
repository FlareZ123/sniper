import Std
namespace SophieTaeuberArp

set_option maxHeartbeats 1000000

-- All area deviations and doubled defects are integral. No real-number library needed.
def ab (z : Int) : Int := if z < 0 then -z else z

def dev (n x : Int) : Int := x*x - 3*n*n
def rho (s : Int) : Int := min (s % 4) (4 - s % 4)
def ii2 (n x : Int) : Int :=
  max (2*(3*n-x)*rho (x-n)) (3*ab (dev n x)+(3*n-x)*rho (x-n))
def full2 (n x y : Int) : Int :=
  2*(max (dev n x) (max (dev n y) (-dev n x-dev n y)) -
     min (dev n x) (min (dev n y) (-dev n x-dev n y)))

def candidate2 (n m : Int) : Int :=
  if m+1 < 2*n then min (ii2 n m) (min (ii2 n (m+1)) (full2 n m (m+1)))
  else ii2 n m

theorem ab_nonneg (z : Int) : 0 ≤ ab z := by unfold ab; split <;> omega

theorem rho_bounds (s : Int) : 0 ≤ rho s ∧ rho s ≤ 2 := by
  unfold rho
  rw [Int.min_def]
  split <;> omega

theorem rho_nearest (s : Int) : ab (s-4*((s+2)/4)) = rho s := by
  unfold ab rho
  rw [Int.min_def]
  split <;> split <;> omega

theorem rho_lower (s w : Int) : rho s ≤ ab (s-4*w) := by
  unfold rho ab
  rw [Int.min_def]
  split <;> split <;> omega

theorem w_admissible (s : Int) (hs : 1 ≤ s) :
    0 ≤ (s+2)/4 ∧ (s+2)/4 ≤ s-1 := by omega

theorem square_mono (a b : Int) (h0 : 0 ≤ a) (h : a ≤ b) : a*a ≤ b*b := by
  have h1 : 0 ≤ (b-a)*(b+a) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem square_strict (a b : Int) (h0 : 0 ≤ a) (h : a < b) : a*a < b*b := by
  have h1 : 0 < (b-a)*(b+a) := Int.mul_pos (by omega) (by omega)
  grind

-- Characterization of m = floor(sqrt(3)*n), avoiding any use of approximations.
theorem floor_bounds (n m : Int) (hn : 2 ≤ n) (hm : 0 ≤ m)
    (hl : m*m < 3*n*n) (hu : 3*n*n < (m+1)*(m+1)) :
    n < m ∧ m < 2*n ∧ 3*n ≤ 2*m := by
  have hnm : n < m := by
    by_cases h : n < m
    · exact h
    have h1 := square_mono (m+1) (n+1) (by omega) (by omega)
    have h2 : (n+1)*(n+1) ≤ 3*n*n := by
      have hh := Int.mul_nonneg (a := n-2) (b := n) (by omega) (by omega)
      grind
    omega
  have hmn : m < 2*n := by
    by_cases h : m < 2*n
    · exact h
    have h1 := square_mono (2*n) m (by omega) (by omega)
    have h2 : 0 ≤ n*n := Int.mul_nonneg (by omega) (by omega)
    grind
  refine ⟨hnm,hmn,?_⟩
  by_cases hn2 : n=2
  · omega
  · by_cases h : 3*n ≤ 2*m
    · exact h
    have h1 := square_mono (2*(m+1)) (3*n+1) (by omega) (by omega)
    have h2 : (3*n+1)*(3*n+1) ≤ 12*n*n := by
      have hh := Int.mul_nonneg (a := n-3) (b := n) (by omega) (by omega)
      grind
    grind

-- The two adjacent squared deviations sum to 2m+1; the closer is <=m.
theorem exists_near (n m : Int) (hn : 2 ≤ n) (hm : 0 ≤ m)
    (hl : m*m < 3*n*n) (hu : 3*n*n < (m+1)*(m+1)) :
    ∃ x : Int, (x=m ∨ x=m+1) ∧ n < x ∧ x < 2*n ∧ ab (dev n x) ≤ m := by
  obtain ⟨hnm,hmn,_⟩ := floor_bounds n m hn hm hl hu
  have hs : ab (dev n m)+ab (dev n (m+1)) = 2*m+1 := by
    unfold ab dev
    split <;> split <;> grind
  by_cases h : ab (dev n m) ≤ m
  · exact ⟨m,Or.inl rfl,hnm,hmn,h⟩
  · have hb : ab (dev n (m+1)) ≤ m := by omega
    have hh : m+1 < 2*n := by
      by_cases hc : m+1 < 2*n
      · exact hc
      have he : m+1=2*n := by omega
      have hz : ab (dev n (m+1)) = n*n := by
        unfold dev ab; split <;> grind [Int.mul_nonneg (a:=n) (b:=n) (by omega) (by omega)]
      have hn2 : 2*n ≤ n*n := by
        have h1 := Int.mul_nonneg (a:=n) (b:=n-2) (by omega) (by omega)
        grind
      omega
    exact ⟨m+1,Or.inr rfl,by omega,hh,hb⟩

theorem ii2_upper (n m x : Int) (hn : 2 ≤ n) (hm : 3*n ≤ 2*m)
    (hx : m ≤ x) (hx2 : x < 2*n) (hd : ab (dev n x) ≤ m) :
    ii2 n x ≤ 6*n+m := by
  have hg : 0 ≤ 3*n-x := by omega
  obtain ⟨h0,h2⟩ := rho_bounds (x-n)
  have hprod : (3*n-x)*rho (x-n) ≤ 2*(3*n-x) := by
    have h1 := Int.mul_nonneg (a := 3*n-x) (b := 2-rho (x-n)) hg (by omega)
    grind
  have hh : 2*(3*n-x)*rho (x-n) = 2*((3*n-x)*rho (x-n)) := by grind
  unfold ii2
  rw [hh,Int.max_def]
  split <;> omega

theorem cand_le_ii (n m x : Int) (hx : x=m ∨ x=m+1) (h : x<2*n) :
    candidate2 n m ≤ ii2 n x := by
  unfold candidate2
  split
  · rcases hx with rfl | rfl <;> simp only [Int.min_def] <;> split <;> split <;> omega
  · rcases hx with rfl | rfl <;> omega

theorem candidate_upper (n m : Int) (hn : 2 ≤ n) (hm : 0 ≤ m)
    (hl : m*m < 3*n*n) (hu : 3*n*n < (m+1)*(m+1)) :
    candidate2 n m ≤ 6*n+m := by
  obtain ⟨_,_,h⟩ := floor_bounds n m hn hm hl hu
  obtain ⟨x,hx,hx1,hx2,hd⟩ := exists_near n m hn hm hl hu
  have hb := ii2_upper n m x hn h (by omega) hx2 hd
  have hc := cand_le_ii n m x hx hx2
  omega

-- An off-neighbour chord has squared deviation >=2m, so even the universal
-- 3/2 lower bound for one deviation exceeds the candidate upper bound.
theorem far_dev (n m x : Int) (hx : 0 ≤ x) (hm : 0 ≤ m)
    (hl : m*m < 3*n*n) (hu : 3*n*n < (m+1)*(m+1))
    (hxm : x ≠ m) (hxm1 : x ≠ m+1) : 2*m ≤ ab (dev n x) := by
  unfold ab dev
  by_cases h : x < m
  · have hs := square_mono x (m-1) hx (by omega)
    split <;> grind
  · have hs := square_mono (m+2) x (by omega) (by omega)
    split <;> grind

theorem far_excluded (n m x : Int) (hn : 2 ≤ n) (hm : 0 ≤ m)
    (hl : m*m < 3*n*n) (hu : 3*n*n < (m+1)*(m+1)) (hx : 0 ≤ x)
    (hxm : x ≠ m) (hxm1 : x ≠ m+1) : candidate2 n m < 3*ab (dev n x) := by
  have h1 := candidate_upper n m hn hm hl hu
  obtain ⟨_,_,h2⟩ := floor_bounds n m hn hm hl hu
  have h3 := far_dev n m x hx hm hl hu hxm hxm1
  omega

theorem large_excluded (n m : Int) (hn : 3 ≤ n) (hm : 0 ≤ m)
    (hl : m*m < 3*n*n) (hu : 3*n*n < (m+1)*(m+1)) : candidate2 n m < 3*n*n := by
  have h1 := candidate_upper n m (by omega) hm hl hu
  obtain ⟨_,h2,_⟩ := floor_bounds n m (by omega) hm hl hu
  have h3 : 9*n ≤ 3*n*n := by
    have hh := Int.mul_nonneg (a:=n) (b:=n-3) (by omega) (by omega)
    grind
  omega

theorem y_excluded (n m : Int) (hn : 3 ≤ n) (hm : 0 ≤ m)
    (hl : m*m < 3*n*n) (hu : 3*n*n < (m+1)*(m+1)) : candidate2 n m < 2*(12*n-5) := by
  have h1 := candidate_upper n m (by omega) hm hl hu
  obtain ⟨_,h2,_⟩ := floor_bounds n m (by omega) hm hl hu
  omega

-- For any triple of deviations summing to zero, doubled range >=3|e_i|.
theorem range_bound (a b c : Int) (hs : a+b+c=0) :
    3*ab a ≤ 2*(max a (max b c)-min a (min b c)) := by
  unfold ab
  simp only [Int.max_def,Int.min_def]
  repeat' split <;> omega

-- The doubled T-defect formula follows by comparing all three pair differences.
theorem t_range (e g : Int) (h : (g-e)%2=0) :
    2*(max e (max ((g-e)/2) ((-g-e)/2))-
       min e (min ((g-e)/2) ((-g-e)/2))) =
    max (2*ab g) (3*ab e+ab g) := by
  unfold ab
  simp only [Int.max_def,Int.min_def]
  repeat' split <;> omega

-- The actual second-cut imbalance G=2 delta+e, from the lattice-coordinate
-- area formula. Its negative-w regime cannot improve on the nearest cut.
def gap (n x w : Int) : Int :=
  if 0 ≤ w then (3*n-x)*(x-n-4*w)
  else (3*n-x)*(x-n)+2*(-w)*(2*(3*n-x)+w)

def tdef2 (n x w : Int) : Int :=
  max (2*ab (gap n x w)) (3*ab (dev n x)+ab (gap n x w))

theorem ab_mul_of_nonneg (a b : Int) (ha : 0 ≤ a) : ab (a*b) = a*ab b := by
  by_cases ha0 : a=0
  · subst a; simp [ab]
  · have hap : 0 < a := by omega
    by_cases hb : b < 0
    · have hneg : a*b < 0 := Int.mul_neg_of_pos_of_neg hap hb
      simp [ab,hb,hneg,Int.mul_neg]
    · have hh := Int.mul_nonneg ha (show 0 ≤ b by omega)
      simp [ab,hb,show ¬ a*b < 0 by omega]

theorem gap_near (n x : Int) (hn : 2 ≤ n) (hx : n < x) (hx2 : x < 2*n) :
    ab (gap n x ((x-n+2)/4)) = (3*n-x)*rho (x-n) := by
  obtain ⟨h0,_⟩ := w_admissible (x-n) (by omega)
  simp only [gap,if_pos h0]
  rw [ab_mul_of_nonneg _ _ (by omega),rho_nearest]

theorem gap_lower (n x w : Int) (hn : 2 ≤ n) (hx : n < x) (hx2 : x < 2*n)
    (hw : -n < w) : (3*n-x)*rho (x-n) ≤ ab (gap n x w) := by
  have hg : 0 ≤ 3*n-x := by omega
  by_cases h : 0 ≤ w
  · simp only [gap,if_pos h,ab_mul_of_nonneg _ _ hg]
    exact Int.mul_le_mul_of_nonneg_left (rho_lower (x-n) w) hg
  · simp only [gap,if_neg h]
    have he : 0 ≤ 2*(-w)*(2*(3*n-x)+w) := Int.mul_nonneg (by omega) (by omega)
    have hp : 0 ≤ (3*n-x)*(x-n) := Int.mul_nonneg hg (by omega)
    have hr : rho (x-n) ≤ x-n := by
      have hh := rho_lower (x-n) 0
      simp [ab,show ¬ x-n < 0 by omega] at hh
      omega
    have hl := Int.mul_le_mul_of_nonneg_left hr hg
    unfold ab
    split <;> omega

theorem ii_attained (n x : Int) (hn : 2 ≤ n) (hx : n < x) (hx2 : x < 2*n) :
    tdef2 n x ((x-n+2)/4) = ii2 n x := by
  unfold tdef2 ii2
  rw [gap_near n x hn hx hx2]
  grind

theorem ii_minimum (n x w : Int) (hn : 2 ≤ n) (hx : n < x) (hx2 : x < 2*n)
    (hw : -n < w) : ii2 n x ≤ tdef2 n x w := by
  have h := gap_lower n x w hn hx hx2 hw
  have hh : 2*(3*n-x)*rho (x-n) = 2*((3*n-x)*rho (x-n)) := by grind
  unfold ii2 tdef2
  rw [hh]
  simp only [Int.max_def]
  repeat' split <;> omega

theorem t_lower (n m x w : Int) (hn : 2 ≤ n) (hm : 0 ≤ m)
    (hl : m*m < 3*n*n) (hu : 3*n*n < (m+1)*(m+1))
    (hx : n < x) (hx2 : x < 2*n) (hw : -n < w) :
    candidate2 n m ≤ tdef2 n x w := by
  by_cases h : x=m ∨ x=m+1
  · exact Int.le_trans (cand_le_ii n m x h hx2) (ii_minimum n x w hn hx hx2 hw)
  · have hh := far_excluded n m x hn hm hl hu (by omega) (by omega) (by omega)
    have hg := ab_nonneg (gap n x w)
    unfold tdef2
    rw [Int.max_def]
    split <;> omega

theorem full_symm (n x y : Int) : full2 n x y = full2 n y x := by
  unfold full2
  simp only [Int.max_def,Int.min_def]
  repeat' split <;> omega

theorem full_bound_left (n x y : Int) : 3*ab (dev n x) ≤ full2 n x y := by
  unfold full2
  exact range_bound (dev n x) (dev n y) (-dev n x-dev n y) (by omega)

theorem full_lower (n m x y : Int) (hn : 2 ≤ n) (hm : 0 ≤ m)
    (hl : m*m < 3*n*n) (hu : 3*n*n < (m+1)*(m+1))
    (hx : n < x) (hx2 : x < 2*n) (hy : n < y) (hy2 : y < 2*n) (hxy : x ≠ y) :
    candidate2 n m ≤ full2 n x y := by
  by_cases h1 : x=m ∨ x=m+1
  · by_cases h2 : y=m ∨ y=m+1
    · have h3 : m+1 < 2*n := by omega
      unfold candidate2
      rw [if_pos h3]
      rcases h1 with he1 | he1 <;> rcases h2 with he2 | he2
      · omega
      · rw [he1,he2]
        simp only [Int.min_def]; repeat' split <;> omega
      · rw [he1,he2,full_symm n (m+1) m]
        simp only [Int.min_def]; repeat' split <;> omega
      · omega
    · have hh := far_excluded n m y hn hm hl hu (by omega) (by omega) (by omega)
      have hb := full_bound_left n y x
      rw [full_symm n y x] at hb
      omega
  · have hh := far_excluded n m x hn hm hl hu (by omega) (by omega) (by omega)
    have hb := full_bound_left n x y
    omega

theorem candidate_attainment (n m : Int) (hn : 2 ≤ n) (hm : 0 ≤ m)
    (hl : m*m < 3*n*n) (hu : 3*n*n < (m+1)*(m+1)) :
    (∃ x, (x=m ∨ x=m+1) ∧ n < x ∧ x < 2*n ∧
          candidate2 n m = tdef2 n x ((x-n+2)/4)) ∨
    (m+1 < 2*n ∧ candidate2 n m = full2 n m (m+1)) := by
  obtain ⟨h1,h2,_⟩ := floor_bounds n m hn hm hl hu
  by_cases h : m+1 < 2*n
  · have hm1 := ii_attained n m hn h1 h2
    have hm2 := ii_attained n (m+1) hn (by omega) h
    have hh : candidate2 n m = ii2 n m ∨ candidate2 n m = ii2 n (m+1) ∨
        candidate2 n m = full2 n m (m+1) := by
      unfold candidate2
      rw [if_pos h]
      by_cases h3 : ii2 n (m+1) ≤ full2 n m (m+1)
      · rw [Int.min_def,Int.min_def,if_pos h3]
        by_cases h4 : ii2 n m ≤ ii2 n (m+1)
        · rw [if_pos h4]; exact Or.inl rfl
        · rw [if_neg h4]; exact Or.inr (Or.inl rfl)
      · rw [Int.min_def,Int.min_def,if_neg h3]
        by_cases h4 : ii2 n m ≤ full2 n m (m+1)
        · rw [if_pos h4]; exact Or.inl rfl
        · rw [if_neg h4]; exact Or.inr (Or.inr rfl)
    rcases hh with hh | hh | hh
    · left; exact ⟨m,Or.inl rfl,h1,h2,hh.trans hm1.symm⟩
    · left; exact ⟨m+1,Or.inr rfl,by omega,h,hh.trans hm2.symm⟩
    · exact Or.inr ⟨h,hh⟩
  · left
    refine ⟨m,Or.inl rfl,h1,h2,?_⟩
    simp [candidate2,h,ii_attained n m hn h1 h2]

-- Integer geometry: lengths in cyclic order for the three displayed pieces.
def capSides (n a : Int) : List Int := [2*n-a,n-a,n,n-a]
def rightSides (n a w : Int) : List Int := [n-w,n,a,n-a-w,n+a]
def leftSides (n a w : Int) : List Int :=
  if w=0 then [n+a,n,a,n] else [n+a,w,n,a,n+w]

-- A congruence would preserve the length multiset. The two pentagons are
-- distinguished by the count of sides longer than n; when w=0 the two
-- quadrilaterals have different counts of sides equal to n.
theorem side_distinguish (n a w : Int) (ha : 1 ≤ a) (ha2 : a < n)
    (hw : 0 ≤ w) (hw2 : w < n-a) :
    ¬ (capSides n a).Perm (rightSides n a w) ∧
    ¬ (capSides n a).Perm (leftSides n a w) ∧
    ¬ (rightSides n a w).Perm (leftSides n a w) := by
  constructor
  · intro h
    have hh := h.length_eq
    simp [capSides,rightSides] at hh
  · by_cases hw0 : w=0
    · subst w
      constructor
      · intro h
        have hh := (h.filter (fun x => x == n)).length_eq
        simp [capSides,leftSides,show 2*n-a ≠ n by omega,show n-a ≠ n by omega,show n+a ≠ n by omega,show a ≠ n by omega] at hh
      · intro h
        have hh := h.length_eq
        simp [rightSides,leftSides] at hh
    · constructor
      · intro h
        have hh := h.length_eq
        simp [capSides,leftSides,hw0] at hh
      · intro h
        have hh := (h.filter (fun x => decide (n < x))).length_eq
        simp [rightSides,leftSides,hw0,show ¬ n < n-w by omega,show ¬ n < a by omega,show ¬ n < n-a-w by omega,show n < n+a by omega,show ¬ n < w by omega,show n < n+w by omega] at hh

-- n=2 and n=3 are the only cases with upper neighbouring length inadmissible.
example : candidate2 2 3 = 12 := by decide
example : candidate2 3 5 = 16 := by decide

#print axioms floor_bounds
#print axioms candidate_upper
#print axioms far_excluded
#print axioms large_excluded
#print axioms y_excluded
#print axioms range_bound
#print axioms t_range
#print axioms rho_nearest
#print axioms rho_lower
#print axioms side_distinguish
#print axioms t_lower
#print axioms full_lower
#print axioms candidate_attainment
end SophieTaeuberArp
