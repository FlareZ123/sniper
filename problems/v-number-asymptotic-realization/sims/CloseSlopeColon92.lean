import Std
namespace CloseSlopeColon92

-- A factor is represented by (excess above the initial degree, outside-y degree).
def ex (f : Nat × Nat) := f.1
def out (f : Nat × Nat) := f.2

def valid (q : Nat) (f : Nat × Nat) : Prop :=
  (ex f = 0 → q ≤ out f) ∧ (0 < ex f → 1 ≤ out f)

-- If the budget is zero, every factor carries at least q outside-y units.
theorem zero_excess (q : Nat) (fs : List (Nat × Nat))
    (hv : ∀ f ∈ fs, valid q f) (he : (fs.map ex).sum = 0) :
    fs.length*q ≤ (fs.map out).sum := by
  induction fs with
  | nil => simp
  | cons f fs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.succ_mul] at he ⊢
    have hef : ex f = 0 := by omega
    have hes : (fs.map ex).sum = 0 := by omega
    have hf := (hv f (by simp)).1 hef
    have hs := ih (fun g hg => hv g (by simp [hg])) hes
    omega

-- A budget of at most one permits at most one exceptional factor.
theorem one_excess (q : Nat) (fs : List (Nat × Nat))
    (hq : 0 < q) (hne : 0 < fs.length)
    (hv : ∀ f ∈ fs, valid q f) (he : (fs.map ex).sum ≤ 1) :
    (fs.length-1)*q+1 ≤ (fs.map out).sum := by
  induction fs with
  | nil => simp at hne
  | cons f fs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.add_sub_cancel] at he ⊢
    by_cases hz : ex f = 0
    · have hf := (hv f (by simp)).1 hz
      cases fs with
      | nil => simp; omega
      | cons g gs =>
        have ht := ih (by simp) (fun g' hg' => hv g' (by simp [hg'])) (by omega)
        simp only [List.length_cons, Nat.add_sub_cancel, Nat.succ_mul] at ht ⊢
        omega
    · have hf := (hv f (by simp)).2 (by omega)
      have ht := zero_excess q fs (fun g hg => hv g (by simp [hg])) (by omega)
      omega

-- Applied to k factors of a generator product, this rules out divisibility of
-- g^(k-1) y^(c-1) when c-a is 1 or 2. A nonminimum factor has degree < c,
-- so it cannot be a pure y-power; its outside-y degree is positive.
theorem no_divisibility_at_close_gap (q : Nat) (fs : List (Nat × Nat))
    (hq : 0 < q) (hne : 0 < fs.length) (hv : ∀ f ∈ fs, valid q f)
    (he : (fs.map ex).sum ≤ 1)
    (hdiv : (fs.map out).sum ≤ (fs.length-1)*q) : False := by
  have h := one_excess q fs hq hne hv he
  omega

-- The stable-colon argument uses only ascending membership and finitely many
-- variable increments. A separate analytic proof supplies the bounded-degree
-- standard monomial in the union complement.
theorem common_stage {n : Nat} {P : Nat → Fin n → Prop}
    (hm : ∀ i j x, i ≤ j → P i x → P j x)
    (hex : ∀ x, ∃ i, P i x) : ∃ K, ∀ k, K ≤ k → ∀ x, P k x := by
  induction n with
  | zero => exact ⟨0, fun _ _ x => Fin.elim0 x⟩
  | succ n ih =>
    obtain ⟨K, hK⟩ := ih (P := fun k x => P k x.castSucc)
      (fun i j x hij hp => hm i j x.castSucc hij hp)
      (fun x => hex x.castSucc)
    obtain ⟨L, hL⟩ := hex (Fin.last n)
    refine ⟨max K L, ?_⟩
    intro k hk x
    refine Fin.lastCases ?_ (fun y => ?_) x
    · exact hm L k (Fin.last n) (by omega) hL
    · exact hK k (by omega) y

theorem eventual_socle_from_union {n : Nat} {α : Type}
    (mem : Nat → α → Prop) (mul : Fin n → α → α) (f : α)
    (hm : ∀ i j x, i ≤ j → mem i x → mem j x)
    (hnot : ∀ k, ¬mem k f) (hinc : ∀ i, ∃ k, mem k (mul i f)) :
    ∃ K, ∀ k, K ≤ k → ¬mem k f ∧ ∀ i, mem k (mul i f) := by
  obtain ⟨K, hK⟩ := common_stage (P := fun k i => mem k (mul i f))
    (fun i j x hij hp => hm i j (mul x f) hij hp) hinc
  exact ⟨K, fun k hk => ⟨hnot k, hK k hk⟩⟩

#print axioms zero_excess
#print axioms one_excess
#print axioms no_divisibility_at_close_gap
#print axioms common_stage
#print axioms eventual_socle_from_union
end CloseSlopeColon92
