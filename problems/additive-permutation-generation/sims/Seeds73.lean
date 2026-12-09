import Std
namespace A73

inductive Group where
  | a | b | c | d
  deriving DecidableEq, Repr
inductive Slot where
  | s0 | s1 | s2 | s3 | s4 | s5 | s6 | s7
  deriving DecidableEq, Repr

open Group Slot
abbrev V := Slot → Int

def vec (x0 x1 x2 x3 x4 x5 x6 x7 : Int) : V
  | s0 => x0 | s1 => x1 | s2 => x2 | s3 => x3
  | s4 => x4 | s5 => x5 | s6 => x6 | s7 => x7

def e : Group → V
  | a => vec 0 0 1 0 0 1 0 0
  | b => vec 0 1 0 1 1 0 1 0
  | c => vec 1 0 0 0 1 0 1 1
  | d => vec 1 1 1 1 0 1 0 1

def corr : Group → V
  | a => vec (-2) 0 1 0 0 1 2 0
  | b => vec 0 (-1) 0 1 1 0 (-1) 0
  | c => vec (-1) 0 0 0 (-1) 0 1 1
  | d => vec (-1) (-1) 1 1 2 1 0 (-1)

def wa (m u : Int) : V :=
  vec (-u) (m-u) (2*u-m) (m-u) (2*u-m) (2*u-m) (2*u-m) (-u)
def wd (m u : Int) : V :=
  vec (-u) (m-u) (2*u+1-m) (m-1-u) (2*u+1-m) (2*u+1-m)
    (2*u+1-m) (-u-1)

def w (m : Int) (g : Group) (u : Int) : V :=
  match g with
  | a => wa m u
  | b => fun j => -(wa m u j)
  | c => fun j => -(wd m u j)
  | d => wd m u

def Good (m : Int) (g : Group) (u : Int) : Prop :=
  1 ≤ u ∧ u ≤ (match g with | a | b => m-1 | c | d => m-2)

def A (v : V) : V :=
  vec (v s0+v s2+v s7) (v s1+v s2+v s3) (-2*v s2+v s4+v s6)
    (v s1+v s3+v s5) (v s4-2*v s5+v s6) (v s0+v s5+v s7)
    (-2*v s0-2*v s3-2*v s6) (-2*v s1-2*v s4-2*v s7)

def D (v : V) : V :=
  vec (-v s0-v s2+v s7) (-v s1+v s2+v s3) (v s4-v s6)
    (v s1-v s3+v s5) (-v s4+v s6) (v s0-v s5-v s7) 0 0

def F (x y z : Int) : V :=
  vec (-x-z) (-2*x+y-z) x (x-y+z) (2*x-y) x y z

theorem branch_bit (g : Group) (j : Slot) : e g j = 0 ∨ e g j = 1 := by
  cases g <;> cases j <;> decide

theorem correction_bound (g : Group) (j : Slot) :
    -2 ≤ corr g j ∧ corr g j ≤ 2 := by
  cases g <;> cases j <;> decide

theorem correction_parity (g : Group) (j : Slot) :
    corr g j % 2 = e g j := by
  cases g <;> cases j <;> decide

theorem correction_identity (g : Group) (j : Slot) :
    A (corr g) j = D (e g) j := by
  cases g <;> cases j <;> decide

theorem seed_identity (m u : Int) (g : Group) (j : Slot) :
    A (w m g u) j + m * D (fun k => 1-2*e g k) j = 0 := by
  cases g <;> cases j <;> simp [A,D,w,wa,wd,e,vec] <;> omega

theorem variation_kernel (x y z : Int) (j : Slot) : A (F x y z) j = 0 := by
  cases j <;> simp [A,F,vec] <;> omega

theorem seed_bounds (m u : Int) (g : Group) (j : Slot)
    (hm : 3 ≤ m) (hu : Good m g u) :
    -(m-1) ≤ w m g u j ∧ w m g u j ≤ m-1 := by
  cases g <;> cases j <;> simp [Good,w,wa,wd,vec] at * <;> omega

theorem seed_label_injective (m u v : Int) (g k : Group) (j : Slot)
    (hm : 3 ≤ m) (hu : Good m g u) (hv : Good m k v)
    (he : e g j = e k j) (hw : w m g u j = w m k v j) :
    g = k ∧ u = v := by
  cases g <;> cases k <;> cases j <;>
    simp [Good,e,w,wa,wd,vec] at * <;> omega

#print axioms branch_bit
#print axioms correction_bound
#print axioms correction_parity
#print axioms correction_identity
#print axioms seed_identity
#print axioms variation_kernel
#print axioms seed_bounds
#print axioms seed_label_injective

end A73
