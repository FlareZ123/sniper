import Std

namespace CantorGapSpectrum1

abbrev Child := Nat × Nat × Nat
abbrev Transition := Nat × Nat × Nat

def allowed (d e : Nat) : Bool := d == 1 || (d == 0 && e <= 1) || (d == 2 && 1 <= e)

def transitions (c : Nat) : List Transition :=
  if c == 0 then [(0,1,0),(0,2,1),(1,2,0)] else [(1,0,1),(2,0,0),(2,1,1)]

def childMask (m j d e : Nat) : Nat :=
  (if (m == 1 || m == 3) && allowed d (j/2) then 1 else 0) +
  (if (m == 2 || m == 3) && allowed e (((j+3)%6)/2) then 2 else 0)

def children (m half d e : Nat) : List Child :=
  ((List.range 3).map fun i => let j := 3*half+i; (j,childMask m j d e,j%2)).filter
    fun p => p.2.1 != 0

def kind (m a c : Nat) : Nat :=
  if m == 3 then (if a == c then 2 else 3) else (if a == c then 0 else 1)

-- Variables 1,2,3,4 are a(y),b(y),a(y'),b(y'); 0 means no exterior gap.
def left (m a : Nat) : Nat := if m == 1 && a == 0 then 1 else if m == 2 && a == 1 then 3 else 0

def right (m a : Nat) : Nat := if m == 1 && a == 1 then 2 else if m == 2 && a == 0 then 4 else 0

def pair (u v a b : Nat) : Bool := (u == a && v == b) || (u == b && v == a)

-- 0: no gap; 1: X/3; 2: Z/3; 3: unclassified (must not occur).
def gapKind (a b : Child) (c : Nat) : Nat :=
  let u := right a.2.1 a.2.2
  let v := left b.2.1 b.2.2
  let h := b.1-a.1-1
  if h == 0 && u == 0 && v == 0 then 0
  else if h == 0 && (pair u v 1 2 || pair u v 3 4) then 1
  else if h == 1 && pair u v 1 4 && c == 0 then 2
  else 3

def childKinds (m a c : Nat) : List Nat :=
  (transitions c).flatMap fun t => (children m a t.1 t.2.1).map fun p => kind p.2.1 p.2.2 t.2.2

def gapKinds (m a c : Nat) : List Nat :=
  (transitions c).flatMap fun t =>
    let ch := children m a t.1 t.2.1
    (ch.zip ch.tail).map fun (p,q) => gapKind p q t.2.2

def counts (l : List Nat) : List Nat := (List.range 4).map fun i => l.count i

theorem child_table :
  [(counts (childKinds 1 0 0)),(counts (childKinds 1 0 1)),
   (counts (childKinds 3 0 0)),(counts (childKinds 3 0 1))] =
  [[5,4,0,0],[2,3,0,0],[0,0,5,4],[4,2,0,2]] := by decide

theorem gap_table :
  [(counts (gapKinds 1 0 0)),(counts (gapKinds 1 0 1)),
   (counts (gapKinds 3 0 0)),(counts (gapKinds 3 0 1))] =
  [[3,3,0,0],[1,1,0,0],[6,0,0,0],[2,2,1,0]] := by decide

abbrev Row := Int × Int × Int × Int

def mulRow (w : Row) : Row :=
  (5*w.1+2*w.2.1+4*w.2.2.2,
   4*w.1+3*w.2.1+2*w.2.2.2,
   5*w.2.2.1,
   4*w.2.2.1+2*w.2.2.2)

def scaledRow : Nat → Row
  | 0 => (0,0,3,3)
  | n+1 => mulRow (scaledRow n)

theorem scaled_row_formula (n : Nat) : scaledRow n =
  (6*(7:Int)^n-6*(5:Int)^n,
   6*(7:Int)^n-8*(5:Int)^n+2*(2:Int)^n,
   3*(5:Int)^n,
   4*(5:Int)^n-(2:Int)^n) := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [scaledRow, ih, mulRow, Int.pow_succ, Prod.mk.injEq]
    omega

theorem spectrum_coefficients (n : Nat) :
    3*(scaledRow n).1+(scaledRow n).2.1+2*(scaledRow n).2.2.2 =
      24*(7:Int)^n-18*(5:Int)^n ∧
    (scaledRow n).2.2.2 = 4*(5:Int)^n-(2:Int)^n := by
  simp only [scaled_row_formula]
  constructor
  · omega
  · trivial

end CantorGapSpectrum1
