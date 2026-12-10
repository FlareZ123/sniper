import Std

def L (c d : Nat) : Nat := min d (2*c-d)
theorem triangle_sums : ([1,2,3,4] : List Nat).all (fun c => ((List.range (2*c-1)).map (fun d => L c (d+1))).sum == c*c) = true := by decide

theorem lift_nonzero (c u : Int) (hc : 1 <= c ∧ c <= 4) : 5*u-c*c ≠ 0 := by
  have h : c=1 ∨ c=2 ∨ c=3 ∨ c=4 := by omega
  rcases h with h|h|h|h <;> subst c <;> omega

theorem large_cutoff (m : Nat) (hm : 64<=m) : 100*64*720 < m^4 := by
  have h1 : 64*64 <= m*m := Nat.mul_le_mul hm hm
  have h2 := Nat.mul_le_mul h1 h1
  have h3 : m^4 = (m*m)*(m*m) := by grind
  rw [h3]
  omega

theorem small_cutoff (m : Nat) (hm : 3072<=m) : 800*32 < 9*m := by omega

theorem middle_bound (m s : Nat) (hm : 64<=m) (hs : 8<=s) (hr : 2*s+1<=m) :
  6<=s-s/5 ∧ 6<=m-2-m/5-(s-s/5) ∧ m/2<=m-2-m/5-5 := by omega

theorem small_middle_bound (m s : Nat) (hm : 3072<=m) (hs : 2<=s) (ht : s<=7) :
  2<=s-s/5 ∧ 2<=m-2-m/5-(s-s/5) ∧ 3*m<=4*(m-2-m/5-1) := by omega

theorem affine_count (u l h M d a : Int) (hd : 0<d) (hu : d∣u*M) (hl : d∣l*M) :
    (u*(h+M)-1-a)/d - (l*(h+M)-1-a)/d =
    (u*h-1-a)/d - (l*h-1-a)/d + (u*M)/d - (l*M)/d := by
  obtain ⟨x,hx⟩ := hu
  obtain ⟨y,hy⟩ := hl
  have h1 : u*(h+M)-1-a = (u*h-1-a)+x*d := by grind
  have h2 : l*(h+M)-1-a = (l*h-1-a)+y*d := by grind
  rw [h1,h2,Int.add_mul_ediv_right _ _ (by omega : d ≠ 0),Int.add_mul_ediv_right _ _ (by omega : d ≠ 0),hx,hy]
  rw [Int.mul_ediv_cancel_left _ (by omega : d ≠ 0),Int.mul_ediv_cancel_left _ (by omega : d ≠ 0)]
  omega

theorem scalar25_margin (m : Nat) (hm : 4000<=m) : 625*64*720 < m^4 := by
  have h1 : 4000*4000 <= m*m := Nat.mul_le_mul hm hm
  have h2 := Nat.mul_le_mul h1 h1
  have h3 : m^4 = (m*m)*(m*m) := by grind
  rw [h3]
  omega

#print axioms triangle_sums
#print axioms lift_nonzero
#print axioms large_cutoff
#print axioms small_cutoff
#print axioms middle_bound
#print axioms small_middle_bound
#print axioms affine_count
#print axioms scalar25_margin
