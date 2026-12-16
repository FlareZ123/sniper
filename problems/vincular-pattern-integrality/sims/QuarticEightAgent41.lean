import Std

namespace QuarticEightAgent41
set_option maxHeartbeats 2000000

/-- The three features of a four-state left label, in order x, y, x xor y. -/
def feature (j : Fin 3) (x : Fin 4) : Bool :=
  if j.val == 0 then x.val / 2 == 1
  else if j.val == 1 then x.val % 2 == 1
  else (x.val / 2 == 1) != (x.val % 2 == 1)

@[simp] theorem f00 : feature 0 0 = false := by decide
@[simp] theorem f01 : feature 0 1 = false := by decide
@[simp] theorem f02 : feature 0 2 = true := by decide
@[simp] theorem f03 : feature 0 3 = true := by decide
@[simp] theorem f10 : feature 1 0 = false := by decide
@[simp] theorem f11 : feature 1 1 = true := by decide
@[simp] theorem f12 : feature 1 2 = false := by decide
@[simp] theorem f13 : feature 1 3 = true := by decide
@[simp] theorem f20 : feature 2 0 = false := by decide
@[simp] theorem f21 : feature 2 1 = true := by decide
@[simp] theorem f22 : feature 2 2 = true := by decide
@[simp] theorem f23 : feature 2 3 = false := by decide

abbrev Left := Fin 4
abbrev Right := Bool

def bit (b : Bool) : Nat := if b then 1 else 0

def mismatch (j : Fin 3) (x : Left) (y : Right) : Nat :=
  bit (feature j x != y)

def row (x : Left) (y0 y1 y2 : Right) : Nat :=
  mismatch 0 x y0 + mismatch 1 x y1 + mismatch 2 x y2

/-- Twice the rational kernel on two left and three right variables. -/
def violations (x z : Left) (y0 y1 y2 : Right) : Nat :=
  row x y0 y1 y2 + row z y0 y1 y2

theorem even_violations : ∀ (x z : Left) (y0 y1 y2 : Right),
    violations x z y0 y1 y2 % 2 = 0 := by decide

theorem zero_violations : ∀ x : Left,
    violations x x (feature 0 x) (feature 1 x) (feature 2 x) = 0 := by decide

abbrev Tables := Fin 2 → Fin 3 → Left → Right → Nat

def tableRow (M : Tables) (i : Fin 2) (x : Left) (y0 y1 y2 : Right) : Nat :=
  M i 0 x y0 + M i 1 x y1 + M i 2 x y2

def tableSum (M : Tables) (x z : Left) (y0 y1 y2 : Right) : Nat :=
  tableRow M 0 x y0 y1 y2 + tableRow M 1 z y0 y1 y2

/-- No positive integral pairwise representation, for all 6 allowed pairs.
    Integer equality is expressed without real/rational division by doubling. -/
theorem no_integer_tables (M : Tables)
    (h : ∀ (x z : Left) (y0 y1 y2 : Right),
      2 * tableSum M x z y0 y1 y2 = violations x z y0 y1 y2) : False := by
  have hz0 := h 0 0 false false false
  have hz1 := h 1 1 false true true
  have hz2 := h 2 2 true false true
  have hz3 := h 3 3 true true false
  simp [tableSum, tableRow, violations, row, mismatch, bit] at hz0 hz1 hz2 hz3
  -- x=1 (01), x=2 (10), x=3 (11), with the other left variable 00.
  have h1 := h 1 0 false false false
  have h2 := h 2 0 false false false
  have h3 := h 3 0 false false false
  have h11 := h 1 0 false true false
  have h12 := h 1 0 false false true
  have h20 := h 2 0 true false false
  have h22 := h 2 0 false false true
  have h30 := h 3 0 true false false
  have h31 := h 3 0 false true false
  simp [tableSum, tableRow, violations, row, mismatch, bit] at h1 h2 h3 h11 h12 h20 h22 h30 h31
  omega

-- A list of complete left labels and a list of complete right labels.
structure LeftLabel where
  x : Left
  z : Left
structure RightLabel where
  y0 : Right
  y1 : Right
  y2 : Right

def sumFor (l : LeftLabel) : List RightLabel → Nat
  | [] => 0
  | r :: rs => violations l.x l.z r.y0 r.y1 r.y2 + sumFor l rs

def totalViolations : List LeftLabel → List RightLabel → Nat
  | [], _ => 0
  | l :: ls, rs => sumFor l rs + totalViolations ls rs

theorem sumFor_even (l : LeftLabel) (rs : List RightLabel) : sumFor l rs % 2 = 0 := by
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    have he := even_violations l.x l.z r.y0 r.y1 r.y2
    simp only [sumFor]
    omega

theorem total_even (ls : List LeftLabel) (rs : List RightLabel) :
    totalViolations ls rs % 2 = 0 := by
  induction ls with
  | nil => rfl
  | cons l ls ih =>
    have he := sumFor_even l rs
    simp only [totalViolations]
    omega

-- An exact algebraic parity theorem for the actual unpaired label counts.
-- Each of the two left edges has m labels; each of the three active right
-- edges has n labels.  Expand the six binary feature mismatch sums.
abbrev LeftCounts := Fin 2 → Left → Nat
abbrev RightCounts := Fin 3 → Right → Nat

def lc (L : LeftCounts) (x : Left) : Nat := L 0 x + L 1 x

def a0 (L : LeftCounts) : Nat := lc L 2 + lc L 3
def a1 (L : LeftCounts) : Nat := lc L 1 + lc L 3
def a2 (L : LeftCounts) : Nat := lc L 1 + lc L 2
def b0 (L : LeftCounts) : Nat := lc L 0 + lc L 1
def b1 (L : LeftCounts) : Nat := lc L 0 + lc L 2
def b2 (L : LeftCounts) : Nat := lc L 0 + lc L 3

def bilinear (L : LeftCounts) (R : RightCounts) : Nat :=
  R 0 false * a0 L + R 0 true * b0 L +
  (R 1 false * a1 L + R 1 true * b1 L) +
  (R 2 false * a2 L + R 2 true * b2 L)

theorem pair_identity (p q a b m n : Nat)
    (hl : a+b=m+m) (hr : p+q=n) :
    p*a+q*b+(q*a+q*a)=n*a+(q*m+q*m) := by
  calc
    p*a+q*b+(q*a+q*a) = (p+q)*a + q*(a+b) := by
      simp only [Nat.add_mul, Nat.mul_add]
      ac_rfl
    _ = n*a+(q*m+q*m) := by rw [hl,hr,Nat.mul_add]

theorem bilinear_even (L : LeftCounts) (R : RightCounts) (m n : Nat)
    (hl : ∀ i : Fin 2, L i 0 + L i 1 + L i 2 + L i 3 = m)
    (hr : ∀ j : Fin 3, R j false + R j true = n) :
    bilinear L R % 2 = 0 := by
  have hl0 := hl 0
  have hl1 := hl 1
  have h0 : a0 L+b0 L=m+m := by simp only [a0,b0,lc]; omega
  have h1 : a1 L+b1 L=m+m := by simp only [a1,b1,lc]; omega
  have h2 : a2 L+b2 L=m+m := by simp only [a2,b2,lc]; omega
  have e0 := pair_identity (R 0 false) (R 0 true) (a0 L) (b0 L) m n h0 (hr 0)
  have e1 := pair_identity (R 1 false) (R 1 true) (a1 L) (b1 L) m n h1 (hr 1)
  have e2 := pair_identity (R 2 false) (R 2 true) (a2 L) (b2 L) m n h2 (hr 2)
  let s := lc L 1 + lc L 2 + lc L 3
  have hs : a0 L+a1 L+a2 L=s+s := by simp only [a0,a1,a2,s]; omega
  have ht : n*a0 L+n*a1 L+n*a2 L=n*s+n*s := by
    rw [← Nat.mul_add, ← Nat.mul_add, hs, Nat.mul_add]
  simp only [bilinear]
  omega

-- The actual closed walk graph: root 0, left private 1,
-- right private 2,3,4. The last right edge is used only for conservation.
inductive Edge where
  | l0 | l1 | r0 | r1 | r2 | r3
  deriving DecidableEq, Repr

def src : Edge → Fin 5
  | .l0 => 0 | .l1 => 1 | .r0 => 0 | .r1 => 2 | .r2 => 3 | .r3 => 4

def dst : Edge → Fin 5
  | .l0 => 1 | .l1 => 0 | .r0 => 2 | .r1 => 3 | .r2 => 4 | .r3 => 0

def countEdge (e : Edge) : List Edge → Nat
  | [] => 0
  | a :: as => (if a = e then 1 else 0) + countEdge e as

def iv (a b : Fin 5) : Int := if a = b then 1 else 0

def flow (v : Fin 5) : List Edge → Int
  | [] => 0
  | e :: es => iv (src e) v - iv (dst e) v + flow v es

def walk (a b : Fin 5) : List Edge → Prop
  | [] => a = b
  | e :: es => src e = a ∧ walk (dst e) b es

theorem flow_telescopes (v a b : Fin 5) (es : List Edge) (h : walk a b es) :
    flow v es = iv a v - iv b v := by
  induction es generalizing a with
  | nil =>
    change a = b at h
    subst a
    simp [flow]
  | cons e es ih =>
    change src e = a ∧ walk (dst e) b es at h
    rcases h with ⟨hs, ht⟩
    simp only [flow, hs, ih (dst e) ht]
    omega

theorem private_balance (es : List Edge) :
    flow 1 es = (countEdge .l1 es : Int) - countEdge .l0 es ∧
    flow 2 es = (countEdge .r1 es : Int) - countEdge .r0 es ∧
    flow 3 es = (countEdge .r2 es : Int) - countEdge .r1 es ∧
    flow 4 es = (countEdge .r3 es : Int) - countEdge .r2 es := by
  induction es with
  | nil => simp [flow, countEdge]
  | cons e es ih =>
    rcases ih with ⟨h1,h2,h3,h4⟩
    cases e <;> simp [flow, countEdge, src, dst, iv, h1, h2, h3, h4] <;> omega

theorem closed_walk_counts (es : List Edge) (h : walk 0 0 es) :
    countEdge .l0 es = countEdge .l1 es ∧
    countEdge .r0 es = countEdge .r1 es ∧
    countEdge .r1 es = countEdge .r2 es ∧
    countEdge .r2 es = countEdge .r3 es := by
  have t1 := flow_telescopes 1 0 0 es h
  have t2 := flow_telescopes 2 0 0 es h
  have t3 := flow_telescopes 3 0 0 es h
  have t4 := flow_telescopes 4 0 0 es h
  rcases private_balance es with ⟨h1,h2,h3,h4⟩
  omega

#print axioms even_violations
#print axioms zero_violations
#print axioms no_integer_tables
#print axioms total_even
#print axioms bilinear_even
#print axioms closed_walk_counts
end QuarticEightAgent41
