import Std

/-! Finite combinatorial core of the layered/colayered LDP example.
No measure theory or asymptotic claims are formalized in this file. -/
namespace LayeredLDP106

/-- The reflection of a zero-based position in the half-open block [a,b). -/
def reflect (a b x : Nat) : Nat := a + b - 1 - x

theorem reflect_bounds (a b x : Nat) (hx : a ≤ x ∧ x < b) :
    a ≤ reflect a b x ∧ reflect a b x < b := by
  unfold reflect
  omega

theorem reflect_involutive (a b x : Nat) (hx : a ≤ x ∧ x < b) :
    reflect a b (reflect a b x) = x := by
  unfold reflect
  omega

theorem reflect_strict_antitone (a b x y : Nat)
    (hx : a ≤ x) (hxy : x < y) (hy : y < b) :
    reflect a b y < reflect a b x := by
  unfold reflect
  omega

theorem layered_cross_block (a b c d x y : Nat)
    (hx : a ≤ x ∧ x < b) (hy : c ≤ y ∧ y < d) (hbc : b ≤ c) :
    reflect a b x < reflect c d y := by
  have h₁ := reflect_bounds a b x hx
  have h₂ := reflect_bounds c d y hy
  omega

/-- Complementing the values of a layered permutation gives a colayered permutation. -/
def colayered (n a b x : Nat) : Nat := n - 1 - reflect a b x

theorem colayered_in_block (n a b x y : Nat)
    (hx : a ≤ x) (hxy : x < y) (hy : y < b) (hb : b ≤ n) :
    colayered n a b x < colayered n a b y := by
  have h₁ := reflect_bounds a b x (by omega)
  have h₂ := reflect_bounds a b y (by omega)
  have h₃ := reflect_strict_antitone a b x y hx hxy hy
  unfold colayered
  omega

theorem colayered_cross_block (n a b c d x y : Nat)
    (hx : a ≤ x ∧ x < b) (hy : c ≤ y ∧ y < d) (hbc : b ≤ c) (hd : d ≤ n) :
    colayered n c d y < colayered n a b x := by
  have h₁ := reflect_bounds a b x hx
  have h₂ := reflect_bounds c d y hy
  have h₃ := layered_cross_block a b c d x y hx hy hbc
  unfold colayered
  omega

/-- Each cut slot is free (`none`) or constrained to one specified bit. -/
def completions : List (Option Bool) → List (List Bool)
  | [] => [[]]
  | none :: rest => (completions rest).map (false :: ·) ++
                    (completions rest).map (true :: ·)
  | some b :: rest => (completions rest).map (b :: ·)

def freeCount : List (Option Bool) → Nat
  | [] => 0
  | none :: rest => freeCount rest + 1
  | some _ :: rest => freeCount rest

def compatible : List (Option Bool) → List Bool → Prop
  | [], [] => True
  | none :: cs, _ :: bs => compatible cs bs
  | some b :: cs, a :: bs => a = b ∧ compatible cs bs
  | _, _ => False

theorem completion_length (cs : List (Option Bool)) :
    (completions cs).length = 2 ^ freeCount cs := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    cases c with
    | none => simp [completions, freeCount, ih, Nat.pow_succ, Nat.mul_two]
    | some b => simp [completions, freeCount, ih]

theorem completion_membership (cs : List (Option Bool)) (bs : List Bool) :
    bs ∈ completions cs ↔ compatible cs bs := by
  induction cs generalizing bs with
  | nil => cases bs <;> simp [completions, compatible]
  | cons c cs ih =>
    cases c <;> cases bs <;> simp [completions, compatible, ih]
    case none.cons a bs => cases a <;> simp
    case some.cons b a bs =>
      constructor
      · intro h; exact ⟨h.2.symm, h.1⟩
      · intro h; exact ⟨h.2, h.1.symm⟩

theorem completion_nodup (cs : List (Option Bool)) :
    (completions cs).Nodup := by
  induction cs with
  | nil => simp [completions]
  | cons c cs ih =>
    cases c with
    | none =>
      simp only [completions]
      rw [List.nodup_append]
      refine ⟨List.pairwise_map.mpr (ih.imp (by intro a b h h'; exact h (List.cons.inj h').2)),
        List.pairwise_map.mpr (ih.imp (by intro a b h h'; exact h (List.cons.inj h').2)), ?_⟩
      intro a ha b hb heq
      obtain ⟨x, _, rfl⟩ := List.mem_map.mp ha
      obtain ⟨y, _, h⟩ := List.mem_map.mp hb
      have impossible : false :: x = true :: y := heq.trans h.symm
      cases impossible
    | some b =>
      exact List.pairwise_map.mpr (ih.imp (by intro a b h h'; exact h (List.cons.inj h').2))

theorem all_cut_word_count (m : Nat) :
    (completions (List.replicate m none)).length = 2 ^ m := by
  rw [completion_length]
  congr 1
  induction m with
  | zero => rfl
  | succ m ih => simp [List.replicate_succ, freeCount, ih]

/-- Exactly l consecutive forced absent cuts cost a factor 2^l. -/
theorem forced_gap_count (l r : Nat) :
    (completions (List.replicate l (some false) ++ List.replicate r none)).length
      = 2 ^ r := by
  rw [completion_length]
  congr 1
  induction l with
  | zero =>
    simp
    induction r with
    | zero => rfl
    | succ r ih => simp [List.replicate_succ, freeCount, ih]
  | succ l ih => simp [List.replicate_succ, freeCount, ih]

#print axioms reflect_bounds
#print axioms reflect_involutive
#print axioms reflect_strict_antitone
#print axioms layered_cross_block
#print axioms colayered_in_block
#print axioms colayered_cross_block
#print axioms completion_length
#print axioms completion_membership
#print axioms completion_nodup
#print axioms all_cut_word_count
#print axioms forced_gap_count
end LayeredLDP106
