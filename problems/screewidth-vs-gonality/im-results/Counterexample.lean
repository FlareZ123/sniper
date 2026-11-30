import Std

namespace Counterexample
abbrev V := Fin 9
-- Blocks {2*i,2*i+1}, i=0,1,2,3. Vertex 8 is the common center.
def sameBlock (u v : V) : Bool := u.val < 8 && v.val < 8 && u.val / 2 == v.val / 2
def donor (u : V) : Bool := u.val < 8 && u.val % 2 == 0
def receiver (u : V) : Bool := u.val < 8 && u.val % 2 == 1
def mult (u v : V) : Nat :=
  if u == v then 0 else
  if sameBlock u v then 6 else
  if donor u && donor v then 1 else
  if (u.val == 8 && receiver v) || (v.val == 8 && receiver u) then 1 else 0

def D (v : V) : Int := if donor v || v.val == 8 then 1 else 0
def S (i : Fin 4) (v : V) : Bool := !(v.val < 8 && v.val / 2 == i.val)
def fired (i : Fin 4) (v : V) : Int :=
  D v - (List.ofFn fun u : V =>
    (mult v u : Int) * ((if S i v then 1 else 0) - (if S i u then 1 else 0))).sum

def deg (d : V → Int) : Int := (List.ofFn d).sum

theorem symmetric : ∀ u v : V, mult u v = mult v u := by decide
theorem loopless : ∀ v : V, mult v v = 0 := by decide
theorem effective_initial : ∀ v : V, 0 ≤ D v := by decide
theorem degree_five : deg D = 5 := by decide
theorem effective_firings : ∀ i : Fin 4, ∀ v : V, 0 ≤ fired i v := by decide
theorem degrees_preserved : ∀ i : Fin 4, deg (fired i) = 5 := by decide
theorem rank_one_certificate : ∀ v : V, D v > 0 ∨ ∃ i : Fin 4, fired i v > 0 := by decide

def cutBlocks (p : Fin 5) (q : Fin 2) : Nat :=
  p.val * (4-p.val) + p.val * (1-q.val) + (4-p.val)*q.val

theorem balanced_cut_six : ∀ p : Fin 5, ∀ q : Fin 2, p.val = 2 → cutBlocks p q = 6 := by decide
theorem low_nontrivial_cut_is_singleton : ∀ p : Fin 5, ∀ q : Fin 2,
  p.val+q.val > 0 → p.val+q.val < 5 → cutBlocks p q ≤ 4 →
  p.val+q.val = 1 ∨ p.val+q.val = 4 := by decide

def widthLower (a : Fin 3) : Nat := 2*a.val + (4-a.val)*(3-a.val)/2 + 1
theorem centroid_six : ∀ a : Fin 3, 6 ≤ widthLower a := by decide

#print axioms degree_five
#print axioms rank_one_certificate
#print axioms balanced_cut_six
#print axioms low_nontrivial_cut_is_singleton
#print axioms centroid_six
end Counterexample
