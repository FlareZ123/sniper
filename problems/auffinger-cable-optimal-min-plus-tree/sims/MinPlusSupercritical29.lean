import Std
namespace MinPlusSupercritical29

-- A MIN loss telescopes through a deterministic marked tree.  This is the
-- scalar estimate for the correction at an imbalanced parent (a >= b).
theorem lossCorrection (a b x y : Nat) (hab : b ≤ a) (hx : x ≤ a) (hy : y ≤ b) :
    a - max x y ≤ min (a-x) (a-b) + min (a-x) (b-y) := by
  simp only [Nat.max_def, Nat.min_def]
  split <;> split <;> split <;> omega

theorem minAddBound (x y z : Nat) : min x (y+z) ≤ min x y + min x z := by
  simp only [Nat.min_def]
  split <;> split <;> split <;> omega

def minAgainst (x : Nat) : List Nat → Nat
  | [] => 0
  | y::ys => min x y + minAgainst x ys

theorem minAgainstSum (x : Nat) (ys : List Nat) :
    min x ys.sum ≤ minAgainst x ys := by
  induction ys with
  | nil => simp [minAgainst]
  | cons y ys ih =>
    simp only [List.sum_cons,minAgainst]
    have h := minAddBound x y ys.sum
    omega

def pairMin : List Nat → List Nat → Nat
  | [], _ => 0
  | x::xs, ys => minAgainst x ys + pairMin xs ys

theorem minPairSums (xs ys : List Nat) : min xs.sum ys.sum ≤ pairMin xs ys := by
  induction xs with
  | nil => simp [pairMin]
  | cons x xs ih =>
    simp only [List.sum_cons,pairMin]
    have h := minAddBound ys.sum x xs.sum
    rw [Nat.min_comm ys.sum (x+xs.sum),Nat.min_comm ys.sum x,Nat.min_comm ys.sum xs.sum] at h
    have h2 := minAgainstSum x ys
    omega

theorem minDefect (a b d e : Nat) : min (a+d) (b+e) ≤ min a b + d+e := by
  simp only [Nat.min_def]
  split <;> split <;> omega

-- Smaller-child threshold count: pruning the tree at the size threshold.
inductive Tree where
  | leaf
  | fork (l r : Tree)

def leaves : Tree → Nat
  | .leaf => 1
  | .fork l r => leaves l+leaves r

def smallCount (s : Nat) : Tree → Nat
  | .leaf => 0
  | .fork l r => smallCount s l + smallCount s r + (if s ≤ leaves l ∧ s ≤ leaves r then 1 else 0)

theorem countSmallThreshold (s : Nat) (t : Tree) :
    (leaves t < s → smallCount s t = 0) ∧
    (s ≤ leaves t → s*(smallCount s t+1) ≤ leaves t) := by
  induction t with
  | leaf => simp [leaves,smallCount]
  | fork l r hl hr =>
    simp only [leaves,smallCount]
    constructor
    · intro h
      have a := hl.1 (by omega)
      have b := hr.1 (by omega)
      have c : ¬ (s ≤ leaves l ∧ s ≤ leaves r) := by omega
      simp [a,b,c]
    · intro ht
      by_cases a : s ≤ leaves l
      · by_cases b : s ≤ leaves r
        · simp only [a,b,and_self,ite_true]
          have x := hl.2 a
          have y := hr.2 b
          simp only [Nat.mul_add,Nat.mul_one] at *
          omega
        · have hb := hr.1 (by omega)
          simp only [hb,b,and_false,ite_false,Nat.add_zero]
          have x := hl.2 a
          omega
      · by_cases b : s ≤ leaves r
        · have ha := hl.1 (by omega)
          simp only [ha,a,false_and,ite_false,Nat.zero_add,Nat.add_zero]
          have x := hr.2 b
          omega
        · have ha := hl.1 (by omega)
          have hb := hr.1 (by omega)
          simp [ha,hb,a,ht]

-- The numerical constant in the near-one theorem. q*n <= 1/3 and n>=2.
theorem nearOneConstant (q n : Rat) (hq : 0 ≤ q) (hn : 2 ≤ n)
    (hqn : q*n ≤ 1/3) :
    1-2*q*n-q*q*(n*n+2*n) ≥ 1/9 := by
  have hnn : 0 ≤ n := by grind
  have ha := Rat.mul_nonneg hq hnn
  have hb : 0 ≤ 1/3-q*n := by grind
  have hc : 0 ≤ 1/3+q*n := by grind
  have hd := Rat.mul_nonneg hb hc
  have he : 0 ≤ n-2 := by grind
  have hq2 := Rat.mul_nonneg hq hq
  have hh := Rat.mul_nonneg hq2 (Rat.mul_nonneg hnn he)
  grind

-- The sufficient contextual-reflection condition for a concave payoff.
theorem contextCoefficient (p a t : Rat) (hp : 0 ≤ p) (hta : t ≤ a)
    (hcond : p*t ≥ 2*p-1) :
    0 ≤ (1-p)*a+(1-2*p)*(1-a) := by
  have h := Rat.mul_le_mul_of_nonneg_left hta hp
  grind

theorem strictContextCoefficient (p a t : Rat) (hp : 0 ≤ p) (hta : t ≤ a)
    (hcond : p*t > 2*p-1) :
    0 < (1-p)*a+(1-2*p)*(1-a) := by
  have h := Rat.mul_le_mul_of_nonneg_left hta hp
  grind

-- Exact polynomial sign: q=1-p. The 16-leaf witness's tail gap is
-- q p^12 (p^2 - 23 p q - 29 q^2), positive at p=99/100.
theorem tailWitnessSign : (23*99+29 : Nat) < 99*99 := by decide

-- Exact gate-count polynomials encoded in base 65536. For 16 leaves,
-- each coefficient is at most 2^15, so ordinary Nat multiplication has
-- no carry between coefficients. The kernel checks the two tail counts.
def base : Nat := 65536

def gateCoeff (a b : List Nat) (k : Nat) : Nat :=
  ((a.zipIdx).flatMap (fun (x,i) => (b.zipIdx).map (fun (y,j) =>
    (if i+j=k then x*y else 0)+(if min i j=k then base*x*y else 0)))).sum

def gateLaw (a b : List Nat) : List Nat :=
  (List.range (a.length+b.length-1)).map (gateCoeff a b)

def polyLaw : Tree → List Nat
  | .leaf => [0,1]
  | .fork l r => gateLaw (polyLaw l) (polyLaw r)

def perfect : Nat → Tree
  | 0 => .leaf
  | n+1 => .fork (perfect n) (perfect n)

def witness : Tree :=
  let t1 : Tree := .leaf
  let t2 := Tree.fork t1 t1
  let t3 := Tree.fork t1 t2
  let t4 := Tree.fork t1 t3
  let t6 := Tree.fork t3 t3
  Tree.fork t4 (Tree.fork t6 t6)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem perfectTailCount : ((polyLaw (perfect 4)).drop 13).sum = 16888756301463553 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witnessTailCount : ((polyLaw witness).drop 13).sum = 8725883192672257 := by decide

#print axioms lossCorrection
#print axioms minAddBound
#print axioms minAgainstSum
#print axioms minPairSums
#print axioms minDefect
#print axioms countSmallThreshold
#print axioms nearOneConstant
#print axioms contextCoefficient
#print axioms strictContextCoefficient
#print axioms tailWitnessSign
#print axioms perfectTailCount
#print axioms witnessTailCount
end MinPlusSupercritical29
