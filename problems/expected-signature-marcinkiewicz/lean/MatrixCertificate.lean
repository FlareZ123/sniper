/-- Exact integer matrix certificate for the cubic-PBW obstruction. -/
inductive I2 where
  | i0 | i1
  deriving DecidableEq, Repr

inductive I4 where
  | i0 | i1 | i2 | i3
  deriving DecidableEq, Repr

abbrev Mat2 := I2 -> I2 -> Int
abbrev Mat4 := I4 -> I4 -> Int

def mat2 (a b c d : Int) : Mat2 := fun i j =>
  match i, j with
  | .i0, .i0 => a
  | .i0, .i1 => b
  | .i1, .i0 => c
  | .i1, .i1 => d

def add2 (A B : Mat2) : Mat2 := fun i j => A i j + B i j
def sub2 (A B : Mat2) : Mat2 := fun i j => A i j - B i j
def sum2 (f : I2 -> Int) : Int := f .i0 + f .i1
def mul2 (A B : Mat2) : Mat2 := fun i j => sum2 (fun k => A i k * B k j)

def add4 (A B : Mat4) : Mat4 := fun i j => A i j + B i j
def sub4 (A B : Mat4) : Mat4 := fun i j => A i j - B i j
def scale4 (c : Int) (A : Mat4) : Mat4 := fun i j => c * A i j
def sum4 (f : I4 -> Int) : Int := f .i0 + f .i1 + f .i2 + f .i3
def mul4 (A B : Mat4) : Mat4 := fun i j => sum4 (fun k => A i k * B k j)

/-- For column-major vectorization, D_A(T)=AT+TA^T has matrix I⊗A+A⊗I. -/
def dRep (A : Mat2) : Mat4 :=
  let a := A .i0 .i0
  let b := A .i0 .i1
  let c := A .i1 .i0
  let d := A .i1 .i1
  fun i j =>
    match i, j with
    | .i0, .i0 => 2 * a
    | .i0, .i1 => b
    | .i0, .i2 => b
    | .i0, .i3 => 0
    | .i1, .i0 => c
    | .i1, .i1 => a + d
    | .i1, .i2 => 0
    | .i1, .i3 => b
    | .i2, .i0 => c
    | .i2, .i1 => 0
    | .i2, .i2 => a + d
    | .i2, .i3 => b
    | .i3, .i0 => 0
    | .i3, .i1 => c
    | .i3, .i2 => c
    | .i3, .i3 => 2 * d

/-- The PBW symmetrization of x*x*[x,y] is xx[x,y]+x[x,y]x+[x,y]xx. -/
def evalX2Z (X Y : Mat2) : Mat2 :=
  let Z := sub2 (mul2 X Y) (mul2 Y X)
  add2
    (add2 (mul2 (mul2 X X) Z) (mul2 (mul2 X Z) X))
    (mul2 Z (mul2 X X))

def evalDX2Z (X Y : Mat2) : Mat4 :=
  let DX := dRep X
  let DY := dRep Y
  let DZ := sub4 (mul4 DX DY) (mul4 DY DX)
  add4
    (add4 (mul4 (mul4 DX DX) DZ) (mul4 (mul4 DX DZ) DX))
    (mul4 DZ (mul4 DX DX))

def M : Mat2 := mat2 (-1) (-1) 1 (-1)
def N : Mat2 := mat2 (-1) (-1) 1 0
def B : Mat2 := evalX2Z M N
def C : Mat4 := evalDX2Z M N

def BsquareProp : Prop :=
  mul2 B B .i0 .i0 = 4 ∧ mul2 B B .i0 .i1 = 0 ∧
  mul2 B B .i1 .i0 = 0 ∧ mul2 B B .i1 .i1 = 4

def CcubePlus320C : Mat4 := add4 (mul4 (mul4 C C) C) (scale4 320 C)
def CcubeProp : Prop :=
  CcubePlus320C .i0 .i0 = 0 ∧ CcubePlus320C .i0 .i1 = 0 ∧
  CcubePlus320C .i0 .i2 = 0 ∧ CcubePlus320C .i0 .i3 = 0 ∧
  CcubePlus320C .i1 .i0 = 0 ∧ CcubePlus320C .i1 .i1 = 0 ∧
  CcubePlus320C .i1 .i2 = 0 ∧ CcubePlus320C .i1 .i3 = 0 ∧
  CcubePlus320C .i2 .i0 = 0 ∧ CcubePlus320C .i2 .i1 = 0 ∧
  CcubePlus320C .i2 .i2 = 0 ∧ CcubePlus320C .i2 .i3 = 0 ∧
  CcubePlus320C .i3 .i0 = 0 ∧ CcubePlus320C .i3 .i1 = 0 ∧
  CcubePlus320C .i3 .i2 = 0 ∧ CcubePlus320C .i3 .i3 = 0

theorem B_entries :
  B .i0 .i0 = 0 ∧ B .i0 .i1 = -2 ∧ B .i1 .i0 = -2 ∧ B .i1 .i1 = 0 := by decide

theorem B_square_identity : BsquareProp := by unfold BsquareProp; decide

theorem C_entries :
  C .i0 .i0 = 0 ∧ C .i0 .i1 = -8 ∧ C .i0 .i2 = -8 ∧ C .i0 .i3 = -24 ∧
  C .i1 .i0 = -8 ∧ C .i1 .i1 = 0 ∧ C .i1 .i2 = 0 ∧ C .i1 .i3 = -8 ∧
  C .i2 .i0 = -8 ∧ C .i2 .i1 = 0 ∧ C .i2 .i2 = 0 ∧ C .i2 .i3 = -8 ∧
  C .i3 .i0 = 24 ∧ C .i3 .i1 = -8 ∧ C .i3 .i2 = -8 ∧ C .i3 .i3 = 0 := by decide

theorem C_cubic_annihilator : CcubeProp := by unfold CcubeProp; decide

/-- The other diagonal quadratic basis component. -/
def evalY2Z (X Y : Mat2) : Mat2 :=
  let Z := sub2 (mul2 X Y) (mul2 Y X)
  add2
    (add2 (mul2 (mul2 Y Y) Z) (mul2 (mul2 Y Z) Y))
    (mul2 Z (mul2 Y Y))

def evalDY2Z (X Y : Mat2) : Mat4 :=
  let DX := dRep X
  let DY := dRep Y
  let DZ := sub4 (mul4 DX DY) (mul4 DY DX)
  add4
    (add4 (mul4 (mul4 DY DY) DZ) (mul4 (mul4 DY DZ) DY))
    (mul4 DZ (mul4 DY DY))

def Byyz : Mat2 := evalY2Z M N
def Cyyz : Mat4 := evalDY2Z M N

theorem Byyz_zero :
  Byyz .i0 .i0 = 0 ∧ Byyz .i0 .i1 = 0 ∧
  Byyz .i1 .i0 = 0 ∧ Byyz .i1 .i1 = 0 := by decide

theorem Cyyz_entries :
  Cyyz .i0 .i0 = 0 ∧ Cyyz .i0 .i1 = -3 ∧ Cyyz .i0 .i2 = -3 ∧ Cyyz .i0 .i3 = -12 ∧
  Cyyz .i1 .i0 = -3 ∧ Cyyz .i1 .i1 = 0 ∧ Cyyz .i1 .i2 = 0 ∧ Cyyz .i1 .i3 = 3 ∧
  Cyyz .i2 .i0 = -3 ∧ Cyyz .i2 .i1 = 0 ∧ Cyyz .i2 .i2 = 0 ∧ Cyyz .i2 .i3 = 3 ∧
  Cyyz .i3 .i0 = 12 ∧ Cyyz .i3 .i1 = 3 ∧ Cyyz .i3 .i2 = 3 ∧ Cyyz .i3 .i3 = 0 := by decide

#print axioms B_entries
#print axioms B_square_identity
#print axioms C_entries
#print axioms C_cubic_annihilator
#print axioms Byyz_zero
#print axioms Cyyz_entries
