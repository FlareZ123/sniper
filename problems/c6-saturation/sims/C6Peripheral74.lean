import Std

namespace C6Peripheral74

-- All quantities are integer-valued nonnegative counts, except the defect.
-- t = extra ports, U = uncharged ports, r = connector rank.
theorem chargeIdentity (b k p r q : Int)
    (h : q = 2 * (k - 1) - b + 3*r - p) :
    q = (k-b) + (k-p) + 3*r - 2 := by omega

theorem cyclicBudget (f R Q q r t U : Int)
    (hf : 1 <= f ∧ f <= 2) (hR : 0 <= R) (hQ : q <= Q)
    (hneg : R + Q <= f) (hr : 1 <= r) (ht : 0 <= t) (hU : 0 <= U)
    (heq : q = t + U + 3*r - 2) :
    r = 1 ∧ ((q = 1 ∧ t = 0 ∧ U = 0 ∧ R <= 1) ∨
             (q = 2 ∧ f = 2 ∧ R = 0 ∧ t+U = 1)) := by omega

theorem zeroStar (s k p q : Int) (hs : 2 <= s) (hk : 1 <= k)
    (hp : 0 <= p ∧ p <= 1) (heq : q = s+2*k-3-p) (hq : q = 0) :
    s = 2 ∧ k = 1 ∧ p = 1 := by omega

theorem zeroSingleton (k p q : Int) (hk : 2 <= k) (hp : 0 <= p ∧ p <= 2)
    (hdeg : k = 2 → p = 0) (heq : q = 2*k-3-p) : 1 <= q := by omega

theorem zeroPair (k p q : Int) (hk : 2 <= k) (hp : 0 <= p ∧ p <= 2)
    ( _hdeg : k = 2 → p = 0) (hdeg3 : k = 3 → p <= 1)
    (heq : q = 2*k-4-p) (hz : q = 0) : k = 2 ∧ p = 0 := by omega

theorem incidenceNoLeaves (f R Q q b k : Int)
    (hf : f = 2) (hR : 1 <= R) (hQ : 0 <= q ∧ q <= Q)
    (hneg : R+Q <= f) (hb : 1 <= b) (hk : b <= k)
    (h : q = 2*(k-1)-b) :
    (q=0 ∧ b=2 ∧ k=2) ∨ (q=1 ∧ R=1 ∧ ((b=1 ∧ k=2) ∨ (b=3 ∧ k=3))) := by omega

-- The literal undirected finite graph model. Seen contains every earlier vertex;
-- thus PathFrom is exactly a walk of k edges with no repeated vertices.
-- No untrusted search result is an axiom.
def adjacent (edges : List (Nat × Nat)) (u v : Nat) : Bool :=
  edges.any fun e => (e.1 == u && e.2 == v) || (e.1 == v && e.2 == u)

def findPath (edges : List (Nat × Nat)) (n target : Nat) : Nat → Nat → List Nat → Bool
  | 0, u, _ => u == target
  | k+1, u, seen => (List.range n).any fun v =>
      !seen.contains v && adjacent edges u v && findPath edges n target k v (v::seen)

def PathFrom (edges : List (Nat × Nat)) (n target : Nat) : Nat → Nat → List Nat → Prop
  | 0, u, _ => u = target
  | k+1, u, seen => ∃ v : Nat, v < n ∧ v ∉ seen ∧ adjacent edges u v = true ∧
       PathFrom edges n target k v (v::seen)

theorem findPath_iff (edges : List (Nat × Nat)) (n target k u : Nat) (seen : List Nat) :
    findPath edges n target k u seen = true ↔ PathFrom edges n target k u seen := by
  induction k generalizing u seen with
  | zero => simp [findPath, PathFrom]
  | succ k ih =>
    simp [findPath, PathFrom, List.any_eq_true, Bool.and_eq_true, ih, and_assoc]

-- Hub x=0, y=1, two pure four-ears, one representative three-path.
def outside : List (Nat × Nat) :=
  [(0,1),(0,2),(2,3),(3,4),(4,1),(0,5),(5,6),(6,7),(7,1),(0,8),(8,9),(9,1)]
-- C1=10,C2=11,B1=12,B2=13,a=14,b=15; both ports X.
def cyclicCore : List (Nat × Nat) := outside ++
  [(10,11),(11,13),(13,12),(12,10),(12,14),(13,15),(14,0),(15,0),(14,16)]
def bareBoth : List (Nat × Nat) := cyclicCore ++ [(15,17)]
def tailOne : List (Nat × Nat) := bareBoth ++ [(10,18),(18,19),(19,1)]
def tailTwo : List (Nat × Nat) := tailOne ++ [(18,20),(20,21),(21,1),(19,22)]

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem missing_bare : ¬ PathFrom bareBoth 18 14 5 11 [11] := by
  rw [← findPath_iff]
  decide

theorem missing_cycle : ¬ PathFrom cyclicCore 17 14 5 11 [11] := by
  rw [← findPath_iff]
  decide

theorem missing_tail_one : ¬ PathFrom tailOne 20 14 5 11 [11] := by
  rw [← findPath_iff]
  decide

theorem missing_tail_two : ¬ PathFrom tailTwo 23 14 5 11 [11] := by
  rw [← findPath_iff]
  decide

-- A five-path may leave a bipartite exterior component through its hub.
-- P is the path z-b-m-a-leaf with an alternative leaf-support edge a-x,
-- mark m also adjacent x. z and a have opposite P-parity, yet the
-- required five-path z-b-m-x-a-leaf exists. This models the omitted case,
-- not a claimed saturated counterexample.
def parityExample : List (Nat × Nat) := [(0,1),(1,2),(2,3),(3,4),(2,5),(5,3)]
theorem hub_path_exists : PathFrom parityExample 6 4 5 0 [0] := by
  rw [← findPath_iff]
  decide

#print axioms chargeIdentity
#print axioms cyclicBudget
#print axioms zeroStar
#print axioms zeroSingleton
#print axioms zeroPair
#print axioms incidenceNoLeaves
#print axioms findPath_iff
#print axioms missing_bare
#print axioms missing_cycle
#print axioms missing_tail_one
#print axioms missing_tail_two
#print axioms hub_path_exists

end C6Peripheral74
