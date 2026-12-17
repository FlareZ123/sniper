import LiCapTransfer17

namespace LiSourceBridge17
open LiCapTransfer17

-- This enumeration uses the original positive-coordinate convention, not a
-- definition of the count as a translated weak-composition count.
def positiveVectors (n q : Nat) : List (List Int) :=
  (boundedVectors (List.replicate n q)).filter (fun xs => xs.all (fun x => decide (1 ≤ x)))

def positiveMaxCount (n q : Nat) (N : Int) : Nat :=
  (positiveVectors n q).countP (fun xs => (xs.sum == N) && hasMax q xs)

theorem mem_positiveVectors (n q : Nat) (xs : List Int) :
    xs ∈ positiveVectors n q ↔ xs.length = n ∧ ∀ x ∈ xs, 1 ≤ x ∧ x ≤ (q : Int) := by
  simp only [positiveVectors, List.mem_filter, mem_boundedVectors, bounded_replicate,
    List.all_eq_true, decide_eq_true_eq]
  constructor
  · rintro ⟨⟨hlen, hb⟩, hp⟩
    exact ⟨hlen, fun x hx => ⟨hp x hx, (hb x hx).2⟩⟩
  · rintro ⟨hlen, hb⟩
    exact ⟨⟨hlen, fun x hx => ⟨by have := (hb x hx).1; omega, (hb x hx).2⟩⟩,
      fun x hx => (hb x hx).1⟩

theorem positiveVectors_nodup (n q : Nat) : (positiveVectors n q).Nodup :=
  List.Nodup.sublist List.filter_sublist (boundedVectors_nodup _)

def shiftUp (xs : List Int) : List Int := xs.map (fun x => x+1)
def shiftDown (xs : List Int) : List Int := xs.map (fun x => x-1)

@[simp] theorem down_up (xs : List Int) : shiftDown (shiftUp xs) = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [shiftUp, shiftDown] at ih ⊢; exact ih

@[simp] theorem up_down (xs : List Int) : shiftUp (shiftDown xs) = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [shiftUp, shiftDown] at ih ⊢; exact ih

theorem shift_injective : ∀ a b, shiftUp a = shiftUp b → a = b := by
  intro a b h
  have he := congrArg shiftDown h
  simpa using he

theorem weak_pos_perm (n k : Nat) :
    ((boundedVectors (List.replicate n k)).map shiftUp).Perm (positiveVectors n (k+1)) := by
  apply (List.perm_ext_iff_of_nodup (nodup_map_inj _ _ shift_injective (boundedVectors_nodup _)) (positiveVectors_nodup _ _)).2
  intro ys
  simp only [List.mem_map, mem_boundedVectors, bounded_replicate, mem_positiveVectors]
  constructor
  · rintro ⟨xs, ⟨hlen, hb⟩, rfl⟩
    refine ⟨by simp [shiftUp, hlen], ?_⟩
    intro y hy
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
    have h := hb x hx
    omega
  · rintro ⟨hlen, hb⟩
    refine ⟨shiftDown ys, ⟨by simp [shiftDown, hlen], ?_⟩, up_down ys⟩
    intro x hx
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
    have h := hb y hy
    omega

theorem sum_shiftUp (xs : List Int) : (shiftUp xs).sum = xs.sum + (xs.length : Int) := by
  induction xs with
  | nil => simp [shiftUp]
  | cons x xs ih =>
    change (x+1)+(shiftUp xs).sum = x+xs.sum+↑(xs.length+1)
    rw [ih]
    omega

theorem hasMax_shiftUp (xs : List Int) (k : Nat) : hasMax (k+1) (shiftUp xs) = hasMax k xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have he : (x+1 == ((k+1:Nat):Int)) = (x == (k:Int)) := by
      apply Bool.eq_iff_iff.mpr
      simp only [beq_iff_eq, Int.natCast_succ]
      omega
    change ((x+1 == ((k+1:Nat):Int)) || hasMax (k+1) (shiftUp xs)) = ((x == (k:Int)) || hasMax k xs)
    rw [he, ih]

theorem positive_eq_weak (n k : Nat) (S : Int) : positiveMaxCount n (k+1) (S+↑n) = literalMax n k S := by
  unfold positiveMaxCount literalMax
  rw [← (weak_pos_perm n k).countP_eq, List.countP_map]
  apply List.countP_congr
  intro xs hxs
  have hlen := ((bounded_replicate n k xs).1 ((mem_boundedVectors _ _).1 hxs)).1
  simp only [Function.comp_apply, sum_shiftUp, hlen, hasMax_shiftUp]
  have he : (xs.sum + (n:Int) == S + (n:Int)) = (xs.sum == S) := by
    apply Bool.eq_iff_iff.mpr
    simp only [beq_iff_eq]
    omega
  rw [he]

theorem positiveMaxCount_zero (n : Nat) (N : Int) (hn : 1 ≤ n) : positiveMaxCount n 0 N = 0 := by
  have he : positiveVectors n 0 = [] := by
    cases h : positiveVectors n 0 with
    | nil => rfl
    | cons xs rest =>
      exfalso
      have hx : xs ∈ positiveVectors n 0 := by rw [h]; simp
      obtain ⟨hlen, hb⟩ := (mem_positiveVectors n 0 xs).1 hx
      cases xs with
      | nil => simp at hlen; omega
      | cons x xs => have he := hb x (by simp); omega
  simp [positiveMaxCount,he]

-- The exact source count a((c+1)n,n,q): all coordinates are positive,
-- the integer total is exactly (c+1)n, and their maximum is exactly q.
def sourceCount (n c q : Nat) : Nat := positiveMaxCount n q (((c+1)*n:Nat):Int)

theorem source_succ (n c k : Nat) : sourceCount n c (k+1) = literalMax n k ((c*n:Nat):Int) := by
  unfold sourceCount
  rw [show (((c+1)*n:Nat):Int) = ((c*n:Nat):Int)+↑n by simp [Nat.add_mul]]
  exact positive_eq_weak n k _

-- Literal positive-composition formulation of Li's remaining source clause.
theorem li_source_unimodality (n c : Nat) (hn : 1 ≤ n) : Unimodal (sourceCount n c) := by
  obtain ⟨m, hinc, hdec⟩ := literalMax_unimodal n ((c*n:Nat):Int) hn
  refine ⟨m+1, ?_, ?_⟩
  · intro i j hij hj
    cases i with
    | zero => simp [sourceCount, positiveMaxCount_zero n _ hn]
    | succ i =>
      cases j with
      | zero => omega
      | succ j =>
        simp only [source_succ]
        exact hinc i j (by omega) (by omega)
  · intro i j hi hij
    cases i with
    | zero => omega
    | succ i =>
      cases j with
      | zero => omega
      | succ j =>
        simp only [source_succ]
        exact hdec i j (by omega) (by omega)

theorem li_source_logconcavity (n c q : Nat) (hn : 1 ≤ n) (hq : 1 ≤ q) :
    sourceCount n c (q-1) * sourceCount n c (q+1) ≤ sourceCount n c q * sourceCount n c q := by
  cases q with
  | zero => omega
  | succ k =>
    cases k with
    | zero => simp [sourceCount, positiveMaxCount_zero n _ hn]
    | succ k =>
      simp only [Nat.succ_sub_one, source_succ]
      exact literalMax_lc n (k+1) ((c*n:Nat):Int) hn (by omega)

theorem li_source_strict (n c q : Nat) (hn : 3 ≤ n) (hq : 1 ≤ q)
    (hp : 0 < sourceCount n c q) :
    sourceCount n c (q-1) * sourceCount n c (q+1) < sourceCount n c q * sourceCount n c q := by
  cases q with
  | zero => omega
  | succ k =>
    cases k with
    | zero =>
      have hz : sourceCount n c 0 = 0 := positiveMaxCount_zero n _ (by omega)
      simp only [Nat.succ_sub_one, hz, Nat.zero_mul]
      exact Nat.mul_pos hp hp
    | succ k =>
      simp only [Nat.succ_sub_one, source_succ] at hp ⊢
      exact literalMax_strict n (k+1) ((c*n:Nat):Int) hn (by omega) hp

-- The prior mode-location counterexample is reproduced using the actual
-- positive counts, and is not a second original solution.
theorem prior_mode_counterexample : sourceCount 3 1 2 = 1 ∧ sourceCount 3 1 3 = 6 ∧
    sourceCount 3 1 4 = 3 := by decide

#print axioms mem_positiveVectors
#print axioms weak_pos_perm
#print axioms positive_eq_weak
#print axioms li_source_unimodality
#print axioms li_source_logconcavity
#print axioms li_source_strict
#print axioms prior_mode_counterexample
end LiSourceBridge17
