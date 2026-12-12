import Std

namespace RelativePacking103

/-! Deletion support, contraction and monotone repair certificates. Vertices
are arbitrary naturals; edges are finite lists. No hypothesis that a family is
an antichain is needed for the monotonicity arguments. -/
abbrev Edge := List Nat
abbrev Family := List Edge

def Subfam (A B : Family) : Prop := ∀ e, e ∈ A → e ∈ B

def Supported (e : Edge) (r : List Nat) : Prop := ∀ v, v ∈ e → v ∈ r

def Hits (c e : Edge) : Prop := ∃ v, v ∈ c ∧ v ∈ e

def Cover (c : Edge) (A : Family) : Prop := ∀ e, e ∈ A → Hits c e

def Disjoint (e f : Edge) : Prop := ∀ v, v ∈ e → v ∉ f

def Packing (F A : Family) : Prop := Subfam F A ∧ F.Pairwise Disjoint

theorem cover_restrict {W C : Family} {c : Edge} (h : Subfam W C)
    (hc : Cover c C) : Cover c W := by
  intro e he
  exact hc e (h e he)

theorem pack_extend {F A B : Family} (hp : Packing F A)
    (hab : Subfam A B) : Packing F B := by
  exact ⟨fun e he => hab e (hp.1 e he), hp.2⟩

-- If no packing of the required size exists even in the enlarged family,
-- it cannot exist in a completion contained in that family.
theorem relaxed_exclusion {C U : Family} {k : Nat} (h : Subfam C U)
    (hbad : ¬ ∃ F, F.length = k ∧ Packing F U) :
    ¬ ∃ F, F.length = k ∧ Packing F C := by
  rintro ⟨F, hk, hp⟩
  exact hbad ⟨F, hk, pack_extend hp h⟩

-- Disjunction for a branch: any valid completion not contained in the
-- relaxed nonpacking family uses a candidate in H.
theorem required_repair {C A H : Family} {k : Nat}
    (hcu : Subfam C (A ++ H)) (hp : ∃ F, F.length = k ∧ Packing F C)
    (hbad : ¬ ∃ F, F.length = k ∧ Packing F A) :
    ∃ e, e ∈ C ∧ e ∈ H := by
  apply Classical.byContradiction
  intro hn
  apply hbad
  rcases hp with ⟨F, hk, hf⟩
  refine ⟨F, hk, pack_extend hf ?_⟩
  intro e he
  rcases List.mem_append.mp (hcu e he) with h | h
  · exact h
  · exact False.elim (hn ⟨e, he, h⟩)

-- Deletion to R preserves any marked member already supported in R.
def deletion (C : Family) (r : Edge) : Family :=
  C.filter (fun e => e.all (fun v => r.contains v))

theorem deletion_mem {C : Family} {r e : Edge} :
    e ∈ deletion C r ↔ e ∈ C ∧ Supported e r := by
  simp [deletion, Supported, List.all_eq_true]

theorem deletion_cover_lower {C W : Family} {r c : Edge}
    (hw : Subfam W C) (hs : ∀ e, e ∈ W → Supported e r)
    (hc : Cover c (deletion C r)) : Cover c W := by
  apply cover_restrict _ hc
  intro e he
  exact deletion_mem.mpr ⟨hw e he, hs e he⟩

-- Cover of a contraction is still a cover of the uncontracted family.
def project (e r : Edge) : Edge := e.filter (fun v => r.contains v)

theorem project_subset (e r : Edge) : Supported (project e r) e := by
  intro v hv
  exact (List.mem_filter.mp hv).1

theorem contraction_cover_lower {C : Family} {r c : Edge}
    (hc : Cover c (C.map (fun e => project e r))) : Cover c C := by
  intro e he
  obtain ⟨v, hv, hvc⟩ := hc (project e r) (List.mem_map.mpr ⟨e, he, rfl⟩)
  exact ⟨v, hv, project_subset e r v hvc⟩

-- Finite triangle projection: every pair of 2- or 3-subsets of a three-point
-- ground set intersects. The bitmask version is the exact representation
-- used by the engine (bits 0,1,2). All masks are enumerated by the kernel.
def large (e : Fin 8) : Bool := e.val == 3 || e.val == 5 || e.val == 6 || e.val == 7

theorem triangle_pair (e f : Fin 8) :
    large e = true → large f = true → e.val &&& f.val ≠ 0 := by
  revert e f
  decide

-- A cover of the literal marked triangle needs at least two vertices.
theorem triangle_no_one_cover (v : Fin 3) :
    ¬ (((3 : Nat) &&& (1 <<< v.val)) ≠ 0 ∧
       ((5 : Nat) &&& (1 <<< v.val)) ≠ 0 ∧
       ((6 : Nat) &&& (1 <<< v.val)) ≠ 0) := by
  revert v
  decide

-- The degree-six residual counting inequality, including zero budget at j=5.
theorem residual_expansion (j h z c : Nat)
    (hj : 1 ≤ j) (hj' : j ≤ 5) (hh : h ≤ 2) (hz : z ≤ 4)
    (hc : 2 - h + (4 - z) ≤ c) (hb : c ≤ 5-j) : j + 1 ≤ z+h := by omega

theorem residual_last (z : Nat) (hz : z ≤ 4) (hc : 4-z ≤ 0) : z = 4 := by omega

#print axioms cover_restrict
#print axioms pack_extend
#print axioms relaxed_exclusion
#print axioms required_repair
#print axioms deletion_mem
#print axioms deletion_cover_lower
#print axioms project_subset
#print axioms contraction_cover_lower
#print axioms triangle_pair
#print axioms triangle_no_one_cover
#print axioms residual_expansion
#print axioms residual_last
end RelativePacking103
