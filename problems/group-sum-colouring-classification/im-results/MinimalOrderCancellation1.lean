import Std

theorem reduced_form_theta (a c y : Int) :
  (y+1)*(a-y)*(c-y) - y*(a-y-1)*(c-y-1) = a*c-y*(y+1) := by
  simp only [Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul, Int.mul_one,
    Int.one_mul, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  omega

theorem reduced_form_budget_identity (a c y : Int) :
    a*c-y*(y+1)-1-2*(a+c-y-2) = (a-2)*(c-2)-y*y+y-1 := by
  simp only [Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul, Int.mul_one,
    Int.one_mul, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  omega

theorem reduced_form_budget (a c y : Int) (ha : 3 ≤ a) (hc : a ≤ c)
    (hy : 1 ≤ y) (hy' : 2*y ≤ a-1) :
    2*(a+c-y-2) ≤ a*c-y*(y+1)-1 := by
  have h1 : y ≤ a-2 := by omega
  have h2 : y ≤ c-2 := by omega
  have h : y*y ≤ (a-2)*(c-2) := Int.mul_le_mul h1 h2 (by omega) (by omega)
  have he := reduced_form_budget_identity a c y
  omega

structure Sig where
  n : Nat
  b : Nat
  d : Nat
  p : Bool
  deriving DecidableEq

def leaf : Sig := ⟨1,1,1,false⟩
def ext (s : Sig) : Sig := ⟨s.n+1,s.b+s.d,s.d,!s.p⟩
def exts (s : Sig) (k : Nat) : Sig := Nat.rec s (fun _ x => ext x) k
def glue (s t : Sig) : Sig := ⟨s.n+t.n-1,s.b*t.b,s.b*t.d+t.b*s.d-s.d*t.d,s.p⟩
def mark (s : Sig) : Sig := ⟨s.n,s.b,s.b,s.p⟩
def tree17 : Sig := mark (exts (glue (exts leaf 2) (exts (glue (exts leaf 2) (exts leaf 2)) 2)) 8)
def tree41 : Sig := mark (exts (glue (ext leaf) (exts (glue (ext leaf) (glue (exts leaf 3) (exts (glue (ext leaf) (ext leaf)) 2))) 2)) 5)

theorem tree17_signature : tree17 = ⟨17,289,289,false⟩ := by decide
theorem tree41_signature : tree41 = ⟨17,1681,1681,false⟩ := by decide
#print axioms reduced_form_theta
#print axioms reduced_form_budget_identity
#print axioms reduced_form_budget
#print axioms tree17_signature
#print axioms tree41_signature
