import Std

namespace DingMergeAgent38

-- A list records the cycle sizes, with its positions identifying the cycles.
-- Each possible unordered pair of different positions has weight equal to
-- the number of transpositions merging those cycles.
structure Merge where
  w : Nat
  s : Nat
  cs : List Nat
  deriving Repr, DecidableEq

def prepend (a : Nat) (m : Merge) : Merge := {m with cs := a :: m.cs}

def mergeFirst (a : Nat) : List Nat → List Merge
  | [] => []
  | b :: bs => ⟨a*b, a+b, (a+b)::bs⟩ :: (mergeFirst a bs).map (prepend b)

def merges : List Nat → List Merge
  | [] => []
  | a :: as => mergeFirst a as ++ (merges as).map (prepend a)

theorem mergeFirst_invariants (a : Nat) (xs : List Nat) (m : Merge)
    (hm : m ∈ mergeFirst a xs) :
    m.cs.length = xs.length ∧ m.cs.sum = a + xs.sum ∧
      m.w * m.cs.prod = m.s * (a * xs.prod) := by
  induction xs generalizing m with
  | nil => simp [mergeFirst] at hm
  | cons b bs ih =>
    simp only [mergeFirst, List.mem_cons, List.mem_map] at hm
    rcases hm with heq | ⟨m', hmem, heq⟩
    · subst m
      simp [Nat.add_assoc, Nat.mul_assoc, Nat.mul_left_comm]
    · subst m
      obtain ⟨hl, hs, hp⟩ := ih m' hmem
      simp only [prepend, List.length_cons, List.sum_cons, List.prod_cons]
      refine ⟨by omega, by omega, ?_⟩
      calc
        m'.w * (b * m'.cs.prod) = b * (m'.w * m'.cs.prod) := by ac_rfl
        _ = b * (m'.s * (a * bs.prod)) := by rw [hp]
        _ = m'.s * (a * (b * bs.prod)) := by ac_rfl

theorem merges_invariants (xs : List Nat) (m : Merge) (hm : m ∈ merges xs) :
    m.cs.length + 1 = xs.length ∧ m.cs.sum = xs.sum ∧
      m.w * m.cs.prod = m.s * xs.prod := by
  induction xs generalizing m with
  | nil => simp [merges] at hm
  | cons a as ih =>
    simp only [merges, List.mem_append, List.mem_map] at hm
    rcases hm with hfirst | ⟨m', hmem, heq⟩
    · obtain ⟨hl, hs, hp⟩ := mergeFirst_invariants a as m hfirst
      simp only [List.length_cons, List.sum_cons, List.prod_cons]
      exact ⟨by omega, hs, hp⟩
    · subst m
      obtain ⟨hl, hs, hp⟩ := ih m' hmem
      simp only [prepend, List.length_cons, List.sum_cons, List.prod_cons]
      refine ⟨by omega, by omega, ?_⟩
      calc
        m'.w * (a * m'.cs.prod) = a * (m'.w * m'.cs.prod) := by ac_rfl
        _ = a * (m'.s * as.prod) := by rw [hp]
        _ = m'.s * (a * as.prod) := by ac_rfl

theorem sum_mergeFirst (a : Nat) (xs : List Nat) :
    ((mergeFirst a xs).map Merge.s).sum = xs.length * a + xs.sum := by
  induction xs with
  | nil => simp [mergeFirst]
  | cons b bs ih =>
    simp only [mergeFirst, List.map_cons, List.map_map, List.sum_cons,
      List.length_cons, Function.comp_def, prepend]
    rw [show (fun x : Merge => x.s) = Merge.s from rfl, ih]
    simp [Nat.add_mul, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

theorem sum_merges_plus (xs : List Nat) :
    ((merges xs).map Merge.s).sum + xs.sum = xs.length * xs.sum := by
  induction xs with
  | nil => simp [merges]
  | cons a as ih =>
    simp only [merges, List.map_append, List.map_map, List.sum_append,
      List.length_cons, List.sum_cons, Function.comp_def, prepend]
    rw [show (fun x : Merge => x.s) = Merge.s from rfl, sum_mergeFirst]
    rw [Nat.add_mul, Nat.mul_add]
    simp only [Nat.one_mul]
    calc
      as.length * a + as.sum + ((merges as).map Merge.s).sum + (a + as.sum) =
          as.length * a + (((merges as).map Merge.s).sum + as.sum) + (a + as.sum) := by ac_rfl
      _ = as.length * a + as.length * as.sum + (a + as.sum) := by rw [ih]

theorem sum_merges (xs : List Nat) :
    ((merges xs).map Merge.s).sum = (xs.length - 1) * xs.sum := by
  cases xs with
  | nil => simp [merges]
  | cons a as =>
    have h := sum_merges_plus (a::as)
    simp only [List.length_cons, Nat.add_sub_cancel, Nat.add_mul, Nat.one_mul] at h ⊢
    exact Nat.add_right_cancel h

-- Count all sequences of exactly k merge transpositions ending at one cycle.
def mergeCount : Nat → List Nat → Nat
  | 0, xs => if xs.length = 1 then 1 else 0
  | k+1, xs => ((merges xs).map (fun m => m.w * mergeCount k m.cs)).sum

def fac : Nat → Nat
  | 0 => 1
  | k+1 => (k+1) * fac k

theorem sum_map_mul (xs : List Merge) (b : Nat) :
    (xs.map (fun m => b * m.s)).sum = b * (xs.map Merge.s).sum := by
  induction xs with
  | nil => simp
  | cons a as ih => simp [Nat.mul_add, ih]

theorem merge_count_formula (k : Nat) (xs : List Nat)
    (hl : xs.length = k + 2) :
    mergeCount (k+1) xs = fac (k+1) * xs.sum^k * xs.prod := by
  induction k generalizing xs with
  | zero =>
    obtain ⟨a, b, rfl⟩ : ∃ a b, xs = [a,b] := by
      cases xs with
      | nil => simp at hl
      | cons a as =>
        cases as with
        | nil => simp at hl
        | cons b bs =>
          have hz : bs = [] := by
            apply List.length_eq_zero_iff.mp
            simp only [List.length_cons] at hl
            omega
          exact ⟨a,b,by simp [hz]⟩
    simp [mergeCount, merges, mergeFirst, fac]
  | succ k ih =>
    change ((merges xs).map (fun m => m.w * mergeCount (k+1) m.cs)).sum = _
    have heq : (merges xs).map (fun m => m.w * mergeCount (k+1) m.cs) =
        (merges xs).map (fun m => (fac (k+1) * xs.sum^k * xs.prod) * m.s) := by
      apply List.map_congr_left
      intro m hm
      obtain ⟨hmLen, hmSum, hmProd⟩ := merges_invariants xs m hm
      have hmLen' : m.cs.length = k+2 := by omega
      rw [ih m.cs hmLen', hmSum]
      calc
        m.w * (fac (k+1) * xs.sum^k * m.cs.prod) =
            (fac (k+1) * xs.sum^k) * (m.w * m.cs.prod) := by ac_rfl
        _ = (fac (k+1) * xs.sum^k) * (m.s * xs.prod) := by rw [hmProd]
        _ = (fac (k+1) * xs.sum^k * xs.prod) * m.s := by ac_rfl
    rw [heq, sum_map_mul, sum_merges, hl]
    simp only [fac, Nat.pow_succ]
    have h : k + 1 + 2 - 1 = k + 2 := by omega
    rw [h]
    ac_rfl

-- When a split is impossible on a shortest path from k+1 cycles to one:
-- t total steps with s splits and m merges, each changing the count by one.
theorem shortest_path_all_merges (k s m : Nat)
    (hsteps : s+m=k) (hbalance : k+1+s=1+m) : s=0 ∧ m=k := by
  omega

end DingMergeAgent38
#print axioms DingMergeAgent38.mergeFirst_invariants
#print axioms DingMergeAgent38.merges_invariants
#print axioms DingMergeAgent38.sum_merges
#print axioms DingMergeAgent38.merge_count_formula
#print axioms DingMergeAgent38.shortest_path_all_merges
