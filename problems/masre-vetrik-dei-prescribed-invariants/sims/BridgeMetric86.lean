import Std

namespace BridgeMetric86

/-- Literal walks, with one inductive constructor per edge. -/
inductive Walk {V : Type} (E : V → V → Prop) : Nat → V → V → Prop
  | nil (x) : Walk E 0 x x
  | cons {n x y z} : E x y → Walk E n y z → Walk E (n+1) x z

variable {A B V : Type}

theorem Walk.map {E : A → A → Prop} {F : B → B → Prop} (f : A → B)
    (hf : ∀ {x y}, E x y → F (f x) (f y)) {n x y} (w : Walk E n x y) :
    Walk F n (f x) (f y) := by
  induction w with
  | nil => exact .nil _
  | cons h _ ih => exact .cons (hf h) ih

theorem Walk.append {E : V → V → Prop} {m n x y z}
    (w : Walk E m x y) (u : Walk E n y z) : Walk E (m+n) x z := by
  induction w with
  | nil => simpa using u
  | cons h _ ih =>
    have hp := Walk.cons h (ih u)
    simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using hp

/-- A natural-valued metric certificate, including actual paths attaining all distances. -/
structure MetricCert {V : Type} (E : V → V → Prop) where
  d : V → V → Nat
  diag : ∀ x, d x x = 0
  symm : ∀ x y, d x y = d y x
  tri : ∀ x y z, d x z ≤ d x y + d y z
  edge : ∀ {x y}, E x y → d x y ≤ 1
  realize : ∀ x y, Walk E (d x y) x y

/-- Every walk has at least the certified distance. Thus this is a shortest-path certificate,
not an assumed distance formula divorced from the graph. -/
theorem MetricCert.lower {E : V → V → Prop} (M : MetricCert E) {n x y}
    (w : Walk E n x y) : M.d x y ≤ n := by
  induction w with
  | nil x => simp [M.diag]
  | @cons n x y z h w ih =>
    have ht := M.tri x y z
    have he := M.edge h
    omega

/-- One actual bridge joins two arbitrary graphs, not just cliques. -/
def glueAdj (E : A → A → Prop) (F : B → B → Prop) (a : A) (b : B) :
    Sum A B → Sum A B → Prop
  | .inl x, .inl y => E x y
  | .inr x, .inr y => F x y
  | .inl x, .inr y => x = a ∧ y = b
  | .inr x, .inl y => x = b ∧ y = a

def glueDist (d : A → A → Nat) (e : B → B → Nat) (a : A) (b : B) :
    Sum A B → Sum A B → Nat
  | .inl x, .inl y => d x y
  | .inr x, .inr y => e x y
  | .inl x, .inr y => d x a + 1 + e b y
  | .inr x, .inl y => e x b + 1 + d a y

/-- Construct the exact shortest-path metric for a bridge gluing. -/
def glueMetric {E : A → A → Prop} {F : B → B → Prop}
    (M : MetricCert E) (N : MetricCert F) (a : A) (b : B) :
    MetricCert (glueAdj E F a b) where
  d := glueDist M.d N.d a b
  diag := by intro x; cases x <;> simp [glueDist, M.diag, N.diag]
  symm := by
    intro x y
    cases x <;> cases y <;> simp [glueDist]
    · apply M.symm
    · rw [M.symm a, N.symm b]; omega
    · rw [M.symm a, N.symm b]; omega
    · apply N.symm
  tri := by
    intro x y z
    cases x with
    | inl x =>
      cases y with
      | inl y =>
        cases z with
        | inl z => exact M.tri x y z
        | inr z =>
          simp only [glueDist]
          have h := M.tri x y a
          omega
      | inr y =>
        cases z with
        | inl z =>
          simp only [glueDist]
          have h := M.tri x a z
          omega
        | inr z =>
          simp only [glueDist]
          have h := N.tri b y z
          omega
    | inr x =>
      cases y with
      | inl y =>
        cases z with
        | inl z =>
          simp only [glueDist]
          have h := M.tri a y z
          omega
        | inr z =>
          simp only [glueDist]
          have h := N.tri x b z
          omega
      | inr y =>
        cases z with
        | inl z =>
          simp only [glueDist]
          have h := N.tri x y b
          omega
        | inr z => exact N.tri x y z
  edge := by
    intro x y h
    cases x <;> cases y <;> simp only [glueAdj] at h <;> simp only [glueDist]
    · exact M.edge h
    · obtain ⟨rfl,rfl⟩ := h; simp [M.diag,N.diag]
    · obtain ⟨rfl,rfl⟩ := h; simp [M.diag,N.diag]
    · exact N.edge h
  realize := by
    intro x y
    cases x with
    | inl x =>
      cases y with
      | inl y =>
        exact (M.realize x y).map Sum.inl (fun h => h)
      | inr y =>
        have wl : Walk (glueAdj E F a b) (M.d x a) (.inl x) (.inl a) :=
          (M.realize x a).map Sum.inl (fun h => h)
        have wr : Walk (glueAdj E F a b) (N.d b y) (.inr b) (.inr y) :=
          (N.realize b y).map Sum.inr (fun h => h)
        have hbr : glueAdj E F a b (.inl a) (.inr b) := ⟨rfl,rfl⟩
        have wb := wl.append (.cons hbr wr)
        simpa [glueDist, Nat.add_comm, Nat.add_assoc, Nat.add_left_comm] using wb
    | inr x =>
      cases y with
      | inl y =>
        have wl : Walk (glueAdj E F a b) (N.d x b) (.inr x) (.inr b) :=
          (N.realize x b).map Sum.inr (fun h => h)
        have wr : Walk (glueAdj E F a b) (M.d a y) (.inl a) (.inl y) :=
          (M.realize a y).map Sum.inl (fun h => h)
        have hbr : glueAdj E F a b (.inr b) (.inl a) := ⟨rfl,rfl⟩
        have wb := wl.append (.cons hbr wr)
        simpa [glueDist, Nat.add_comm, Nat.add_assoc, Nat.add_left_comm] using wb
      | inr y =>
        exact (N.realize x y).map Sum.inr (fun h => h)

/-- Exact eccentricity means an attained upper bound over every vertex. -/
def EccMax (d : V → V → Nat) (x : V) (n : Nat) : Prop :=
  (∀ y, d x y ≤ n) ∧ ∃ y, d x y = n

/-- Exact bridge exterior formula for every vertex, including its attainment. -/
theorem ecc_glue_left {E : A → A → Prop} {F : B → B → Prop}
    (M : MetricCert E) (N : MetricCert F) (a : A) (b : B) (x : A) (e h : Nat)
    (he : EccMax M.d x e) (hh : EccMax N.d b h) :
    EccMax (glueMetric M N a b).d (.inl x) (max e (M.d x a + 1 + h)) := by
  constructor
  · intro y
    cases y with
    | inl y =>
      exact Nat.le_trans (he.1 y) (Nat.le_max_left _ _)
    | inr y =>
      have hp := hh.1 y
      change M.d x a + 1 + N.d b y ≤ max e (M.d x a + 1 + h)
      omega
  · by_cases hs : M.d x a + 1 + h ≤ e
    · obtain ⟨y,hy⟩ := he.2
      refine ⟨.inl y,?_⟩
      change M.d x y = max e (M.d x a + 1 + h)
      omega
    · obtain ⟨y,hy⟩ := hh.2
      refine ⟨.inr y,?_⟩
      change M.d x a + 1 + N.d b y = max e (M.d x a + 1 + h)
      omega

/-- The state invariant used by the root/anchor recurrence is shortest-path based. -/
theorem ecc_glue_right {E : A → A → Prop} {F : B → B → Prop}
    (M : MetricCert E) (N : MetricCert F) (a : A) (b : B) (x : B) (e h : Nat)
    (he : EccMax N.d x e) (hh : EccMax M.d a h) :
    EccMax (glueMetric M N a b).d (.inr x) (max e (N.d x b + 1 + h)) := by
  constructor
  · intro y
    cases y with
    | inl y =>
      have hp := hh.1 y
      change N.d x b + 1 + M.d a y ≤ max e (N.d x b + 1 + h)
      omega
    | inr y => exact Nat.le_trans (he.1 y) (Nat.le_max_left _ _)
  · by_cases hs : N.d x b + 1 + h ≤ e
    · obtain ⟨y,hy⟩ := he.2
      refine ⟨.inr y,?_⟩
      change N.d x y = max e (N.d x b + 1 + h)
      omega
    · obtain ⟨y,hy⟩ := hh.2
      refine ⟨.inl y,?_⟩
      change N.d x b + 1 + M.d a y = max e (N.d x b + 1 + h)
      omega

/-- For a complete graph the metric is literally zero or one. -/
def cliqueMetric (V : Type) [DecidableEq V] : MetricCert (fun x y : V => x ≠ y) where
  d x y := if x = y then 0 else 1
  diag := by simp
  symm := by
    intro x y
    by_cases h : x = y
    · subst y; simp
    · simp [h, Ne.symm h]
  tri := by
    intro x y z
    by_cases h : x = z
    · simp [h]
    · by_cases hxy : x = y
      · subst y; simp [h]
      · simp [h,hxy]
  edge := by intro x y h; simp [h]
  realize := by
    intro x y
    by_cases h : x = y
    · subst y; simpa using (Walk.nil (E := fun x y : V => x ≠ y) x)
    · simpa [h] using (Walk.cons (E := fun x y : V => x ≠ y) h (.nil y))

end BridgeMetric86

#print axioms BridgeMetric86.MetricCert.lower
#print axioms BridgeMetric86.glueMetric
#print axioms BridgeMetric86.ecc_glue_left
#print axioms BridgeMetric86.ecc_glue_right
#print axioms BridgeMetric86.cliqueMetric
