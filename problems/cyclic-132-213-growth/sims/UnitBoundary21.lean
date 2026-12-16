import Std

namespace UnitBoundary21

structure State where
  b : Nat
  d : Nat
  inner : List Nat
  deriving DecidableEq, Repr

def cap (n : Nat) := min 3 n
def mk (b d : Nat) (inner : List Nat) : State := ⟨cap b, cap d, inner⟩
def states : List State :=
  ([1,2,3] : List Nat).flatMap fun b =>
  ([1,2,3] : List Nat).flatMap fun d =>
    [mk b d []] ++ ([1,2,3] : List Nat).map (fun u => mk b d [u]) ++
      ([1,2,3] : List Nat).flatMap (fun u =>
        ([1,2,3] : List Nat).map (fun v => mk b d [u,v]))

def next (s : State) : List (Nat × State) :=
  let b := s.b
  let d := s.d
  let a := cap (b+d)
  let stepA := (d, mk a d s.inner)
  match s.inner with
  | [] => [stepA, (b,mk b (a+b) []), (a,mk a (a+b) []),
      (a,mk a a [b]), (b,mk b b [a])]
  | [u] => [stepA, (u,mk u (a+u) [b]), (u,mk u (b+u) [a]),
      (a,mk a a [u,b]), (b,mk b b [u,a])]
  | u::v::_ => [stepA, (u,mk u (a+u) [1,b]), (v,mk v (b+v) [1,a]),
      (a,mk a a [u,b]), (b,mk b b [v,a])]

def pval (s : State) : Nat :=
  match s.b, s.d, s.inner with
  | 1, 1, [] => 20
  | 1, 1, [1] => 65
  | 1, 1, [2] => 23
  | 1, 1, [3] => 18
  | 1, 1, [1,1] => 97
  | 1, 1, [1,2] => 63
  | 1, 1, [1,3] => 57
  | 1, 1, [2,1] => 66
  | 1, 1, [2,2] => 32
  | 1, 1, [2,3] => 27
  | 1, 1, [3,1] => 61
  | 1, 1, [3,2] => 27
  | 1, 1, [3,3] => 21
  | 1, 2, [] => 15
  | 1, 2, [1] => 50
  | 1, 2, [2] => 16
  | 1, 2, [3] => 12
  | 1, 2, [1,1] => 72
  | 1, 2, [1,2] => 46
  | 1, 2, [1,3] => 41
  | 1, 2, [2,1] => 49
  | 1, 2, [2,2] => 23
  | 1, 2, [2,3] => 18
  | 1, 2, [3,1] => 45
  | 1, 2, [3,2] => 19
  | 1, 2, [3,3] => 14
  | 1, 3, [] => 15
  | 1, 3, [1] => 48
  | 1, 3, [2] => 16
  | 1, 3, [3] => 11
  | 1, 3, [1,1] => 68
  | 1, 3, [1,2] => 44
  | 1, 3, [1,3] => 39
  | 1, 3, [2,1] => 47
  | 1, 3, [2,2] => 22
  | 1, 3, [2,3] => 18
  | 1, 3, [3,1] => 43
  | 1, 3, [3,2] => 18
  | 1, 3, [3,3] => 14
  | 2, 1, [] => 4
  | 2, 1, [1] => 24
  | 2, 1, [2] => 6
  | 2, 1, [3] => 4
  | 2, 1, [1,1] => 58
  | 2, 1, [1,2] => 36
  | 2, 1, [1,3] => 33
  | 2, 1, [2,1] => 36
  | 2, 1, [2,2] => 15
  | 2, 1, [2,3] => 11
  | 2, 1, [3,1] => 33
  | 2, 1, [3,2] => 11
  | 2, 1, [3,3] => 7
  | 2, 2, [] => 3
  | 2, 2, [1] => 18
  | 2, 2, [2] => 5
  | 2, 2, [3] => 3
  | 2, 2, [1,1] => 43
  | 2, 2, [1,2] => 27
  | 2, 2, [1,3] => 24
  | 2, 2, [2,1] => 27
  | 2, 2, [2,2] => 11
  | 2, 2, [2,3] => 9
  | 2, 2, [3,1] => 24
  | 2, 2, [3,2] => 9
  | 2, 2, [3,3] => 6
  | 2, 3, [] => 3
  | 2, 3, [1] => 17
  | 2, 3, [2] => 4
  | 2, 3, [3] => 3
  | 2, 3, [1,1] => 39
  | 2, 3, [1,2] => 25
  | 2, 3, [1,3] => 22
  | 2, 3, [2,1] => 25
  | 2, 3, [2,2] => 11
  | 2, 3, [2,3] => 8
  | 2, 3, [3,1] => 22
  | 2, 3, [3,2] => 8
  | 2, 3, [3,3] => 5
  | 3, 1, [] => 3
  | 3, 1, [1] => 19
  | 3, 1, [2] => 5
  | 3, 1, [3] => 3
  | 3, 1, [1,1] => 53
  | 3, 1, [1,2] => 33
  | 3, 1, [1,3] => 30
  | 3, 1, [2,1] => 33
  | 3, 1, [2,2] => 13
  | 3, 1, [2,3] => 10
  | 3, 1, [3,1] => 30
  | 3, 1, [3,2] => 10
  | 3, 1, [3,3] => 6
  | 3, 2, [] => 2
  | 3, 2, [1] => 14
  | 3, 2, [2] => 4
  | 3, 2, [3] => 2
  | 3, 2, [1,1] => 39
  | 3, 2, [1,2] => 24
  | 3, 2, [1,3] => 22
  | 3, 2, [2,1] => 24
  | 3, 2, [2,2] => 10
  | 3, 2, [2,3] => 7
  | 3, 2, [3,1] => 22
  | 3, 2, [3,2] => 7
  | 3, 2, [3,3] => 5
  | 3, 3, [] => 2
  | 3, 3, [1] => 13
  | 3, 3, [2] => 3
  | 3, 3, [3] => 2
  | 3, 3, [1,1] => 35
  | 3, 3, [1,2] => 22
  | 3, 3, [1,3] => 20
  | 3, 3, [2,1] => 22
  | 3, 3, [2,2] => 9
  | 3, 3, [2,3] => 7
  | 3, 3, [3,1] => 20
  | 3, 3, [3,2] => 7
  | 3, 3, [3,3] => 4
  | _, _, _ => 0

def denom : Nat := 169^3
def weight (c : Nat) : Nat := 64^c * 169^(3-c)
def rowOK (s : State) : Bool :=
  decide (1 ≤ pval s ∧ pval s ≤ 97 ∧
    denom + ((next s).map (fun e => weight e.1 * pval e.2)).sum ≤ denom * pval s) &&
  (next s).all (fun e => decide (1 ≤ e.1 ∧ e.1 ≤ 3) && decide (1 ≤ e.2.b ∧ e.2.b ≤ 3 ∧ 1 ≤ e.2.d ∧ e.2.d ≤ 3) && e.2.inner.all (fun u => decide (1 ≤ u ∧ u ≤ 3)) && decide (e.2.inner.length ≤ 2))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exactRows : states.length = 117 ∧ states.all rowOK = true := by decide

-- The integer renewal inequality for the independently enumerated macro counts.
def macroCounts : List Nat := [0,1,0,0,0,1,0,2,1,3,4,11,6,16,25,53,42,94,119,247,264,501,584]
theorem renewalNumerical :
    5^22 < ((List.range 23).map (fun j => macroCounts[j]! * 3^j * 5^(22-j))).sum := by
  decide

-- Generic finite-depth interpretation of a nonnegative integer potential.
def weightedTotal {S : Type} (D : Nat) (edges : S → List (Nat × S)) : Nat → S → Nat
  | 0, _ => 1
  | k+1, s => D^(k+1) + ((edges s).map (fun e => e.1 * weightedTotal D edges k e.2)).sum

theorem mapSumLe {α : Type} (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a ≤ g a) : (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (h a (by simp)) (ih (fun b hb => h b (by simp [hb])))

theorem mapSumScale {α : Type} (l : List α) (f : α → Nat) (c : Nat) :
    (l.map (fun x => c * f x)).sum = c * (l.map f).sum := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Nat.mul_add]

theorem potentialBounds {S : Type} (D : Nat) (edges : S → List (Nat × S))
    (v : S → Nat) (hv : ∀ s, 1 ≤ v s)
    (h : ∀ s, D + ((edges s).map (fun e => e.1 * v e.2)).sum ≤ D * v s)
    (n : Nat) (s : S) : weightedTotal D edges n s ≤ D^n * v s := by
  induction n generalizing s with
  | zero => simpa [weightedTotal] using hv s
  | succ n ih =>
    let es := edges s
    have H : (es.map (fun e => e.1 * weightedTotal D edges n e.2)).sum ≤
        (es.map (fun e => D^n * (e.1 * v e.2))).sum := by
      apply mapSumLe
      intro e _
      calc
        e.1 * weightedTotal D edges n e.2 ≤ e.1 * (D^n * v e.2) := Nat.mul_le_mul_left _ (ih e.2)
        _ = D^n * (e.1 * v e.2) := by simp [Nat.mul_left_comm]
    rw [mapSumScale] at H
    change D^(n+1) + (es.map (fun e => e.1 * weightedTotal D edges n e.2)).sum ≤ D^(n+1) * v s
    calc
      _ ≤ D^(n+1) + D^n * (es.map (fun e => e.1 * v e.2)).sum := Nat.add_le_add_left H _
      _ = D^n * (D + (es.map (fun e => e.1 * v e.2)).sum) := by rw [Nat.pow_succ, Nat.mul_add]
      _ ≤ D^n * (D * v s) := Nat.mul_le_mul_left _ (h s)
      _ = _ := by rw [Nat.pow_succ, Nat.mul_assoc]

#print axioms exactRows
#print axioms renewalNumerical
#print axioms mapSumLe
#print axioms mapSumScale
#print axioms potentialBounds

end UnitBoundary21
