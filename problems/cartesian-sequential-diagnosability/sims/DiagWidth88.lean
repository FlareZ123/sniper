import Std

/-! Min-sum messages on finite factor trees, with budget clipping. The
    feasibility relations record actual compatible assignments and their
    exact costs, not numerical approximations or optimization axioms. -/
namespace DiagWidth88

variable {S : Type}

-- A finite minimum capped at B; B also represents infeasibility.
def best (B : Nat) : List Nat → Nat
  | [] => B
  | x :: xs => min x (best B xs)

theorem best_le_iff {B b : Nat} (hb : b < B) (xs : List Nat) :
    best B xs ≤ b ↔ ∃ x ∈ xs, x ≤ b := by
  induction xs with
  | nil => simp [best]; omega
  | cons x xs ih =>
    have hm : min x (best B xs) ≤ b ↔ x ≤ b ∨ best B xs ≤ b := by omega
    simp only [best, List.mem_cons, hm]
    constructor
    · intro h
      rcases h with h | h
      · exact ⟨x, Or.inl rfl, h⟩
      · obtain ⟨y, hy, hle⟩ := ih.mp h
        exact ⟨y, Or.inr hy, hle⟩
    · rintro ⟨y, hy, hle⟩
      rcases hy with he | hm
      · subst y; exact Or.inl hle
      · exact Or.inr (ih.mpr ⟨y, hm, hle⟩)

theorem capped_add (B a b : Nat) :
    min B (min B a + min B b) = min B (a + b) := by omega

mutual
  inductive Tree (S : Type) where
    | node : (S → Option Nat) → Forest S → Tree S
  inductive Forest (S : Type) where
    | nil : Forest S
    | cons : (S → S → Bool) → Tree S → Forest S → Forest S
end

mutual
  inductive FeasT : Tree S → S → Nat → Prop where
    | node {cost f s a b} (h : cost s = some a) (hf : FeasF f s b) :
        FeasT (.node cost f) s (a+b)
  inductive FeasF : Forest S → S → Nat → Prop where
    | nil {s} : FeasF .nil s 0
    | cons {r t f s x a b} (hr : r s x = true)
        (ht : FeasT t x a) (hf : FeasF f s b) : FeasF (.cons r t f) s (a+b)
end

mutual
  def optT (states : List S) (B : Nat) : Tree S → S → Nat
    | .node c f, s => match c s with
      | none => B
      | some a => min B (a + optF states B f s)
  def optF (states : List S) (B : Nat) : Forest S → S → Nat
    | .nil, _ => 0
    | .cons r t f, s =>
      min B (best B (states.map fun x => if r s x then optT states B t x else B)
        + optF states B f s)
end

-- All finite assignments below any budget b<B are represented exactly.
-- The complete enumeration can contain duplicates without changing minima.
mutual
  theorem optT_exact (states : List S) (all : ∀ s : S, s ∈ states) (B : Nat)
      (t : Tree S) (s : S) (b : Nat) (hb : b < B) :
      optT states B t s ≤ b ↔ ∃ c ≤ b, FeasT t s c := by
    cases t with
    | node cost f =>
      cases h : cost s with
      | none =>
        simp only [optT, h]
        constructor
        · omega
        · rintro ⟨c, hc, hfeas⟩
          cases hfeas with
          | node hs hf => rw [h] at hs; contradiction
      | some a =>
        simp only [optT, h]
        constructor
        · intro ho
          have hs : a + optF states B f s ≤ b := by omega
          have hf : optF states B f s ≤ b-a := by omega
          obtain ⟨c, hc, hfc⟩ := (optF_exact states all B f s (b-a) (by omega)).mp hf
          exact ⟨a+c, by omega, FeasT.node h hfc⟩
        · rintro ⟨c, hc, hfeas⟩
          cases hfeas with
          | node hs hf =>
            rw [h] at hs
            injection hs with he
            subst he
            have hex := (optF_exact states all B f s (b-a) (by omega)).mpr ⟨_, by omega, hf⟩
            omega
  theorem optF_exact (states : List S) (all : ∀ s : S, s ∈ states) (B : Nat)
      (f : Forest S) (s : S) (b : Nat) (hb : b < B) :
      optF states B f s ≤ b ↔ ∃ c ≤ b, FeasF f s c := by
    cases f with
    | nil =>
      simp only [optF]
      constructor
      · intro _; exact ⟨0, Nat.zero_le _, FeasF.nil⟩
      · intro _; omega
    | cons r t f =>
      let m := best B (states.map fun x => if r s x then optT states B t x else B)
      let n := optF states B f s
      change min B (m+n) ≤ b ↔ _
      constructor
      · intro h
        have hs : m+n ≤ b := by omega
        have hm : m ≤ b-n := by omega
        obtain ⟨v, hv, hle⟩ := (best_le_iff (by omega : b-n < B) _).mp hm
        obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hv
        cases hr : r s x with
        | false => simp [hr] at hle; omega
        | true =>
          simp only [hr, ite_true] at hle
          obtain ⟨c, hc, htc⟩ := (optT_exact states all B t x (b-n) (by omega)).mp hle
          obtain ⟨d, hd, hfd⟩ := (optF_exact states all B f s n (by omega)).mp (Nat.le_refl _)
          exact ⟨c+d, by omega, FeasF.cons hr htc hfd⟩
      · rintro ⟨c, hc, hfeas⟩
        cases hfeas with
        | cons hr ht hf =>
          rename_i x a d
          have h1 := (optT_exact states all B t x a (by omega)).mpr ⟨a, by omega, ht⟩
          have h2 := (optF_exact states all B f s d (by omega)).mpr ⟨d, by omega, hf⟩
          have h3 : m ≤ a := (best_le_iff (by omega : a < B) _).mpr
            ⟨optT states B t x, List.mem_map.mpr ⟨x, all x, by simp [hr]⟩, h1⟩
          omega
end

-- Literal PMC arc relation. Bits true = faulty / test reports faulty.
def arcOK (test tester target : Bool) : Bool := tester || (target == test)

theorem arcOK_iff (test tester target : Bool) :
    arcOK test tester target = true ↔ (tester = false → target = test) := by
  cases test <;> cases tester <;> cases target <;> decide

-- Failure of precise sequential diagnosis: the literal family of all
-- within-budget consistent fault sets has at least two distinct members
-- and there is no vertex contained in all of them. No symmetry assumed.
def Ambiguous {V : Type} (Valid : (V → Bool) → Prop) : Prop :=
    (∃ F G, Valid F ∧ Valid G ∧ F ≠ G) ∧ ∀ v, ∃ F, Valid F ∧ F v = false

theorem ambiguous_iff_marginals {V : Type} (Valid : (V → Bool) → Prop) :
    Ambiguous Valid ↔
      (∀ v, ∃ F, Valid F ∧ F v = false) ∧ (∃ v F, Valid F ∧ F v = true) := by
  classical
  constructor
  · rintro ⟨⟨F,G,hF,hG,hneq⟩, h⟩
    refine ⟨h, ?_⟩
    apply Classical.byContradiction
    intro hn
    apply hneq
    funext v
    cases hfv : F v <;> cases hgv : G v
    · rfl
    · exact (hn ⟨v,G,hG,hgv⟩).elim
    · exact (hn ⟨v,F,hF,hfv⟩).elim
    · rfl
  · rintro ⟨h,⟨v,F,hF,hv⟩⟩
    obtain ⟨G,hG,hvg⟩ := h v
    refine ⟨⟨F,G,hF,hG,?_⟩, h⟩
    intro he
    rw [he, hvg] at hv
    contradiction

-- Joining two compatible sides at a fixed boundary assignment preserves
-- the exact bounded-witness interpretation. This is the outside/inside
-- min-marginal principle; the local bag cost can be treated as another side.
theorem glue_exact {B b l r : Nat} (hb : b < B)
    (P Q : Nat → Prop)
    (hl : ∀ k < B, l ≤ k ↔ ∃ a ≤ k, P a)
    (hr : ∀ k < B, r ≤ k ↔ ∃ a ≤ k, Q a) :
    min B (l+r) ≤ b ↔ ∃ a c, a+c ≤ b ∧ P a ∧ Q c := by
  constructor
  · intro h
    have hs : l+r ≤ b := by omega
    obtain ⟨a,ha,hpa⟩ := (hl l (by omega)).mp (Nat.le_refl _)
    obtain ⟨c,hc,hqc⟩ := (hr r (by omega)).mp (Nat.le_refl _)
    exact ⟨a,c,by omega,hpa,hqc⟩
  · rintro ⟨a,c,hac,hpa,hqc⟩
    have h1 := (hl a (by omega)).mpr ⟨a,Nat.le_refl _,hpa⟩
    have h2 := (hr c (by omega)).mpr ⟨c,Nat.le_refl _,hqc⟩
    omega

-- A guessed collection of deterministic recurrence values cannot give
-- spurious solutions when dependency ranks strictly decrease. For the
-- oriented messages on a tree the rank is the size of the sender-side
-- component. Every nonbacktracking dependency has smaller rank.
theorem recurrence_unique {I M : Type} (rank : I → Nat)
    (deps : I → List I) (step : I → List M → M)
    (decrease : ∀ i j, j ∈ deps i → rank j < rank i)
    (f g : I → M)
    (hf : ∀ i, f i = step i ((deps i).map f))
    (hg : ∀ i, g i = step i ((deps i).map g)) : f = g := by
  funext i
  suffices h : ∀ k, ∀ j, rank j ≤ k → f j = g j from h (rank i) i (Nat.le_refl _)
  intro k
  induction k with
  | zero =>
    intro j hj
    have he : deps j = [] := by
      cases hd : deps j with
      | nil => rfl
      | cons x xs =>
        have hbad := decrease j x (by simp [hd])
        omega
    rw [hf j, hg j, he]
    rfl
  | succ k ih =>
    intro j hj
    rw [hf j, hg j]
    congr 1
    apply List.map_congr_left
    intro x hx
    exact ih x (by have h := decrease j x hx; omega)

#print axioms best_le_iff
#print axioms capped_add
#print axioms optT_exact
#print axioms optF_exact
#print axioms arcOK_iff
#print axioms ambiguous_iff_marginals
#print axioms glue_exact
#print axioms recurrence_unique
end DiagWidth88
