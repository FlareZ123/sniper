import Std

namespace CyclePrefix35

variable {Q : Type}

set_option linter.unusedSectionVars false

/-- R b u says that predecessor u is reachable with current color b. -/
def Blocked (R : Q → Q → Prop) (g : Q → Q) (b : Q) : Prop :=
  ∀ u, R b u → g u = b

/-- A single guess on a fixed observation cannot block two colors
    with a shared reachable predecessor. -/
theorem blocked_disjoint {R : Q → Q → Prop} {g : Q → Q} {b d : Q}
    (hne : b ≠ d) (hb : Blocked R g b) (hd : Blocked R g d) :
    ∀ u, ¬ (R b u ∧ R d u) := by
  intro u h
  exact hne ((hb u h.1).symm.trans (hd u h.2))

/-- The transition of a proper path is precisely existential extension. -/
def Step (R : Q → Q → Prop) (f : Q → Q → Q) (c b : Q) : Prop :=
  b ≠ c ∧ ∃ u, R b u ∧ f u c ≠ b

theorem step_blocked_iff {R : Q → Q → Prop} {f : Q → Q → Q} {b c : Q}
    (hbc : b ≠ c) : ¬ Step R f c b ↔ Blocked R (fun u => f u c) b := by
  constructor
  · intro hn u hu
    classical
    by_cases h : f u c = b
    · exact h
    · exact False.elim (hn ⟨hbc, u, hu, h⟩)
  · intro hb hs
    obtain ⟨_, u, hu, hn⟩ := hs
    exact hn (hb u hu)

/-- Prefix reachability is monotone in the incoming relation. -/
theorem step_mono {R S : Q → Q → Prop} {f : Q → Q → Q}
    (h : ∀ b u, R b u → S b u) :
    ∀ c b, Step R f c b → Step S f c b := by
  intro c b hs
  obtain ⟨hbc, u, hu, hf⟩ := hs
  exact ⟨hbc, u, h b u hu, hf⟩

/-- A terminal rule cannot cover two colors that share a predecessor. -/
theorem terminal_overlap_loses {R : Q → Q → Prop} {g : Q → Q}
    {b d u : Q} (hne : b ≠ d) (hb : R b u) (hd : R d u) :
    (R b u ∧ g u ≠ b) ∨ (R d u ∧ g u ≠ d) := by
  classical
  by_cases he : g u = b
  · right
    exact ⟨hd, fun h => hne (he.symm.trans h)⟩
  · exact Or.inl ⟨hb, he⟩

/-- A family of pairwise disjoint blocked sets can be realized by a
    single guess, with arbitrary default on unused predecessor colors. -/
theorem realize_blocking {R : Q → Q → Prop} {B : Q → Prop} (fallback : Q)
    (hd : ∀ b d, B b → B d → b ≠ d → ∀ u, ¬ (R b u ∧ R d u)) :
    ∃ g : Q → Q, ∀ b, B b → Blocked R g b := by
  classical
  let g : Q → Q := fun u => if h : ∃ b, B b ∧ R b u then Classical.choose h else fallback
  refine ⟨g, ?_⟩
  intro b hb u hu
  have hx : ∃ d, B d ∧ R d u := ⟨b, hb, hu⟩
  have hs := Classical.choose_spec hx
  have he : Classical.choose hx = b := by
    by_cases he : Classical.choose hx = b
    · exact he
    · exact False.elim (hd (Classical.choose hx) b hs.1 hb he u ⟨hs.2, hu⟩)
  simp [g, hx, he]

/-- Arithmetic in the six-color density proof: p <= r, p+r <= 2.
    t is the initial uniform lower bound 4-p on A minus the current
    color and one guess, i.e. 3-p. -/
theorem six_palette_cases : ∀ p r : Fin 3,
    p.val ≤ r.val → p.val + r.val ≤ 2 →
    (3-p.val) * (6-(3-p.val)) > 6 ∧
    (3-p.val) * (5-r.val) > 6 := by decide

/-- Five-color, p=0,r<=1 and any other edge with p+r<=1. -/
theorem five_easy_cases : ∀ p r : Fin 3,
    p.val ≤ r.val → p.val + r.val ≤ 1 →
    (2-p.val) * (5-(2-p.val)) > 5 ∧
    (2-p.val) * (4-r.val) > 5 := by decide

#print axioms blocked_disjoint
#print axioms step_blocked_iff
#print axioms step_mono
#print axioms terminal_overlap_loses
#print axioms realize_blocking
#print axioms six_palette_cases
#print axioms five_easy_cases
end CyclePrefix35
