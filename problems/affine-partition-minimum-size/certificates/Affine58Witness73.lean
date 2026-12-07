import Std

/-! Literal order-eight 148-block affine partition.
    GF(8) is the polynomial basis modulo X^3+X+1.
    All finite facts are checked by the kernel, not native_decide. -/
namespace Affine58Witness73
abbrev F := Fin 8

def add (a b : F) : F := Fin.ofNat 8 (a.val ^^^ b.val)
def xt (a : Nat) : Nat := if a < 4 then 2*a else (2*a) ^^^ 11
def mul (a b : F) : F := Fin.ofNat 8 (
  (if b.val % 2 = 1 then a.val else 0) ^^^
  (if (b.val / 2) % 2 = 1 then xt a.val else 0) ^^^
  (if b.val / 4 = 1 then xt (xt a.val) else 0))
def inv (a : F) : F := mul (mul (mul a a) (mul a a)) (mul a a)
@[simp] theorem add_zero : ∀ a : F, add a 0 = a := by decide
@[simp] theorem zero_add : ∀ a : F, add 0 a = a := by decide
@[simp] theorem add_self : ∀ a : F, add a a = 0 := by decide
theorem add_comm : ∀ a b : F, add a b = add b a := by decide
theorem add_assoc : ∀ a b c : F, add (add a b) c = add a (add b c) := by decide
@[simp] theorem mul_zero : ∀ a : F, mul a 0 = 0 := by decide
@[simp] theorem zero_mul : ∀ a : F, mul 0 a = 0 := by decide
@[simp] theorem mul_one : ∀ a : F, mul a 1 = a := by decide
@[simp] theorem one_mul : ∀ a : F, mul 1 a = a := by decide
theorem mul_comm : ∀ a b : F, mul a b = mul b a := by decide
theorem mul_assoc : ∀ a b c : F, mul (mul a b) c = mul a (mul b c) := by decide
theorem mul_add : ∀ a b c : F, mul a (add b c) = add (mul a b) (mul a c) := by decide
theorem add_mul : ∀ a b c : F, mul (add a b) c = add (mul a c) (mul b c) := by decide
@[simp] theorem add_cancel : ∀ a b : F, add a (add a b) = b := by decide
@[simp] theorem add_cancel' : ∀ a b : F, add a (add b a) = b := by decide
theorem add_ne_zero : ∀ a b : F, a ≠ b → add a b ≠ 0 := by decide
theorem inv_mul : ∀ a : F, a ≠ 0 → mul (inv a) a = 1 := by decide
theorem solve : ∀ a b c : F, b ≠ c → add b (mul (mul (add a b) (inv (add b c))) (add c b)) = a := by decide

structure Point where
  t : F
  x : F
  y : F
  u : F
  v : F
  deriving DecidableEq, BEq, Repr

def pAdd (a b : Point) : Point := ⟨add a.t b.t, add a.x b.x, add a.y b.y, add a.u b.u, add a.v b.v⟩
def pMul (a : F) (b : Point) : Point := ⟨mul a b.t, mul a b.x, mul a b.y, mul a b.u, mul a b.v⟩
def zeroP : Point := ⟨0,0,0,0,0⟩
def uDir : Point := ⟨0,0,0,1,0⟩
def vDir : Point := ⟨0,0,0,0,1⟩

def w (i : Fin 4) : F := Fin.ofNat 8 (2*i.val)
def o (i : Fin 4) : F := Fin.ofNat 8 (2*i.val+1)
def marked (i : Fin 2) : F := Fin.ofNat 8 i.val
def unmarked (i : Fin 6) : F := Fin.ofNat 8 (i.val+2)
def isW (a : F) : Bool := a.val % 2 == 0
def isMarked (a : F) : Bool := a.val < 2

def slope (t : F) : F := match t.val with
  | 2 => 7 | 3 => 4 | 4 => 3 | 5 => 6 | 6 => 5 | 7 => 2 | _ => 0
def extra (t : F) : F := match t.val with
  | 2 => 1 | 3 => 4 | 4 => 1 | 5 => 6 | 6 => 1 | 7 => 2 | _ => 0
-- Enumerate the six intercepts other than 0 and extra(t).
def intercept (t : Fin 6) (i : Fin 6) : F :=
  let a := i.val+1
  Fin.ofNat 8 (if a < (extra (unmarked t)).val then a else a+1)

def transX (t a b : F) : F := add (mul (add 1 t) a) (mul t b)
def transY (t a b : F) : F := add (add (mul t a) b) (mul t (mul b b))
def norm (i : Fin 2) (p : Point) : F := if i.val = 0 then p.u else p.v

def pointAt (i : Fin 2) (x y z f : F) : Point :=
  if i.val = 0 then ⟨marked i,x,y,z,f⟩ else ⟨marked i,x,y,f,z⟩

inductive Block where
  | trans (a b : Fin 4)
  | horizontal (t c : Fin 6)
  | vert (t : Fin 2) (a c : Fin 4)
  | horPlane (t : Fin 2) (b c : Fin 4)
  | diag (t : Fin 2) (d c : Fin 4)
  deriving DecidableEq, BEq, Repr

def memB : Block → Point → Bool
  | .trans a b, p => p.x == transX p.t (w a) (w b) && p.y == transY p.t (w a) (w b)
  | .horizontal t c, p => p.t == unmarked t && p.y == add (mul (slope (unmarked t)) p.x) (intercept t c)
  | .vert i a c, p => p.t == marked i && p.x == o a && norm i p == w c
  | .horPlane i b c, p => p.t == marked i && p.y == o b && norm i p == o c
  | .diag i d c, p => p.t == marked i && add p.x p.y == o d && norm i p == add p.x (w c)

def mem (b : Block) (p : Point) : Prop := memB b p = true
instance (b : Block) (p : Point) : Decidable (mem b p) := inferInstanceAs (Decidable (memB b p = true))

def pairs4 : List (Fin 4 × Fin 4) := (List.finRange 4).flatMap fun a => (List.finRange 4).map fun b => (a,b)
def pairs6 : List (Fin 6 × Fin 6) := (List.finRange 6).flatMap fun a => (List.finRange 6).map fun b => (a,b)
def largeBlocks : List Block := pairs4.map (fun (a,b) => .trans a b) ++ pairs6.map (fun (t,c) => .horizontal t c)
def localBlocks (i : Fin 2) : List Block :=
  pairs4.map (fun (a,c) => .vert i a c) ++ pairs4.map (fun (b,c) => .horPlane i b c) ++ pairs4.map (fun (d,c) => .diag i d c)
def blocks : List Block := largeBlocks ++ localBlocks 0 ++ localBlocks 1

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem counts : largeBlocks.length = 52 ∧ (localBlocks 0).length=48 ∧ (localBlocks 1).length=48 ∧ blocks.length=148 ∧ blocks.Nodup := by decide

def localCovers (i : Fin 2) (x y z : F) : List Block :=
  (localBlocks i).filter fun b => memB b (pointAt i x y z 0)
def largeCovers (t x y : F) : List Block :=
  largeBlocks.filter fun b => memB b ⟨t,x,y,0,0⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem large_cover_count : ∀ t x y : F,
    (largeCovers t x y).length = if isMarked t && !(isW x && isW y) then 0 else 1 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem local_cover_count : ∀ i : Fin 2, ∀ x y z : F,
    (localCovers i x y z).length = if isW x && isW y then 0 else 1 := by decide

-- The actual two parallel transverse rows in each unmarked slice, and the
-- literal endpoint complement W x W.  No search completeness is assumed.
def transSlice (t : F) : List (F × F) := pairs4.map (fun (a,b) => (transX t (w a) (w b), transY t (w a) (w b)))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem transverse_rows : (∀ t : F, (transSlice t).Nodup) ∧
    (∀ t x y : F, (x,y) ∈ transSlice t ↔
       if isMarked t then isW x = true ∧ isW y = true
       else add y (mul (slope t) x) = 0 ∨ add y (mul (slope t) x) = extra t) := by decide

#print axioms counts
#print axioms large_cover_count
#print axioms local_cover_count
#print axioms transverse_rows
end Affine58Witness73
