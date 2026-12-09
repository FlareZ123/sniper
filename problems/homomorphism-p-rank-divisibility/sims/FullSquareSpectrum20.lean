import Std
import Init.Data.Nat.Lemmas

namespace FullSquareSpectrum20

def lower (p j : Nat) : Nat := j*p - j*j/4
def upper (p j : Nat) : Nat := j*p

def eligible (p b : Nat) : Prop :=
  ∃ j : Nat, 1 ≤ j ∧ j ≤ p ∧ lower p j ≤ b ∧ b ≤ upper p j

theorem overlap (p j : Nat) (h : p ≤ (j+1)*(j+1)/4+1) :
    lower p (j+1) ≤ upper p j + 1 := by
  unfold lower upper
  rw [Nat.add_mul, Nat.one_mul]
  omega

theorem odd_central_cut (m : Nat) :
    2*m ≤ (m+2)*(m+2)/4 := by
  rcases m with _ | _ | m
  · decide
  · decide
  · change 2*(m+2) ≤ (m+4)*(m+4)/4
    have h : 4*(2*(m+2)) ≤ (m+4)*(m+4) := by
      simp only [Nat.add_mul, Nat.mul_add]
      rw [Nat.mul_comm m 4]
      omega
    omega

theorem overlap_mono (p j k : Nat) (hjk : j ≤ k)
    (h : p ≤ j*j/4 + 1) :
    p ≤ k*k/4 + 1 := by
  have hsq : j*j ≤ k*k := Nat.mul_le_mul hjk hjk
  omega

theorem tail_to (p j n b : Nat) (hj : 1 ≤ j)
    (hn : j+n ≤ p) (hcut : p ≤ (j+1)*(j+1)/4+1)
    (hl : upper p j ≤ b) (hr : b ≤ upper p (j+n)) :
    eligible p b := by
  induction n with
  | zero =>
    refine ⟨j, hj, by omega, ?_, ?_⟩
    · unfold lower upper at *
      omega
    · simpa using hr
  | succ n ih =>
    by_cases h : b ≤ upper p (j+n)
    · exact ih (by omega) h
    · refine ⟨j+n+1, by omega, by omega, ?_, ?_⟩
      · have hk := overlap_mono p (j+1) (j+n+1) (by omega) hcut
        have hle := overlap p (j+n) hk
        omega
      · simpa [Nat.add_assoc] using hr

theorem odd_tail (m b : Nat) (h : 1 ≤ m)
    (hl : (m+1)*(2*m+1) ≤ b)
    (hr : b ≤ (2*m+1)*(2*m+1)) :
    eligible (2*m+1) b := by
  have hc := odd_central_cut m
  apply tail_to (2*m+1) (m+1) m b
  · omega
  · omega
  · change 2*m+1 ≤ (m+2)*(m+2)/4+1
    omega
  · exact hl
  · unfold upper
    have e : m+1+m = 2*m+1 := by omega
    simpa [e] using hr

theorem binary_tail (b : Nat) (hl : 2 ≤ b) (hr : b ≤ 4) :
    eligible 2 b := by
  apply tail_to 2 1 1 b <;> first | decide | assumption

theorem square_cut (D k : Nat) (hk : k ≤ D) :
    k*(D-k) ≤ D*D/4 := by
  let l := D-k
  have he : D=k+l := by omega
  have hmul : 4*(k*l) ≤ D*D := by
    by_cases h : k ≤ l
    · have h' : l = k+(l-k) := by omega
      rw [he, h'] at *
      simp only [Nat.add_mul, Nat.mul_add] at *
      rw [Nat.mul_comm (l-k) k] at *
      omega
    · have h' : k = l+(k-l) := by omega
      rw [he, h'] at *
      simp only [Nat.add_mul, Nat.mul_add] at *
      rw [Nat.mul_comm (k-l) l] at *
      omega
  change k*l ≤ D*D/4
  omega

theorem small_deficit_witness (p j d : Nat) (hd : d+1 ≤ j) :
    (d+1)*p - d + (j-(d+1))*p = j*p-d := by
  have e : (d+1)+(j-(d+1)) = j := by omega
  have h := congrArg (fun x => x*p) e
  rw [Nat.add_mul] at h
  have h2 : d ≤ (d+1)*p ∨ p=0 := by
    by_cases hp : p=0
    · exact Or.inr hp
    · left
      have hh := Nat.mul_le_mul_left (d+1) (show 1 ≤ p by omega)
      simp at hh
      omega
  rcases h2 with h2 | rfl
  · omega
  · simp

theorem bent_adjacent (j a : Nat) (h : 2*a+2 ≤ j) :
    a*(j-a) + (j-2*a-2) + 1 = (a+1)*(j-a-1) := by
  have e : j = (a+1)+(a+1)+(j-2*a-2) := by omega
  let z := j-2*a-2
  have e' : j = a+a+2+z := by omega
  have ea : j-a = a+2+z := by omega
  have eb : j-a-1 = a+1+z := by omega
  rw [eb, ea]
  change a*(a+2+z)+z+1=(a+1)*(a+1+z)
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  rw [show a*2 = a+a by omega]
  omega

theorem even_balanced (m : Nat) :
    m*m = (2*m)*(2*m)/4 := by
  rw [show (2*m)*(2*m) = 4*(m*m) by
    ac_rfl]
  omega

theorem odd_balanced (m : Nat) :
    m*(m+1) = (2*m+1)*(2*m+1)/4 := by
  have h : (2*m+1)*(2*m+1) = 4*(m*(m+1))+1 := by
    simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_one]
    rw [show 2*m* (2*m) = 4*(m*m) by ac_rfl]
    omega
  omega

def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + (n+1)

theorem twice_tri (n : Nat) : 2*tri n = n*(n+1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [tri, Nat.mul_add, Nat.add_mul] at *
    omega

theorem determinant_gap_implication (p b D : Nat)
    (hsmall : 1 ≤ D ∧ D ≤ p)
    (hlo : D*p-D*D/4 ≤ b) (hhi : b ≤ D*p) :
    eligible p b := by
  exact ⟨D,hsmall.1,hsmall.2,hlo,hhi⟩

#print axioms overlap
#print axioms odd_central_cut
#print axioms overlap_mono
#print axioms tail_to
#print axioms odd_tail
#print axioms binary_tail
#print axioms square_cut
#print axioms small_deficit_witness
#print axioms bent_adjacent
#print axioms even_balanced
#print axioms odd_balanced
#print axioms twice_tri
#print axioms determinant_gap_implication

end FullSquareSpectrum20
