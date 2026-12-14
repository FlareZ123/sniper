import Std

namespace MaxCutFIDOM80

-- A finite graph is not needed for the deterministic closure argument.
-- `eligible` says that a vertex has no selected neighbor in the other side.
def Independent {V : Type} (adj : V → V → Prop) (s : V → Prop) : Prop :=
  ∀ u v, s u → s v → ¬ adj u v

def Dominating {V : Type} (adj : V → V → Prop) (s : V → Prop) : Prop :=
  ∀ v, s v ∨ ∃ u, s u ∧ adj u v

def Eligible {V : Type} (adj : V → V → Prop) (s : V → Prop) (v : V) : Prop :=
  ∀ u, s u → ¬ adj u v

-- The two sides are A and its complement. X contains the initial seed set S.
-- Y is an independent dominating set within the seed-eligible passive side;
-- X is an independent dominating set within the Y-eligible active side.
theorem closure {V : Type} (adj : V → V → Prop) (A S X Y : V → Prop)
    (sym : ∀ u v, adj u v → adj v u)
    (_sa : ∀ v, S v → A v)
    (_xa : ∀ v, X v → A v)
    (_yb : ∀ v, Y v → ¬ A v)
    (sx : ∀ v, S v → X v)
    (yi : Independent adj Y) (xi : Independent adj X)
    (xe : ∀ v, X v → Eligible adj Y v)
    (yd : ∀ v, ¬ A v → Eligible adj S v → Y v ∨ ∃ u, Y u ∧ adj u v)
    (xd : ∀ v, A v → Eligible adj Y v → X v ∨ ∃ u, X u ∧ adj u v) :
    Independent adj (fun v => X v ∨ Y v) ∧ Dominating adj (fun v => X v ∨ Y v) := by
  classical
  constructor
  · intro u v hu hv h
    rcases hu with hu | hu <;> rcases hv with hv | hv
    · exact xi u v hu hv h
    · exact xe u hu v hv (sym u v h)
    · exact xe v hv u hu h
    · exact yi u v hu hv h
  · intro v
    by_cases av : A v
    · by_cases ev : Eligible adj Y v
      · rcases xd v av ev with h | ⟨u, hu, huv⟩
        · exact Or.inl (Or.inl h)
        · exact Or.inr ⟨u, Or.inl hu, huv⟩
      · right
        apply Classical.byContradiction
        intro hn
        apply ev
        intro u hu huv
        exact hn ⟨u, Or.inr hu, huv⟩
    · by_cases ev : Eligible adj S v
      · rcases yd v av ev with h | ⟨u, hu, huv⟩
        · exact Or.inl (Or.inr h)
        · exact Or.inr ⟨u, Or.inr hu, huv⟩
      · right
        apply Classical.byContradiction
        intro hn
        apply ev
        intro u hu huv
        exact hn ⟨u, Or.inl (sx u hu), huv⟩

-- Integral version of the rational allocation lemma (use a common denominator).
-- Both-endpoint availability mass j can be split among capacities c0,c1.
theorem capacity (c0 c1 j : Nat) (h : j ≤ c0+c1) :
    ∃ a b : Nat, a+b=j ∧ a≤c0 ∧ b≤c1 := by
  refine ⟨min c0 j, j-min c0 j, ?_, ?_, ?_⟩
  · omega
  · exact Nat.min_le_left ..
  · omega

-- Exact score certificate; the local census itself is executed by C++.
def sden : Nat := 8000000000000000000000000000000
def pden : Nat := 16000000000000000000000000000000000

def singleMax : List Nat := [6397717529600000000000000000000,
  6399948989240000000000000000000, 6188900104239171380000000000000,
  5740315675579774843505000000000]

def pairMax : List (Nat × Nat × Nat) := [
  (12697346091210560000000000000000000, 12697346091210560000000000000000000,
    25421611094047959712000000000000000),
  (12529762126118560000000000000000000, 12797898464295644800000000000000000,
    25375030933251040000000000000000000),
  (12676865817411040000000000000000000, 12676865817411040000000000000000000,
    25178155655952806080000000000000000)]

theorem single_bounds : singleMax.all (fun a => decide (5*a ≤ 4*sden)) = true := by decide

theorem pair_bounds : pairMax.all (fun (a,b,c) =>
    decide (5*a ≤ 4*pden ∧ 5*b ≤ 4*pden ∧ 5*c ≤ 8*pden)) = true := by decide

theorem seed_weights : (301 : Nat) ≤ 1000 ∧ 2*310 ≤ 1000 ∧ 1000-2*310=380 := by decide

theorem single_flip (d : Int) (h : 2*d-3 ≤ 0) : d ≤ 1 := by omega

theorem triple_flip : (-(1+1+1)+2*2 : Int) > 0 := by decide

-- For a square cluster with at most four ports, internal non-square
-- chords consume two ports each, so an optimal bipartition orientation
-- contributes at most two uncut edges, counting the chords pessimistically.
theorem orient_cost (ports chords exterior lost : Nat) (hp : ports ≤ 4)
    (he : exterior+2*chords=ports) (hl : 2*lost≤exterior) : lost+chords≤2 := by omega

#print axioms closure
#print axioms capacity
#print axioms single_bounds
#print axioms pair_bounds
#print axioms seed_weights
#print axioms single_flip
#print axioms triple_flip
#print axioms orient_cost
end MaxCutFIDOM80
