import Std

namespace C6SpineCertificate74

def neighbors (G : List (List Nat)) (u : Nat) : List Nat := (G[u]?).getD []

def addFeature (label : List Nat) (v : Nat) (seen : List Nat) : List Nat :=
  match (label[v]?).getD 0 with
  | 0 => seen
  | f+1 => f::seen

def conflicting (C : List (List Nat)) (features : List Nat) : Bool :=
  features.any fun f => (neighbors C f).any fun g => features.contains g

def hasOption (options : List (List Nat)) (features : List Nat) : Bool :=
  options.any fun o => o.all fun f => features.contains f

-- All simple paths of exactly k edges from u to target are covered:
-- either their ray features are contradictory or contain an allowed option.
def covers (G : List (List Nat)) (label : List Nat) (C options : List (List Nat))
    (target : Nat) : Nat → Nat → List Nat → List Nat → Bool
  | 0, u, _, fs => u != target || conflicting C fs || hasOption options fs
  | k+1, u, seen, fs => (neighbors G u).all fun v =>
    seen.contains v || covers G label C options target k v (v::seen) (addFeature label v fs)

-- Semantic path predicate, including the precise list of encountered features.
def PathFeatures (G : List (List Nat)) (label : List Nat) (target : Nat) :
    Nat → Nat → List Nat → List Nat → List Nat → Prop
  | 0, u, _, fs, final => u = target ∧ final = fs
  | k+1, u, seen, fs, final => ∃ v, v ∈ neighbors G u ∧ v ∉ seen ∧
      PathFeatures G label target k v (v::seen) (addFeature label v fs) final

theorem covers_sound (G : List (List Nat)) (label : List Nat) (C options : List (List Nat))
    (target k u : Nat) (seen fs final : List Nat)
    (h : covers G label C options target k u seen fs = true)
    (hp : PathFeatures G label target k u seen fs final)
    (hc : conflicting C final = false) : hasOption options final = true := by
  induction k generalizing u seen fs with
  | zero =>
    simp only [PathFeatures] at hp
    obtain ⟨rfl,rfl⟩ := hp
    simpa [covers, hc] using h
  | succ k ih =>
    obtain ⟨v,hv,hn,hp⟩ := hp
    simp only [covers, List.all_eq_true] at h
    have hh := h v hv
    simp [hn] at hh
    exact ih v (v::seen) (addFeature label v fs) hh hp

structure PathCase where
  G : List (List Nat)
  label : List Nat
  conflict : List (List Nat)
  u : Nat
  v : Nat
  options : List (List Nat)

def checkCase (c : PathCase) : Bool :=
  decide (c.u < c.G.length ∧ c.v < c.G.length ∧ c.u ≠ c.v) &&
  !(neighbors c.G c.u).contains c.v &&
  covers c.G c.label c.conflict c.options c.v 5 c.u [c.u] (addFeature c.label c.u [])

theorem checkCase_sound (c : PathCase) (h : checkCase c = true) (fs : List Nat)
    (hp : PathFeatures c.G c.label c.v 5 c.u [c.u] (addFeature c.label c.u []) fs)
    (hc : conflicting c.conflict fs = false) :
    ∃ o ∈ c.options, ∀ f ∈ o, f ∈ fs := by
  have hh : covers c.G c.label c.conflict c.options c.v 5 c.u [c.u]
      (addFeature c.label c.u []) = true := by
    simp only [checkCase, Bool.and_eq_true] at h
    exact h.2
  have hs := covers_sound c.G c.label c.conflict c.options c.v 5 c.u [c.u]
    (addFeature c.label c.u []) fs hh hp hc
  simpa [hasOption, List.any_eq_true, List.all_eq_true] using hs

theorem missing_of_checked_empty (c : PathCase) (h : checkCase c = true)
    (ho : c.options = []) : ¬ ∃ fs,
      PathFeatures c.G c.label c.v 5 c.u [c.u] (addFeature c.label c.u []) fs ∧
      conflicting c.conflict fs = false := by
  rintro ⟨fs,hp,hc⟩
  obtain ⟨o,hm,_⟩ := checkCase_sound c h fs hp hc
  simp [ho] at hm

-- Role encoding: far=0, B=1, mark X=2, mark Y=3.
structure BoundCase where
  G : List (List Nat)
  role : List Nat

def roleAt (c : BoundCase) (v : Nat) : Nat := (c.role[v]?).getD 0

def lower (c : BoundCase) : Int :=
  let V := List.range c.G.length
  let A := V.filter fun v => 2 ≤ roleAt c v
  let B := V.filter fun v => roleAt c v == 1
  let F := V.filter fun v => roleAt c v == 0
  let low := B.filter fun v => (neighbors c.G v).length == 2
  let free := A.filter fun v => !(neighbors c.G v).any fun w => low.contains w
  let double := low.filter fun v => (neighbors c.G v).all fun w => 2 ≤ roleAt c w
  2*(A.length : Int)-B.length-F.length-free.length-double.length

def checkBound (c : BoundCase) : Bool := decide (0 ≤ lower c)

theorem checkBound_sound (c : BoundCase) (h : checkBound c = true) : 0 ≤ lower c := by
  simpa [checkBound] using h

-- Graph proof supplies these two inequalities: each necessary old-B upgrade
-- costs >=1 in a disjoint outside branch; blocked old mark leaves can be
-- charged to upgrades, with at most double-count on an old two-mark B.
theorem upgrade_arithmetic (rank a b f leaves free double upgrades inc d : Int)
    (hRank : 1 ≤ rank) (hLeaves : leaves ≤ free + double + upgrades)
    (hInc : upgrades ≤ inc)
    (hDefect : d = 3*rank-3+2*a-b-f-leaves+inc)
    (hBound : 0 ≤ 2*a-b-f-free-double) : 0 ≤ d := by omega

#print axioms covers_sound
#print axioms checkCase_sound
#print axioms missing_of_checked_empty
#print axioms checkBound_sound
#print axioms upgrade_arithmetic

end C6SpineCertificate74
