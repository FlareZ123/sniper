import Std
import Std.Tactic

namespace OrbitGapTwo15

-- A tied variable belongs to the same source-target block in both diagonal
-- residue matrices. Model a perfect matching as a partial row function on
-- a common row set: inactive rows have value none. Admissibility is allowed
-- to encode any desired row/column and edge constraints.
abbrev Matching (R C : Type) := R → Option C

def SameDomain {R C : Type} (m n : Matching R C) : Prop :=
  ∀ r, m r = none ↔ n r = none

def Common {R C : Type} (T : R → C → Prop) (m n : Matching R C) (r : R) : Prop :=
  ∃ c, T r c ∧ m r = some c ∧ n r = some c

def Supported {R C : Type} (T : R → C → Prop)
    (m n alt : Matching R C) : Prop :=
  ∀ r c, alt r = some c → m r = some c ∨ (T r c ∧ n r = some c)

theorem common_symm {R C : Type} (T : R → C → Prop) (m n : Matching R C) (r : R) :
    Common T m n r ↔ Common T n m r := by
  constructor <;> rintro ⟨c, ht, hm, hn⟩ <;> exact ⟨c, ht, hn, hm⟩

-- Common rows cannot change when replacing a matching by one supported in
-- the union of itself and the tied edges of the other matching.
theorem retain_common {R C : Type} (T : R → C → Prop)
    (m n alt : Matching R C) (hd : SameDomain m alt)
    (hs : Supported T m n alt) (r : R) (h : Common T m n r) :
    Common T alt n r ∧ alt r = m r := by
  obtain ⟨c, ht, hm, hn⟩ := h
  cases e : alt r with
  | none =>
    have f := (hd r).mpr e
    rw [hm] at f
    contradiction
  | some d =>
    have eq : d = c := by
      rcases hs r d e with h | ⟨_, h⟩
      · rw [hm] at h; exact (Option.some.inj h).symm
      · rw [hn] at h; exact (Option.some.inj h).symm
    subst d
    exact ⟨⟨c, ht, e, hn⟩, hm.symm⟩

theorem new_common {R C : Type} (T : R → C → Prop)
    (m n alt : Matching R C) (hd : SameDomain m alt)
    (hs : Supported T m n alt) (r : R) (h : alt r ≠ m r) :
    Common T alt n r ∧ ¬ Common T m n r := by
  have hn : ¬ Common T m n r := fun hc => h (retain_common T m n alt hd hs r hc).2
  cases e : alt r with
  | none =>
    exact False.elim (h (e.trans ((hd r).mpr e).symm))
  | some d =>
    rcases hs r d e with hm | ⟨ht, hn'⟩
    · exact False.elim (h (e.trans hm.symm))
    · exact ⟨⟨d, ht, e, hn'⟩, hn⟩

-- Strict monotonicity of counting along a list under strict inclusion.
theorem countP_strict {R : Type} (p q : R → Bool) (xs : List R)
    (h : ∀ r ∈ xs, p r → q r) (s : ∃ r ∈ xs, ¬p r ∧ q r) :
    xs.countP p < xs.countP q := by
  induction xs with
  | nil => simp at s
  | cons a xs ih =>
    have h' : ∀ r ∈ xs, p r → q r := fun r hr => h r (List.mem_cons_of_mem _ hr)
    have hm := List.countP_mono_left h'
    have ha := h a (List.mem_cons_self)
    obtain ⟨r, hr, hp, hq⟩ := s
    rw [List.mem_cons] at hr
    rw [List.countP_cons, List.countP_cons]
    rcases hr with e | hr
    · subst r
      simp [hp, hq]
      omega
    · have hlt := ih h' ⟨r, hr, hp, hq⟩
      cases e1 : p a <;> cases e2 : q a <;> simp_all <;> omega

noncomputable def score {R C : Type} (rows : List R) (T : R → C → Prop)
    (m n : Matching R C) : Nat := by
  classical
  exact rows.countP (fun r => decide (Common T m n r))

theorem score_symm {R C : Type} (rows : List R) (T : R → C → Prop)
    (m n : Matching R C) : score rows T m n = score rows T n m := by
  classical
  unfold score
  apply List.countP_congr
  intro r _
  simp only [decide_eq_true_eq]
  exact common_symm T m n r

theorem score_le {R C : Type} (rows : List R) (T : R → C → Prop)
    (m n : Matching R C) : score rows T m n ≤ rows.length := by
  unfold score
  exact List.countP_le_length

theorem change_increases_score {R C : Type} (rows : List R)
    (complete : ∀ r : R, r ∈ rows) (T : R → C → Prop)
    (m n alt : Matching R C) (hd : SameDomain m alt)
    (hs : Supported T m n alt) (hn : alt ≠ m) :
    score rows T m n < score rows T alt n := by
  classical
  unfold score
  apply countP_strict
  · intro r _ h
    simp only [decide_eq_true_eq] at h ⊢
    exact (retain_common T m n alt hd hs r h).1
  · have ex : ∃ r, alt r ≠ m r := by
      apply Classical.byContradiction
      intro h
      apply hn
      funext r
      exact Classical.byContradiction (fun hne => h ⟨r,hne⟩)
    obtain ⟨r, h⟩ := ex
    obtain ⟨hp, hq⟩ := new_common T m n alt hd hs r h
    exact ⟨r, complete r, by simpa using hq, by simpa using hp⟩

-- A maximum of a nonempty family of bounded natural-number scores exists.
theorem exists_max {A : Type} (P : A → Prop) (f : A → Nat)
    (h : ∃ a, P a) (N : Nat) (bounded : ∀ a, P a → f a ≤ N) :
    ∃ a, P a ∧ ∀ b, P b → f b ≤ f a := by
  induction N with
  | zero =>
    obtain ⟨a, ha⟩ := h
    exact ⟨a, ha, fun b hb => Nat.le_trans (bounded b hb) (Nat.zero_le _)⟩
  | succ N ih =>
    by_cases ex : ∃ a, P a ∧ f a = N+1
    · obtain ⟨a, ha, e⟩ := ex
      exact ⟨a, ha, fun b hb => e ▸ bounded b hb⟩
    · apply ih
      intro a ha
      have hb := bounded a ha
      have ne : f a ≠ N+1 := fun e => ex ⟨a, ha, e⟩
      omega

-- The maximal common-score pair has no alternative admissible matching in
-- either support union. For perfect matchings, this implies exactly one
-- nonzero term in each determinant of the zero-one residue matrices.
theorem simultaneous_unique_matching {R C : Type} (rows : List R)
    (complete : ∀ r : R, r ∈ rows) (T : R → C → Prop)
    (highOK lowOK : Matching R C → Prop)
    (he : ∃ m, highOK m) (le : ∃ n, lowOK n)
    (hd : ∀ m alt, highOK m → highOK alt → SameDomain m alt)
    (ld : ∀ n alt, lowOK n → lowOK alt → SameDomain n alt) :
    ∃ m n, highOK m ∧ lowOK n ∧
      (∀ alt, highOK alt → Supported T m n alt → alt = m) ∧
      (∀ alt, lowOK alt → Supported T n m alt → alt = n) := by
  let P : Matching R C × Matching R C → Prop := fun x => highOK x.1 ∧ lowOK x.2
  let f : Matching R C × Matching R C → Nat := fun x => score rows T x.1 x.2
  have h : ∃ a, P a := by
    obtain ⟨m, hm⟩ := he
    obtain ⟨n, hn⟩ := le
    exact ⟨(m,n), hm, hn⟩
  obtain ⟨⟨m,n⟩, hok, hmax⟩ := exists_max P f h rows.length (fun x _ => score_le rows T x.1 x.2)
  refine ⟨m, n, hok.1, hok.2, ?_, ?_⟩
  · intro alt ha hs
    apply Classical.byContradiction
    intro ne
    have inc := change_increases_score rows complete T m n alt (hd m alt hok.1 ha) hs ne
    have bd : score rows T alt n ≤ score rows T m n := hmax (alt,n) ⟨ha,hok.2⟩
    omega
  · intro alt ha hs
    apply Classical.byContradiction
    intro ne
    have inc := change_increases_score rows complete T n m alt (ld n alt hok.2 ha) hs ne
    have bd : score rows T m alt ≤ score rows T m n := hmax (m,alt) ⟨hok.1,ha⟩
    rw [score_symm rows T m alt, score_symm rows T m n] at bd
    omega

-- Numerical constraints for mixed blocks (ambient exponent lengths b+2,b).
def MixedBlock (b u v : Nat) : Prop := 2 ≤ u ∧ u ≤ b+1 ∧ v+2 ≤ u

def Tied (u V : Nat) : Prop := V+1 < u

def MixedToMixed (u v U V : Nat) (A D : Bool) : Prop :=
  (A = true → u ≤ U) ∧ (D = true → v ≤ V) ∧ (Tied u V → A = D)

theorem mixed_free_region {b u v U V : Nat} (hs : MixedBlock b u v)
    (ht : MixedBlock b U V) (free : ¬ Tied u V) : u ≤ U ∧ v ≤ V := by
  unfold MixedBlock at hs ht
  unfold Tied at free
  omega

theorem mixed_to_mixed_free {b u v U V : Nat} (hs : MixedBlock b u v)
    (ht : MixedBlock b U V) (free : ¬ Tied u V) (A D : Bool) :
    MixedToMixed u v U V A D := by
  have h := mixed_free_region hs ht free
  exact ⟨fun _ => h.1, fun _ => h.2, fun t => False.elim (free t)⟩

theorem mixed_to_mixed_tied {u v U V : Nat} (tie : Tied u V) (A D : Bool) :
    MixedToMixed u v U V A D ↔ (A = false ∧ D = false) ∨
      (A = true ∧ D = true ∧ u ≤ U ∧ v ≤ V) := by
  unfold MixedToMixed
  cases A <;> cases D <;> simp [tie]

#print axioms retain_common
#print axioms new_common
#print axioms countP_strict
#print axioms change_increases_score
#print axioms exists_max
#print axioms simultaneous_unique_matching
#print axioms mixed_free_region
#print axioms mixed_to_mixed_free
#print axioms mixed_to_mixed_tied
end OrbitGapTwo15
