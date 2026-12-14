import Std

namespace MPFQuadraticBias98

theorem affine_term (b c x y : Bool) (h : x = false ∨ y = false) :
    ((Bool.xor b x) && (Bool.xor c y)) =
      Bool.xor (Bool.xor (b && c) (x && c)) (b && y) := by
  cases b <;> cases c <;> cases x <;> cases y <;> simp_all [Bool.xor]

def xorSum {α : Type} (f : α → Bool) : List α → Bool
  | [] => false
  | a :: as => Bool.xor (f a) (xorSum f as)

theorem xor_four (a b c d : Bool) :
    Bool.xor (Bool.xor a b) (Bool.xor c d) =
      Bool.xor (Bool.xor a c) (Bool.xor b d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem xorSum_split {α : Type} (f g : α → Bool) (l : List α) :
    xorSum (fun a => Bool.xor (f a) (g a)) l =
      Bool.xor (xorSum f l) (xorSum g l) := by
  induction l with
  | nil => rfl
  | cons a as ih =>
    simp only [xorSum, ih]
    exact xor_four _ _ _ _

theorem xorSum_congr {α : Type} (f g : α → Bool) (l : List α)
    (h : ∀ a, a ∈ l → f a = g a) : xorSum f l = xorSum g l := by
  induction l with
  | nil => rfl
  | cons a as ih =>
    simp only [xorSum]
    rw [h a (by simp), ih (fun v hv => h v (by simp [hv]))]

/-- A product entry is affine whenever the two variable factors cannot both
    vary at the same intermediate. Applies to good vertices and the
    exceptional-core intermediates with one low factor fixed. -/
theorem parity_affine {α : Type} (b c x y : α → Bool) (l : List α)
    (h : ∀ a, a ∈ l → x a = false ∨ y a = false) :
    xorSum (fun a => (Bool.xor (b a) (x a)) && (Bool.xor (c a) (y a))) l =
      Bool.xor (Bool.xor (xorSum (fun a => b a && c a) l)
                        (xorSum (fun a => x a && c a) l))
               (xorSum (fun a => b a && y a) l) := by
  have h1 := xorSum_congr
    (fun a => (Bool.xor (b a) (x a)) && (Bool.xor (c a) (y a)))
    (fun a => Bool.xor (Bool.xor (b a && c a) (x a && c a)) (b a && y a)) l
    (fun a ha => affine_term _ _ _ _ (h a ha))
  rw [h1, xorSum_split, xorSum_split]

structure Q where
  num : Nat
  den : Nat

def qa (x y : Q) : Q := ⟨x.num*y.den+y.num*x.den,x.den*y.den⟩
def qm (x y : Q) : Q := ⟨x.num*y.num,x.den*y.den⟩
def lt (x y : Q) : Prop := x.num*y.den < y.num*x.den
infixl:65 " +q " => qa
infixl:70 " *q " => qm

theorem b_bound : lt ⟨1,512*17⟩ ⟨1,8192⟩ := by unfold lt; decide
theorem entropy_bound : lt ⟨1,2^16*17⟩ ⟨1,2^20⟩ := by unfold lt; decide
theorem exceptional_fraction : lt (⟨1,8192⟩ +q ⟨1,32⟩) ⟨1,16⟩ := by unfold lt; decide
theorem balanced_zero : lt (⟨2,128⟩ +q ⟨1,2⟩ *q (⟨5,8192⟩ +q ⟨1,2^20⟩)) ⟨1,4⟩ := by unfold lt; decide
theorem balanced_margin : lt (⟨2,128*64⟩ +q ⟨5,8192⟩ +q ⟨1,2^20⟩ +q ⟨1,256⟩) ⟨1,128⟩ := by unfold lt; decide
theorem large_margin : lt (⟨1,8192⟩ +q ⟨5,8192⟩ +q ⟨1,2^20⟩ +q ⟨1,512⟩) ⟨1,256⟩ := by unfold lt; decide
theorem small_margin : lt (⟨1,2⟩ *q (⟨1,8192⟩ +q ⟨4,8192⟩ +q ⟨1,2^20⟩) +q ⟨1,32⟩) ⟨49,1024⟩ := by unfold lt; decide
theorem rectangle_half : 4 ≤ 2*3 := by decide
theorem packing_area : 32*11 ≥ 256 := by decide
theorem retained_dim : 256+224=463+17 := by decide

#print axioms affine_term
#print axioms parity_affine
#print axioms b_bound
#print axioms entropy_bound
#print axioms exceptional_fraction
#print axioms balanced_zero
#print axioms balanced_margin
#print axioms large_margin
#print axioms small_margin
#print axioms rectangle_half
#print axioms packing_area
#print axioms retained_dim

end MPFQuadraticBias98
