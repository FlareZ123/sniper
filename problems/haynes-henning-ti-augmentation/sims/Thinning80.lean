import Std

namespace TI80

variable {V : Type}
abbrev Rel (V : Type) := V → V → Prop
abbrev Set (V : Type) := V → Prop

def Independent (E : Rel V) (I : Set V) : Prop :=
  ∀ x y, I x → I y → ¬ E x y

def Dominating (E : Rel V) (I : Set V) : Prop :=
  ∀ x, ¬ I x → ∃ y, I y ∧ E x y

def Undominated (E : Rel V) (I : Set V) (v : V) : Prop :=
  ¬ I v ∧ ∀ u, I u → ¬ E v u

def Defect (E : Rel V) (I : Set V) (v : V) : Prop :=
  ¬ I v ∧ ∀ u, E v u → I u

def TotalComplement (E : Rel V) (I : Set V) : Prop :=
  ∀ x, ∃ y, ¬ I y ∧ E x y

def Thin (I R : Set V) : Set V := fun x => I x ∧ ¬ R x

def UnionRel (E F : Rel V) : Rel V := fun x y => E x y ∨ F x y

-- The two types of obligations are disjoint in an isolate-free graph.
theorem obligations_disjoint (E : Rel V) (I : Set V)
    (noIso : ∀ x, ∃ y, E x y) (v : V) :
    Undominated E I v → ¬ Defect E I v := by
  intro hD hB
  obtain ⟨u, h⟩ := noIso v
  exact hD.2 u (hB.2 u h) h

-- For any independent set, not just maximal ones, these are all obligations.
theorem repair_suffices (E F : Rel V) (I : Set V)
    (ind : Independent E I) (noIso : ∀ x, ∃ y, E x y)
    (noBlue : Independent F I)
    (fixD : ∀ v, Undominated E I v → ∃ u, I u ∧ F v u)
    (fixB : ∀ v, Defect E I v → ∃ u, ¬ I u ∧ F v u) :
    Independent (UnionRel E F) I ∧ Dominating (UnionRel E F) I ∧
      TotalComplement (UnionRel E F) I := by
  classical
  refine ⟨?_, ?_, ?_⟩
  · intro x y hx hy h
    exact h.elim (ind x y hx hy) (noBlue x y hx hy)
  · intro x hx
    by_cases h : ∃ y, I y ∧ E x y
    · obtain ⟨y, hy, he⟩ := h
      exact ⟨y, hy, Or.inl he⟩
    · have hD : Undominated E I x := ⟨hx, fun u hu he => h ⟨u, hu, he⟩⟩
      obtain ⟨y, hy, hf⟩ := fixD x hD
      exact ⟨y, hy, Or.inr hf⟩
  · intro x
    by_cases h : ∃ y, ¬ I y ∧ E x y
    · obtain ⟨y, hy, he⟩ := h
      exact ⟨y, hy, Or.inl he⟩
    · have hAll : ∀ y, E x y → I y := by
        intro y he
        by_cases hy : I y
        · exact hy
        · exact False.elim (h ⟨y, hy, he⟩)
      have hx : ¬ I x := by
        intro hi
        obtain ⟨y, he⟩ := noIso x
        exact ind x y hi (hAll y he) he
      obtain ⟨y, hy, hf⟩ := fixB x ⟨hx, hAll⟩
      exact ⟨y, hy, Or.inr hf⟩

-- Conversely, every valid augmentation must repair each original obligation
-- with an edge of the corresponding color type.
theorem repair_necessary (E F : Rel V) (I : Set V)
    (dom : Dominating (UnionRel E F) I)
    (tot : TotalComplement (UnionRel E F) I) :
    (∀ v, Undominated E I v → ∃ u, I u ∧ F v u) ∧
    (∀ v, Defect E I v → ∃ u, ¬ I u ∧ F v u) := by
  constructor
  · intro v hD
    obtain ⟨u, hu, he⟩ := dom v hD.1
    rcases he with he | hf
    · exact False.elim (hD.2 u hu he)
    · exact ⟨u, hu, hf⟩
  · intro v hB
    obtain ⟨u, hu, he⟩ := tot v
    rcases he with he | hf
    · exact False.elim (hu (hB.2 u he))
    · exact ⟨u, hu, hf⟩

-- Removing vertices from an independent set does not create defects.
-- The surviving defects are exactly those with no removed neighbor.
theorem thin_defect_iff (E : Rel V) (I R : Set V)
    (ind : Independent E I) (noIso : ∀ x, ∃ y, E x y) (v : V) :
    Defect E (Thin I R) v ↔
      Defect E I v ∧ ∀ u, E v u → ¬ R u := by
  constructor
  · intro h
    have hv : ¬ I v := by
      intro hi
      obtain ⟨u, he⟩ := noIso v
      exact ind v u hi (h.2 u he).1 he
    exact ⟨⟨hv, fun u he => (h.2 u he).1⟩, fun u he => (h.2 u he).2⟩
  · intro h
    exact ⟨fun hv => h.1.1 hv.1, fun u he => ⟨h.1.2 u he, h.2 u he⟩⟩

-- The new undominated set is exactly removed blue vertices plus the
-- old red vertices all of whose original blue neighbors were removed.
theorem thin_undominated_iff (E : Rel V) (I R : Set V)
    (ind : Independent E I) (v : V) :
    Undominated E (Thin I R) v ↔
      (I v ∧ R v) ∨ (¬ I v ∧ ∀ u, I u → E v u → R u) := by
  classical
  constructor
  · intro h
    by_cases hv : I v
    · left
      refine ⟨hv, ?_⟩
      by_cases hr : R v
      · exact hr
      · exact False.elim (h.1 ⟨hv, hr⟩)
    · right
      refine ⟨hv, ?_⟩
      intro u hu he
      by_cases hr : R u
      · exact hr
      · exact False.elim (h.2 u ⟨hu, hr⟩ he)
  · intro h
    rcases h with ⟨hv, hr⟩ | ⟨hv, hall⟩
    · exact ⟨fun h => h.2 hr, fun u hu he => ind v u hv hu.1 he⟩
    · exact ⟨fun h => hv h.1, fun u hu he => hu.2 (hall u hu.1 he)⟩

-- If all vertices have two distinct neighbors, a singleton is never
-- the full neighborhood of a vertex; restoring it to an empty blue set
-- cannot introduce red defects.
theorem singleton_no_defect (E : Rel V) (x : V)
    (twoNbr : ∀ v, ∃ a b, a ≠ b ∧ E v a ∧ E v b) :
    ∀ v, ¬ Defect E (fun y => y = x) v := by
  intro v h
  obtain ⟨a, b, hab, ha, hb⟩ := twoNbr v
  exact hab ((h.2 a ha).trans (h.2 b hb).symm)

-- A finite arithmetic form of the fixed-I exact edge budget.
theorem exact_budget (d b cross red : Nat) (hc : d ≤ cross) (hr : b ≤ 2*red) :
    d + (b+1)/2 ≤ cross + red := by omega

-- The source's rounding-critical cases.
theorem nearly_balanced (n k i b w : Nat)
    (total : n = i+b+w) (small : n ≤ 4*k+3)
    (many : b ≥ 2*k+1) (maximalSize : b ≤ i) (notOne : w ≠ 1) :
    w=0 ∧ b=2*k+1 ∧ i ≤ 2*k+2 := by omega

theorem protected_pair_rounding (n k b1 b2 : Nat)
    (sum : b1+b2+2 ≤ n) (short : n ≤ 4*k+3) :
    (b1+1)/2 ≤ k ∨ (b2+1)/2 ≤ k := by omega

-- For a fixed list of rational thinning probabilities with denominator 1000,
-- this is the integer form of p^d+(1-p)^d/2 ≤ p.
def scalarOK (d k : Nat) : Bool :=
  decide (2*k^d + (1000-k)^d ≤ 2*k*1000^(d-1))

-- Concrete all-graph estimates using exact rational probabilities.
-- The exact value is tested below; no floating-point estimate is used.
theorem d20_bound : scalarOK 20 85 = true := by decide

theorem d50_bound : scalarOK 50 47 = true := by decide

theorem d100_bound : scalarOK 100 29 = true := by decide

theorem d7_scalar : scalarOK 7 155 = true := by decide

theorem d7_rounding (n : Nat) (hn : 14 ≤ n) (h17 : n ≠ 17) (h23 : n ≠ 23) :
    (155*n+500)/1000 ≤ n/6 := by omega

-- The only two exceptional orders in the rational seven-degree bound.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem d7_small17 : ∀ i b : Fin 18,
    7 ≤ i.val → i.val ≤ 10 → b.val ≤ i.val → i.val+b.val ≤ 17 →
    5 ≤ b.val →
    2*(17-i.val-b.val)+i.val*(b.val+1-4) < 7*b.val := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem d7_small23 : ∀ i b : Fin 24,
    7 ≤ i.val → i.val ≤ 16 → b.val ≤ i.val → i.val+b.val ≤ 23 →
    7 ≤ b.val →
    2*(23-i.val-b.val)+i.val*(b.val+1-6) < 7*b.val := by decide

#print axioms d7_scalar
#print axioms d7_rounding
#print axioms d7_small17
#print axioms d7_small23

#print axioms obligations_disjoint
#print axioms repair_suffices
#print axioms repair_necessary
#print axioms thin_defect_iff
#print axioms thin_undominated_iff
#print axioms singleton_no_defect
#print axioms exact_budget
#print axioms nearly_balanced
#print axioms protected_pair_rounding
#print axioms d20_bound
#print axioms d50_bound
#print axioms d100_bound
end TI80
