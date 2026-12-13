import Std

/-! Independent, literal counterexample to the nontrivial PLRS 2L-1 conjecture.
    Index n : Nat denotes the paper's term H_(n+1).
    A distinct-term representation is a nodup finite list of term indices. -/
namespace PLRS29Full

def dot (c prev : List Nat) : Nat :=
  ((c.zip prev.reverse).map (fun p => p.1 * p.2)).sum

def step (c prev : List Nat) (n : Nat) : Nat :=
  dot c prev + if n < c.length then 1 else 0

def termsPrefix (c : List Nat) : Nat → List Nat
  | 0 => []
  | n+1 => let p := termsPrefix c n; p ++ [step c p n]

def term (c : List Nat) (n : Nat) : Nat := step c (termsPrefix c n) n

theorem prefix_map (c : List Nat) (n : Nat) :
    termsPrefix c n = (List.range n).map (term c) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change termsPrefix c n ++ [term c n] = _
    rw [List.range_succ, List.map_append, ih]
    rfl

def IsPLRS (c : List Nat) (H : Nat → Nat) : Prop :=
  0 < c.length ∧ 0 < c[0]! ∧ 0 < c[c.length-1]! ∧ H 0 = 1 ∧
  (∀ n, 0 < H n) ∧
  (∀ n, H (n+1) = dot c ((List.range (n+1)).map H) +
                    if n+1 < c.length then 1 else 0)

def prefixSum (H : Nat → Nat) (n : Nat) : Nat := ((List.range n).map H).sum

def IsComplete (H : Nat → Nat) : Prop :=
  ∀ N : Nat, 0 < N → ∃ xs : List Nat, xs.Nodup ∧ (xs.map H).sum = N

def BrownThrough (c : List Nat) (H : Nat → Nat) : Prop :=
  ∀ n : Nat, n+1 ≤ 2*c.length-1 → H n ≤ 1 + prefixSum H n

def coeff : List Nat := [1,0,2,2,1,4,1,4,2,2,3,1,2]

def H : Nat → Nat := term coeff

theorem H_recurrence (n : Nat) : H (n+1) =
    dot coeff ((List.range (n+1)).map H) +
        if n+1 < coeff.length then 1 else 0 := by
  change dot coeff (termsPrefix coeff (n+1)) + _ = _
  rw [prefix_map]
  rfl

theorem H_zero : H 0 = 1 := by decide

theorem H_step_le (n : Nat) : H n ≤ H (n+1) := by
  rw [H_recurrence, List.range_succ, List.map_append]
  unfold dot
  rw [List.reverse_append]
  change H n ≤ ((coeff.zip (H n :: ((List.range n).map H).reverse)).map _).sum + _
  simp only [coeff, List.zip_cons_cons, List.map_cons, List.sum_cons, Nat.one_mul]
  omega

theorem H_mono (i j : Nat) (h : i ≤ j) : H i ≤ H j := by
  induction j with
  | zero =>
    have hi : i = 0 := by omega
    subst i
    exact Nat.le_refl _
  | succ j ih =>
    by_cases h' : i ≤ j
    · exact Nat.le_trans (ih h') (H_step_le j)
    · have : i = j+1 := by omega
      subst i
      exact Nat.le_refl _

theorem plrs : IsPLRS coeff H := by
  refine ⟨by decide, by decide, by decide, H_zero, ?_, H_recurrence⟩
  intro n
  have h := H_mono 0 n (Nat.zero_le n)
  rw [H_zero] at h
  omega

-- Nonnegative weights on a finite list: a nodup subcollection cannot have larger sum.
theorem sum_subset (w : Nat → Nat) (xs ys : List Nat) (hn : xs.Nodup)
    (hs : xs ⊆ ys) : (xs.map w).sum ≤ (ys.map w).sum := by
  induction ys generalizing xs with
  | nil =>
    cases xs with
    | nil => simp
    | cons a xs => have h := hs (by simp : a ∈ a::xs); simp at h
  | cons a ys ih =>
    by_cases ha : a ∈ xs
    · have he := (List.perm_cons_erase ha).map w |>.sum_nat
      simp only [List.map_cons, List.sum_cons] at he ⊢
      have hn' := hn.erase a
      have hs' : xs.erase a ⊆ ys := by
        intro z hz
        have hz' := (hn.mem_erase_iff.mp hz)
        have hz'' := hs hz'.2
        exact (List.mem_cons.mp hz'').resolve_left hz'.1
      have h := ih (xs.erase a) hn' hs'
      omega
    · have hs' : xs ⊆ ys := by
        intro z hz
        have h := List.mem_cons.mp (hs hz)
        exact h.resolve_left (by intro eq; subst z; contradiction)
      have h := ih xs hn hs'
      simp only [List.map_cons, List.sum_cons]
      omega

theorem sum_ge_member (w : Nat → Nat) (xs : List Nat) (i : Nat)
    (hi : i ∈ xs) : w i ≤ (xs.map w).sum := by
  have h := (List.perm_cons_erase hi).map w |>.sum_nat
  simp only [List.map_cons, List.sum_cons] at h
  omega

-- Strict increase, not merely the monotonicity needed in the missing-value proof.
theorem H_strict_step (n : Nat) : H n < H (n+1) := by
  rw [H_recurrence, List.range_succ, List.map_append]
  unfold dot
  rw [List.reverse_append]
  change H n < ((coeff.zip (H n :: ((List.range n).map H).reverse)).map _).sum + _
  simp only [coeff, List.zip_cons_cons, List.map_cons, List.sum_cons, Nat.one_mul]
  let r : List Nat := [0,2,2,1,4,1,4,2,2,3,1,2]
  let p := ((List.range n).map H).reverse
  change H n < H n + ((r.zip p).map (fun q => q.1*q.2)).sum +
                    if n+1 < coeff.length then 1 else 0
  have hl : coeff.length = 13 := by decide
  by_cases hn : n+1 < 13
  · rw [ite_eq_left (by omega : n+1 < coeff.length)]
    omega
  · rw [ite_eq_right (by omega : ¬ n+1 < coeff.length)]
    have hp : 11 < p.length := by simp [p]; omega
    have hz : 11 < (r.zip p).length := by
      rw [List.length_zip]
      have hr : r.length = 12 := by decide
      omega
    let a := p[11]
    have ha : 0 < a := by
      have hm : a ∈ p := List.getElem_mem hp
      have hm' : a ∈ (List.range n).map H := by simpa [p] using hm
      obtain ⟨j,_,hj⟩ := List.mem_map.mp hm'
      rw [← hj]
      exact plrs.2.2.2.2.1 j
    have hpair : (2,a) ∈ r.zip p := by
      have he := List.getElem_mem hz
      rw [List.getElem_zip] at he
      exact he
    have hm : 2*a ∈ (r.zip p).map (fun q => q.1*q.2) :=
      List.mem_map.mpr ⟨(2,a),hpair,rfl⟩
    have hb := sum_ge_member id _ _ hm
    simp at hb
    omega

-- A finite negative Brown gap implies a genuine missing positive integer.
theorem missing_of_gap (G : Nat → Nat) (k : Nat)
    (mono : ∀ i j, i ≤ j → G i ≤ G j)
    (gap : 1 + prefixSum G k < G k) :
    ¬ ∃ xs : List Nat, xs.Nodup ∧ (xs.map G).sum = 1 + prefixSum G k := by
  rintro ⟨xs,hn,hs⟩
  have low : ∀ i, i ∈ xs → i < k := by
    intro i hi
    by_cases h : i < k
    · exact h
    · have hb := mono k i (by omega)
      have hm := sum_ge_member G xs i hi
      omega
  have hc : xs ⊆ List.range k := by
    intro i hi
    exact List.mem_range.mpr (low i hi)
  have hh := sum_subset G xs (List.range k) hn hc
  change (xs.map G).sum ≤ prefixSum G k at hh
  omega

-- Finite exact evaluation of the recursively defined infinite sequence.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem prefix29 : termsPrefix coeff 29 =
    [1,2,3,6,13,25,50,101,202,403,807,1614,3228,6455,12910,25820,
     51641,103281,206563,413126,826252,1652503,3305007,6610013,
     13220027,26440053,52880106,105760212,211520426] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem first28 : ∀ i : Fin 28, H i.val ≤ 1 + prefixSum H i.val := by decide

theorem cutoff : BrownThrough coeff H := by
  intro n hn
  have hl : coeff.length = 13 := by decide
  have hlt : n < 28 := by omega
  exact first28 ⟨n,hlt⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem gap29 : 1 + prefixSum H 28 < H 28 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem missingValue : 1 + prefixSum H 28 = 211520425 := by decide

theorem actual_missing : ¬ ∃ xs : List Nat, xs.Nodup ∧ (xs.map H).sum = 211520425 := by
  have h := missing_of_gap H 28 H_mono gap29
  rwa [missingValue] at h

theorem incomplete : ¬ IsComplete H := by
  intro hc
  exact actual_missing (hc 211520425 (by decide))

-- Refutes the universal conjecture even after excluding the L=1 ambiguity.
theorem refute_original :
    ¬ ∀ (c : List Nat) (G : Nat → Nat),
       2 ≤ c.length → IsPLRS c G → BrownThrough c G → IsComplete G := by
  intro hc
  exact incomplete (hc coeff H (by decide) plrs cutoff)

#print axioms prefix29
#print axioms plrs
#print axioms H_strict_step
#print axioms first28
#print axioms gap29
#print axioms actual_missing
#print axioms refute_original

end PLRS29Full
