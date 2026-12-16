import Std

namespace MPFAllBias98

/-- Arithmetic behind the binomial-count transfer. -/
theorem transfer_count (x y old new : Nat) (hxy : y+2 ≤ x)
    (hratio : x*old = (y+1)*new) : old ≤ new := by
  have hy : y+1 ≤ x := by omega
  have h := Nat.mul_le_mul_right old hy
  rw [hratio] at h
  exact Nat.le_of_mul_le_mul_left h (by omega)

theorem transfer_square_drop (b t : Nat) :
    (b+t+1)*(b+t+1)+(b+1)*(b+1)+2 ≤ (b+t+2)*(b+t+2)+b*b := by
  simp only [Nat.add_mul, Nat.mul_add]
  omega

structure Q where
  num : Nat
  den : Nat

def qa (x y : Q) : Q := ⟨x.num*y.den+y.num*x.den,x.den*y.den⟩
def qm (x y : Q) : Q := ⟨x.num*y.num,x.den*y.den⟩
def lt (x y : Q) : Prop := x.num*y.den < y.num*x.den
infixl:65 " +q " => qa
infixl:70 " *q " => qm

theorem entropy_at_zero : lt (⟨2,128⟩ +q ⟨1,2*65536⟩) ⟨1,4⟩ := by unfold lt; decide
theorem balanced_margin : lt (⟨2,128*64⟩ +q ⟨1,8192⟩ +q ⟨1,65536⟩ +q ⟨1,256⟩) ⟨1,128⟩ := by unfold lt; decide
theorem large_margin : lt (⟨1,4096⟩ +q ⟨1,65536⟩ +q ⟨1,512⟩) ⟨1,256⟩ := by unfold lt; decide
theorem small_margin : lt (⟨1,2⟩ *q (⟨1,4096⟩ +q ⟨1,65536⟩) +q ⟨1,32⟩) ⟨49,1024⟩ := by unfold lt; decide
theorem b_bound : lt ⟨1,512*17⟩ ⟨1,8192⟩ := by unfold lt; decide
theorem error_entropy_bound : lt ⟨5,2^19*17⟩ ⟨1,65536⟩ := by unfold lt; decide
theorem delta_bound : lt ⟨1,2^19*17^2⟩ ⟨1,2^20⟩ := by unfold lt; decide
theorem retained_dim : 256+224=463+17 := by decide

#print axioms transfer_count
#print axioms transfer_square_drop
#print axioms entropy_at_zero
#print axioms balanced_margin
#print axioms large_margin
#print axioms small_margin
#print axioms b_bound
#print axioms error_entropy_bound
#print axioms delta_bound
#print axioms retained_dim

end MPFAllBias98
