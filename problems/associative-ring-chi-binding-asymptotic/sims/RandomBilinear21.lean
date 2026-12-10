import Std

/-! Boolean coordinate model for the characteristic-two bilinear unitization.
The probabilistic and asymptotic arguments are in the analytic companion. -/
namespace RandomBilinear21

abbrev Vec (n : Nat) := Fin n -> Bool

def zeroV {n : Nat} : Vec n := fun _ => false
def addV {n : Nat} (x y : Vec n) : Vec n := fun i => Bool.xor (x i) (y i)
def scaleV {n : Nat} (s : Bool) (x : Vec n) : Vec n := fun i => s && x i

@[simp] theorem zero_add {n} (x : Vec n) : addV zeroV x = x := by
  funext i; simp only [addV,zeroV]; cases x i <;> rfl
@[simp] theorem add_zero {n} (x : Vec n) : addV x zeroV = x := by
  funext i; simp only [addV,zeroV]; cases x i <;> rfl
@[simp] theorem add_self {n} (x : Vec n) : addV x x = zeroV := by
  funext i; simp only [addV,zeroV]; cases x i <;> rfl
@[simp] theorem scale_false {n} (x : Vec n) : scaleV false x = zeroV := rfl
@[simp] theorem scale_true {n} (x : Vec n) : scaleV true x = x := by
  funext i; simp only [scaleV]; cases x i <;> rfl
@[simp] theorem scale_zero {n} (s : Bool) : scaleV s (zeroV : Vec n) = zeroV := by
  cases s <;> simp

theorem add_comm {n} (x y : Vec n) : addV x y = addV y x := by
  funext i; simp only [addV]; cases x i <;> cases y i <;> rfl

theorem add_assoc {n} (x y z : Vec n) : addV (addV x y) z = addV x (addV y z) := by
  funext i; simp only [addV]; cases x i <;> cases y i <;> cases z i <;> rfl

theorem add_cancel_three {n} (x y : Vec n) : addV (addV x y) x = y := by
  funext i; simp only [addV]; cases x i <;> cases y i <;> rfl

structure Bilinear (n t : Nat) where
  b : Vec n -> Vec n -> Vec t
  zeroL : forall y, b zeroV y = zeroV
  zeroR : forall x, b x zeroV = zeroV
  addL : forall x y z, b (addV x y) z = addV (b x z) (b y z)
  addR : forall x y z, b x (addV y z) = addV (b x y) (b x z)

structure Elt (n t : Nat) where
  s : Bool
  v : Vec n
  w : Vec t

def zeroE {n t} : Elt n t := ⟨false,zeroV,zeroV⟩
def oneE {n t} : Elt n t := ⟨true,zeroV,zeroV⟩
def addE {n t} (x y : Elt n t) : Elt n t :=
  ⟨Bool.xor x.s y.s, addV x.v y.v, addV x.w y.w⟩
def mulE {n t} (B : Bilinear n t) (x y : Elt n t) : Elt n t :=
  ⟨x.s && y.s, addV (scaleV x.s y.v) (scaleV y.s x.v),
    addV (addV (scaleV x.s y.w) (scaleV y.s x.w)) (B.b x.v y.v)⟩
def rad {n t} (v : Vec n) (w : Vec t) : Elt n t := ⟨false,v,w⟩

@[simp] theorem rad_mul {n t} (B : Bilinear n t) (v u : Vec n) (w z : Vec t) :
    mulE B (rad v w) (rad u z) = rad zeroV (B.b v u) := by
  simp [mulE,rad]

@[simp] theorem left_one {n t} (B : Bilinear n t) (x : Elt n t) :
    mulE B oneE x = x := by
  cases x with
  | mk s v w => cases s <;> simp [mulE,oneE,B.zeroL]

@[simp] theorem right_one {n t} (B : Bilinear n t) (x : Elt n t) :
    mulE B x oneE = x := by
  cases x with
  | mk s v w => cases s <;> simp [mulE,oneE,B.zeroR]

@[simp] theorem left_zero {n t} (B : Bilinear n t) (x : Elt n t) :
    mulE B zeroE x = zeroE := by
  cases x with
  | mk s v w => cases s <;> simp [mulE,zeroE,B.zeroL]

@[simp] theorem right_zero {n t} (B : Bilinear n t) (x : Elt n t) :
    mulE B x zeroE = zeroE := by
  cases x with
  | mk s v w => cases s <;> simp [mulE,zeroE,B.zeroR]

theorem mul_assoc {n t} (B : Bilinear n t) (x y z : Elt n t) :
    mulE B (mulE B x y) z = mulE B x (mulE B y z) := by
  cases x with | mk a xv xw =>
  cases y with | mk b yv yw =>
  cases z with | mk c zv zw =>
  cases a <;> cases b <;> cases c <;>
    simp [mulE, B.zeroL, B.zeroR, B.addL, B.addR] <;>
    (try constructor) <;> (funext i; simp [addV, Bool.xor_comm, Bool.xor_left_comm])

theorem add_assoc_E {n t} (x y z : Elt n t) :
    addE (addE x y) z = addE x (addE y z) := by
  cases x; cases y; cases z
  simp [addE,add_assoc]

theorem add_comm_E {n t} (x y : Elt n t) : addE x y = addE y x := by
  cases x; cases y
  simp [addE,add_comm,Bool.xor_comm]

theorem add_self_E {n t} (x : Elt n t) : addE x x = zeroE := by
  cases x with | mk a v w => cases a <;> simp [addE,zeroE]

theorem add_zero_E {n t} (x : Elt n t) : addE x zeroE = x := by
  cases x with | mk a v w => cases a <;> simp [addE,zeroE]

theorem left_distrib {n t} (B : Bilinear n t) (x y z : Elt n t) :
    mulE B x (addE y z) = addE (mulE B x y) (mulE B x z) := by
  cases x with | mk a xv xw =>
  cases y with | mk b yv yw =>
  cases z with | mk c zv zw =>
  cases a <;> cases b <;> cases c <;>
    simp [mulE,addE,B.addR] <;>
    (try constructor) <;> (funext i; simp [addV, Bool.xor_comm, Bool.xor_left_comm])

theorem right_distrib {n t} (B : Bilinear n t) (x y z : Elt n t) :
    mulE B (addE x y) z = addE (mulE B x z) (mulE B y z) := by
  cases x with | mk a xv xw =>
  cases y with | mk b yv yw =>
  cases z with | mk c zv zw =>
  cases a <;> cases b <;> cases c <;>
    simp [mulE,addE,B.addL] <;>
    (try constructor) <;> (funext i; simp [addV, Bool.xor_comm, Bool.xor_left_comm])

theorem rad_cube {n t} (B : Bilinear n t) (v u p : Vec n) (w z q : Vec t) :
    mulE B (mulE B (rad v w) (rad u z)) (rad p q) = zeroE := by
  rw [rad_mul,rad_mul,B.zeroL]; rfl

def invUnit {n t} (B : Bilinear n t) (v : Vec n) (w : Vec t) : Elt n t :=
  ⟨true, v, addV w (B.b v v)⟩

theorem unit_inv_right {n t} (B : Bilinear n t) (v : Vec n) (w : Vec t) :
    mulE B (Elt.mk true v w) (invUnit B v w) = oneE := by
  simp [mulE,invUnit,oneE]
  rw [add_cancel_three,add_self]

theorem unit_inv_left {n t} (B : Bilinear n t) (v : Vec n) (w : Vec t) :
    mulE B (invUnit B v w) (Elt.mk true v w) = oneE := by
  simp [mulE,invUnit,oneE,← add_assoc,add_self]

def vertex {n t} (B : Bilinear n t) (x : Elt n t) : Prop :=
  x ≠ zeroE /\ exists y : Elt n t, y ≠ zeroE /\ (mulE B x y = zeroE \/ mulE B y x = zeroE)

def adjacent {n t} (B : Bilinear n t) (x y : Elt n t) : Prop :=
  x ≠ y /\ (mulE B x y = zeroE \/ mulE B y x = zeroE)

theorem vertex_radical {n t} (B : Bilinear n t) (w0 : Vec t) (hw : w0 ≠ zeroV)
    (x : Elt n t) : vertex B x <-> x ≠ zeroE /\ x.s = false := by
  constructor
  · rintro ⟨hx,y,hy,hprod⟩
    refine ⟨hx,?_⟩
    cases x with | mk a v w =>
    cases a with
    | false => rfl
    | true =>
      exfalso
      apply hy
      rcases hprod with hp | hp
      · have h := congrArg (mulE B (invUnit B v w)) hp
        rw [← mul_assoc,unit_inv_left,left_one,right_zero] at h
        exact h
      · have h := congrArg (fun z => mulE B z (invUnit B v w)) hp
        rw [mul_assoc,unit_inv_right,right_one,left_zero] at h
        exact h
  · rintro ⟨hx,hs⟩
    refine ⟨hx,rad zeroV w0,?_,?_⟩
    · intro he
      exact hw (congrArg Elt.w he)
    · left
      cases x with | mk a v w =>
      cases a with
      | false => simp [rad,zeroE,mulE,B.zeroR]
      | true => contradiction

theorem radical_adjacency {n t} (B : Bilinear n t) (v u : Vec n) (w z : Vec t) :
    adjacent B (rad v w) (rad u z) <->
    rad v w ≠ rad u z /\ (B.b v u = zeroV \/ B.b u v = zeroV) := by
  unfold adjacent
  rw [rad_mul,rad_mul]
  simp [rad,zeroE]

theorem nonsquare_fiber {n t} (B : Bilinear n t) (v : Vec n) (w z : Vec t)
    (h : B.b v v ≠ zeroV) : Not (adjacent B (rad v w) (rad v z)) := by
  rw [radical_adjacency]
  simp [h]

-- If the t-by-q matrix of images is uniformly sampled, these elementary
-- inequalities are the scaled exponents in the moment-count bound.
theorem tuple_bound (a b p : Nat) (h : a * p <= b) (hp : 0 < p) : a <= b := by
  exact Nat.le_trans (Nat.le_mul_of_pos_right a hp) h

#print axioms mul_assoc
#print axioms add_assoc_E
#print axioms add_comm_E
#print axioms add_self_E
#print axioms add_zero_E
#print axioms left_distrib
#print axioms right_distrib
#print axioms left_one
#print axioms right_one
#print axioms rad_cube
#print axioms unit_inv_left
#print axioms unit_inv_right
#print axioms vertex_radical
#print axioms radical_adjacency
#print axioms nonsquare_fiber

end RandomBilinear21
