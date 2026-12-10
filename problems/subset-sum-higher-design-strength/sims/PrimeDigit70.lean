import Std

theorem interior_nonzero (p c u : Nat) (_hp : 0<p) (hc : c*c%p ≠ 0) : p*u ≠ c*c := by
  intro h
  have hz : (p*u)%p=0 := by simp
  rw [h] at hz
  exact hc hz

theorem large_cutoff (m : Nat) (hm : 64<=m) : 4*64*720 < m^3 := by
  have h1 : 64*64<=m*m := Nat.mul_le_mul hm hm
  have h2 := Nat.mul_le_mul h1 hm
  have he : m^3=m*m*m := by grind
  rw [he]
  omega

theorem small_cutoff (m p : Nat) (hm : 128*p*p<=m) (hp : 0<p) : 32*32*p*p < 9*m := by
  have h1 : 0<p*p := Nat.mul_pos hp hp
  have h2 : 128*p*p=128*(p*p) := by grind
  have h3 : 32*32*p*p=1024*(p*p) := by grind
  rw [h2] at hm
  rw [h3]
  omega

theorem threshold_p (m p : Nat) (_hm : 300<=m) (hp : p*p<=m) (hp5 : 5<=p) : 5*p<=m := by
  have h1 : 5*p<=p*p := Nat.mul_le_mul_right _ hp5
  omega

theorem aligned_gap (a p P : Nat) (ha : 1<=a) (hb : a<p) (hP : p<P) :
  0<a ∧ a<P ∧ 0<p-a ∧ p-a<P := by omega

theorem small_digit_prime (k h c p : Nat) (hk : k+1=c*h) (hc : c<=5) (hp : 14*p<=k) (hp0 : 0<p) : p<h := by
  by_cases hn : p<h
  · exact hn
  · have h1 : h<=p := by omega
    have h2 : c*h<=5*p := Nat.mul_le_mul hc h1
    omega

#print axioms interior_nonzero
#print axioms large_cutoff
#print axioms small_cutoff
#print axioms threshold_p
#print axioms aligned_gap
#print axioms small_digit_prime
