import Std
namespace Agent115Orbit
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def choose : Nat → Nat → Nat
  | 0,0 => 1
  | 0,_+1 => 0
  | _+1,0 => 1
  | n+1,k+1 => choose n k + choose n (k+1)

structure Hist where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving DecidableEq, Repr

def steps (h : Hist) (k : Nat) : List (Hist × Nat) :=
  (List.range (min k h.a + 1)).flatMap fun i =>
  (List.range (min (k-i) h.b + 1)).flatMap fun j =>
  (List.range (min (k-i-j) h.c + 1)).flatMap fun l =>
    let m := k-i-j-l
    if m ≤ h.d then
      [(⟨h.a-i+j,h.b-j+l,h.c-l+m,h.d-m⟩,
        choose h.a i * choose h.b j * choose h.c l * choose h.d m)]
    else []

def ways : List Nat → Hist → Nat
  | [], h => if h.a+h.b+h.c+h.d=0 then 1 else 0
  | k::ks,h =>
    if h.a+2*h.b+3*h.c+4*h.d != (k::ks).sum ||
       (h.d>0 && ks.length+1<4) || (h.c>0 && ks.length+1<3) ||
       (h.b>0 && ks.length+1<2) then 0
    else ((steps h k).map fun (s,m) => m*ways ks s).sum

def coeff (p : List Nat) : Int :=
  3 * Int.ofNat (ways p ⟨2,2,2,0⟩) -
  6 * Int.ofNat (ways p ⟨0,3,2,0⟩) +
  24 * Int.ofNat (ways p ⟨1,2,1,1⟩) -
  4 * Int.ofNat (ways p ⟨2,3,0,1⟩) -
  18 * Int.ofNat (ways p ⟨2,0,2,1⟩)

def parts : Nat → Nat → Nat → List (List Nat)
  | 0,_,t => if t=0 then [[]] else []
  | n+1,m,t => (List.range (min m t+1)).flatMap fun k =>
      (parts n k (t-k)).map (k::·)

def table : List (List Nat × Int) := [
 ([6,4,2,0,0,0],3),([6,4,1,1,0,0],2),([6,3,3,0,0,0],6),
 ([6,3,2,1,0,0],12),([6,3,1,1,1,0],14),([6,2,2,2,0,0],21),
 ([6,2,2,1,1,0],30),([6,2,1,1,1,1],42),([5,5,1,1,0,0],-8),
 ([5,4,3,0,0,0],6),([5,4,2,1,0,0],4),([5,4,1,1,1,0],-18),
 ([5,3,3,1,0,0],12),([5,3,2,2,0,0],30),([5,3,2,1,1,0],22),
 ([5,2,2,2,1,0],72),([5,2,2,1,1,1],72),([4,4,4,0,0,0],9),
 ([4,4,3,1,0,0],14),([4,4,2,2,0,0],40),([4,4,2,1,1,0],18),
 ([4,4,1,1,1,1],-36),([4,3,3,2,0,0],48),([4,3,3,1,1,0],10),
 ([4,3,2,2,1,0],94),([4,3,2,1,1,1],48),([4,2,2,2,2,0],234),
 ([4,2,2,2,1,1],234),([3,3,3,3,0,0],48),([3,3,3,2,1,0],54),
 ([3,3,3,1,1,1],-84),([3,3,2,2,2,0],198),([3,3,2,2,1,1],100),
 ([3,2,2,2,2,1],396),([2,2,2,2,2,2],900)]

def computedTable : List (List Nat × Int) :=
  ((parts 6 6 12).reverse.map fun p => (p, coeff p)).filter fun (_,c) => c != 0

def partitions : List (List Nat) := [[6,6,0,0,0,0],
  [6,5,1,0,0,0],
  [6,4,2,0,0,0],
  [6,4,1,1,0,0],
  [6,3,3,0,0,0],
  [6,3,2,1,0,0],
  [6,3,1,1,1,0],
  [6,2,2,2,0,0],
  [6,2,2,1,1,0],
  [6,2,1,1,1,1],
  [5,5,2,0,0,0],
  [5,5,1,1,0,0],
  [5,4,3,0,0,0],
  [5,4,2,1,0,0],
  [5,4,1,1,1,0],
  [5,3,3,1,0,0],
  [5,3,2,2,0,0],
  [5,3,2,1,1,0],
  [5,3,1,1,1,1],
  [5,2,2,2,1,0],
  [5,2,2,1,1,1],
  [4,4,4,0,0,0],
  [4,4,3,1,0,0],
  [4,4,2,2,0,0],
  [4,4,2,1,1,0],
  [4,4,1,1,1,1],
  [4,3,3,2,0,0],
  [4,3,3,1,1,0],
  [4,3,2,2,1,0],
  [4,3,2,1,1,1],
  [4,2,2,2,2,0],
  [4,2,2,2,1,1],
  [3,3,3,3,0,0],
  [3,3,3,2,1,0],
  [3,3,3,1,1,1],
  [3,3,2,2,2,0],
  [3,3,2,2,1,1],
  [3,2,2,2,2,1],
  [2,2,2,2,2,2]]

theorem exact_partitions : (parts 6 6 12).reverse = partitions := by decide

theorem c0 : coeff [6,6,0,0,0,0] = 0 := by decide
theorem c1 : coeff [6,5,1,0,0,0] = 0 := by decide
theorem c2 : coeff [6,4,2,0,0,0] = 3 := by decide
theorem c3 : coeff [6,4,1,1,0,0] = 2 := by decide
theorem c4 : coeff [6,3,3,0,0,0] = 6 := by decide
theorem c5 : coeff [6,3,2,1,0,0] = 12 := by decide
theorem c6 : coeff [6,3,1,1,1,0] = 14 := by decide
theorem c7 : coeff [6,2,2,2,0,0] = 21 := by decide
theorem c8 : coeff [6,2,2,1,1,0] = 30 := by decide
theorem c9 : coeff [6,2,1,1,1,1] = 42 := by decide
theorem c10 : coeff [5,5,2,0,0,0] = 0 := by decide
theorem c11 : coeff [5,5,1,1,0,0] = -8 := by decide
theorem c12 : coeff [5,4,3,0,0,0] = 6 := by decide
theorem c13 : coeff [5,4,2,1,0,0] = 4 := by decide
theorem c14 : coeff [5,4,1,1,1,0] = -18 := by decide
theorem c15 : coeff [5,3,3,1,0,0] = 12 := by decide
theorem c16 : coeff [5,3,2,2,0,0] = 30 := by decide
theorem c17 : coeff [5,3,2,1,1,0] = 22 := by decide
theorem c18 : coeff [5,3,1,1,1,1] = 0 := by decide
theorem c19 : coeff [5,2,2,2,1,0] = 72 := by decide
theorem c20 : coeff [5,2,2,1,1,1] = 72 := by decide
theorem c21 : coeff [4,4,4,0,0,0] = 9 := by decide
theorem c22 : coeff [4,4,3,1,0,0] = 14 := by decide
theorem c23 : coeff [4,4,2,2,0,0] = 40 := by decide
theorem c24 : coeff [4,4,2,1,1,0] = 18 := by decide
theorem c25 : coeff [4,4,1,1,1,1] = -36 := by decide
theorem c26 : coeff [4,3,3,2,0,0] = 48 := by decide
theorem c27 : coeff [4,3,3,1,1,0] = 10 := by decide
theorem c28 : coeff [4,3,2,2,1,0] = 94 := by decide
theorem c29 : coeff [4,3,2,1,1,1] = 48 := by decide
theorem c30 : coeff [4,2,2,2,2,0] = 234 := by decide
theorem c31 : coeff [4,2,2,2,1,1] = 234 := by decide
theorem c32 : coeff [3,3,3,3,0,0] = 48 := by decide
theorem c33 : coeff [3,3,3,2,1,0] = 54 := by decide
theorem c34 : coeff [3,3,3,1,1,1] = -84 := by decide
theorem c35 : coeff [3,3,2,2,2,0] = 198 := by decide
theorem c36 : coeff [3,3,2,2,1,1] = 100 := by decide
theorem c37 : coeff [3,2,2,2,2,1] = 396 := by decide
theorem c38 : coeff [2,2,2,2,2,2] = 900 := by decide

theorem coefficient_table : computedTable = table := by
  unfold computedTable
  rw [exact_partitions]
  simp only [partitions, List.map_cons, List.map_nil, c0, c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15, c16, c17, c18, c19, c20, c21, c22, c23, c24, c25, c26, c27, c28, c29, c30, c31, c32, c33, c34, c35, c36, c37, c38]
  decide


def factorial : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*factorial n

def orbitSize (p : List Nat) : Nat :=
  factorial 6 / ((List.range 7).map fun k => factorial (p.count k)).prod

def mass (p : List Nat) (c : Int) : Int := c * Int.ofNat (orbitSize p)

def allocations : List (List Nat × List Nat × Int) := [
  ([6,4,2,0,0,0],[5,5,1,1,0,0],360),
  ([6,4,1,1,0,0],[5,5,1,1,0,0],360),
  ([6,3,2,1,0,0],[5,4,1,1,1,0],2160),
  ([4,4,3,1,0,0],[4,4,1,1,1,1],540),
  ([3,3,3,2,1,0],[3,3,3,1,1,1],1680)]

def incoming (p : List Nat) : Int :=
  (allocations.filterMap fun (_,q,n) => if p=q then some n else none).sum

def outgoing (p : List Nat) : Int :=
  (allocations.filterMap fun (q,_,n) => if p=q then some n else none).sum

def dominates (p q : List Nat) : Bool :=
  p.sum == q.sum && (List.range 7).all fun k => (q.take k).sum ≤ (p.take k).sum

theorem allocation_check :
  (allocations.all fun (p,q,n) => 0<n && dominates p q && table.any (fun (t,c) => t==p && 0<c) && table.any (fun (t,c) => t==q && c<0)) = true ∧
  (table.all fun (p,c) => if c<0 then incoming p == -mass p c else outgoing p ≤ mass p c) = true := by decide

#print axioms coefficient_table
#print axioms allocation_check
end Agent115Orbit
