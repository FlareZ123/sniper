import Std

/- Boolean core of balanced conflict escape. The geometric layer-transfer
bridge is in balanced-conflict-escape-agent7.md. -/
namespace MedicoBalanced7
abbrev Bits (n : Nat) := Fin n → Bool
abbrev Family (n : Nat) := Bits n → Prop

def incl {n} (x y : Bits n) : Prop := ∀ i, x i = true → y i = true
def zero (n : Nat) : Bits n := fun _ => false
def flip {n} (x : Bits n) (i : Fin n) : Bits n := fun j => if j = i then !x j else x j
def diff {n} (x y : Bits n) : Bits n := fun i => x i != y i
def wtL {n} (L : List (Fin n)) (x : Bits n) : Nat := match L with
  | [] => 0
  | i::t => (if x i then 1 else 0) + wtL t x
def wt {n} (x : Bits n) : Nat := wtL (List.finRange n) x

def FirstStep {n} (F : Family n) : Prop := ∀ x y, F x → F y → x ≠ y → ∃ i, x i ≠ y i ∧ F (flip x i)
def Least {n} (F : Family n) (g : Bits n) : Prop := F g ∧ ∀ x, F x → incl g x
def Both {n} (F G : Family n) : Family n := fun x => F x ∧ G x
def Triple {n} (C L R : Family n) : Family n := fun x => C x ∧ L x ∧ R x
def ConvexIn {n} (H C : Family n) : Prop := ∀ x y z, H x → H y → C z → incl x z → incl z y → H z

def EdgeConst {n} (T D : Family n) : Prop := ∀ x i, T x → T (flip x i) → (D x ↔ D (flip x i))

-- All premises of TaggedStep are supplied by isometry of a two-layer
-- boundary, where each x is a context and the layer bit is external.
def TaggedStep {n} (A B : Family n) : Prop := ∀ x y, A x → B y → (B x ∨ ∃ i, x i ≠ y i ∧ A (flip x i))

theorem incl_refl {n} (x : Bits n) : incl x x := by intro i h; exact h
theorem incl_trans {n} {x y z : Bits n} (h : incl x y) (g : incl y z) : incl x z := by intro i hi; exact g i (h i hi)
theorem zero_le {n} (x : Bits n) : incl (zero n) x := by intro i h; simp [zero] at h

theorem wtL_le {n} (L : List (Fin n)) {x y : Bits n} (h : incl x y) : wtL L x ≤ wtL L y := by
  induction L with
  | nil => simp [wtL]
  | cons i t ih =>
    have hh := h i
    cases hx : x i <;> cases hy : y i <;> simp_all [wtL] <;> omega

theorem wtL_lt {n} (L : List (Fin n)) {x y : Bits n} (h : incl x y) {i : Fin n} (hi : i ∈ L) (hx : x i = false) (hy : y i = true) : wtL L x < wtL L y := by
  induction L with
  | nil => simp at hi
  | cons j t ih =>
    by_cases hj : j = i
    · subst j; have hl := wtL_le t h; simp [wtL,hx,hy]; omega
    · have hmem : i ∈ t := by simpa [List.mem_cons,Ne.symm hj] using hi
      have hl := ih hmem
      have hh := h j
      cases h1 : x j <;> cases h2 : y j <;> simp_all [wtL] <;> omega

theorem distance_decreases {n} (x y : Bits n) (i : Fin n) (h : x i ≠ y i) : wt (diff (flip x i) y) < wt (diff x y) := by
  have hnew : diff (flip x i) y i = false := by cases hx : x i <;> cases hy : y i <;> simp_all [diff,flip]
  have hold : diff x y i = true := by cases hx : x i <;> cases hy : y i <;> simp_all [diff]
  have hsub : incl (diff (flip x i) y) (diff x y) := by
    intro j hj
    by_cases e : j = i
    · subst j; simp [hnew] at hj
    · simpa [diff,flip,e] using hj
  exact wtL_lt _ hsub (List.mem_finRange i) hnew hold

theorem flip_between {n} {x y : Bits n} (h : incl x y) {i : Fin n} (hi : x i ≠ y i) : incl x (flip x i) ∧ incl (flip x i) y := by
  constructor
  · intro j hj
    by_cases e : j = i
    · subst j; have hy := h i hj; exact False.elim (hi (hj.trans hy.symm))
    · simpa [flip,e] using hj
  · intro j hj
    by_cases e : j = i
    · subst j
      cases hx : x i <;> cases hy : y i <;> simp_all [flip]
    · exact h j (by simpa [flip,e] using hj)

-- Any two comparable T contexts can be connected along a monotone C-path
-- within the two order-convex boundaries. D stays constant along this path.
theorem comparable_const {n} {C L R D : Family n} (step : FirstStep C)
    (cl : ConvexIn (Both C L) C) (cr : ConvexIn (Both C R) C)
    (ec : EdgeConst (Triple C L R) D) (x y : Bits n)
    (hx : Triple C L R x) (hy : Triple C L R y) (hxy : incl x y) : D x ↔ D y := by
  have go : ∀ m : Nat, ∀ z : Bits n, wt (diff z y) = m → Triple C L R z → incl z y → (D z ↔ D y) := by
    intro m; induction m using Nat.strongRecOn with
    | ind m ih =>
      intro z hw hz hzy
      by_cases e : z = y
      · subst z; exact Iff.rfl
      · obtain ⟨i,hi,hC⟩ := step z y hz.1 hy.1 e
        obtain ⟨hza,hay⟩ := flip_between hzy hi
        have hl := cl z y (flip z i) ⟨hz.1,hz.2.1⟩ ⟨hy.1,hy.2.1⟩ hC hza hay
        have hr := cr z y (flip z i) ⟨hz.1,hz.2.2⟩ ⟨hy.1,hy.2.2⟩ hC hza hay
        have ht : Triple C L R (flip z i) := ⟨hC,hl.2,hr.2⟩
        have hlt := distance_decreases z y i hi
        exact (ec z i hz ht).trans (ih _ (by omega) _ rfl ht hay)
  exact go _ x rfl hx hxy

-- Starting in A at zero and targeting B at y, cross the external tag at
-- some h contained in y. This is the first-step form of boundary isometry.
theorem crossing_zero {n} {A B : Family n} (step : TaggedStep A B)
    (y : Bits n) (ha : A (zero n)) (hb : B y) : ∃ h, A h ∧ B h ∧ incl h y := by
  have go : ∀ m : Nat, ∀ x : Bits n, wt (diff x y) = m → A x → incl x y → ∃ h, A h ∧ B h ∧ incl h y := by
    intro m; induction m using Nat.strongRecOn with
    | ind m ih =>
      intro x hw hx hxy
      rcases step x y hx hb with h | ⟨i,hi,hf⟩
      · exact ⟨x,hx,h,hxy⟩
      · have hlt := distance_decreases x y i hi
        exact ih _ (by omega) _ rfl hf (flip_between hxy hi).2
  exact go _ (zero n) rfl ha (zero_le y)

-- The two contexts being compared have the normalized forms {i} and y,
-- after fixing common ones and common zeros and removing i.
structure OneSplit {n : Nat} (C0 C1 L0 L1 R0 R1 D0 D1 : Family n) (g y : Bits n) : Prop where
  step0 : FirstStep C0
  step1 : FirstStep C1
  least0 : Least C0 g
  g1 : C1 g
  top1 : Triple C1 L1 R1 (zero n)
  top0 : Triple C0 L0 R0 y
  meetL : ∀ x z, C0 x → L0 z → incl x z → L0 x
  meetR : ∀ x z, C0 x → R0 z → incl x z → R0 x
  crossL : TaggedStep (Both C1 L1) (Both C0 L0)
  crossR : TaggedStep (Both C1 R1) (Both C0 R0)
  cl0 : ConvexIn (Both C0 L0) C0
  cl1 : ConvexIn (Both C1 L1) C1
  cr0 : ConvexIn (Both C0 R0) C0
  cr1 : ConvexIn (Both C1 R1) C1
  ec0 : EdgeConst (Triple C0 L0 R0) D0
  ec1 : EdgeConst (Triple C1 L1 R1) D1
  eci : ∀ x, Triple C0 L0 R0 x → Triple C1 L1 R1 x → (D0 x ↔ D1 x)

-- Central normalized singleton-difference theorem. Its conclusion forbids
-- different D membership between contexts with one directed difference.
theorem singleton_const {n} {C0 C1 L0 L1 R0 R1 D0 D1 : Family n}
    {g y : Bits n} (h : OneSplit C0 C1 L0 L1 R0 R1 D0 D1 g y) : D1 (zero n) ↔ D0 y := by
  have hgy := h.least0.2 y h.top0.1
  have l0 : L0 g := h.meetL g y h.least0.1 h.top0.2.1 hgy
  have r0 : R0 g := h.meetR g y h.least0.1 h.top0.2.2 hgy
  obtain ⟨a,ha1,ha0,_⟩ := crossing_zero h.crossL y ⟨h.top1.1,h.top1.2.1⟩ ⟨h.top0.1,h.top0.2.1⟩
  obtain ⟨b,hb1,hb0,_⟩ := crossing_zero h.crossR y ⟨h.top1.1,h.top1.2.2⟩ ⟨h.top0.1,h.top0.2.2⟩
  have l1 : L1 g := (h.cl1 (zero n) a g ⟨h.top1.1,h.top1.2.1⟩ ha1 h.g1 (zero_le g) (h.least0.2 a ha0.1)).2
  have r1 : R1 g := (h.cr1 (zero n) b g ⟨h.top1.1,h.top1.2.2⟩ hb1 h.g1 (zero_le g) (h.least0.2 b hb0.1)).2
  have t0 : Triple C0 L0 R0 g := ⟨h.least0.1,l0,r0⟩
  have t1 : Triple C1 L1 R1 g := ⟨h.g1,l1,r1⟩
  exact (comparable_const h.step1 h.cl1 h.cr1 h.ec1 _ _ h.top1 t1 (zero_le g)).trans
    ((h.eci g t0 t1).symm.trans (comparable_const h.step0 h.cl0 h.cr0 h.ec0 _ _ t0 h.top0 hgy))

-- Cardinality core: a context containing at least two ones and two zeros
-- among d-4 outside coordinates, with a present vertex of size |B|+1.
theorem corank_four_excluded (d k b : Nat) (hsize : k ≤ b+1) (hout : b+2 ≤ d-4) : k+5 ≤ d := by omega

#print axioms comparable_const
#print axioms crossing_zero
#print axioms singleton_const
#print axioms corank_four_excluded
end MedicoBalanced7
