import Std
set_option maxRecDepth 4096
set_option maxHeartbeats 3000000

namespace CriticalPoly74
abbrev Mono := Nat × Nat × Int
abbrev Poly := List Mono

def monEval (x y : Int) (m : Mono) : Int := m.2.2 * x^m.1 * y^m.2.1

def eval (x y : Int) : Poly → Int
  | [] => 0
  | m::ms => monEval x y m + eval x y ms

def ins (m : Mono) : Poly → Poly
  | [] => if m.2.2 = 0 then [] else [m]
  | n::ns =>
    if m.1 = n.1 ∧ m.2.1 = n.2.1 then
      let a := m.2.2 + n.2.2
      if a = 0 then ns else (m.1,m.2.1,a)::ns
    else if (m.1 < n.1 ∨ (m.1 = n.1 ∧ m.2.1 < n.2.1)) then
      if m.2.2 = 0 then n::ns else m::n::ns
    else n::ins m ns

theorem eval_ins (x y : Int) (m : Mono) (p : Poly) :
  eval x y (ins m p) = monEval x y m + eval x y p := by
  induction p with
  | nil =>
    unfold ins
    split <;> simp [eval,monEval, *]
  | cons n ns ih =>
    unfold ins
    split
    · rename_i h
      obtain ⟨h1,h2⟩ := h
      dsimp only
      split <;> simp [eval,monEval, *] <;> grind
    · split
      · split <;> simp [eval,monEval, *]
      · simp [eval,ih]; grind

def add : Poly → Poly → Poly
  | [], q => q
  | m::ms, q => ins m (add ms q)

theorem eval_add (x y : Int) (p q : Poly) : eval x y (add p q) = eval x y p + eval x y q := by
  induction p with
  | nil => simp [eval,add]
  | cons m ms ih => rw [add,eval_ins,ih,eval]; grind

def mmul (m n : Mono) : Mono := (m.1+n.1,m.2.1+n.2.1,m.2.2*n.2.2)

theorem monEval_mul (x y : Int) (m n : Mono) :
  monEval x y (mmul m n) = monEval x y m * monEval x y n := by
  simp [monEval,mmul,Int.pow_add]; grind

def timesMono (m : Mono) : Poly → Poly
  | [] => []
  | n::ns => ins (mmul m n) (timesMono m ns)

theorem eval_timesMono (x y : Int) (m : Mono) (p : Poly) :
  eval x y (timesMono m p) = monEval x y m * eval x y p := by
  induction p with
  | nil => simp [timesMono,eval]
  | cons n ns ih => rw [timesMono,eval_ins,monEval_mul,ih,eval]; grind

def mul : Poly → Poly → Poly
  | [], _ => []
  | m::ms, q => add (timesMono m q) (mul ms q)

theorem eval_mul (x y : Int) (p q : Poly) :
  eval x y (mul p q) = eval x y p * eval x y q := by
  induction p with
  | nil => simp [mul,eval]
  | cons m ms ih => rw [mul,eval_add,eval_timesMono,ih,eval]; grind

def C (a : Int) : Poly := if a = 0 then [] else [(0,0,a)]
def X : Poly := [(1,0,1)]
def Y : Poly := [(0,1,1)]
@[simp] theorem eval_C (x y a : Int) : eval x y (C a) = a := by
  unfold C; split <;> simp [eval,monEval, *]
@[simp] theorem eval_X (x y : Int) : eval x y X = x := by simp [X,eval,monEval,Int.pow_one]
@[simp] theorem eval_Y (x y : Int) : eval x y Y = y := by simp [Y,eval,monEval,Int.pow_one]

instance : Add Poly := ⟨add⟩
instance : Mul Poly := ⟨mul⟩
instance : OfNat Poly n := ⟨C (Int.ofNat n)⟩
@[simp] theorem eval_num (x y : Int) (n : Nat) : eval x y (OfNat.ofNat n : Poly) = Int.ofNat n := eval_C x y _
@[simp] theorem eval_hadd (x y : Int) (p q : Poly) : eval x y (p+q) = eval x y p + eval x y q := eval_add x y p q
@[simp] theorem eval_hmul (x y : Int) (p q : Poly) : eval x y (p*q) = eval x y p * eval x y q := eval_mul x y p q

def pow (p : Poly) : Nat → Poly
  | 0 => 1
  | n+1 => p * pow p n
instance : Pow Poly Nat := ⟨pow⟩
@[simp] theorem eval_pow (x y : Int) (p : Poly) (n : Nat) : eval x y (p^n) = (eval x y p)^n := by
  induction n with
  | zero => change eval x y (C 1) = _; simp
  | succ n ih => change eval x y (p * p^n) = _; rw [eval_hmul,ih,Int.pow_succ]; grind

def pSum : List Poly → Poly
  | [] => 0
  | p::ps => p + pSum ps

theorem eval_pSum (x y : Int) (ps : List Poly) :
  eval x y (pSum ps) = (ps.map (eval x y)).sum := by
  induction ps with
  | nil => change eval x y (C 0) = 0; simp
  | cons p ps ih => simp [pSum,ih]

-- Determinant expansion on the first remaining row. Sign is positional.
def pDet (R : Nat → Nat → Poly) : Nat → Nat → List Nat → Poly
  | 0, _, _ => 1
  | n+1, row, cols =>
    pSum (cols.zipIdx.map fun (c,k) =>
      C (if k % 2 = 0 then 1 else -1) * R row c * pDet R n (row+1) (cols.eraseIdx k))

def iDet (R : Nat → Nat → Int) : Nat → Nat → List Nat → Int
  | 0, _, _ => 1
  | n+1, row, cols =>
    (cols.zipIdx.map fun (c,k) =>
      (if k % 2 = 0 then 1 else -1) * R row c * iDet R n (row+1) (cols.eraseIdx k)).sum

theorem eval_det (x y : Int) (R : Nat → Nat → Poly) (n row : Nat) (cols : List Nat) :
  eval x y (pDet R n row cols) = iDet (fun i j => eval x y (R i j)) n row cols := by
  induction n generalizing row cols with
  | zero => change eval x y (C 1) = 1; simp
  | succ n ih => simp [pDet,iDet,eval_pSum,List.map_map,Function.comp_def,ih]


namespace TwoCuts74

def R : Nat → Nat → Poly
  | 0, 0 => (C 2)*(X + (C 1))
  | 0, 1 => (C 2)
  | 1, 0 => X + (C 1)
  | 1, 1 => X + (C 3)
  | 1, 2 => X + (C 1)
  | 2, 1 => (C 2)
  | 2, 2 => (C 2)*(X + (C 1))
  | _, _ => (C 0)

def minor (x y : Int) (n : Nat) : Int := iDet (fun i j => eval x y (R i j)) n 0 (List.range n)

theorem minor1 (x y : Int) : minor x y 1 = 2*(x + 1) := by
  unfold minor
  rw [← eval_det]
  have h : pDet R 1 0 (List.range 1) = (C 2)*(X + (C 1)) := by decide
  rw [h]
  simp
#print axioms minor1

theorem minor2 (x y : Int) : minor x y 2 = 2*(x + 1)*(x + 2) := by
  unfold minor
  rw [← eval_det]
  have h : pDet R 2 0 (List.range 2) = (C 2)*(X + (C 1))*(X + (C 2)) := by decide
  rw [h]
  simp
#print axioms minor2

theorem minor3 (x y : Int) : minor x y 3 = 4*(x + 1)^3 := by
  unfold minor
  rw [← eval_det]
  have h : pDet R 3 0 (List.range 3) = (C 4)*(X + (C 1))^3 := by decide
  rw [h]
  simp
#print axioms minor3

end TwoCuts74

namespace ThreeCuts74

def R : Nat → Nat → Poly
  | 0, 0 => (C 2)*X + Y + (C 3)
  | 0, 1 => Y + (C 1)
  | 0, 2 => (C 2)
  | 1, 0 => X + (C 1)
  | 1, 1 => X + (C 2)*Y + (C 3)
  | 1, 2 => (C 2)
  | 1, 3 => Y*(X + (C 1))
  | 1, 4 => (C 2)*(X + (C 1))
  | 2, 0 => X + (C 1)
  | 2, 1 => Y + (C 1)
  | 2, 2 => X + Y + (C 4)
  | 2, 3 => (X + (C 1))*(Y + (C 1))
  | 2, 4 => X + (C 1)
  | 2, 5 => Y + (C 1)
  | 3, 1 => (C 2)*Y
  | 3, 2 => (C 4)
  | 3, 3 => X*Y + X + Y + (C 3)
  | 3, 4 => (C 2)*X
  | 4, 1 => (C 2)*(Y + (C 1))
  | 4, 2 => (C 2)
  | 4, 3 => X*(Y + (C 1))
  | 4, 4 => (C 2)*X + Y + (C 3)
  | 4, 5 => Y + (C 1)
  | 5, 2 => (C 2)
  | 5, 4 => X + (C 1)
  | 5, 5 => X + (C 2)*Y + (C 3)
  | _, _ => (C 0)

def minor (x y : Int) (n : Nat) : Int := iDet (fun i j => eval x y (R i j)) n 0 (List.range n)

theorem minor1 (x y : Int) : minor x y 1 = 2*x + y + 3 := by
  unfold minor
  rw [← eval_det]
  have h : pDet R 1 0 (List.range 1) = (C 2)*X + Y + (C 3) := by decide
  rw [h]
  simp
#print axioms minor1

theorem minor2 (x y : Int) : minor x y 2 = 2*(x + y + 2)^2 := by
  unfold minor
  rw [← eval_det]
  have h : pDet R 2 0 (List.range 2) = (C 2)*(X + Y + (C 2))^2 := by decide
  rw [h]
  simp
#print axioms minor2

theorem minor3 (x y : Int) : minor x y 3 = 2*(x + y + 2)^2*(x + y + 3) := by
  unfold minor
  rw [← eval_det]
  have h : pDet R 3 0 (List.range 3) = (C 2)*(X + Y + (C 2))^2*(X + Y + (C 3)) := by decide
  rw [h]
  simp
#print axioms minor3

theorem minor4 (x y : Int) : minor x y 4 = 2*(y + 1)*(x + y + 2)*(x^3 + 4*x^2 + x*y + 9*x + 3*y + 10) := by
  unfold minor
  rw [← eval_det]
  have h : pDet R 4 0 (List.range 4) = (C 2)*(Y + (C 1))*(X + Y + (C 2))*(X^3 + (C 4)*X^2 + X*Y + (C 9)*X + (C 3)*Y + (C 10)) := by decide
  rw [h]
  simp
#print axioms minor4

theorem minor5 (x y : Int) : minor x y 5 = 2*(x + 1)*(y + 1)*(x + y + 4)*(x^2*y + 3*x^2 + 3*x*y + 7*x + y^2 + 5*y + 6) := by
  unfold minor
  rw [← eval_det]
  have h : pDet R 5 0 (List.range 5) = (C 2)*(X + (C 1))*(Y + (C 1))*(X + Y + (C 4))*(X^2*Y + (C 3)*X^2 + (C 3)*X*Y + (C 7)*X + Y^2 + (C 5)*Y + (C 6)) := by decide
  rw [h]
  simp
#print axioms minor5

theorem minor6 (x y : Int) : minor x y 6 = 4*(x + 1)*(y + 1)*(x + y + 4)*(x^3 + x^2*y^2 + 3*x^2*y + 5*x^2 + 3*x*y^2 + 8*x*y + 8*x + y^3 + 5*y^2 + 8*y + 5) := by
  unfold minor
  rw [← eval_det]
  have h : pDet R 6 0 (List.range 6) = (C 4)*(X + (C 1))*(Y + (C 1))*(X + Y + (C 4))*(X^3 + X^2*Y^2 + (C 3)*X^2*Y + (C 5)*X^2 + (C 3)*X*Y^2 + (C 8)*X*Y + (C 8)*X + Y^3 + (C 5)*Y^2 + (C 8)*Y + (C 5)) := by decide
  rw [h]
  simp
#print axioms minor6

end ThreeCuts74

end CriticalPoly74
