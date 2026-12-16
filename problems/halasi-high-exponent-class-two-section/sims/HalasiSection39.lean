import Std

namespace HalasiSection39

/-- Six coordinates of a 4-by-4 unitriangular matrix over F₂,
ordered 12,23,34,13,24,14. -/
structure UT4 where
  a : Bool
  b : Bool
  c : Bool
  d : Bool
  e : Bool
  f : Bool
  deriving DecidableEq, Repr

def mul (u v : UT4) : UT4 :=
  ⟨u.a ^^ v.a, u.b ^^ v.b, u.c ^^ v.c,
   u.d ^^ v.d ^^ (u.a && v.b),
   u.e ^^ v.e ^^ (u.b && v.c),
   u.f ^^ v.f ^^ (u.a && v.e) ^^ (u.d && v.c)⟩

def inv (u : UT4) : UT4 :=
  ⟨u.a, u.b, u.c, u.d ^^ (u.a && u.b), u.e ^^ (u.b && u.c),
   u.f ^^ (u.a && u.e) ^^ (u.d && u.c) ^^ (u.a && u.b && u.c)⟩

def comm (u v : UT4) : UT4 := mul (mul (mul (inv u) (inv v)) u) v

def one : UT4 := ⟨false,false,false,false,false,false⟩
def top : UT4 := ⟨false,false,false,false,false,true⟩

theorem kernel_square (d e f : Bool) :
    mul ⟨false,false,false,d,e,f⟩ ⟨false,false,false,d,e,f⟩ = one := by
  cases d <;> cases e <;> cases f <;> decide

theorem lifted_triple : ∀ (d₁ e₁ f₁ d₂ e₂ f₂ d₃ e₃ f₃ : Bool),
    comm (comm ⟨true,false,false,d₁,e₁,f₁⟩ ⟨false,true,false,d₂,e₂,f₂⟩)
      ⟨false,false,true,d₃,e₃,f₃⟩ = top := by
  decide

theorem top_nontrivial : top ≠ one := by decide

end HalasiSection39
#print axioms HalasiSection39.kernel_square
#print axioms HalasiSection39.lifted_triple
#print axioms HalasiSection39.top_nontrivial
