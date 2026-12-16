import Std
namespace PrefixHorizonPruning31

/-
A horizon-aware dominance relation for multi-depth prefix inventories.

At a state with k expansions remaining and final quota threshold a, put
c = max 0 (a-k). Keep the entire rank histogram at ranks >= c identical,
and require the lower-rank part to refine. The low part has equal total mass.
The expansion lemma below proves that the relation shifts from c to c+1.
The deletion-coupling argument is documented in the accompanying research
note: split a deletion into low/high parts, delete identical high coins, and
delete the low refinement groups corresponding to the chosen low coins.
-/

def cum (f : Nat → Nat) : Nat → Nat
  | 0 => f 0
  | s+1 => cum f s + 2^(s+1) * f (s+1)

def below (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | s+1 => cum f s

def expandCount (f : Nat → Nat) (r : Nat) : Nat :=
  f r + if r = 0 then 0 else f (r-1)

theorem below_add (f : Nat → Nat) (s : Nat) :
    below f s + 2^s * f s = cum f s := by
  cases s <;> simp [below, cum]

theorem cumulative_expansion (f : Nat → Nat) :
    ∀ s, cum (expandCount f) s = cum f s + 2 * below f s := by
  intro s
  induction s with
  | zero => simp [cum, below, expandCount]
  | succ s ih =>
      change cum (expandCount f) s + 2^(s+1) * (f (s+1) + f s) =
        cum f s + 2^(s+1) * f (s+1) + 2 * cum f s
      rw [ih]
      have hp : 2^(s+1) = 2^s * 2 := by rw [Nat.pow_succ]
      have hmass : 2 * below f s + 2^s * 2 * f s = 2 * cum f s := by
        calc
          2 * below f s + 2^s * 2 * f s =
              2 * (below f s + 2^s * f s) := by
                simp [Nat.mul_add, Nat.mul_comm, Nat.mul_left_comm]
          _ = 2 * cum f s := by rw [below_add]
      rw [hp]
      calc
        cum f s + 2 * below f s + 2^s * 2 * (f (s+1) + f s) =
            (cum f s + 2^s * 2 * f (s+1)) +
              (2 * below f s + 2^s * 2 * f s) := by
                rw [Nat.mul_add]; omega
        _ = (cum f s + 2^s * 2 * f (s+1)) + 2 * cum f s := by
              rw [hmass]
        _ = cum f s + 2^(s+1) * f (s+1) + 2 * cum f s := by
              rw [← hp]

def LowRefinesAt (f g : Nat → Nat) (c : Nat) : Prop :=
  (∀ s, s < c → cum f s ≥ cum g s) ∧ below f c = below g c

def HorizonRefines (f g : Nat → Nat) (c : Nat) : Prop :=
  LowRefinesAt f g c ∧ ∀ r, c ≤ r → f r = g r

theorem expansion_preserves_horizon_refinement (f g : Nat → Nat) (c : Nat)
    (h : HorizonRefines f g c) :
    HorizonRefines (expandCount f) (expandCount g) (c+1) := by
  have heq : cum (expandCount f) c = cum (expandCount g) c := by
    rw [cumulative_expansion, cumulative_expansion]
    rw [← below_add f c, ← below_add g c]
    rw [h.1.2, h.2 c (by omega)]
  constructor
  · constructor
    · intro s hs
      have hsc : s < c ∨ s = c := by omega
      rcases hsc with hsc | hsc
      · rw [cumulative_expansion, cumulative_expansion]
        have hb : below f s ≥ below g s := by
          cases s with
          | zero => simp [below]
          | succ t =>
              have ht : t < c := by omega
              simpa [below] using h.1.1 t ht
        exact Nat.add_le_add (h.1.1 s hsc) (Nat.mul_le_mul_left 2 hb)
      · subst s
        have hle : cum (expandCount f) c ≥ cum (expandCount g) c := by omega
        simpa [below] using hle
    · simpa [below] using heq
  · intro r hr
    have hr1 : c ≤ r := by omega
    have hr2 : c ≤ r-1 := by omega
    have hne : r ≠ 0 := by omega
    simp [expandCount, hne, h.2 r hr1, h.2 (r-1) hr2]

#print axioms expansion_preserves_horizon_refinement

/-- Finite executable histogram transition for a prescribed dyadic deletion mass. -/
def trim (xs : List Nat) : List Nat :=
  xs.reverse.dropWhile (· == 0) |>.reverse

def expandHist (f : List Nat) : List Nat :=
  (List.range (f.length + 1)).map (fun r =>
    f.getD r 0 + if r = 0 then 0 else f.getD (r-1) 0)

def choicesAux : Nat → List Nat → Nat → List (List Nat)
  | _, [], rem => if rem = 0 then [[]] else []
  | r, e :: es, rem =>
      (List.range (min e (rem / 2^r) + 1)).flatMap (fun x =>
        (choicesAux (r+1) es (rem - 2^r*x)).map (fun xs => x :: xs))

def nextStates (states : List (List Nat)) (w : Nat) : List (List Nat) :=
  (states.flatMap (fun f =>
    let e := expandHist f
    (choicesAux 0 e w).map (fun x => trim (List.zipWith Nat.sub e x)))).eraseDups

def lowMass (h : List Nat) (s : Nat) : Nat :=
  ((List.range (s+1)).map (fun r => 2^r * h.getD r 0)).sum

def lowTotal (h : List Nat) (c : Nat) : Nat :=
  if c = 0 then 0 else lowMass h (c-1)

def highEqAt (x y : List Nat) (c : Nat) : Bool :=
  (List.range (max x.length y.length)).all (fun r =>
    if c ≤ r then decide (x.getD r 0 = y.getD r 0) else true)

def lowRefinesAt (x y : List Nat) (c : Nat) : Bool :=
  (List.range c).all (fun s => decide (lowMass x s ≥ lowMass y s)) &&
    decide (lowTotal x c = lowTotal y c)

def safeDominates (x y : List Nat) (c : Nat) : Bool :=
  highEqAt x y c && lowRefinesAt x y c

def safePrune (states : List (List Nat)) (c : Nat) : List (List Nat) :=
  states.filter (fun x =>
    !(states.any (fun y => y != x && safeDominates y x c)))

def safeStep (states : List (List Nat)) (w c : Nat) :=
  safePrune (nextStates states w) c

def runSafe : List (List Nat) :=
  let s1 := safeStep [[1]] 0 0
  let s2 := safeStep s1 0 1
  let s3 := safeStep s2 4 2
  safeStep s3 16 3

def expectedSafe : List (List Nat) :=
  [[1,4,5,3], [1,4,5,1,1], [1,4,3,2,1],
   [1,4,1,3,1], [1,2,4,4], [1,2,0,4,1]]

def quotaFrontier (states : List (List Nat)) : List (List Nat) :=
  let feasible := states.filter (fun h =>
    decide (((List.range h.length).filter (fun r => decide (3 ≤ r))).foldl
      (fun n r => n + h.getD r 0) 0 ≥ 4))
  feasible.filter (fun x =>
    !(feasible.any (fun y => y != x &&
      (List.range (max x.length y.length)).all
        (fun s => decide (lowMass y s ≥ lowMass x s)))))

theorem safe_pruning_leaves_six_states : runSafe = expectedSafe := by decide

theorem safe_pruning_preserves_exact_quota_frontier :
    quotaFrontier runSafe = [[1,4,1,3,1], [1,2,4,4]] := by decide

#print axioms safe_pruning_leaves_six_states
#print axioms safe_pruning_preserves_exact_quota_frontier

end PrefixHorizonPruning31
