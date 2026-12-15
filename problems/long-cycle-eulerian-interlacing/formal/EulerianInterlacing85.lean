import Std

/-! Independent scoped kernel checks for the A35 Eulerian interlacing proof.
    These are rational sign and literal small-size combinatorics, NOT a formalization
    of the complex-analytic pole expansion or the real intermediate-value theorem. -/
namespace EulerianInterlacing85

set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- Rational arithmetic for the central and exterior perturbation tests.
theorem centralMargin : (10/7 : Rat)*(4/3)*(2/25)+1/1000 < 1/5 := by grind

theorem centralPositive (s v eShort eLong : Rat) (hs : 0 < s)
    (hv : (4/5 : Rat)*s < v)
    (he : -((10/7 : Rat)*(4/3)*(2/25))*s <= eShort)
    (hl : -(1/1000 : Rat)*s <= eLong) : 0 < v+eShort+eLong := by grind

theorem centralNegative (s v eShort eLong : Rat) (hs : 0 < s)
    (hv : v < -(4/5 : Rat)*s)
    (he : eShort <= ((10/7 : Rat)*(4/3)*(2/25))*s)
    (hl : eLong <= (1/1000 : Rat)*s) : v+eShort+eLong < 0 := by grind

theorem exteriorSmall (W a b c : Rat) (hw : 0 < W)
    (ha : (1/2 : Rat)*W <= a) (hb : -(6/50 : Rat)*W <= b)
    (hc : -(3*296/2401 : Rat)*W <= c) : 0 < a+b+c := by grind

theorem exteriorLarge (W a b c : Rat) (hw : 0 < W)
    (ha : (9/10 : Rat)*W <= a) (hb : -((11/10)*(2/7) : Rat)*W <= b)
    (hc : -(3*296/2401 : Rat)*W <= c) : 0 < a+b+c := by grind

theorem exteriorMargins :
    (1/2 : Rat)-3*(2/50+296/2401)=1219/120050 ∧
    (9/10 : Rat)-(11/10)*(2/7)-3*(296/2401)=5183/24010 := by grind

-- Abstract weighted perturbation bound, for arbitrary finite rational data.
def mass (xs : List (Rat × Rat)) : Rat := (xs.map Prod.fst).sum

def perturbation (xs : List (Rat × Rat)) : Rat :=
  (xs.map fun p => p.1*p.2).sum

theorem weightedBound (xs : List (Rat × Rat)) (B : Rat)
    (h : ∀ p ∈ xs, 0 <= p.1 ∧ -B <= p.2 ∧ p.2 <= B) :
    -B*mass xs <= perturbation xs ∧ perturbation xs <= B*mass xs := by
  induction xs with
  | nil => simp [mass, perturbation]
  | cons p xs ih =>
    obtain ⟨hp, hlow, hhigh⟩ := h p (by simp)
    have ht : ∀ q ∈ xs, 0 <= q.1 ∧ -B <= q.2 ∧ q.2 <= B := by
      intro q hq
      exact h q (by simp [hq])
    obtain ⟨il,iu⟩ := ih ht
    have pl := Rat.mul_le_mul_of_nonneg_left hlow hp
    have pu := Rat.mul_le_mul_of_nonneg_left hhigh hp
    have hstep : -B*(p.1+mass xs) <= p.1*p.2+perturbation xs ∧
        p.1*p.2+perturbation xs <= B*(p.1+mass xs) := by grind
    simpa [mass, perturbation] using hstep

-- Primitive literal one-line permutations are enumerated as all bounded distinct tuples.
def tuples (n : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | m+1 => (List.range n).flatMap fun a => (tuples n m).map (List.cons a)

theorem memTuples {n m : Nat} {p : List Nat} :
    p ∈ tuples n m ↔ p.length = m ∧ ∀ a ∈ p, a < n := by
  induction m generalizing p with
  | zero => cases p <;> simp [tuples]
  | succ m ih =>
    cases p with
    | nil => simp [tuples]
    | cons a p => simp [tuples, ih, and_assoc, and_left_comm, and_comm]

private theorem nodupBlocks (prefixes : List Nat) (tails : List (List Nat))
    (hp : prefixes.Nodup) (ht : tails.Nodup) :
    (prefixes.flatMap fun a => tails.map (List.cons a)).Nodup := by
  induction prefixes with
  | nil => simp
  | cons a rest ih =>
    obtain ⟨ha, hr⟩ := List.nodup_cons.mp hp
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨?_, ih hr, ?_⟩
    · exact List.Pairwise.map (List.cons a) (by intro x y h e; exact h (List.cons.inj e).2) ht
    · intro x hx y hy e
      obtain ⟨tx, _, ex⟩ := List.mem_map.mp hx
      obtain ⟨b, hb, hyb⟩ := List.mem_flatMap.mp hy
      obtain ⟨ty, _, ey⟩ := List.mem_map.mp hyb
      have hab : a = b := (List.cons.inj (ex.trans (e.trans ey.symm))).1
      exact ha (hab ▸ hb)

theorem nodupTuples (n m : Nat) : (tuples n m).Nodup := by
  induction m with
  | zero => simp [tuples]
  | succ m ih => exact nodupBlocks (List.range n) (tuples n m) List.nodup_range ih

def permutations (n : Nat) : List (List Nat) := (tuples n n).filter fun p => decide p.Nodup

theorem nodupPermutations (n : Nat) : (permutations n).Nodup :=
  List.Nodup.sublist List.filter_sublist (nodupTuples n n)

theorem memPermutations {n : Nat} {p : List Nat} :
    p ∈ permutations n ↔ p.length = n ∧ (∀ a ∈ p, a < n) ∧ p.Nodup := by
  simp [permutations, memTuples, and_assoc]

def iter (p : List Nat) (i : Nat) : Nat → Nat
  | 0 => i
  | j+1 => p[(iter p i j)]?.getD p.length

def allowed (n k : Nat) (p : List Nat) : Bool :=
  (List.range n).all fun i => (List.range (k-1)).all fun j => iter p i (j+1) != i

theorem allowedLiteral (n k : Nat) (p : List Nat) :
    allowed n k p = true ↔ ∀ i < n, ∀ j < k-1, iter p i (j+1) ≠ i := by
  simp [allowed]

def descents : List Nat → Nat
  | a::b::t => (if a > b then 1 else 0) + descents (b::t)
  | _ => 0

def row (n k : Nat) : List Nat :=
  let ps := (permutations n).filter (allowed n k)
  (List.range n).map fun d => (ps.filter fun p => descents p == d).length

theorem row33 : row 3 3 = [0,2,0] := by decide +kernel

theorem row43 : row 4 3 = [0,3,3,0] := by decide +kernel

theorem row44 : row 4 4 = [0,3,3,0] := by decide +kernel

theorem row53 : row 5 3 = [0,6,12,6,0] := by decide +kernel

theorem row54 : row 5 4 = [0,6,12,6,0] := by decide +kernel

theorem row55 : row 5 5 = [0,6,12,6,0] := by decide +kernel

#print axioms centralPositive
#print axioms centralNegative
#print axioms exteriorSmall
#print axioms exteriorLarge
#print axioms weightedBound
#print axioms memTuples
#print axioms memPermutations
#print axioms nodupPermutations
#print axioms allowedLiteral
#print axioms row33
#print axioms row43
#print axioms row44
#print axioms row53
#print axioms row54
#print axioms row55
end EulerianInterlacing85
