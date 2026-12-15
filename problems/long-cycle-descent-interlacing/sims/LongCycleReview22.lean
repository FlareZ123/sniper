import Std

/-! Independent one-line enumeration, not the author's cycle-insertion enumeration.
The admissible lists are exactly permutations of [0,n), with no orbit return
in 1,...,k-1.  No Mathlib, native_decide, or extra axioms are required. -/
namespace LongCycleReview22

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- All length-l injective words over [0,n), by selecting the first letter. -/
def injWords (n : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | l + 1 => (List.range n).flatMap fun a =>
      ((injWords n l).filter (fun w => !w.contains a)).map (fun w => a :: w)

theorem mem_injWords {n l : Nat} {p : List Nat} :
    p ∈ injWords n l ↔ p.length = l ∧ p.Nodup ∧ ∀ a ∈ p, a < n := by
  induction l generalizing p with
  | zero => cases p <;> simp [injWords]
  | succ l ih =>
    cases p with
    | nil => simp [injWords, List.mem_flatMap, List.mem_map]
    | cons a p =>
      simp only [injWords, List.mem_flatMap, List.mem_map, List.mem_filter,
        List.mem_range, List.cons.injEq, List.length_cons,
        Nat.add_right_cancel_iff, List.nodup_cons, List.forall_mem_cons,
        Bool.not_eq_true', List.contains_eq_mem, decide_eq_false_iff_not, ih]
      constructor
      · rintro ⟨b, hb, q, ⟨⟨hl, hn, hbd⟩, hna⟩, he, heq⟩
        subst b
        subst q
        exact ⟨hl, ⟨hna, hn⟩, hb, hbd⟩
      · rintro ⟨hl, ⟨hna, hn⟩, ha, hb⟩
        exact ⟨a, ha, p, ⟨⟨hl, hn, hb⟩, hna⟩, rfl, rfl⟩

theorem injWords_nodup (n l : Nat) : (injWords n l).Nodup := by
  induction l with
  | zero => simp [injWords]
  | succ l ih =>
    change ((List.range n).flatMap (fun a =>
        ((injWords n l).filter (fun w => !w.contains a)).map (fun w => a :: w))).Pairwise (· ≠ ·)
    rw [List.pairwise_flatMap]
    constructor
    · intro a _
      exact List.Pairwise.map (fun w => a :: w) (fun x y hxy h => hxy (List.cons.inj h).2)
        (List.Pairwise.filter (fun w => !w.contains a) ih)
    · apply List.Pairwise.imp _ List.nodup_range
      intro a b hab x hx y hy hxy
      obtain ⟨u, _, rfl⟩ := List.mem_map.mp hx
      obtain ⟨v, _, rfl⟩ := List.mem_map.mp hy
      exact hab (List.cons.inj hxy).1

/-- Extensional permutation condition, proved for every n. -/
theorem mem_perms {n : Nat} {p : List Nat} :
    p ∈ injWords n n ↔ p.Perm (List.range n) := by
  rw [mem_injWords]
  constructor
  · rintro ⟨hlen, hn, hb⟩
    apply (List.perm_ext_iff_of_nodup hn List.nodup_range).2
    intro x
    constructor
    · intro hx; exact List.mem_range.mpr (hb x hx)
    · intro hx
      by_cases hnot : x ∈ p
      · exact hnot
      · exfalso
        have hd : (x :: p).Nodup := List.nodup_cons.mpr ⟨hnot, hn⟩
        have hs : x :: p ⊆ List.range n := by
          intro y hy
          rcases List.mem_cons.mp hy with h | h
          · simpa [h] using hx
          · exact List.mem_range.mpr (hb y h)
        have h := hd.length_le_of_subset hs
        simp [hlen] at h
        omega
  · intro h
    refine ⟨by simpa using h.length_eq, h.symm.nodup List.nodup_range, ?_⟩
    intro a ha
    exact List.mem_range.mp (h.mem_iff.mp ha)

/-- Literal iteration of the one-line permutation.  The default is unreachable
on bounded inputs for a permutation of [0,n). -/
def orbit (p : List Nat) (i : Nat) : Nat → Nat
  | 0 => i
  | j + 1 => p.getD (orbit p i j) 0

theorem orbit_lt {n i : Nat} {p : List Nat} (hp : p.Perm (List.range n))
    (hi : i < n) (j : Nat) : orbit p i j < n := by
  have hlen : p.length = n := by simpa using hp.length_eq
  induction j with
  | zero => exact hi
  | succ j ih =>
    have hb : orbit p i j < p.length := by simpa [hlen] using ih
    rw [orbit, ← List.getElem_eq_getD (h := hb) 0]
    exact List.mem_range.mp (hp.mem_iff.mp (List.getElem_mem hb))

def longEnough (n k : Nat) (p : List Nat) : Bool :=
  (List.range n).all fun i => (List.range (k-1)).all fun j =>
    decide (orbit p i (j+1) ≠ i)

def allowed (n k : Nat) : List (List Nat) :=
  (injWords n n).filter (longEnough n k)

/-- Exact source semantics: no positive return time below k at any vertex. -/
theorem mem_allowed {n k : Nat} {p : List Nat} :
    p ∈ allowed n k ↔ p.Perm (List.range n) ∧
      ∀ i < n, ∀ j, 1 ≤ j → j < k → orbit p i j ≠ i := by
  simp only [allowed, List.mem_filter, mem_perms, longEnough, List.all_eq_true,
    List.mem_range, decide_eq_true_eq]
  constructor
  · rintro ⟨hp, h⟩
    refine ⟨hp, ?_⟩
    intro i hi j hj hjk
    have he := h i hi (j-1) (by omega)
    have heq : j - 1 + 1 = j := by omega
    simpa [heq] using he
  · rintro ⟨hp, h⟩
    refine ⟨hp, ?_⟩
    intro i hi j hj
    exact h i hi (j+1) (by omega) (by omega)

theorem allowed_nodup (n k : Nat) : (allowed n k).Nodup :=
  List.Pairwise.filter (longEnough n k) (injWords_nodup n n)

/-- Ordinary adjacent descents of the one-line word, not cyclic descents or
excedances. -/
def des (p : List Nat) : Nat :=
  (List.range (p.length - 1)).countP fun i => decide (p.getD i 0 > p.getD (i+1) 0)

theorem des_le (p : List Nat) : des p ≤ p.length - 1 := by
  unfold des
  simpa only [List.length_range] using (List.countP_le_length (p := fun i => decide (p.getD i 0 > p.getD (i+1) 0)) (l := List.range (p.length - 1)))

/-- Coefficient at j of the literal descent generating polynomial. -/
def coeffs (n k : Nat) : List Nat :=
  (List.range n).map fun j => (allowed n k).countP fun p => decide (des p = j)

-- Exact finite kernel reductions, no numerical root approximation.
theorem coeff5_4 : coeffs 5 4 = [0,6,12,6,0] := by decide
theorem coeff6_4 : coeffs 6 4 = [0,9,53,47,11,0] := by decide
theorem coeff5_5 : coeffs 5 5 = [0,6,12,6,0] := by decide
theorem coeff6_5 : coeffs 6 5 = [0,9,53,47,11,0] := by decide

def eval (cs : List Nat) (t : Int) : Int :=
  match cs with
  | [] => 0
  | c :: tail => Int.ofNat c + t * eval tail t

theorem eval6_4 : eval (coeffs 6 4) (-1) = 8 := by rw [coeff6_4]; decide
theorem eval6_5 : eval (coeffs 6 5) (-1) = 8 := by rw [coeff6_5]; decide

/-- Repeated smaller-polynomial root forces an intervening root of the larger
polynomial at precisely the same location. This is valid in any antisymmetric
order, in particular the real numbers; it does not presume rational roots. -/
theorem repeatedRootObstruction {α β : Type} [LE α]
    [Std.Antisymm (α := α) (· ≤ ·)] (g : α → β) (z : β) (r : α)
    (h : g r ≠ z) : ¬ ∃ x : α, r ≤ x ∧ x ≤ r ∧ g x = z := by
  rintro ⟨x, hl, hr, hz⟩
  have he : x = r := Std.le_antisymm hr hl
  exact h (he ▸ hz)

#print axioms mem_injWords
#print axioms injWords_nodup
#print axioms mem_perms
#print axioms orbit_lt
#print axioms mem_allowed
#print axioms allowed_nodup
#print axioms des_le
#print axioms coeff5_4
#print axioms coeff6_4
#print axioms coeff5_5
#print axioms coeff6_5
#print axioms eval6_4
#print axioms eval6_5
#print axioms repeatedRootObstruction

end LongCycleReview22
