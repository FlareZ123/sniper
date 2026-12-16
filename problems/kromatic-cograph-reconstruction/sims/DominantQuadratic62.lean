import Std
set_option warningAsError true
namespace DominantQuadratic62

-- The exact clique-polynomial evaluation identity for a 2+2 join.
theorem join22_eval (q m e n f : Int) :
    q^4 - (m+n)*q^3 + (e+f+m*n)*q^2 - (m*f+e*n)*q + e*f =
      (q^2-m*q+e)*(q^2-n*q+f) := by grind

-- A strict root bound after clearing denominators (integer parameter version).
theorem strict_induced_defect (q delta M E m e : Int)
    (hroot : q^2-M*q+E=0) (hd : delta < q) (hm : m < M)
    (hbound : E-e <= delta*(M-m)) : 0 < q^2-m*q+e := by
  have hpos : 0 < M-m := by omega
  have hmul := Int.mul_lt_mul_of_pos_right hd hpos
  have hid : q^2-m*q+e = (q^2-M*q+E)+q*(M-m)-(E-e) := by grind
  rw [hid, hroot]
  omega

-- Triangular convolution exponent substitution, with explicit integral inverse.
def conv (M E : Int) (v : Int × Int × Int × Int) : Int × Int × Int × Int :=
  (v.1, M*v.1+v.2.1, E*v.1+M*v.2.1+v.2.2.1,
    E*v.2.1+M*v.2.2.1+v.2.2.2)
def inv (M E : Int) (v : Int × Int × Int × Int) : Int × Int × Int × Int :=
  let x := v.1
  let y := v.2.1-M*x
  let z := v.2.2.1-E*x-M*y
  let w := v.2.2.2-E*y-M*z
  (x,y,z,w)
theorem inv_conv (M E x y z w : Int) :
    inv M E (conv M E (x,y,z,w)) = (x,y,z,w) := by
  simp [inv, conv]
  constructor <;> grind

theorem conv_inv (M E x y z w : Int) :
    conv M E (inv M E (x,y,z,w)) = (x,y,z,w) := by
  simp [inv, conv]
  constructor <;> grind

-- A proper selected vertex set misses a triangle in a 2+2 join.
-- The premises are precisely monotone vertex/edge counts and nonempty edge sides.
theorem triangle_count_strict (M E N F m e n f : Nat)
    (hm : m <= M) (he : e <= E) (hn : n <= N) (hf : f <= F)
    (hE : 0 < E) (hF : 0 < F) (hproper : m < M ∨ n < N) :
    m*f+e*n < M*F+E*N := by
  rcases hproper with h | h
  · have h1 : m*f <= m*F := Nat.mul_le_mul_left m hf
    have h2 : m*F < M*F := Nat.mul_lt_mul_of_pos_right h hF
    have h3 : e*n <= E*N := Nat.mul_le_mul he hn
    omega
  · have h1 : e*n <= E*n := Nat.mul_le_mul_right n he
    have h2 : E*n < E*N := Nat.mul_lt_mul_of_pos_left h hE
    have h3 : m*f <= M*F := Nat.mul_le_mul hm hf
    omega

theorem triangle_count_monotone (M E N F m e n f : Nat)
    (hm : m <= M) (he : e <= E) (hn : n <= N) (hf : f <= F) :
    m*f+e*n <= M*F+E*N :=
  Nat.add_le_add (Nat.mul_le_mul hm hf) (Nat.mul_le_mul he hn)

theorem four_clique_count_monotone (E F e f : Nat)
    (he : e <= E) (hf : f <= F) : e*f <= E*F := Nat.mul_le_mul he hf

theorem residual_width_zero (a b total : Nat) (hadd : a+b=total)
    (hwidth : total <= b) : a=0 := by omega

#print axioms join22_eval
#print axioms strict_induced_defect
#print axioms inv_conv
#print axioms conv_inv
#print axioms triangle_count_strict
#print axioms triangle_count_monotone
#print axioms four_clique_count_monotone
#print axioms residual_width_zero
end DominantQuadratic62
