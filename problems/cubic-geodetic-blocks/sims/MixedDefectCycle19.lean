import Std

namespace MixedDefectCycle19

/-- Reachability avoiding a forbidden vertex set, with actual edge steps. -/
inductive Reach {V : Type} (adj : V → V → Prop) (bad : V → Prop) : V → V → Prop
  | refl (a : V) (ha : ¬ bad a) : Reach adj bad a a
  | step {a b c : V} : Reach adj bad a b → adj b c → ¬ bad c → Reach adj bad a c

/-- A boundary set separates the interior, not just immediate neighbors. -/
theorem boundaryBlocks {V : Type} {adj : V → V → Prop} {cell bad : V → Prop}
    (boundary : ∀ a b, cell a → ¬ cell b → adj a b → bad a)
    {a b : V} (ha : cell a) (_hgood : ¬ bad a)
    (path : Reach adj bad a b) : cell b ∧ ¬ bad b := by
  induction path with
  | refl h => exact ⟨ha, h⟩
  | @step b c p hb hc ih =>
    refine ⟨?_, hc⟩
    by_cases hn : cell c
    · exact hn
    · exact False.elim (ih.2 (boundary b c ih.1 hn hb))

/-- If all outward edges meet two specified vertices, an interior-to-exterior
    path avoiding both is impossible. -/
theorem twoRootCut {V : Type} {adj : V → V → Prop} {cell : V → Prop}
    {r s a b : V} (ha : cell a) (hb : ¬ cell b)
    (ar : a ≠ r) (as_ : a ≠ s)
    (boundary : ∀ x y, cell x → ¬ cell y → adj x y → x = r ∨ x = s)
    (connectedAfterDelete : Reach adj (fun x => x = r ∨ x = s) a b) : False := by
  have h := boundaryBlocks boundary ha (by intro h; exact h.elim ar as_) connectedAfterDelete
  exact hb h.1

/-- Roots at a fixed congruence class modulo eight cannot be hit by both
    directions of a cycle from a nonroot within two steps. The modular
    wraparound is represented by adding a multiple of eight. -/
theorem oppositeDirections (i a b r k : Nat)
    (ha : 1 ≤ a ∧ a ≤ 2) (hb : 1 ≤ b ∧ b ≤ 2)
    (hback : b ≤ i + 8*k)
    (hf : (i+a)%8 = r%8)
    (hr : (i+8*k-b)%8 = r%8) : False := by omega

theorem cycle24Directions (i a b r : Nat)
    (hi : i < 24) (ha : 1 ≤ a ∧ a ≤ 2) (hb : 1 ≤ b ∧ b ≤ 2)
    (hf : ((i+a)%24)%8 = r%8)
    (hr : ((i+24-b)%24)%8 = r%8) : False := by omega

/-- Exact ordinary-degree and triangle-incidence congruence. -/
theorem edgeCongruence (o t q u v : Nat)
    (ho : 3*o = 2*q+v) (ht : 3*t = 2*u+v) : q%3 = u%3 := by omega

theorem lowBudgetForcesSix (q j : Nat)
    (hcount : 4*j ≤ q) (hlower : 6 ≤ j) (heven : j%2 = 0)
    (hq : q < 32) : j = 6 := by omega

theorem centerTwoNeighbors (q j : Nat) (hcount : 6*j ≤ q) (hj : 6 ≤ j) : 36 ≤ q := by omega

/-- With a common-height ordinary root, a pure alternating cell has three
    distinct vertex phases: ordinary, near triangle port, far triangle port. -/
inductive Kind where | ordinary | nearPort | farPort deriving DecidableEq

def phase : Kind → Nat
  | .ordinary => 0
  | .nearPort => 1
  | .farPort => 2

def pureExternal : Kind → Kind → Prop
  | .ordinary, .nearPort | .ordinary, .farPort
  | .nearPort, .ordinary | .farPort, .ordinary => True
  | _, _ => False

theorem pureExternalNotHorizontal (k l : Kind) (d e t : Nat)
    (h : pureExternal k l) (hd : d%3 = (t + phase k)%3)
    (he : e%3 = (t + phase l)%3) : d ≠ e := by
  cases k <;> cases l <;> simp [pureExternal, phase] at h hd he <;> omega

/-- A finite nonempty region in which every vertex has an upward neighbor
    cannot exist. The supplied maximum is an actual member of the region. -/
theorem noMaximumWithSuccessor {V : Type} {cell : V → Prop} (d : V → Nat)
    (up : ∀ a, cell a → ∃ b, cell b ∧ d a < d b)
    (a : V) (ha : cell a) (maximal : ∀ b, cell b → d b ≤ d a) : False := by
  obtain ⟨b, hb, hlt⟩ := up a ha
  exact Nat.not_lt_of_ge (maximal b hb) hlt

/-- A metric budget for a shortest junction-to-port path through a root. -/
theorem rootWithinTwo (h dr pre suf : Nat)
    (hr : h ≤ dr+2) (hs : dr ≤ suf) (hp : pre+suf = h) : pre ≤ 2 := by omega

/-- A nonempty cycle-difference has an even number of edges. If its component
    cycles each have length >=5 and the total is <=6, there is exactly one
    length-six component. -/
theorem smallCycleDifference (m a b : Nat)
    (h : 2*m = a+b) (hm : 1 ≤ m ∧ m ≤ 3) (ha : 5 ≤ a)
    (hb : b = 0 ∨ 5 ≤ b) : a = 6 ∧ b = 0 ∧ m = 3 := by omega

#print axioms boundaryBlocks
#print axioms twoRootCut
#print axioms oppositeDirections
#print axioms cycle24Directions
#print axioms edgeCongruence
#print axioms lowBudgetForcesSix
#print axioms centerTwoNeighbors
#print axioms pureExternalNotHorizontal
#print axioms noMaximumWithSuccessor
#print axioms rootWithinTwo
#print axioms smallCycleDifference
end MixedDefectCycle19
