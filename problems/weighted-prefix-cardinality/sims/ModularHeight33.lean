import Std
set_option warningAsError true
set_option maxHeartbeats 0
namespace ModularHeight33

def score (A j : Int) : Int := 3*A-2*j

theorem score_add (A B j k : Int) : score (A+B) (j+k) = score A j + score B k := by
  simp [score]; omega

theorem modular_boundary (A B j k M u v : Int)
    (hu : score A j = M*u) (hv : score B k = M*v) :
    score (A+B) (j+k) = M*(u+v) := by
  rw [score_add,hu,hv,Int.mul_add]

theorem score_bound (A j : Int) (ha : 0 ≤ A) (hj : A ≤ j) :
    -2*j ≤ score A j ∧ score A j ≤ j := by
  simp [score]; omega

theorem small_root_exact (M z k : Int) (hm : 0 < M)
    (hz : z = M*k) (hlo : -M < z) (hhi : z < M) : z = 0 := by
  by_cases hk : k = 0
  · simp [hz,hk]
  · have hh : k ≤ -1 ∨ 1 ≤ k := by omega
    rcases hh with h|h
    · have h' := Int.mul_le_mul_of_nonneg_left h (by omega : 0 ≤ M)
      simp at h'
      omega
    · have h' := Int.mul_le_mul_of_nonneg_left h (by omega : 0 ≤ M)
      simp at h'
      omega

theorem progression_spacing (M a b k : Int) (hm : 0 < M)
    (hab : a < b) (h : 3*(b-a)=M*k) : M ≤ 3*(b-a) := by
  have hk : 1 ≤ k := by
    by_cases hn : 1 ≤ k
    · exact hn
    · have hn' : k ≤ 0 := by omega
      have hh := Int.mul_le_mul_of_nonneg_left hn' (by omega : 0 ≤ M)
      simp at hh
      omega
  have hh := Int.mul_le_mul_of_nonneg_left hk (by omega : 0 ≤ M)
  simp at hh
  omega

theorem quotient_residue_even (W B : Nat) (hw : 2 ∣ W) (hb : 2 ∣ B) :
    W % B + B*(W/B) = W ∧ 2 ∣ W%B := by
  refine ⟨Nat.mod_add_div W B, ?_⟩
  apply Nat.dvd_of_mod_eq_zero
  rw [Nat.mod_mod_of_dvd W hb, Nat.mod_eq_zero_of_dvd hw]

theorem residue_trim_bound (R T E K H U err : Nat)
    (hk : R ≤ K+E) (hh : T ≤ H+E) (hu : min K H ≤ U+err) :
    min R T ≤ U+E+err := by omega

theorem header_legal (A j ell a : Nat) (hj : 0 < j) (ha : A ≤ j)
    (he : ell ≤ j) (hlo : a*j ≤ A*ell) (hhi : A*ell < (a+1)*j) :
    a ≤ A ∧ A-a ≤ j-ell := by
  have h1 := Nat.mul_le_mul_left A he
  have h2 := Nat.mul_le_mul_right (j-ell) ha
  have hj' : ell+(j-ell)=j := by omega
  have h3 : A*ell + A*(j-ell)=A*j := by rw [← Nat.mul_add,hj']
  have h4 : (a+1)*j=a*j+j := by rw [Nat.add_mul,Nat.one_mul]
  have h5 : A*j ≤ A*ell+j*(j-ell) := by omega
  have h6 : A*j < (a+1)*j+j*(j-ell) := by omega
  have h7 : (a+1+j-ell)*j = (a+1)*j+(j-ell)*j := by
    have ht : a+1+j-ell=a+1+(j-ell) := by omega
    rw [ht,Nat.add_mul]
  constructor
  · by_cases hn : a ≤ A
    · exact hn
    · have hn' : A+1 ≤ a := by omega
      have h8 := Nat.mul_le_mul_right j hn'
      rw [Nat.add_mul,Nat.one_mul] at h8
      omega
  · by_cases hn : A-a ≤ j-ell
    · exact hn
    · have hn' : a+1+(j-ell) ≤ A := by omega
      have h8 := Nat.mul_le_mul_right j hn'
      rw [Nat.add_mul] at h8
      have h9 : (j-ell)*j=j*(j-ell) := Nat.mul_comm _ _
      omega

#print axioms score_add
#print axioms modular_boundary
#print axioms score_bound
#print axioms small_root_exact
#print axioms progression_spacing
#print axioms quotient_residue_even
#print axioms residue_trim_bound
#print axioms header_legal
end ModularHeight33
