import Std.Tactic

namespace AsymmetricExact37

def L (n : Int) : Int := (3*n*(n-1)+9)/10
def f6 (n j : Int) : Int := 6*j*n - 3*j*(j+1) + 2*(n-2*j)*(n-2*j-1)
def delta (s a : Int) : Int := 5*a*a + (1-2*s)*a + 2*s*(s-1) - 6*L s

theorem l_values : [L 0,L 1,L 2,L 3,L 4] = [0,0,1,2,4] := by decide

theorem parity (h s : Int) : (3*h*(5*h+2*s-1)) % 2 = 0 := by
  have h0 : h % 2 = 0 ∨ h % 2 = 1 := by omega
  have hs : (5*h+2*s-1) % 2 = (h-1) % 2 := by omega
  rw [Int.mul_emod, Int.mul_emod 3 h, hs]
  rcases h0 with e | e
  · simp [e]
  · have hh : (h-1)%2=0 := by omega
    simp [e,hh]

theorem l_period (h s : Int) : 6*L (5*h+s) = 9*h*(5*h+2*s-1)+6*L s := by
  have e := parity h s
  have eq : 3*(5*h+s)*(5*h+s-1)+9 = 5*(3*h*(5*h+2*s-1)) + (3*s*(s-1)+9) := by grind
  have e2 : 3*h*(5*h+2*s-1) = 2*((3*h*(5*h+2*s-1))/2) := by omega
  have e3 : 9*h*(5*h+2*s-1) = 6*((3*h*(5*h+2*s-1))/2) := by grind
  unfold L
  rw [eq,e2]
  omega

theorem f_expansion (h s a : Int) :
    f6 (5*h+s) (h+a) - 6*L (5*h+s) = delta s a := by
  rw [l_period]
  unfold f6 delta
  grind

theorem delta0 (a : Int) : delta 0 a = a*(5*a+1) := by unfold delta L; grind
theorem delta1 (a : Int) : delta 1 a = a*(5*a-1) := by unfold delta L; grind
theorem delta2 (a : Int) : delta 2 a = (a-1)*(5*a+2) := by unfold delta L; grind
theorem delta3 (a : Int) : delta 3 a = 5*a*(a-1) := by unfold delta L; grind
theorem delta4 (a : Int) : delta 4 a = a*(5*a-7) := by unfold delta L; grind

theorem d0_pos (a : Int) (ha : a ≠ 0) : 0 < delta 0 a := by
  rw [delta0]
  by_cases p : 0 < a
  · exact Int.mul_pos p (by omega)
  · have hh : 0 < (-a)*(-(5*a+1)) := Int.mul_pos (by omega) (by omega)
    grind

theorem d1_pos (a : Int) (ha : a ≠ 0) : 0 < delta 1 a := by
  rw [delta1]
  by_cases p : 0 < a
  · exact Int.mul_pos p (by omega)
  · have hh : 0 < (-a)*(-(5*a-1)) := Int.mul_pos (by omega) (by omega)
    grind

theorem d2_pos (a : Int) (ha : a ≠ 0) (ha' : a ≠ 1) : 0 < delta 2 a := by
  rw [delta2]
  by_cases p : 1 < a
  · exact Int.mul_pos (by omega) (by omega)
  · have hh : 0 < (-(a-1))*(-(5*a+2)) := Int.mul_pos (by omega) (by omega)
    grind

theorem d3_pos (a : Int) (ha : a ≠ 0) (ha' : a ≠ 1) : 0 < delta 3 a := by
  rw [delta3]
  by_cases p : 1 < a
  · exact Int.mul_pos (by omega) (by omega)
  · have hh : 0 < (-5*a)*(-(a-1)) := Int.mul_pos (by omega) (by omega)
    grind

theorem d4_pos (a : Int) (ha : a ≠ 0) (ha' : a ≠ 1) : 0 < delta 4 a := by
  rw [delta4]
  by_cases p : 1 < a
  · exact Int.mul_pos (by omega) (by omega)
  · have hh : 0 < (-a)*(-(5*a-7)) := Int.mul_pos (by omega) (by omega)
    grind

def penalty (m : Int) : Int := if m % 3 = 2 then 12+4*m else 0

theorem penalty_nonneg (m : Int) (hm : 0 ≤ m) : 0 ≤ penalty m := by
  unfold penalty; split <;> omega

theorem minima (h s a : Int) (hs : 0 ≤ s ∧ s ≤ 4) (hm : 0 ≤ 3*h+s-2*a) :
  0 ≤ delta s a + penalty (3*h+s-2*a) ∧
  (delta s a + penalty (3*h+s-2*a) = 0 ↔
    ((s=0 ∨ s=1 ∨ s=4) ∧ a=0) ∨ (s=2 ∧ a=1) ∨ (s=3 ∧ (a=0 ∨ a=1))) := by
  have p := penalty_nonneg _ hm
  have S : s=0 ∨ s=1 ∨ s=2 ∨ s=3 ∨ s=4 := by omega
  rcases S with rfl | rfl | rfl | rfl | rfl
  · by_cases e : a=0
    · subst a; simp [delta0,penalty,Int.add_emod,Int.mul_emod]
    · have hp := d0_pos a e; omega
  · by_cases e : a=0
    · subst a; simp [delta1,penalty,Int.add_emod,Int.mul_emod]
    · have hp := d1_pos a e; omega
  · by_cases e : a=0
    · subst a; have hh : (3*h+2-2*0)%3=2 := by omega
      simp [delta2,penalty,hh]; omega
    · by_cases e1 : a=1
      · subst a; have hh : (3*h+2-2*1)%3≠2 := by omega
        simp [delta2,penalty,hh]
      · have hp := d2_pos a e e1; omega
  · by_cases e : a=0
    · subst a; have hh : (3*h+3-2*0)%3≠2 := by omega
      simp [delta3,penalty,hh]
    · by_cases e1 : a=1
      · subst a; have hh : (3*h+3-2*1)%3≠2 := by omega
        simp [delta3,penalty,hh] <;> omega
      · have hp := d3_pos a e e1; omega
  · by_cases e : a=0
    · subst a; have hh : (3*h+4-2*0)%3≠2 := by omega
      simp [delta4,penalty,hh]
    · by_cases e1 : a=1
      · subst a; have hh : (3*h+4-2*1)%3=2 := by omega
        simp [delta4,penalty,hh]; omega
      · have hp := d4_pos a e e1; omega

def eH6 (m u : Int) : Int := 3*u*(u+1)+(m+u)*(m+u-1)
theorem h_step (m u : Int) (hm : 0 ≤ m) (hu : 0 ≤ u) :
    eH6 m (u+1) - eH6 m u = 6*(u+1)+2*(m+u) ∧ eH6 m u < eH6 m (u+1) := by
  have eq : eH6 m (u+1) - eH6 m u = 6*(u+1)+2*(m+u) := by unfold eH6; grind
  omega

theorem h_gap (m u : Int) (hm : 0 ≤ m) (hu : 1 ≤ u) :
    eH6 m u - eH6 m 0 ≥ 6+2*m := by
  have v : 0 ≤ (u-1)*(4*u+2*m+6) := Int.mul_nonneg (by omega) (by omega)
  unfold eH6
  grind

theorem h_gap2 (m u : Int) (hm : 0 ≤ m) (hu : 2 ≤ u) :
    eH6 m u - eH6 m 0 ≥ 20+4*m := by
  have v : 0 ≤ (u-2)*(4*u+2*m+10) := Int.mul_nonneg (by omega) (by omega)
  unfold eH6
  grind

theorem pair_gap (a : Int) : delta 3 (-a) = 5*a*(a+1) ∧ delta 3 (a+1) = 5*a*(a+1) := by
  rw [delta3,delta3]; constructor <;> grind

theorem pair_penalty (h a : Int) (ha : 1 ≤ a) (hh : a ≤ h) :
  5*a*(a+1)+12+4*(3*h+1-2*a) > 6*(h+1) := by
  have v : 0 ≤ a*(5*a-3) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem pair_error (h a : Int) (ha : 1 ≤ a) :
  5*a*(a+1)+6*(h-a+1) > 6*(h+1) := by
  have v : 0 < a*(5*a-1) := Int.mul_pos (by omega) (by omega)
  grind

theorem unpaired_gap (h a : Int) (hh : 0 ≤ h) (ha : h+1 ≤ a) :
  5*a*(a+1) > 6*(h+1) := by
  have v : 0 < a*(5*a-1) := Int.mul_pos (by omega) (by omega)
  grind

theorem paired_precision (h a : Int) (ha : 0 ≤ a) :
  (3*h+3+2*a)/3+1 ≥ h-a+1 ∧ (3*h+1-2*a)/3+1 ≥ h-a+1 := by omega

theorem pair_residues (h a : Int) :
  ((3*h+3+2*a)%3=2 ↔ (3*h+1-2*a)%3=2) ∧
  ((3*h+3+2*a)%3=2 ↔ a%3=1) := by omega

theorem central_precision (h : Int) (hh : 0 ≤ h) :
  6+2*(3*h+3)=6*(h+2) ∧ 20+4*(3*h+1)≥6*(h+2) := by omega

theorem paired_range (h a : Int) (hh : 0 ≤ h) (ha : 0 ≤ a ∧ a ≤ h) :
  0 ≤ h-a ∧ h+1+a ≤ (5*h+3)/2 := by omega

theorem tail_gap (n R j : Int) (hn : 0 ≤ n) (hr : R = n/2) (hj : R < j) :
  (j*(j+1) + 2*j*(n-2*R) + 2*R*(R-1)) -
  (R*(R+1) + 2*R*(n-2*R) + 2*R*(R-1)) ≥ 2*(R+1) := by
  have p : 0 ≤ (j-R-1)*(j+R+2) := Int.mul_nonneg (by omega) (by omega)
  have t : 0 ≤ (j-R)*(n-2*R) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem minimum_range (h s : Int) (hh : 0 ≤ h) (hs : 0 ≤ s ∧ s ≤ 4) :
  0 ≤ h ∧ h ≤ (5*h+s)/2 ∧
  ((s=2 ∨ s=3) → h+1 ≤ (5*h+s)/2) := by omega

#print axioms parity
#print axioms l_period
#print axioms f_expansion
#print axioms minima
#print axioms h_step
#print axioms h_gap
#print axioms h_gap2
#print axioms pair_gap
#print axioms pair_penalty
#print axioms pair_error
#print axioms unpaired_gap
#print axioms paired_precision
#print axioms pair_residues
#print axioms central_precision
#print axioms paired_range
#print axioms tail_gap
#print axioms minimum_range
end AsymmetricExact37
