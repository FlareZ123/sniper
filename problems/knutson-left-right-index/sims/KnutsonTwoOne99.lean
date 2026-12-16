import Std

/-! Independent review of Duro Q2.2-2.3. We use D_16 = C_8 ⋊ C_2,
not the author's permutation multiplication table. Coefficients are arbitrary
integers; positive index is stated as an actual attained minimum. -/
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace KnutsonTwoOne99
abbrev G := Fin 8 × Bool

local instance decidableForallG (P : G → Prop) [∀ g, Decidable (P g)] :
    Decidable (∀ g : G, P g) :=
  decidable_of_iff (∀ a : Fin 8, ∀ b : Bool, P (a,b)) Prod.forall.symm

def mul (a b : G) : G :=
  (if a.2 then a.1 - b.1 else a.1 + b.1, a.2 != b.2)
def e : G := (0,false)
def inv (a : G) : G := (if a.2 then a.1 else 0-a.1, a.2)

theorem group_laws :
    (∀ a b c : G, mul (mul a b) c = mul a (mul b c)) ∧
    (∀ a : G, mul e a = a ∧ mul a e = a ∧ mul (inv a) a = e ∧ mul a (inv a) = e) := by decide

abbrev E := G → Int

def elems : List G := [(0,false),(0,true),(1,false),(1,true),(2,false),(2,true),(3,false),(3,true),(4,false),(4,true),(5,false),(5,true),(6,false),(6,true),(7,false),(7,true)]
theorem elems_all : ∀ a : G, a ∈ elems := by decide
theorem elems_distinct : elems.Nodup := by decide

def conv (a b : E) (k : G) : Int :=
  (elems.map fun i => (elems.map fun j => if mul i j = k then a i*b j else 0).sum).sum

-- x=(1+2t^3+t^4)(1+s), y=1+ts+t²s-t³, z=1+t²+t⁴+t⁶.
def x : E := fun g => if g.1=0 ∨ g.1=4 then 1 else if g.1=3 then 2 else 0
def y : E := fun g => if g=(0,false) ∨ g=(1,true) ∨ g=(2,true) then 1 else if g=(3,false) then -1 else 0
def z : E := fun g => if g=(0,false) ∨ g=(2,false) ∨ g=(4,false) ∨ g=(6,false) then 1 else 0

def reg (n : Int) : E := fun _ => n

theorem x_genuine : (∀ g : G, 0 ≤ x g) ∧ (elems.map x).sum=8 := by decide

theorem right_one : ∀ k : G, conv y x k = reg 1 k := by decide

theorem left_two : ∀ k : G, conv x z k = reg 2 k := by decide

def fold (w : E) (i : Fin 8) : Int := w (i,false) + w (0-i,true)

theorem rotation_dual (w : E) :
    -(conv x w (0,false)) + conv x w (4,false) + 2*conv x w (5,false) = 4*(fold w 1+fold w 2) := by
  simp [conv,elems,x,mul,fold]
  omega

theorem left_divisibility (w : E) (n : Int) (h : ∀ k : G, conv x w k=reg n k) : 2 ∣ n := by
  have h0 := h (0,false)
  have h4 := h (4,false)
  have h5 := h (5,false)
  have hd := rotation_dual w
  rw [h0,h4,h5] at hd
  simp [reg] at hd
  exact ⟨fold w 1+fold w 2,by omega⟩

-- Exact minima quantified over every integer virtual inverse.
def IsIndex (right : Bool) (a : E) (n : Int) : Prop :=
  0<n ∧ (∃ w : E, ∀ k : G, (if right then conv w a k else conv a w k)=reg n k) ∧
  ∀ m : Int, 0<m → (∃ w : E, ∀ k : G, (if right then conv w a k else conv a w k)=reg m k) → n≤m

theorem exact_counterexample : IsIndex false x 2 ∧ IsIndex true x 1 := by
  constructor
  · refine ⟨by decide,⟨z,by simpa using left_two⟩,?_⟩
    intro m hm hw
    obtain ⟨w,hw⟩ := hw
    have hd := left_divisibility w m (by simpa using hw)
    omega
  · refine ⟨by decide,⟨y,by simpa using right_one⟩,?_⟩
    intro m hm _
    omega

#print axioms group_laws
#print axioms elems_all
#print axioms elems_distinct
#print axioms x_genuine
#print axioms right_one
#print axioms left_two
#print axioms rotation_dual
#print axioms left_divisibility
#print axioms exact_counterexample
end KnutsonTwoOne99
