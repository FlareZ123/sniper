import Std
namespace Cap20Separated87
def lower (k s r : Int) : Int :=
  s * (9-s) - (8-k)*r + 2*r*max 0 (s-1-k)
theorem small_shore_bound :
    ∀ (i : Fin 3) (j : Fin 7) (r : Fin 2),
      8 ≤ lower (2+2*(i.val : Int)) (2+(j.val : Int)) (r.val : Int) := by
  decide
theorem small_shore_k6_strict :
    ∀ (j : Fin 6) (r : Fin 2),
      8 < lower 6 (2+(j.val : Int)) (r.val : Int) := by
  decide
theorem four_vertices_k6 :
    ∀ r : Fin 2, 18 ≤ lower 6 4 (r.val : Int) := by
  decide
def minSide (s : Nat) : Nat := min s (20-s)
def lowerCut (K : Nat) (balanced : Bool) (s : Nat) : Nat :=
  if minSide s < 2 then 0
  else if minSide s ≤ 8 then 8
  else if minSide s == 9 && balanced then K+2
  else K
def crossing (a c i : Nat) : Bool :=
  0 < i && i < a && i < c && a+c-i < 20
def cardinalityCertificate (K a c i : Nat) : Bool :=
  if crossing a c i then
    K+6 < max
      (lowerCut K (a==10) (a-i) + lowerCut K (a==10) (c-i))
      (lowerCut K (a==10) i + lowerCut K (a==10) (20-a-c+i))
  else true
theorem all_crossing_cardinalities :
    ∀ (k a c : Fin 2) (i : Fin 11),
      cardinalityCertificate (4+2*k.val) (9+a.val) (9+c.val) i.val = true := by
  decide
theorem component_contradiction (K p q : Nat)
    (hp : K ≤ p) (hq : 0 < q) (hs : p+q ≤ K) : False := by
  omega
theorem equal_large_subsets_cross (n s i : Nat)
    (hn : n ≤ 11) (hs : 9 ≤ s) (hi : i < s) (hu : 2*s-i ≤ n) :
    0 < i ∧ i < s ∧ 2*s-i < 20 := by
  omega
theorem ceilDiv_upper (a b : Int) (hb : 0 < b) :
    a ≤ (-((-a) / b))*b := by
  have h := Int.emod_nonneg (-a) (by omega : b ≠ 0)
  have he := Int.emod_add_ediv_mul (-a) b
  rw [Int.neg_mul]
  omega
#print axioms small_shore_bound
#print axioms small_shore_k6_strict
#print axioms four_vertices_k6
#print axioms all_crossing_cardinalities
#print axioms component_contradiction
#print axioms equal_large_subsets_cross
#print axioms ceilDiv_upper
end Cap20Separated87
