import Std

namespace Exception88

-- Unreduced exact fractions: equality checked by cross multiplication.
structure Fr where
  num : Int
  den : Int
  deriving Repr

def fi (n : Int) : Fr := ⟨n,1⟩
def fadd (x y : Fr) : Fr := ⟨x.num*y.den+y.num*x.den,x.den*y.den⟩
def fneg (x : Fr) : Fr := ⟨-x.num,x.den⟩
def fsub (x y : Fr) : Fr := fadd x (fneg y)
def fmul (x y : Fr) : Fr := ⟨x.num*y.num,x.den*y.den⟩
def fdiv (x y : Fr) : Fr := ⟨x.num*y.den,x.den*y.num⟩
def feq (x y : Fr) : Prop := x.den ≠ 0 ∧ y.den ≠ 0 ∧ x.num*y.den=y.num*x.den
instance : Add Fr := ⟨fadd⟩
instance : Sub Fr := ⟨fsub⟩
instance : Mul Fr := ⟨fmul⟩
instance : Div Fr := ⟨fdiv⟩
instance : Neg Fr := ⟨fneg⟩
instance (n : Nat) : OfNat Fr n := ⟨fi n⟩

-- A pair represents the affine expression a*C+b over Q.
structure Aff where
  a : Fr
  b : Fr
  deriving Repr

def add (x y : Aff) : Aff := ⟨x.a+y.a,x.b+y.b⟩
def scale (r : Fr) (x : Aff) : Aff := ⟨r*x.a,r*x.b⟩
def const (r : Fr) : Aff := ⟨0,r⟩
def aeq (x y : Aff) : Prop := feq x.a y.a ∧ feq x.b y.b

def n : Fr := 4/9

def binomHalf : Nat → Fr
  | 0 => 1
  | j+1 => binomHalf j * (1/2 - fi j) / fi (j+1)

def shifted : Nat → Aff
  | 0 => ⟨1,0⟩
  | j+1 => scale ((1/2 - (n+fi j)) / (n+fi (j+1))) (shifted j)

def delta : Nat → Aff
  | 0 => const (-1/(2*n))
  | j+1 => scale (-1) (shifted (j+1))

def sd (j : Nat) : Aff := (List.range (j+1)).foldl
  (fun acc i => add acc (scale (binomHalf i) (delta (j-i)))) (const 0)

def z : Aff := ⟨1,-1/(2*n)⟩

def coeff (j : Nat) : Aff :=
  add (add (scale (-2) (add (scale n (sd j)) (if j=0 then const 0 else scale (n-1) (sd (j-1)))))
      (const (2*binomHalf j-(if j≤1 then 3 else 0))))
    (if j=0 then const 0 else scale (-2*(2*n-1)*binomHalf (j-1)) z)

theorem coeff0 : aeq (coeff 0) ⟨0,0⟩ := by unfold aeq feq; decide
theorem coeff3 : aeq (coeff 3) ⟨-3836/106392,39897/106392⟩ := by unfold aeq feq; decide
theorem coeff4 : aeq (coeff 4) ⟨2716/130944,-27621/130944⟩ := by unfold aeq feq; decide

theorem determinant : (3836 : Int)*27621 - 2716*39897 = -(2^4*3^2*7^2*11*31) := by decide
theorem residue_elimination (p c : Int)
    (h3 : (3836*c-39897)%p=0) (h4 : (2716*c-27621)%p=0) :
    2406096%p=0 := by
  have d3 : p ∣ 3836*c-39897 := Int.dvd_iff_emod_eq_zero.mpr h3
  have d4 : p ∣ 2716*c-27621 := Int.dvd_iff_emod_eq_zero.mpr h4
  have a : p ∣ 2716*(3836*c-39897) := Int.dvd_mul_of_dvd_right d3
  have b : p ∣ 3836*(2716*c-27621) := Int.dvd_mul_of_dvd_right d4
  have d := Int.dvd_sub b a
  have eq : 3836*(2716*c-27621)-2716*(3836*c-39897)=2406096 := by
    simp only [Int.mul_sub, ← Int.mul_assoc]
    omega
  rw [eq] at d
  exact Int.dvd_iff_emod_eq_zero.mp d

#print axioms coeff0
#print axioms coeff3
#print axioms coeff4
#print axioms determinant
#print axioms residue_elimination
end Exception88
