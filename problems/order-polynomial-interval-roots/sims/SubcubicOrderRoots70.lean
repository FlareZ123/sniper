import Std
namespace SubcubicOrderRoots70

inductive Tree where
  | leaf
  | unary : Tree → Tree
  | binary : Tree → Tree → Tree
  deriving DecidableEq, Repr

def size : Tree → Nat
  | .leaf => 1
  | .unary t => size t + 1
  | .binary a b => size a + size b + 1

def height : Tree → Nat
  | .leaf => 1
  | .unary t => height t + 1
  | .binary a b => max (height a) (height b) + 1

def chain : Nat → Tree
  | 0 => .leaf
  | n+1 => .unary (chain n)

def spine (tail : Tree) : List Tree → Tree
  | [] => tail
  | q :: qs => .binary q (spine tail qs)

theorem chainSize (n : Nat) : size (chain n) = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [chain, size, ih]

theorem chainHeight (n : Nat) : height (chain n) = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [chain, height, ih]

theorem spineSize (tail : Tree) (qs : List Tree) :
    size (spine tail qs) = size tail + qs.length + (qs.map size).sum := by
  induction qs with
  | nil => simp [spine]
  | cons q qs ih =>
    simp [spine, size, ih]
    omega

theorem spineHeight (tail : Tree) (qs : List Tree)
    (h : ∀ q ∈ qs, height q ≤ height tail) :
    height (spine tail qs) = height tail + qs.length := by
  induction qs with
  | nil => simp [spine]
  | cons q qs ih =>
    have hq : height q ≤ height tail := h q (by simp)
    have hqs : ∀ p ∈ qs, height p ≤ height tail := by
      intro p hp
      exact h p (by simp [hp])
    simp [spine, height, ih hqs]
    omega

def prefixSum (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => prefixSum f n + f (n+1)

def weakCount : Tree → Nat → Nat
  | .leaf => id
  | .unary a => prefixSum (weakCount a)
  | .binary a b => prefixSum (fun s => weakCount a s * weakCount b s)

theorem spineCountStep (tail : Tree) (q : Tree) (qs : List Tree) (n : Nat) :
    weakCount (spine tail (q :: qs)) (n+1) =
    weakCount (spine tail (q :: qs)) n +
      weakCount q (n+1) * weakCount (spine tail qs) (n+1) := rfl

def seed : Nat → Tree
  | 0 => .leaf
  | n+1 => .binary .leaf (seed n)

theorem seedSize (n : Nat) : size (seed n) = 2*n+1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [seed, size, ih]
    omega

theorem seedHeight (n : Nat) : height (seed n) = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [seed, height, ih]

-- Denominator-cleared forms for the first four caterpillars.
def p2 (t : Int) : Int := t*(t+1)*(2*t+1)
def p3 (t : Int) : Int := t*(t+1)*(t+2)*(8*t*t+11*t+1)
def p4 (t : Int) : Int := t*(t+1)*(t+2)*(t+3)*(48*t*t*t+125*t*t+45*t-8)

theorem p2Diff (t : Int) : p2 t - p2 (t-1) = 6*t*t := by
  simp [p2]
  grind

theorem p3Diff (t : Int) : p3 t - p3 (t-1) = 20*t*p2 t := by
  simp [p2, p3]
  grind

theorem p4Diff (t : Int) : p4 t - p4 (t-1) = 42*t*p3 t := by
  simp [p3, p4]
  grind

theorem seedExactAtTwo :
    weakCount (seed 3) 2 = 23 := by decide

end SubcubicOrderRoots70
