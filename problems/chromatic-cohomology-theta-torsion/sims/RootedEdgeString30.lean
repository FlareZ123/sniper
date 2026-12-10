import Lean

/-! Literal integral relation certificate for the m=4 capped triangle with
one pendant root. The root is x (cap 4), and y,z,w have cap 3.
The three classes x^k y^2 z w, k=0,1,2, have order exactly two;
x^3 y^2 z w is zero, and y^2 z w is not divisible by x.
The coefficient functional is integer-valued and detects parity. -/
namespace Agent30.RootedEdgeString

set_option maxRecDepth 30000
set_option maxHeartbeats 0

structure Exp where
  x : Nat
  y : Nat
  z : Nat
  w : Nat
  deriving DecidableEq, Repr

def box (e : Exp) : Bool := e.x < 4 && e.y < 3 && e.z < 3 && e.w < 3

def basis (e q : Exp) : Int := if box e && e == q then 1 else 0

def plus (e f : Exp) : Exp := ⟨e.x+f.x,e.y+f.y,e.z+f.z,e.w+f.w⟩

-- Four edge types: xy, yz, yw, zw. h_4 is the sum of four terms.
def edgeTerm (edge : Fin 4) (i : Nat) : Exp :=
  match edge.val with
  | 0 => ⟨i,3-i,0,0⟩
  | 1 => ⟨0,i,3-i,0⟩
  | 2 => ⟨0,i,0,3-i⟩
  | _ => ⟨0,0,i,3-i⟩

def target (k : Nat) : Exp := ⟨k,2,1,1⟩

def col (edge : Fin 4) (e q : Exp) : Int :=
  basis (plus e (edgeTerm edge 0)) q +
  basis (plus e (edgeTerm edge 1)) q +
  basis (plus e (edgeTerm edge 2)) q +
  basis (plus e (edgeTerm edge 3)) q

-- The functional on the standard x^0,x^1,x^2 basis of the edge.
def evalBase (k : Nat) (e : Exp) : Int :=
  if e.x == k && ((e.y == 2 && e.z == 1 && e.w == 1) ||
      (e.y == 1 && e.z == 2 && e.w == 1) ||
      (e.y == 1 && e.z == 1 && e.w == 2)) then 1 else 0

-- In the pendant edge, x^3 = -x^2 y - x y^2 (y^3=0).
-- For the mod-2 functional we may use the sum instead of the negative.
def eval (k : Nat) (e : Exp) : Int :=
  if !box e then 0 else
  if e.x == 3 then
    evalBase k ⟨2,e.y+1,e.z,e.w⟩ + evalBase k ⟨1,e.y+2,e.z,e.w⟩
  else evalBase k e

def evalCol (k : Nat) (edge : Fin 4) (e : Exp) : Int :=
  eval k (plus e (edgeTerm edge 0)) +
  eval k (plus e (edgeTerm edge 1)) +
  eval k (plus e (edgeTerm edge 2)) +
  eval k (plus e (edgeTerm edge 3))

def mkExp (x : Fin 4) (y z w : Fin 3) : Exp := ⟨x.val,y.val,z.val,w.val⟩

-- Every actual monomial relation column is even under each functional.
theorem columns_even : ∀ (k : Fin 3) (edge : Fin 4) (x : Fin 4) (y z w : Fin 3),
    evalCol k.val edge (mkExp x y z w) % 2 = 0 := by decide

-- The target at every permitted x-degree evaluates to one.
theorem target_odd : ∀ k : Fin 3, eval k.val (target k.val) = 1 := by decide

-- The target is not divisible by 2 as a class: arbitrary integer combinations
-- of actual relation columns have even evaluation, not only individual columns.
abbrev Rel := Fin 4 × Fin 4 × Fin 3 × Fin 3 × Fin 3

def relEval (k : Fin 3) (r : Rel) : Int :=
  evalCol k.val r.1 (mkExp r.2.1 r.2.2.1 r.2.2.2.1 r.2.2.2.2)

def comboEval (k : Fin 3) : List (Int × Rel) → Int
  | [] => 0
  | (a,r)::rs => a * relEval k r + comboEval k rs

theorem combo_even (k : Fin 3) (rs : List (Int × Rel)) : comboEval k rs % 2 = 0 := by
  induction rs with
  | nil => rfl
  | cons ar rs ih =>
    rcases ar with ⟨a,r⟩
    have h : relEval k r % 2 = 0 := columns_even k r.1 r.2.1 r.2.2.1 r.2.2.2.1 r.2.2.2.2
    simp only [comboEval, Int.add_emod, Int.mul_emod, h, ih, Int.mul_zero, Int.zero_emod, Int.add_zero]

theorem target_not_relation (k : Fin 3) (rs : List (Int × Rel)) :
    eval k.val (target k.val) ≠ comboEval k rs := by
  intro h
  have h2 := congrArg (fun q : Int => q % 2) h
  rw [target_odd, combo_even] at h2
  exact (by decide : (1 : Int) % 2 ≠ 0) h2

-- Literal 2*t = (t+u)+(t+v)-(u+v) in the truncated monomial box.
theorem double_target_column_identity : ∀ (k : Fin 3) (x : Fin 4) (y z w : Fin 3),
    let q := mkExp x y z w
    2 * basis (target k.val) q =
      col 1 ⟨k.val,0,0,1⟩ q + col 2 ⟨k.val,0,1,0⟩ q - col 3 ⟨k.val,1,0,0⟩ q := by decide

-- x^3*t is exactly the xy-edge column multiplied by t, since y^3=0.
theorem killed_at_three : ∀ (x : Fin 4) (y z w : Fin 3),
    let q := mkExp x y z w
    basis (target 3) q = col 0 (target 0) q := by decide

-- The first torsion element is not in the image of multiplication by x.
theorem positive_root_even : ∀ (x : Fin 4) (y z w : Fin 3),
    x.val > 0 → eval 0 (mkExp x y z w) = 0 := by decide

def rootEval : List (Int × (Fin 4 × Fin 3 × Fin 3 × Fin 3)) → Int
  | [] => 0
  | (a,q)::qs => a * eval 0 ⟨q.1.val+1,q.2.1.val,q.2.2.1.val,q.2.2.2.val⟩ + rootEval qs

theorem rootEval_zero (rs : List (Int × (Fin 4 × Fin 3 × Fin 3 × Fin 3))) : rootEval rs = 0 := by
  induction rs with
  | nil => rfl
  | cons aq rs ih =>
    rcases aq with ⟨a, q⟩
    have h : eval 0 ⟨q.1.val+1,q.2.1.val,q.2.2.1.val,q.2.2.2.val⟩ = 0 := by
      by_cases hlt : q.1.val + 1 < 4
      · exact positive_root_even ⟨q.1.val+1,hlt⟩ q.2.1 q.2.2.1 q.2.2.2 (Nat.zero_lt_succ q.1.val)
      · simp [eval,box, show ¬ q.1.val + 1 < 4 from hlt]
    simp [rootEval,h,ih]

theorem initial_not_root_multiple (rs : List (Int × Rel))
    (qs : List (Int × (Fin 4 × Fin 3 × Fin 3 × Fin 3))) :
    eval 0 (target 0) ≠ comboEval ⟨0,by decide⟩ rs + rootEval qs := by
  rw [rootEval_zero, Int.add_zero]
  exact target_not_relation ⟨0,by decide⟩ rs

#print axioms columns_even
#print axioms target_odd
#print axioms combo_even
#print axioms target_not_relation
#print axioms double_target_column_identity
#print axioms killed_at_three
#print axioms positive_root_even
#print axioms rootEval_zero
#print axioms initial_not_root_multiple
end Agent30.RootedEdgeString
