import Std

namespace Cactus78

set_option linter.unusedSectionVars false

variable {α : Type} [BEq α] [LawfulBEq α]

def paths (adj : α → α → Bool) : Nat → List α → α → List (List α)
  | 0, _, _ => [[]]
  | d+1, vs, u => [] :: ((vs.erase u).filter (adj u)).flatMap
      (fun v => (paths adj d (vs.erase u) v).map (List.cons v))

def P : Nat → Nat
  | 0 => 1
  | d+1 => 1 + (d+1) * P d

theorem sum_lower (f : α → Nat) (l : List α) (b : Nat)
    (h : ∀ a ∈ l, b ≤ f a) : l.length * b ≤ (l.map f).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (by simp [hx]))
    simp only [List.length_cons, Nat.add_mul, Nat.one_mul, List.map_cons, List.sum_cons]
    omega

theorem filter_erase_loss (l : List α) (u : α) (f : α → Bool) :
    (l.filter f).length ≤ ((l.erase u).filter f).length + 1 := by
  rw [← List.erase_filter, List.length_erase]
  split <;> omega

theorem filter_erase_loop (l : List α) (u : α) (f : α → Bool)
    (h : f u = false) : (l.erase u).filter f = l.filter f := by
  rw [← List.erase_filter, List.erase_of_not_mem]
  simp [h]

/-- A graph of minimum degree d has at least P(d) distinct simple rooted
    paths of length at most d (including the zero-length path). -/
theorem rooted_count (adj : α → α → Bool) (loop : ∀ u, adj u u = false)
    (d : Nat) (vs : List α) (u : α) (hu : u ∈ vs)
    (hdeg : ∀ v ∈ vs, d ≤ (vs.filter (adj v)).length) :
    P d ≤ (paths adj d vs u).length := by
  induction d generalizing vs u with
  | zero => simp [P, paths]
  | succ d ih =>
    have hchoices : d+1 ≤ ((vs.erase u).filter (adj u)).length := by
      rw [filter_erase_loop vs u (adj u) (loop u)]
      exact hdeg u hu
    have hdeg' : ∀ v ∈ vs.erase u, d ≤ ((vs.erase u).filter (adj v)).length := by
      intro v hv
      have h := hdeg v (List.mem_of_mem_erase hv)
      have h' := filter_erase_loss vs u (adj v)
      omega
    have hbranches : ∀ v ∈ (vs.erase u).filter (adj u),
        P d ≤ ((paths adj d (vs.erase u) v).map (List.cons v)).length := by
      intro v hv
      simp only [List.length_map]
      exact ih (vs.erase u) v (List.mem_filter.mp hv).1 hdeg'
    have hs := sum_lower _ _ (P d) hbranches
    simp only [P, paths, List.length_cons, List.length_flatMap]
    have hm := Nat.mul_le_mul_right (P d) hchoices
    omega

/-- Successive vertices are adjacent, stated on the tail after the root. -/
def Walk (adj : α → α → Bool) (u : α) : List α → Prop
  | [] => True
  | v :: tail => adj u v = true ∧ Walk adj v tail

/-- Every enumerated object is a genuine simple path, using only the listed
    vertices, and of length at most the fuel. -/
theorem paths_valid (adj : α → α → Bool) (d : Nat) (vs : List α) (u : α)
    (hn : vs.Nodup) (hu : u ∈ vs) (p : List α) (hp : p ∈ paths adj d vs u) :
    (u :: p).Nodup ∧ Walk adj u p ∧ (∀ v ∈ u :: p, v ∈ vs) ∧ p.length ≤ d := by
  induction d generalizing vs u p with
  | zero =>
    have he : p = [] := by simpa [paths] using hp
    subst p
    simp [Walk, hu]
  | succ d ih =>
    simp only [paths, List.mem_cons, List.mem_flatMap, List.mem_map] at hp
    rcases hp with he | ⟨v,hv,t,ht,he⟩
    · subst p
      simp [Walk,hu]
    · subst p
      obtain ⟨hv',hav⟩ := List.mem_filter.mp hv
      obtain ⟨hn',hw',hmem',hlen'⟩ := ih (vs.erase u) v (hn.erase u) hv' t ht
      refine ⟨List.nodup_cons.mpr ⟨?_,hn'⟩, ⟨hav,hw'⟩, ?_, ?_⟩
      · intro h
        exact hn.not_mem_erase (hmem' u h)
      · intro w hw
        rcases List.mem_cons.mp hw with rfl | hw
        · exact hu
        · exact List.mem_of_mem_erase (hmem' w hw)
      · simp only [List.length_cons]; omega

/-- Enumeration has no duplicates; first-step branches are disjoint. -/
theorem paths_nodup (adj : α → α → Bool) (d : Nat) (vs : List α) (u : α)
    (hn : vs.Nodup) : (paths adj d vs u).Nodup := by
  induction d generalizing vs u with
  | zero => simp [paths]
  | succ d ih =>
    rw [paths, List.nodup_cons]
    constructor
    · simp [List.mem_flatMap,List.mem_map]
    · change List.Pairwise (· ≠ ·) _
      rw [List.pairwise_flatMap]
      constructor
      · intro v hv
        rw [List.pairwise_map]
        exact (ih (vs.erase u) v (hn.erase u)).imp (fun h he => h (List.cons.inj he).2)
      · have hc : ((vs.erase u).filter (adj u)).Nodup :=
          List.Sublist.nodup (List.filter_sublist) (hn.erase u)
        exact hc.imp (by
          intro a b hab x hx y hy he
          obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hx
          obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hy
          exact hab (List.cons.inj he).1)

/-- Converse: every bounded simple path appears in the enumeration. -/
theorem paths_complete (adj : α → α → Bool) (d : Nat) (vs : List α) (u : α)
    (p : List α) (hn : (u :: p).Nodup) (hw : Walk adj u p)
    (hm : ∀ v ∈ u :: p, v ∈ vs) (hl : p.length ≤ d) : p ∈ paths adj d vs u := by
  induction d generalizing vs u p with
  | zero =>
    have he : p = [] := List.length_eq_zero_iff.mp (by omega)
    subst p
    simp [paths]
  | succ d ih =>
    cases p with
    | nil => simp [paths]
    | cons v t =>
      rw [paths,List.mem_cons,List.mem_flatMap]
      right
      have hnd := List.nodup_cons.mp hn
      have hmem : ∀ w ∈ v :: t, w ∈ vs.erase u := by
        intro w h
        have hne : w ≠ u := fun he => hnd.1 (he ▸ h)
        exact (List.mem_erase_of_ne hne).mpr (hm w (List.mem_cons_of_mem u h))
      refine ⟨v,List.mem_filter.mpr ⟨hmem v (by simp),hw.1⟩,List.mem_map.mpr ⟨t,?_,rfl⟩⟩
      exact ih (vs.erase u) v t hnd.2 hw.2 hmem (by simpa using hl)

def endpoint (u : α) : List α → α
  | [] => u
  | v :: tail => endpoint v tail

theorem endpoint_mem (u : α) (p : List α) : endpoint u p ∈ u :: p := by
  induction p generalizing u with
  | nil => simp [endpoint]
  | cons v p ih => exact List.mem_cons_of_mem u (ih v)

theorem empty_mem_paths (adj : α → α → Bool) (d : Nat) (vs : List α) (u : α) :
    [] ∈ paths adj d vs u := by
  cases d <;> simp [paths]

/-- A cycle oriented from a fixed edge u-v, encoded by its remaining vertices.
    In an undirected simple graph this is a unique orientation and start. -/
def EdgeCycle (adj : α → α → Bool) (u v : α) (p : List α) : Prop :=
  p ≠ [] ∧ (u :: v :: p).Nodup ∧ adj u v = true ∧
  Walk adj v p ∧ adj (endpoint v p) u = true

/-- The actual, duplicate-free list of cycles through an edge furnished by
    simple paths in its root's link. No graph-count oracle is assumed. -/
theorem link_cycles (adj : α → α → Bool) (loop : ∀ u, adj u u = false)
    (symm : ∀ u v, adj u v = adj v u) (vs : List α) (hn : vs.Nodup)
    (u v : α) (hv : v ∈ vs) (he : adj u v = true) (d : Nat)
    (hdeg : ∀ w ∈ vs.filter (adj u),
      d ≤ ((vs.filter (adj u)).filter (adj w)).length) :
    ∃ cs : List (List α), cs.Nodup ∧ P d ≤ cs.length + 1 ∧
      ∀ p ∈ cs, EdgeCycle adj u v p ∧ ∀ w ∈ v :: p, w ∈ vs := by
  let link := vs.filter (adj u)
  have hln : link.Nodup := List.Sublist.nodup List.filter_sublist hn
  have hlv : v ∈ link := List.mem_filter.mpr ⟨hv,he⟩
  let L := paths adj d link v
  have hL : L.Nodup := paths_nodup adj d link v hln
  have h0 : [] ∈ L := empty_mem_paths adj d link v
  refine ⟨L.erase [],hL.erase [],?_,?_⟩
  · have hcount := rooted_count adj loop d link v hlv hdeg
    rw [List.length_erase_of_mem h0]
    change P d ≤ L.length at hcount
    omega
  · intro p hp
    have hpL := List.mem_of_mem_erase hp
    obtain ⟨hpn,hpw,hpm,_⟩ := paths_valid adj d link v hln hlv p hpL
    have hne : p ≠ [] := fun h => hL.not_mem_erase (h ▸ hp)
    have hneU : u ∉ v :: p := by
      intro h
      have hh := (List.mem_filter.mp (hpm u h)).2
      simp [loop] at hh
    have hlast := (List.mem_filter.mp (hpm (endpoint v p) (endpoint_mem v p))).2
    refine ⟨⟨hne,List.nodup_cons.mpr ⟨hneU,hpn⟩,he,hpw,?_⟩,?_⟩
    · rw [symm]; exact hlast
    · intro w hw
      exact (List.mem_filter.mp (hpm w hw)).1

/-- The integer part of density forces common neighbors in a minor with
    strictly maximal density among smaller minors. Int avoids truncated
    subtraction in the contraction formula. -/
theorem contraction_codegree (n m q c : Int) (hn : 1 < n)
    (hd : q * (n-1) ≤ m)
    (hstrict : (m-c-1)*(n-1) < m*(n-2)) : q ≤ c := by
  by_cases h : q ≤ c
  · exact h
  exfalso
  have hq : c+1 ≤ q := by omega
  have hp : (c+1)*(n-1) ≤ m :=
    Int.le_trans (Int.mul_le_mul_of_nonneg_right hq (by omega)) hd
  have h1 : (m-c-1)*(n-1) = m*(n-1)-(c+1)*(n-1) := by
    rw [show m-c-1 = m-(c+1) by omega, Int.sub_mul]
  have h2 : m*(n-1) = m*(n-2)+m := by
    rw [show n-1 = (n-2)+1 by omega, Int.mul_add, Int.mul_one]
  omega

end Cactus78

#print axioms Cactus78.rooted_count
#print axioms Cactus78.paths_valid
#print axioms Cactus78.paths_nodup
#print axioms Cactus78.paths_complete
#print axioms Cactus78.link_cycles
#print axioms Cactus78.contraction_codegree
