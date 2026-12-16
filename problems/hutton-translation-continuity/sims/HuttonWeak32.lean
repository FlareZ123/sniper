import Std

set_option linter.unusedSectionVars false

/-! Logical/order core for weak endpoint-lifting translation continuity.
No Mathlib real numbers are required. The radius relation models r>0 and
v+r<=u, and the hypotheses below are elementary properties of real gaps.
`OpenAt` is the fixed-grade separation test. The manuscript proves its
strict-cut equivalence with the source inf/sup topology and supplies the
real-analysis inputs (compact uniform continuity and IVT).
-/
namespace HuttonWeak32

universe u v w
variable {X : Type u} {Y : Type v} {R : Type w}
variable [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R]

structure Gap (R : Type w) [LE R] [LT R] where
  Pos : R → Prop
  sep : R → R → R → Prop
  posExists : ∃ r, Pos r
  strict : ∀ {r p q}, Pos r → sep r p q → q < p
  mono : ∀ {r p q p' q'}, sep r p q → p ≤ p' → q' ≤ q → sep r p' q'
  existsGap : ∀ {p q}, q < p → ∃ r, Pos r ∧ sep r p q
  middleGap : ∀ {p q}, q < p → ∃ m r, Pos r ∧ sep r p m ∧ sep r m q

variable (G : Gap R)

def Separation (E S : X → R) (r : R) (x y : X) : Prop :=
  G.sep r (E x) (S y) ∨ G.sep r (E y) (S x)

def OpenAt (E S : X → R) (A : X → Prop) : Prop :=
  ∀ x, A x → ∃ r, G.Pos r ∧ ∀ y, ¬ A y → Separation G E S r x y

def Preimage (F : X → Y) (A : Y → Prop) : X → Prop := fun x => A (F x)

theorem threshold_open (E S : X → R) (hOrder : ∀ x, S x ≤ E x) (t : R) :
    OpenAt G E S (fun x => t < E x) := by
  intro x hx
  obtain ⟨r, hr, hsep⟩ := G.existsGap hx
  refine ⟨r, hr, ?_⟩
  intro y hy
  have hy' : E y ≤ t := Std.not_lt.mp hy
  exact Or.inl (G.mono hsep (Std.le_refl _) (Std.le_trans (hOrder y) hy'))

theorem wide_singleton_open (E S : X → R) (hOrder : ∀ x, S x ≤ E x)
    (v : X) (hWide : S v < E v) : OpenAt G E S (fun x => x = v) := by
  intro x hx
  subst x
  obtain ⟨m, r, hr, hleft, hright⟩ := G.middleGap hWide
  refine ⟨r, hr, ?_⟩
  intro y _
  rcases (Std.le_total : m ≤ E y ∨ E y ≤ m) with hy | hy
  · exact Or.inr (G.mono hright hy (Std.le_refl _))
  · exact Or.inl (G.mono hleft (Std.le_refl _) (Std.le_trans (hOrder y) hy))

-- A fixed point in the preimage has arbitrarily radius-close outsiders.
theorem preimage_not_open (E S : X → R) (F : X → Y) (A : Y → Prop) (x : X)
    (hx : A (F x))
    (hNear : ∀ r, G.Pos r → ∃ y, ¬ A (F y) ∧ ¬ Separation G E S r x y) :
    ¬ OpenAt G E S (Preimage F A) := by
  intro h
  obtain ⟨r, hr, hsep⟩ := h x hx
  obtain ⟨y, hy, hn⟩ := hNear r hr
  exact hn (hsep y hy)

-- Both output endpoints at the tested grade are the same continuous
-- monotone scalar section of their corresponding input endpoints.
theorem section_reflects_open (E S : X → R) (E' S' : Y → R)
    (F : X → Y) (f : R → R)
    (hE : ∀ x, E' (F x) = f (E x)) (hS : ∀ x, S' (F x) = f (S x))
    (hMod : ∀ r, G.Pos r → ∃ s, G.Pos s ∧
      ∀ p q, G.sep r (f p) (f q) → G.sep s p q)
    (A : Y → Prop) (hOpen : OpenAt G E' S' A) :
    OpenAt G E S (Preimage F A) := by
  intro x hx
  obtain ⟨r, hr, hsep⟩ := hOpen (F x) hx
  obtain ⟨s, hs, hmod⟩ := hMod r hr
  refine ⟨s, hs, ?_⟩
  intro y hy
  rcases hsep (F y) hy with h | h
  · rw [hE, hS] at h
    exact Or.inl (hmod _ _ h)
  · rw [hE, hS] at h
    exact Or.inr (hmod _ _ h)

-- At a zero-width sharp input, both endpoint functions are its scalar
-- coordinate. Nearness here is actual absence of both directional gaps.
def SharpNear (c : R) (r t : R) : Prop :=
  ¬ G.sep r c t ∧ ¬ G.sep r t c

-- Uniform in *every* input grade: the two witnesses use sharp inputs,
-- and consequently the failed pullback has no positive opening grade.
theorem all_grades_jump (E S : R → X → R) (E' S' : Y → R)
    (hOrder : ∀ y, S' y ≤ E' y) (F : X → Y) (j : R → X) (f : R → R)
    (hE : ∀ b c, E b (j c) = c) (hS : ∀ b c, S b (j c) = c)
    (hOut : ∀ c, E' (F (j c)) = f c)
    (c t : R) (hc : t < f c)
    (hJump : ∀ r, G.Pos r → ∃ d, f d ≤ t ∧ SharpNear G c r d) :
    ∃ A : Y → Prop, OpenAt G E' S' A ∧ ∀ b, ¬ OpenAt G (E b) (S b) (Preimage F A) := by
  refine ⟨fun y => t < E' y, threshold_open G E' S' hOrder t, ?_⟩
  intro b
  apply preimage_not_open G (E b) (S b) F _ (j c)
  · simpa only [hOut] using hc
  · intro r hr
    obtain ⟨d, hd, hn⟩ := hJump r hr
    refine ⟨j d, ?_, ?_⟩
    · rw [hOut]
      exact Std.not_lt.mpr hd
    · intro h
      rcases h with h | h
      · exact hn.1 (by simpa only [hE, hS] using h)
      · exact hn.2 (by simpa only [hE, hS] using h)

theorem all_grades_wide (E S : R → X → R) (E' S' : Y → R)
    (hOrder : ∀ y, S' y ≤ E' y) (F : X → Y) (j : R → X) (f : R → R)
    (hE : ∀ b c, E b (j c) = c) (hS : ∀ b c, S b (j c) = c)
    (hOut : ∀ c, E' (F (j c)) = f c)
    (c : R) (hWide : S' (F (j c)) < f c)
    (hVar : ∀ r, G.Pos r → ∃ d, f d ≠ f c ∧ SharpNear G c r d) :
    ∃ A : Y → Prop, OpenAt G E' S' A ∧ ∀ b, ¬ OpenAt G (E b) (S b) (Preimage F A) := by
  have hw : S' (F (j c)) < E' (F (j c)) := by rwa [hOut]
  refine ⟨fun y => y = F (j c), wide_singleton_open G E' S' hOrder _ hw, ?_⟩
  intro b
  apply preimage_not_open G (E b) (S b) F (fun y => y = F (j c)) (j c) rfl
  intro r hr
  obtain ⟨d, hd, hn⟩ := hVar r hr
  refine ⟨j d, ?_, ?_⟩
  · intro heq
    have he := congrArg E' heq
    rw [hOut, hOut] at he
    exact hd he
  · intro h
    rcases h with h | h
    · exact hn.1 (by simpa only [hE, hS] using h)
    · exact hn.2 (by simpa only [hE, hS] using h)

-- With a universal no-separation point above the middle grade,
-- every proper nonempty set fails the fixed-grade opening test.
theorem universal_point_bound (E S : X → R) (p : X)
    (hNo : ∀ x r, G.Pos r → ¬ Separation G E S r p x)
    (A : X → Prop) (hne : ∃ x, A x) (hproper : ∃ y, ¬ A y) :
    ¬ OpenAt G E S A := by
  classical
  intro h
  by_cases hp : A p
  · obtain ⟨r, hr, hs⟩ := h p hp
    obtain ⟨y, hy⟩ := hproper
    exact hNo y r hr (hs y hy)
  · obtain ⟨x, hx⟩ := hne
    obtain ⟨r, hr, hs⟩ := h x hx
    exact hNo x r hr ((hs p hp).elim Or.inr Or.inl)

-- E and S of the middle rectangular point are respectively 0,1 at
-- grades above 1/2. This derives the required no-separation property.
theorem universal_rectangular_point (E S : X → R) (p : X) (lo hi : R)
    (hE : E p = lo) (hS : S p = hi)
    (boundsE : ∀ x, E x ≤ hi) (boundsS : ∀ x, lo ≤ S x) :
    ∀ x r, G.Pos r → ¬ Separation G E S r p x := by
  intro x r hr h
  rcases h with h | h
  · have hs := G.strict hr h
    rw [hE] at hs
    exact (Std.not_lt.mpr (boundsS x)) hs
  · have hs := G.strict hr h
    rw [hS] at hs
    exact (Std.not_lt.mpr (boundsE x)) hs

-- Width-zero plateau: once E(b)=sup_{g>1-b}E(g), all intermediary
-- grade values agree. This checks only the order sandwich; the
-- manuscript supplies the supremum and grade premises.
theorem plateau_sandwich (e : R → R) (l a u c : R)
    (hMono : ∀ s t, s ≤ t → e t ≤ e s)
    (hla : l ≤ a) (hau : a ≤ u) (hl : e l = c) (hu : e u = c) : e a = c := by
  apply Std.le_antisymm
  · rw [← hl]; exact hMono l a hla
  · rw [← hu]; exact hMono a u hau

-- Strict cuts of the actual topology are equivalent to fixed-grade
-- tests above the cut. The hypotheses hCut and hGrade are the two
-- elementary sup/inf facts proved in Section 2 of the manuscript.
def OpenAbove (E S : R → X → R) (a : R) (A : X → Prop) : Prop :=
  ∃ b, a < b ∧ OpenAt G (E b) (S b) A

theorem pullback_preserves_above_width (E S E' S' : R → X → R)
    (F : X → X) (tau : (X → Prop) → R) (w : R)
    (hCut : ∀ a A, a < tau A ↔ OpenAbove G E S a A)
    (hCut' : ∀ a A, a < tau A ↔ OpenAbove G E' S' a A)
    (hReflect : ∀ b, w < b → ∀ A, OpenAt G (E' b) (S' b) A →
       OpenAt G (E b) (S b) (Preimage F A))
    (A : X → Prop) : tau A ≤ w ∨ tau A ≤ tau (Preimage F A) := by
  classical
  by_cases hw : tau A ≤ w
  · exact Or.inl hw
  · right
    apply Std.not_lt.mp
    intro h
    have hw' : w < tau A := Std.not_le.mp hw
    let a := if w ≤ tau (Preimage F A) then tau (Preimage F A) else w
    have ha : a < tau A := by
      dsimp [a]
      split <;> assumption
    have hwa : w ≤ a := by
      dsimp [a]
      split <;> first | assumption | exact Std.le_refl _
    have hpa : tau (Preimage F A) ≤ a := by
      dsimp [a]
      split
      · exact Std.le_refl _
      · rename_i hn
        exact Std.le_of_lt (Std.not_le.mp hn)
    obtain ⟨b, hb, ho⟩ := (hCut' a A).mp ha
    have : a < tau (Preimage F A) := (hCut a _).mpr
      ⟨b, hb, hReflect b (Std.lt_of_le_of_lt hwa hb) A ho⟩
    exact (Std.not_lt.mpr hpa) this

theorem zero_pullback_witness (E S E' S' : R → X → R)
    (F : X → X) (tau : (X → Prop) → R) (zero a : R)
    (hNonneg : ∀ A, zero ≤ tau A)
    (hCut : ∀ b A, b < tau A ↔ OpenAbove G E S b A)
    (hGrade : ∀ b A, OpenAt G (E' b) (S' b) A → b ≤ tau A)
    (hWitness : ∃ A, OpenAt G (E' a) (S' a) A ∧
       ∀ b, ¬ OpenAt G (E b) (S b) (Preimage F A)) :
    ∃ A, a ≤ tau A ∧ tau (Preimage F A) = zero := by
  obtain ⟨A, hA, hNone⟩ := hWitness
  refine ⟨A, hGrade a A hA, ?_⟩
  apply Std.le_antisymm _ (hNonneg _)
  apply Std.not_lt.mp
  intro h
  obtain ⟨b, _, hb⟩ := (hCut zero _).mp h
  exact hNone b hb

#print axioms threshold_open
#print axioms wide_singleton_open
#print axioms preimage_not_open
#print axioms section_reflects_open
#print axioms all_grades_jump
#print axioms all_grades_wide
#print axioms universal_point_bound
#print axioms universal_rectangular_point
#print axioms plateau_sandwich
#print axioms pullback_preserves_above_width
#print axioms zero_pullback_witness
end HuttonWeak32
