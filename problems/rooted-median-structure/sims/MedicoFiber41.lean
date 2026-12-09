import Std

namespace MedicoFiber41

universe u v

variable {P : Type u} {Q : Type v}

-- A two-root image is closed under the two operations with a common
-- residual meet.  This is equivalent to nesting plus sublattice closure.
def FiberClosed (F : Q → P → Prop) (i j : P → P → P)
    (m : Q → Q → Q) : Prop :=
  ∀ p r q s, F q p → F s r → F (m q s) (i p r) ∧ F (m q s) (j p r)

def Nested (F : Q → P → Prop) (m : Q → Q → Q) : Prop :=
  ∀ q s, m q s = s → ∀ p, F q p → F s p

def SublatticeFibers (F : Q → P → Prop) (i j : P → P → P) : Prop :=
  ∀ q p r, F q p → F q r → F q (i p r) ∧ F q (j p r)

theorem closed_nested (F : Q → P → Prop) (i j : P → P → P)
    (m : Q → Q → Q) (h : FiberClosed F i j m)
    (hne : ∀ q, ∃ p, F q p) (absorb : ∀ p r, j p (i p r) = p) :
    Nested F m := by
  intro q s hqs p hp
  obtain ⟨r, hr⟩ := hne s
  have hpr : F s (i p r) := by
    simpa [hqs] using (h p r q s hp hr).1
  have hh := (h p (i p r) q s hp hpr).2
  simpa [hqs, absorb] using hh

theorem closed_sublattice (F : Q → P → Prop) (i j : P → P → P)
    (m : Q → Q → Q) (h : FiberClosed F i j m)
    (idem : ∀ q, m q q = q) : SublatticeFibers F i j := by
  intro q p r hp hr
  simpa [idem] using h p r q q hp hr

theorem nested_sublattice_closed (F : Q → P → Prop) (i j : P → P → P)
    (m : Q → Q → Q) (hn : Nested F m) (hs : SublatticeFibers F i j)
    (left : ∀ q s, m q (m q s) = m q s)
    (right : ∀ q s, m s (m q s) = m q s) : FiberClosed F i j m := by
  intro p r q s hp hr
  exact hs (m q s) p r (hn q (m q s) (left q s) p hp)
    (hn s (m q s) (right q s) r hr)

theorem same_fiber_suffices (F : Q → P → Prop) (m : Q → Q → Q)
    (M : P → P → P) (hn : Nested F m)
    (left : ∀ q s, m q (m q s) = m q s)
    (right : ∀ q s, m s (m q s) = m q s)
    (idem : ∀ q, m q q = q) :
    (∀ q p r, F q p → F q r → F q (M p r)) ↔
    (∀ q s p r, F q p → F s r → F (m q s) (M p r)) := by
  constructor
  · intro h q s p r hp hr
    exact h (m q s) p r (hn q (m q s) (left q s) p hp)
      (hn s (m q s) (right q s) r hr)
  · intro h q p r hp hr
    simpa [idem] using h q q p r hp hr

-- Product median equations split with no completeness assumption on the image.
def Between {A : Type u} (d : A → A → Int) (a b z : A) : Prop :=
  d a z + d z b = d a b

def Median {A : Type u} (d : A → A → Int) (a b c z : A) : Prop :=
  Between d a b z ∧ Between d a c z ∧ Between d b c z

def SumDist (dp : P → P → Int) (dq : Q → Q → Int) (a b : P × Q) : Int :=
  dp a.1 b.1 + dq a.2 b.2

theorem sum_between (dp : P → P → Int) (dq : Q → Q → Int)
    (tp : ∀ a b c, dp a b ≤ dp a c + dp c b)
    (tq : ∀ a b c, dq a b ≤ dq a c + dq c b)
    (a b z : P × Q) :
    Between (SumDist dp dq) a b z ↔
      Between dp a.1 b.1 z.1 ∧ Between dq a.2 b.2 z.2 := by
  unfold Between SumDist
  have hp := tp a.1 b.1 z.1
  have hq := tq a.2 b.2 z.2
  omega

theorem sum_median (dp : P → P → Int) (dq : Q → Q → Int)
    (tp : ∀ a b c, dp a b ≤ dp a c + dp c b)
    (tq : ∀ a b c, dq a b ≤ dq a c + dq c b)
    (a b c z : P × Q) :
    Median (SumDist dp dq) a b c z ↔
      Median dp a.1 b.1 c.1 z.1 ∧ Median dq a.2 b.2 c.2 z.2 := by
  unfold Median
  rw [sum_between dp dq tp tq, sum_between dp dq tp tq, sum_between dp dq tp tq]
  constructor <;> intro h
  · exact ⟨⟨h.1.1, h.2.1.1, h.2.2.1⟩, h.1.2, h.2.1.2, h.2.2.2⟩
  · exact ⟨⟨h.1.1, h.2.1⟩, ⟨h.1.2.1, h.2.2.1⟩, h.1.2.2, h.2.2.2⟩

-- A gate shift transfers all three median equations; no assumption that
-- the entire target interval is present in the fiber.
theorem gate_median_transfer (d : P → P → Int) (p c x y z : P)
    (hx : d p x = d p c + d c x)
    (hy : d p y = d p c + d c y)
    (hz : d p z = d p c + d c z) :
    Median d p x y z ↔ Median d c x y z := by
  unfold Median Between
  omega

-- Standard axioms for a modular lattice with a strictly increasing
-- rank valuation.  Rank is integer-valued to avoid truncated subtraction.
structure RankLattice (A : Type u) where
  le : A → A → Prop
  le_refl : ∀ a, le a a
  le_trans : ∀ {a b c}, le a b → le b c → le a c
  le_antisymm : ∀ {a b}, le a b → le b a → a = b
  inf : A → A → A
  sup : A → A → A
  inf_le_left : ∀ a b, le (inf a b) a
  inf_le_right : ∀ a b, le (inf a b) b
  le_inf : ∀ {a b c}, le a b → le a c → le a (inf b c)
  le_sup_left : ∀ a b, le a (sup a b)
  le_sup_right : ∀ a b, le b (sup a b)
  sup_le : ∀ {a b c}, le a c → le b c → le (sup a b) c
  modular : ∀ {a b c}, le a c → inf (sup a b) c = sup a (inf b c)
  rank : A → Int
  rank_mono : ∀ {a b}, le a b → rank a ≤ rank b
  rank_eq : ∀ {a b}, le a b → rank a = rank b → a = b
  valuation : ∀ a b, rank a + rank b = rank (inf a b) + rank (sup a b)

namespace RankLattice

variable {A : Type u} (L : RankLattice A)
local infix:50 " ≼ " => L.le
local infixl:70 " ⊓ " => L.inf
local infixl:65 " ⊔ " => L.sup

-- Explicit order consequences, rather than extra lattice axioms.
theorem inf_comm (a b : A) : a ⊓ b = b ⊓ a :=
  L.le_antisymm (L.le_inf (L.inf_le_right a b) (L.inf_le_left a b))
    (L.le_inf (L.inf_le_right b a) (L.inf_le_left b a))

theorem inf_assoc (a b c : A) : (a ⊓ b) ⊓ c = a ⊓ (b ⊓ c) := by
  apply L.le_antisymm
  · apply L.le_inf
    · exact L.le_trans (L.inf_le_left _ _) (L.inf_le_left _ _)
    · exact L.le_inf (L.le_trans (L.inf_le_left _ _) (L.inf_le_right _ _)) (L.inf_le_right _ _)
  · apply L.le_inf
    · exact L.le_inf (L.inf_le_left _ _) (L.le_trans (L.inf_le_right _ _) (L.inf_le_left _ _))
    · exact L.le_trans (L.inf_le_right _ _) (L.inf_le_right _ _)

theorem sup_comm (a b : A) : a ⊔ b = b ⊔ a :=
  L.le_antisymm (L.sup_le (L.le_sup_right b a) (L.le_sup_left b a))
    (L.sup_le (L.le_sup_right a b) (L.le_sup_left a b))

theorem sup_assoc (a b c : A) : (a ⊔ b) ⊔ c = a ⊔ (b ⊔ c) := by
  apply L.le_antisymm
  · apply L.sup_le
    · exact L.sup_le (L.le_sup_left _ _) (L.le_trans (L.le_sup_left _ _) (L.le_sup_right _ _))
    · exact L.le_trans (L.le_sup_right _ _) (L.le_sup_right _ _)
  · apply L.sup_le
    · exact L.le_trans (L.le_sup_left _ _) (L.le_sup_left _ _)
    · exact L.sup_le (L.le_trans (L.le_sup_right _ _) (L.le_sup_left _ _)) (L.le_sup_right _ _)

theorem inf_eq_left {a b : A} (h : a ≼ b) : a ⊓ b = a :=
  L.le_antisymm (L.inf_le_left _ _) (L.le_inf (L.le_refl _) h)

theorem inf_eq_right {a b : A} (h : b ≼ a) : a ⊓ b = b := by
  rw [L.inf_comm, L.inf_eq_left h]

theorem sup_eq_right {a b : A} (h : a ≼ b) : a ⊔ b = b :=
  L.le_antisymm (L.sup_le h (L.le_refl _)) (L.le_sup_right _ _)

theorem sup_eq_left {a b : A} (h : b ≼ a) : a ⊔ b = a := by
  rw [L.sup_comm, L.sup_eq_right h]

theorem inf_mono {a b c d : A} (hab : a ≼ b) (hcd : c ≼ d) : a ⊓ c ≼ b ⊓ d :=
  L.le_inf (L.le_trans (L.inf_le_left _ _) hab) (L.le_trans (L.inf_le_right _ _) hcd)

theorem sup_mono {a b c d : A} (hab : a ≼ b) (hcd : c ≼ d) : a ⊔ c ≼ b ⊔ d :=
  L.sup_le (L.le_trans hab (L.le_sup_left _ _)) (L.le_trans hcd (L.le_sup_right _ _))

def dist (a b : A) : Int := L.rank a + L.rank b - 2 * L.rank (a ⊓ b)

def clamp (p l u : A) : A := l ⊔ (p ⊓ u)

theorem clamp_bounds (p l u : A) (hlu : l ≼ u) :
    l ≼ L.clamp p l u ∧ L.clamp p l u ≼ u :=
  ⟨L.le_sup_left _ _, L.sup_le hlu (L.inf_le_right _ _)⟩

theorem clamp_gate (p l u z : A) (hlz : l ≼ z) (hzu : z ≼ u) :
    L.dist p z = L.dist p (L.clamp p l u) + L.dist (L.clamp p l u) z := by
  let c := L.clamp p l u
  have hcu : c ≼ u := (L.clamp_bounds p l u (L.le_trans hlz hzu)).2
  have hpc : p ⊓ c = p ⊓ u := by
    apply L.le_antisymm
    · exact L.inf_mono (L.le_refl _) hcu
    · exact L.le_inf (L.inf_le_left _ _) (L.le_sup_right _ _)
  have hcz : c ⊓ z = l ⊔ (p ⊓ z) := by
    dsimp [c, clamp]
    rw [L.modular hlz, L.inf_assoc, L.inf_eq_right hzu]
  have hlu : l ⊓ (p ⊓ u) = l ⊓ p := by
    rw [← L.inf_assoc, L.inf_eq_left (L.le_trans (L.inf_le_left _ _) (L.le_trans hlz hzu))]
  have hlp : l ⊓ (p ⊓ z) = l ⊓ p := by
    rw [← L.inf_assoc, L.inf_eq_left (L.le_trans (L.inf_le_left _ _) hlz)]
  have h1 := L.valuation l (p ⊓ u)
  have h2 := L.valuation l (p ⊓ z)
  rw [hlu] at h1
  rw [hlp] at h2
  change L.rank l + L.rank (p ⊓ u) = L.rank (l ⊓ p) + L.rank c at h1
  rw [← hcz] at h2
  change L.dist p z = L.dist p c + L.dist c z
  unfold dist
  rw [hpc, hcz]
  rw [hcz] at h2
  omega

def lower (a b c : A) : A := (a ⊓ b) ⊔ (a ⊓ c) ⊔ (b ⊓ c)

theorem lower_bounds (a b c : A) :
    a ⊓ b ≼ L.lower a b c ∧ a ⊓ c ≼ L.lower a b c ∧ b ⊓ c ≼ L.lower a b c := by
  unfold lower
  exact ⟨L.le_trans (L.le_sup_left _ _) (L.le_sup_left _ _),
    L.le_trans (L.le_sup_right _ _) (L.le_sup_left _ _), L.le_sup_right _ _⟩

theorem lower_between (a b c : A) : Between L.dist a b (L.lower a b c) := by
  let t := L.lower a b c
  obtain ⟨hab, hac, hbc⟩ := L.lower_bounds a b c
  have hsup : (t ⊓ a) ⊔ (t ⊓ b) = t := by
    apply L.le_antisymm
    · exact L.sup_le (L.inf_le_left _ _) (L.inf_le_left _ _)
    · change (a ⊓ b) ⊔ (a ⊓ c) ⊔ (b ⊓ c) ≼ _
      apply L.sup_le
      · apply L.sup_le
        · exact L.le_trans (L.le_inf hab (L.inf_le_left _ _)) (L.le_sup_left _ _)
        · exact L.le_trans (L.le_inf hac (L.inf_le_left _ _)) (L.le_sup_left _ _)
      · exact L.le_trans (L.le_inf hbc (L.inf_le_left _ _)) (L.le_sup_right _ _)
  have hinf : (t ⊓ a) ⊓ (t ⊓ b) = a ⊓ b := by
    apply L.le_antisymm
    · exact L.le_inf (L.le_trans (L.inf_le_left _ _) (L.inf_le_right _ _))
        (L.le_trans (L.inf_le_right _ _) (L.inf_le_right _ _))
    · exact L.le_inf (L.le_inf hab (L.inf_le_left _ _)) (L.le_inf hab (L.inf_le_right _ _))
  have hv := L.valuation (t ⊓ a) (t ⊓ b)
  rw [hsup, hinf] at hv
  change Between L.dist a b t
  unfold Between dist
  rw [L.inf_comm a t]
  omega

theorem lower_swap23 (a b c : A) : L.lower a b c = L.lower a c b := by
  unfold lower
  rw [L.inf_comm c b, L.sup_comm (a ⊓ b) (a ⊓ c)]

theorem lower_cycle (a b c : A) : L.lower a b c = L.lower b c a := by
  unfold lower
  rw [L.inf_comm b a, L.inf_comm c a, L.sup_assoc, L.sup_comm (a ⊓ c) (b ⊓ c), ← L.sup_assoc]
  rw [L.sup_comm (a ⊓ b) (b ⊓ c)]

theorem lower_median (a b c : A) : Median L.dist a b c (L.lower a b c) := by
  refine ⟨L.lower_between a b c, ?_, ?_⟩
  · rw [L.lower_swap23 a b c]
    exact L.lower_between a c b
  · rw [L.lower_cycle a b c]
    exact L.lower_between b c a

theorem clamp_suffices (F : A → Prop) (p l u : A)
    (bounds : ∀ x, F x → l ≼ x ∧ x ≼ u)
    (meetClosed : ∀ x y, F x → F y → F (x ⊓ y))
    (joinClosed : ∀ x y, F x → F y → F (x ⊔ y))
    (hc : F (L.clamp p l u)) :
    ∀ x y, F x → F y → ∃ z, F z ∧ Median L.dist p x y z := by
  intro x y hx hy
  let c := L.clamp p l u
  let z := L.lower c x y
  have hz : F z := joinClosed _ _ (joinClosed _ _ (meetClosed _ _ hc hx)
    (meetClosed _ _ hc hy)) (meetClosed _ _ hx hy)
  have hg (w : A) (hw : F w) : L.dist p w = L.dist p c + L.dist c w :=
    L.clamp_gate p l u w (bounds w hw).1 (bounds w hw).2
  exact ⟨z, hz, (gate_median_transfer L.dist p c x y z (hg x hx) (hg y hy) (hg z hz)).2
    (L.lower_median c x y)⟩

end RankLattice
end MedicoFiber41

#print axioms MedicoFiber41.closed_nested
#print axioms MedicoFiber41.closed_sublattice
#print axioms MedicoFiber41.nested_sublattice_closed
#print axioms MedicoFiber41.same_fiber_suffices
#print axioms MedicoFiber41.sum_median
#print axioms MedicoFiber41.gate_median_transfer
#print axioms MedicoFiber41.RankLattice.clamp_gate
#print axioms MedicoFiber41.RankLattice.lower_median
#print axioms MedicoFiber41.RankLattice.clamp_suffices
