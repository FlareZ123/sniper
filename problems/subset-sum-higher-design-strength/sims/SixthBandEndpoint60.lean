import Std.Tactic

-- Literal raw triangle at a complete slope-two complementary fiber.
def raw (p k D J T X : Nat) : Nat :=
  ((List.range k).map fun i0 =>
    let i := i0+1
    if i%p=0 then 0 else
      ((List.range (k+1-i)).filter fun j =>
        (i*X+j)%p=T ∧ (2*i+j)%D=J).length).sum

theorem terminalWitnesses :
    raw 11 76 5 2 9 2 = 46 ∧ raw 11 76 5 3 9 2 = 45 ∧
    raw 11 76 5 4 1 2 = 50 ∧ raw 7 46 5 0 2 2 = 25 := by decide

-- Algebraic elimination uses no division by the residue coefficient.
theorem clearQuadratic (A B C N M m q : Int)
    (h1 : A*m*m+B*m+C=q) (h2 : N*m=M) :
    A*M*M+B*M*N+C*N*N=q*N*N := by
  calc
    A*M*M+B*M*N+C*N*N = A*(N*m)*(N*m)+B*(N*m)*N+C*N*N := by rw [h2]
    _ = (A*m*m+B*m+C)*N*N := by
      simp only [Int.add_mul]
      ac_rfl
    _ = q*N*N := by rw [h1]

#print axioms terminalWitnesses
#print axioms clearQuadratic
