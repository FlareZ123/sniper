import Std

/-! Independent review of Duro Q2.2-2.3. We use D_6 = C_3 ⋊ C_2,
not the author's permutation multiplication table. Coefficients are arbitrary
integers; positive index is stated as an actual attained minimum. -/
namespace KnutsonDihedral99
abbrev G := Fin 3 × Bool

local instance decidableForallG (P : G → Prop) [∀ g, Decidable (P g)] :
    Decidable (∀ g : G, P g) :=
  decidable_of_iff (∀ a : Fin 3, ∀ b : Bool, P (a,b)) Prod.forall.symm

def mul (a b : G) : G :=
  (if a.2 then a.1 - b.1 else a.1 + b.1, a.2 != b.2)
def e : G := (0,false)
def inv (a : G) : G := (if a.2 then a.1 else 0-a.1, a.2)

theorem group_laws :
    (∀ a b c : G, mul (mul a b) c = mul a (mul b c)) ∧
    (∀ a : G, mul e a = a ∧ mul a e = a ∧ mul (inv a) a = e ∧ mul a (inv a) = e) := by decide

-- The semidirect normal form maps to the author's permutations via t^i s^j,
-- where t=(1,2,0), s=(0,2,1). This checks all six maps and compositions.
def action (a : G) (v : Fin 3) : Fin 3 :=
  if a.2 then a.1 - v else a.1 + v

theorem action_faithful :
    (∀ a : G, ∀ v w : Fin 3, action a v = action a w → v=w) ∧
    (∀ a b : G, (∀ v : Fin 3, action a v = action b v) → a=b) ∧
    (∀ a b : G, ∀ v : Fin 3, action (mul a b) v = action a (action b v)) := by decide

abbrev E := G → Int

def elems : List G := [(0,false),(1,false),(2,false),(0,true),(1,true),(2,true)]
theorem elems_all : ∀ a : G, a ∈ elems := by decide
theorem elems_distinct : elems.Nodup := by decide

def conv (a b : E) (k : G) : Int :=
  (elems.map fun i => (elems.map fun j => if mul i j = k then a i*b j else 0).sum).sum

def x : E := fun g => if g.1=0 then 2 else if g.1=1 then 1 else 0
-- y=-1+s+ts, z=1+t+ts

def y : E := fun g => if g=(0,false) then -1 else if g=(0,true) ∨ g=(1,true) then 1 else 0

def z : E := fun g => if g=(0,false) ∨ g=(1,false) ∨ g=(1,true) then 1 else 0

def reg (n : Int) : E := fun _ => n

theorem x_genuine : (∀ g : G, 0 ≤ x g) ∧ (elems.map x).sum=6 := by decide

theorem right_one : ∀ k : G, conv y x k = reg 1 k := by decide

theorem left_three : ∀ k : G, conv x z k = reg 3 k := by decide

-- Define the folded coefficients of (1+s)w at the rotations.
def fold (w : E) (i : Fin 3) : Int := w (i,false) + w (0-i,true)

-- A direct normal-form convolution formula with three arbitrary coefficients.
theorem rot0 (w : E) : conv x w (0,false) = 2*fold w 0 + fold w 2 := by
  simp [conv,elems,x,mul,fold]
  omega

theorem rot1 (w : E) : conv x w (1,false) = 2*fold w 1 + fold w 0 := by
  simp [conv,elems,x,mul,fold]
  omega

theorem rot2 (w : E) : conv x w (2,false) = 2*fold w 2 + fold w 1 := by
  simp [conv,elems,x,mul,fold]
  omega

theorem left_divisibility (w : E) (n : Int) (h : ∀ k : G, conv x w k=reg n k) : 3 ∣ n := by
  have h0 := h (0,false)
  have h1 := h (1,false)
  have h2 := h (2,false)
  rw [rot0] at h0
  rw [rot1] at h1
  rw [rot2] at h2
  simp [reg] at h0 h1 h2
  have he : n=3*fold w 0 := by omega
  exact ⟨fold w 0,he⟩

-- Literal minima over positive integers and all virtual modules.
def IsIndex (right : Bool) (a : E) (n : Int) : Prop :=
  0<n ∧ (∃ w : E, ∀ k : G, (if right then conv w a k else conv a w k)=reg n k) ∧
  ∀ m : Int, 0<m → (∃ w : E, ∀ k : G, (if right then conv w a k else conv a w k)=reg m k) → n≤m

theorem exact_counterexample : IsIndex false x 3 ∧ IsIndex true x 1 := by
  constructor
  · refine ⟨by decide,⟨z,by simpa using left_three⟩,?_⟩
    intro m hm hw
    obtain ⟨w,hw⟩ := hw
    have hd := left_divisibility w m (by simpa using hw)
    omega
  · refine ⟨by decide,⟨y,by simpa using right_one⟩,?_⟩
    intro m hm _
    omega

#print axioms group_laws
#print axioms action_faithful
#print axioms elems_all
#print axioms elems_distinct
#print axioms x_genuine
#print axioms right_one
#print axioms left_three
#print axioms rot0
#print axioms rot1
#print axioms rot2
#print axioms left_divisibility
#print axioms exact_counterexample
end KnutsonDihedral99
