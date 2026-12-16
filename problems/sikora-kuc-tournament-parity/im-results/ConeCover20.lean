import Std

namespace ConeCover20

-- The local-deletion sign-change count for two and three deleted vertices.
theorem two_row_bound (m n d : Int) (hd : d≤3)
    (h : 2*(m-3) ≤ (n-2)+d) : 2*m≤n+7 := by omega

theorem three_row_bound (m n d : Int) (hd : d≤6)
    (h : 3*(m-5) ≤ 2*(n-3)+d) : 3*m≤2*n+15 := by omega

theorem general_row_bound (s m n d : Int) (hd : d≤3*s-3)
    (h : s*(m-2*s+1) ≤ (s-1)*(n-s)+d) :
    s*m ≤ (s-1)*n+s*s+3*s-3 := by
  simp only [Int.mul_add, Int.mul_sub, Int.sub_mul, Int.mul_one, Int.one_mul] at h ⊢
  have he : s*(2*s)=2*(s*s) := by
    rw [← Int.mul_assoc s 2 s, Int.mul_comm s 2, Int.mul_assoc]
  omega

-- From deleting at most s-1 vertices of a surviving odd carousel, a
-- regular (m-2s+2)-core remains. Its permitted sign imbalance is 3s-3.
theorem run_threshold (m s j K : Int) (hm : 8*s-7≤m)
    (hj : j=m-2*s+2) (hK : K=3*s-3) : 2*K+1≤j := by omega

-- Two-tier cone-cover count: 9 pair branches and 2 triple branches;
-- after a triple use the two-cone 3 singles + 1 pair cover.
theorem cover_expand (L4 L5 C D : Int) (h4 : L4=2*C) (h5 : L5=C+D) :
    9*(9*L4+2*L5)+2*(3*L4+L5)=194*C+20*D := by omega

theorem ratio_six_five (n m : Int) (h : 5*(n-1)≤6*m) :
    11*(n-m-1)≤n+m-1 := by omega

theorem ratio_eleven_nine (n m : Int) (h : 9*(n-1)≤11*m) :
    10*(n-m-1)≤n+m-1 := by omega

theorem three_deletion_range (n m : Int) (hn : 40≤n) (h : 9*(n-1)≤11*m) :
    17≤m ∧ 2*n+15<3*m := by omega

theorem two_level_strict (A C D : Int) (ha : 0<A) (hc : 100*C≤A) (hd : 1000*D≤A) :
    194*C+20*D<2*A := by omega

theorem codim_five_two_delete (m n : Int) (hm : 13≤m) (hn : n=m+5) :
    9≤m ∧ n+7<2*m := by omega

theorem codim_five_strict (m : Int) (hm : 13≤m) :
    9*(m+6)+2*(m+2)<(m+1)*(m+2) := by
  have h : 0≤(m-13)*(m+5) := Int.mul_nonneg (by omega) (by omega)
  simp only [Int.mul_add, Int.add_mul, Int.sub_mul, Int.one_mul] at h ⊢
  omega

#print axioms two_row_bound
#print axioms three_row_bound
#print axioms general_row_bound
#print axioms run_threshold
#print axioms cover_expand
#print axioms ratio_six_five
#print axioms ratio_eleven_nine
#print axioms three_deletion_range
#print axioms two_level_strict
#print axioms codim_five_two_delete
#print axioms codim_five_strict
end ConeCover20
