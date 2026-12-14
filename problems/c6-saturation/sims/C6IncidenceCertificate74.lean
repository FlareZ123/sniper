import Std

namespace C6IncidenceCertificate74

-- Semantic model: G is an adjacency list on vertices 0,...,G.length-1.
def neighbors (G : List (List Nat)) (u : Nat) : List Nat := (G[u]?).getD []
def Simple (G : List (List Nat)) : Prop :=
  ∀ u, u < G.length → ∀ v, v ∈ neighbors G u →
    v < G.length ∧ v ≠ u ∧ u ∈ neighbors G v

def simpleCheck (G : List (List Nat)) : Bool :=
  (List.range G.length).all fun u => (neighbors G u).all fun v =>
    decide (v < G.length ∧ v ≠ u) && (neighbors G v).contains u

theorem simpleCheck_iff (G : List (List Nat)) : simpleCheck G = true ↔ Simple G := by
  simp [simpleCheck, Simple, List.all_eq_true, Bool.and_eq_true, and_assoc]

def findPath (G : List (List Nat)) (target : Nat) : Nat → Nat → List Nat → Bool
  | 0, u, _ => u == target
  | k+1, u, seen => (neighbors G u).any fun v =>
      !seen.contains v && findPath G target k v (v::seen)

def PathFrom (G : List (List Nat)) (target : Nat) : Nat → Nat → List Nat → Prop
  | 0, u, _ => u = target
  | k+1, u, seen => ∃ v, v ∈ neighbors G u ∧ v ∉ seen ∧ PathFrom G target k v (v::seen)

theorem findPath_iff (G : List (List Nat)) (target k u : Nat) (seen : List Nat) :
    findPath G target k u seen = true ↔ PathFrom G target k u seen := by
  induction k generalizing u seen with
  | zero => simp [findPath, PathFrom]
  | succ k ih => simp [findPath, PathFrom, List.any_eq_true, Bool.and_eq_true, ih]

structure Case where
  G : List (List Nat)
  u : Nat
  v : Nat

def Bad (c : Case) : Prop :=
  Simple c.G ∧ c.u < c.G.length ∧ c.v < c.G.length ∧ c.u ≠ c.v ∧
  c.v ∉ neighbors c.G c.u ∧ ¬ PathFrom c.G c.v 5 c.u [c.u]

def check (c : Case) : Bool :=
  simpleCheck c.G && decide (c.u < c.G.length ∧ c.v < c.G.length ∧ c.u ≠ c.v) &&
  !(neighbors c.G c.u).contains c.v && !findPath c.G c.v 5 c.u [c.u]

theorem check_sound (c : Case) (h : check c = true) : Bad c := by
  have hh : Simple c.G ∧ c.u < c.G.length ∧ c.v < c.G.length ∧ c.u ≠ c.v ∧
      c.v ∉ neighbors c.G c.u ∧ findPath c.G c.v 5 c.u [c.u] = false := by
    simpa [check, Bool.and_eq_true, simpleCheck_iff, and_assoc] using h
  obtain ⟨hs, hu, hv, hne, hnon, hp⟩ := hh
  exact ⟨hs, hu, hv, hne, hnon, fun hpath => by
    have ht := (findPath_iff c.G c.v 5 c.u [c.u]).mpr hpath
    rw [hp] at ht
    contradiction⟩

theorem all_sound (cs : List Case) (h : cs.all check = true) (c : Case) (hc : c ∈ cs) : Bad c :=
  check_sound c ((List.all_eq_true.mp h) c hc)

-- Additional arithmetic used in the completeness proof (analytic graph bridge).
theorem portBound (b k p q t U : Int)
    (hp : 0<=p ∧ p<=4) (hq : 0<=q ∧ q<=1) (ht : 0<=t) ( _hU : 0<=U)
    (hb : b=k-t) (hk : k=p+U) (he : t+U=q+2) : b<=7 ∧ k<=7 := by omega

theorem oneHighUncharged (L h t U : Int)
    (hL : 2<=L) (hcount : L+h<=t+U) (hq : t+U=3) : h<=1 := by omega

theorem markedCostOne (m e p : Int) (hm : 2<=m)
    (he : m-1<=e) (hp : 0<=p ∧ p<=m) (hq : 2*e-p=1) :
    (m=2 ∧ e=1 ∧ p=1) ∨ (m=3 ∧ e=2 ∧ p=3) := by omega

theorem singletonCostOne (k p : Int) (hk : 2<=k) (hp : 0<=p ∧ p<=2)
    (hq : 2*(k-1)-1-p=1) : (k=2 ∧ p=0) ∨ (k=3 ∧ p=2) := by omega

theorem piecesBound (f R nf nr m : Int) (hf : f=2) (hr : R=1)
    (hnf : nf<=f) (hnr : nr<=R) (hm : m<=1+nf+nr) : m<=4 := by omega

theorem glueRank (e1 n1 e2 n2 s : Int) :
    (e1+e2)-(n1+n2-s)+1 = (e1-n1+1)+(e2-n2+1)+s-1 := by omega

#print axioms simpleCheck_iff
#print axioms findPath_iff
#print axioms check_sound
#print axioms all_sound
#print axioms portBound
#print axioms oneHighUncharged
#print axioms markedCostOne
#print axioms singletonCostOne
#print axioms piecesBound
#print axioms glueRank

end C6IncidenceCertificate74
