import Std

/-! Finite combinatorial cores for the sparse-scale three-connected reduction.
The graph-theoretic identification of the incidence flags, augmenting-path
maximality, Menger linkages, regularity and asymptotic counts are analytic. -/
namespace CactusPorts46

structure Incidence where
  a0 : Bool
  a1 : Bool
  b0 : Bool
  b1 : Bool

def bit (b : Bool) : Nat := if b then 1 else 0

def Incidence.weight (i : Incidence) : Nat :=
  bit i.a0 + bit i.a1 + bit i.b0 + bit i.b1

/-- For two unmatched vertices and a matched edge, the lack of either
three-edge augmenting path bounds the sum of their four incidences by 2. -/
theorem edge_incidence_cap (i : Incidence)
    (h0 : !(i.a0 && i.b1) = true)
    (h1 : !(i.a1 && i.b0) = true) : i.weight ≤ 2 := by
  rcases i with ⟨a0,a1,b0,b1⟩
  cases a0 <;> cases a1 <;> cases b0 <;> cases b1 <;>
    simp_all [Incidence.weight, bit]

/-- Sum over actual distinct matched edges, represented by a finite list
of incidence records. Unmatched vertices have no other neighbors. -/
theorem matching_incidence_cap (is : List Incidence)
    (h : ∀ i ∈ is, !(i.a0 && i.b1) = true ∧ !(i.a1 && i.b0) = true) :
    (is.map Incidence.weight).sum ≤ 2*is.length := by
  induction is with
  | nil => simp
  | cons i is ih =>
    have hi := h i (by simp)
    have hcap := edge_incidence_cap i hi.1 hi.2
    have ht := ih (fun j hj => h j (by simp [hj]))
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

/-- A maximum matching either leaves at most one vertex unmatched or
its size is at least the minimum degree, via the two-vertex incidence sum. -/
theorem matching_coverage (s d h : Nat) (hs : 2*h ≤ s)
    (hi : 2*h+2 ≤ s → 2*d ≤ 2*h) : min (s-1) (2*d) ≤ 2*h := by
  by_cases hh : 2*h+2 ≤ s
  · exact Nat.le_trans (Nat.min_le_right _ _) (hi hh)
  · exact Nat.le_trans (Nat.min_le_left _ _) (by omega)

/-- Additive numerator and denominator of the two-density at a two-cut.
Both child two-densities cannot be strictly below the parent. The ratio
inequalities are cleared by positive denominators. -/
theorem separator_ratio (a b x y p q : Nat)
    (ha : x*q < a*p) (hb : y*q < b*p)
    (ht : p = x+y) (hd : q = a+b) : False := by
  have h : (x+y)*q < (a+b)*p := by
    simp only [Nat.add_mul]
    omega
  rw [← ht, ← hd, Nat.mul_comm p q] at h
  exact (Nat.lt_irrefl _ h)

/-- Two families of paths concatenate through one unique apex.
The two lists are recovered literally using the first occurrence of it. -/
theorem apex_split [DecidableEq V] (v : V) (a b : List V) (hv : v ∉ a) :
    (a ++ v :: b).take ((a ++ v :: b).idxOf v) = a ∧
    (a ++ v :: b).drop ((a ++ v :: b).idxOf v + 1) = b := by
  have hi : (a ++ v :: b).idxOf v = a.length := by
    rw [List.idxOf_append, ite_eq_right hv]
    simp
  simp [hi, List.drop_append]

theorem apex_injective [DecidableEq V] (v : V) (a b a' b' : List V)
    (ha : v ∉ a) (ha' : v ∉ a') (heq : a ++ v :: b = a' ++ v :: b') :
    a = a' ∧ b = b' := by
  have h := apex_split v a b ha
  rw [heq] at h
  have h' := apex_split v a' b' ha'
  exact ⟨h.1.symm.trans h'.1, h.2.symm.trans h'.2⟩

/-- Joining disjoint simple paths by a vertex not in either path preserves
vertex distinctness. Graph adjacency follows from the apex edges. -/
theorem apex_nodup (v : V) (a b : List V) (ha : a.Nodup) (hb : b.Nodup)
    (hva : v ∉ a) (hvb : v ∉ b) (hdis : ∀ x ∈ a, x ∉ b) :
    (a ++ v :: b).Nodup := by
  rw [List.nodup_append]
  refine ⟨ha, List.nodup_cons.mpr ⟨hvb,hb⟩, ?_⟩
  intro x hx
  intro y hy heq
  subst y
  rcases List.mem_cons.mp hy with hv | hv
  · exact hva (hv ▸ hx)
  · exact hdis x hx hv

#print axioms edge_incidence_cap
#print axioms matching_incidence_cap
#print axioms matching_coverage
#print axioms separator_ratio
#print axioms apex_split
#print axioms apex_injective
#print axioms apex_nodup
end CactusPorts46
