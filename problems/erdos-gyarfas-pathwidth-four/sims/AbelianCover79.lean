import Std

namespace AbelianCover79
set_option linter.unusedVariables false
abbrev V := Int × Int × Int × Int × Int

def zero : V := (0,0,0,0,0)
def add (a b : V) : V := (a.1+b.1,a.2.1+b.2.1,a.2.2.1+b.2.2.1,a.2.2.2.1+b.2.2.2.1,a.2.2.2.2+b.2.2.2.2)
def neg (a : V) : V := (-a.1,-a.2.1,-a.2.2.1,-a.2.2.2.1,-a.2.2.2.2)
def sub (a b : V) : V := add a (neg b)
def canon (v : V) : V :=
  if v.1 < 0 || (v.1 == 0 && (v.2.1 < 0 || (v.2.1 == 0 && (v.2.2.1 < 0 || (v.2.2.1 == 0 && (v.2.2.2.1 < 0 || (v.2.2.2.1 == 0 && v.2.2.2.2 < 0))))))) then neg v else v

structure Closed (R : V → Prop) : Prop where
  zero_mem : R zero
  add_mem : ∀ a b, R a → R b → R (add a b)
  neg_mem : ∀ a, R a → R (neg a)

structure Edge where
  src : Nat
  dst : Nat
  voltage : V
  deriving DecidableEq

-- The returned prefix list omits the final vertex, exactly as required for a cycle.
def trace (G : List Edge) (s : Nat) (p : V) : List Nat → Option (List (Nat × V) × Nat × V)
  | [] => some ([],s,p)
  | i :: is => do
    let e ← G[i]?
    if e.src != s then none else
      let (xs,t,q) ← trace G e.dst (add p e.voltage) is
      some ((s,p)::xs,t,q)

def pairs : List (Nat × V) → List V
  | [] => []
  | (s,p)::xs => (xs.filterMap fun (t,q) => if s == t then some (canon (sub q p)) else none) ++ pairs xs

def certWalk (G : List Edge) (s : Nat) (w : List Nat) : Option (V × List V) := do
  if !(w.length == 4 || w.length == 8 || w.length == 16) then none else
    let (xs,t,p) ← trace G s zero w
    if s != t then none else some (p, (pairs xs).eraseDups)

def HasWitness (G : List Edge) (R : V → Prop) : Prop :=
  ∃ s w p cs, certWalk G s w = some (p,cs) ∧ R p ∧ ∀ c ∈ cs, ¬ R c

theorem forced_collision {G : List Edge} {R : V → Prop} (bad : ¬ HasWitness G R)
    {s : Nat} {w : List Nat} {p : V} {cs : List V}
    (ok : certWalk G s w = some (p,cs)) (cl : R p) : ∃ v ∈ cs, R v := by
  classical
  by_cases h : ∃ v ∈ cs, R v
  · exact h
  · exact False.elim (bad ⟨s,w,p,cs,ok,cl,fun v hv hr => h ⟨v,hv,hr⟩⟩)


def cube : List Edge := [⟨0,1,(0,0,0,0,0)⟩, ⟨1,0,(0,0,0,0,0)⟩, ⟨0,2,(0,0,0,0,0)⟩, ⟨2,0,(0,0,0,0,0)⟩, ⟨0,4,(0,0,0,0,0)⟩, ⟨4,0,(0,0,0,0,0)⟩, ⟨1,3,(0,0,0,0,0)⟩, ⟨3,1,(0,0,0,0,0)⟩, ⟨1,5,(0,0,0,0,0)⟩, ⟨5,1,(0,0,0,0,0)⟩, ⟨2,3,(1,0,0,0,0)⟩, ⟨3,2,(-1,0,0,0,0)⟩, ⟨2,6,(0,0,0,0,0)⟩, ⟨6,2,(0,0,0,0,0)⟩, ⟨3,7,(0,0,0,0,0)⟩, ⟨7,3,(0,0,0,0,0)⟩, ⟨4,5,(0,1,0,0,0)⟩, ⟨5,4,(0,-1,0,0,0)⟩, ⟨4,6,(0,0,1,0,0)⟩, ⟨6,4,(0,0,-1,0,0)⟩, ⟨5,7,(0,0,0,1,0)⟩, ⟨7,5,(0,0,0,-1,0)⟩, ⟨6,7,(0,0,0,0,1)⟩, ⟨7,6,(0,0,0,0,-1)⟩]

-- 16 exact subgroup case nodes. Each closure and child membership is proved
-- by explicit integer addition and negation; the kernel recomputes all walks.

private theorem cube_node_0 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness cube R) (h0 : R (1,0,0,0,0)) : False := by
  have cl : R (-1,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk cube 0 [0, 6, 11, 3] = some ((-1,0,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem cube_node_1 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness cube R) (h0 : R (1,0,0,0,0)) (h1 : R (0,1,0,1,0)) : False := by
  have cl : R (-1,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk cube 0 [0, 6, 11, 3] = some ((-1,0,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem cube_node_2 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness cube R) (h0 : R (-1,1,0,1,0)) (h1 : R (-1,0,1,0,1)) : False := by
  have cl : R (0,1,-1,1,-1) := (H.add_mem _ _ h0 (H.neg_mem _ h1))
  have ok : certWalk cube 4 [16, 20, 23, 19] = some ((0,1,-1,1,-1), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem cube_node_3 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness cube R) (h0 : R (1,0,0,0,0)) (h1 : R (0,1,0,1,0)) (h2 : R (0,0,1,0,1)) : False := by
  have cl : R (-1,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk cube 0 [0, 6, 11, 3] = some ((-1,0,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem cube_node_4 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness cube R) (h0 : R (0,0,1,0,0)) (h1 : R (-1,1,0,1,0)) (h2 : R (0,0,0,0,1)) : False := by
  have cl : R (0,0,-1,0,0) := (H.neg_mem _ h0)
  have ok : certWalk cube 0 [2, 12, 19, 5] = some ((0,0,-1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem cube_node_5 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness cube R) (h0 : R (1,0,1,0,0)) (h1 : R (-1,1,0,1,0)) (h2 : R (-1,0,0,0,1)) : False := by
  have cl : R (1,0,0,0,-1) := (H.neg_mem _ h2)
  have ok : certWalk cube 2 [10, 14, 23, 13] = some ((1,0,0,0,-1), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem cube_node_6 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness cube R) (h0 : R (-1,1,0,1,0)) (h1 : R (0,0,1,0,1)) : False := by
  have cl : R (0,0,-1,0,-1) := (H.neg_mem _ h1)
  have ok : certWalk cube 0 [0, 6, 11, 3, 0, 6, 14, 23, 13, 10, 7, 1, 2, 12, 19, 5] = some ((0,0,-1,0,-1), [(1,0,0,0,0), (0,0,0,0,1), (1,0,0,0,-1)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv
  · subst v
    exact cube_node_3 R H bad (show R (1,0,0,0,0) from hr) (show R (0,1,0,1,0) from (H.add_mem _ _ h0 hr)) (show R (0,0,1,0,1) from h1)
  · subst v
    exact cube_node_4 R H bad (show R (0,0,1,0,0) from (H.add_mem _ _ h1 (H.neg_mem _ hr))) (show R (-1,1,0,1,0) from h0) (show R (0,0,0,0,1) from hr)
  · subst v
    exact cube_node_5 R H bad (show R (1,0,1,0,0) from (H.add_mem _ _ h1 hr)) (show R (-1,1,0,1,0) from h0) (show R (-1,0,0,0,1) from (H.neg_mem _ hr))

private theorem cube_node_7 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness cube R) (h0 : R (-1,1,0,1,0)) : False := by
  have cl : R (0,0,0,0,0) := H.zero_mem
  have ok : certWalk cube 0 [0, 6, 11, 3, 4, 18, 22, 15, 7, 1, 2, 10, 14, 23, 19, 5] = some ((0,0,0,0,0), [(1,0,0,0,0), (1,0,-1,0,-1), (0,0,1,0,1)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv
  · subst v
    exact cube_node_1 R H bad (show R (1,0,0,0,0) from hr) (show R (0,1,0,1,0) from (H.add_mem _ _ h0 hr))
  · subst v
    exact cube_node_2 R H bad (show R (-1,1,0,1,0) from h0) (show R (-1,0,1,0,1) from (H.neg_mem _ hr))
  · subst v
    exact cube_node_6 R H bad (show R (-1,1,0,1,0) from h0) (show R (0,0,1,0,1) from hr)

private theorem cube_node_8 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness cube R) (h0 : R (0,0,1,0,0)) (h1 : R (0,1,0,1,0)) : False := by
  have cl : R (0,0,-1,0,0) := (H.neg_mem _ h0)
  have ok : certWalk cube 0 [2, 12, 19, 5] = some ((0,0,-1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem cube_node_9 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness cube R) (h0 : R (1,0,0,0,0)) (h1 : R (0,0,1,0,0)) (h2 : R (0,1,0,1,0)) : False := by
  have cl : R (-1,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk cube 0 [0, 6, 11, 3] = some ((-1,0,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem cube_node_10 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness cube R) (h0 : R (1,0,0,0,0)) (h1 : R (0,0,1,0,0)) (h2 : R (0,1,0,1,0)) (h3 : R (0,0,0,0,1)) : False := by
  have cl : R (-1,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk cube 0 [0, 6, 11, 3] = some ((-1,0,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem cube_node_11 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness cube R) (h0 : R (1,0,1,0,0)) (h1 : R (0,1,0,1,0)) (h2 : R (0,0,0,0,1)) : False := by
  have cl : R (-1,0,-1,0,1) := (H.add_mem _ _ (H.neg_mem _ h0) h2)
  have ok : certWalk cube 0 [2, 12, 22, 15, 11, 12, 19, 5] = some ((-1,0,-1,0,1), [(1,0,0,0,-1)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact cube_node_10 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ h2 hr)) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h2)) (H.neg_mem _ hr))) (show R (0,1,0,1,0) from h1) (show R (0,0,0,0,1) from h2)

private theorem cube_node_12 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness cube R) (h0 : R (1,0,1,0,0)) (h1 : R (0,1,0,1,0)) (h2 : R (-1,0,0,0,1)) : False := by
  have cl : R (1,0,0,0,-1) := (H.neg_mem _ h2)
  have ok : certWalk cube 2 [10, 14, 23, 13] = some ((1,0,0,0,-1), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem cube_node_13 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness cube R) (h0 : R (1,0,1,0,0)) (h1 : R (0,1,0,1,0)) : False := by
  have cl : R (-1,-1,-1,-1,0) := (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h1))
  have ok : certWalk cube 0 [0, 6, 11, 3, 0, 6, 14, 23, 19, 5, 2, 12, 22, 21, 17, 5] = some ((-1,-1,-1,-1,0), [(1,0,0,0,0), (1,0,1,0,1), (0,0,1,0,1), (0,0,1,0,0), (0,1,0,1,-1)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv
  · subst v
    exact cube_node_9 R H bad (show R (1,0,0,0,0) from hr) (show R (0,0,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr))) (show R (0,1,0,1,0) from h1)
  · subst v
    exact cube_node_11 R H bad (show R (1,0,1,0,0) from h0) (show R (0,1,0,1,0) from h1) (show R (0,0,0,0,1) from (H.add_mem _ _ (H.neg_mem _ h0) hr))
  · subst v
    exact cube_node_12 R H bad (show R (1,0,1,0,0) from h0) (show R (0,1,0,1,0) from h1) (show R (-1,0,0,0,1) from (H.add_mem _ _ (H.neg_mem _ h0) hr))
  · subst v
    exact cube_node_9 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr))) (show R (0,0,1,0,0) from hr) (show R (0,1,0,1,0) from h1)
  · subst v
    exact cube_node_11 R H bad (show R (1,0,1,0,0) from h0) (show R (0,1,0,1,0) from h1) (show R (0,0,0,0,1) from (H.add_mem _ _ h1 (H.neg_mem _ hr)))

private theorem cube_node_14 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness cube R) (h0 : R (0,1,0,1,0)) : False := by
  have cl : R (0,-1,0,-1,0) := (H.neg_mem _ h0)
  have ok : certWalk cube 0 [0, 6, 11, 3, 4, 18, 13, 10, 14, 21, 17, 5, 2, 12, 19, 5] = some ((0,-1,0,-1,0), [(1,0,0,0,0), (0,1,-1,1,0), (0,0,1,0,0), (1,-1,1,-1,0), (1,-1,0,-1,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv
  · subst v
    exact cube_node_1 R H bad (show R (1,0,0,0,0) from hr) (show R (0,1,0,1,0) from h0)
  · subst v
    exact cube_node_8 R H bad (show R (0,0,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr))) (show R (0,1,0,1,0) from h0)
  · subst v
    exact cube_node_8 R H bad (show R (0,0,1,0,0) from hr) (show R (0,1,0,1,0) from h0)
  · subst v
    exact cube_node_13 R H bad (show R (1,0,1,0,0) from (H.add_mem _ _ h0 hr)) (show R (0,1,0,1,0) from h0)
  · subst v
    exact cube_node_1 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (0,1,0,1,0) from h0)

private theorem cube_node_15 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness cube R)  : False := by
  have cl : R (0,0,0,0,0) := H.zero_mem
  have ok : certWalk cube 0 [0, 6, 11, 3, 4, 16, 20, 15, 7, 1, 2, 10, 14, 21, 17, 5] = some ((0,0,0,0,0), [(1,0,0,0,0), (1,-1,0,-1,0), (0,1,0,1,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv
  · subst v
    exact cube_node_0 R H bad (show R (1,0,0,0,0) from hr)
  · subst v
    exact cube_node_7 R H bad (show R (-1,1,0,1,0) from (H.neg_mem _ hr))
  · subst v
    exact cube_node_14 R H bad (show R (0,1,0,1,0) from hr)

theorem cube_witness (R : V → Prop) (H : Closed R)  : HasWitness cube R := by
  classical
  by_cases bad : HasWitness cube R
  · exact bad
  · exact False.elim (cube_node_15 R H bad)

#print axioms cube_witness

def tetra : List Edge := [⟨0,1,(0,0,0,0,0)⟩, ⟨1,0,(0,0,0,0,0)⟩, ⟨0,2,(0,0,0,0,0)⟩, ⟨2,0,(0,0,0,0,0)⟩, ⟨0,3,(0,0,0,0,0)⟩, ⟨3,0,(0,0,0,0,0)⟩, ⟨1,2,(1,0,0,0,0)⟩, ⟨2,1,(-1,0,0,0,0)⟩, ⟨1,3,(0,1,0,0,0)⟩, ⟨3,1,(0,-1,0,0,0)⟩, ⟨2,3,(0,0,1,0,0)⟩, ⟨3,2,(0,0,-1,0,0)⟩]

-- 28 exact subgroup case nodes. Each closure and child membership is proved
-- by explicit integer addition and negation; the kernel recomputes all walks.

private theorem tetra_node_0 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (1,0,0,0,0)) (h1 : R (0,0,1,0,0)) : False := by
  have cl : R (1,0,1,0,0) := (H.add_mem _ _ h0 h1)
  have ok : certWalk tetra 0 [0, 6, 10, 5] = some ((1,0,1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem tetra_node_1 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (1,0,0,0,0)) (h1 : R (0,1,0,0,0)) : False := by
  have cl : R (-1,1,0,0,0) := (H.add_mem _ _ (H.neg_mem _ h0) h1)
  have ok : certWalk tetra 0 [2, 7, 8, 5] = some ((-1,1,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem tetra_node_2 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (1,0,0,0,0)) (h1 : R (0,-1,1,0,0)) : False := by
  have cl : R (0,1,-1,0,0) := (H.neg_mem _ h1)
  have ok : certWalk tetra 0 [0, 8, 11, 3] = some ((0,1,-1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem tetra_node_3 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (1,0,0,0,0)) (h1 : R (0,1,0,0,0)) (h2 : R (0,0,1,0,0)) : False := by
  have cl : R (1,0,1,0,0) := (H.add_mem _ _ h0 h2)
  have ok : certWalk tetra 0 [0, 6, 10, 5] = some ((1,0,1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem tetra_node_4 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (1,0,0,0,0)) (h1 : R (0,-1,2,0,0)) : False := by
  have cl : R (1,-1,2,0,0) := (H.add_mem _ _ h0 h1)
  have ok : certWalk tetra 0 [0, 6, 10, 9, 1, 2, 10, 5] = some ((1,-1,2,0,0), [(1,-1,1,0,0), (0,1,-1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv
  · subst v
    exact tetra_node_3 R H bad (show R (1,0,0,0,0) from h0) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h1) (H.neg_mem _ hr)) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h1) (H.neg_mem _ hr)))
  · subst v
    exact tetra_node_3 R H bad (show R (1,0,0,0,0) from h0) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h1 hr) hr)) (show R (0,0,1,0,0) from (H.add_mem _ _ h1 hr))

private theorem tetra_node_5 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (1,0,0,0,0)) (h1 : R (0,0,2,0,0)) : False := by
  have cl : R (2,0,2,0,0) := (H.add_mem _ _ (H.add_mem _ _ h0 h0) h1)
  have ok : certWalk tetra 0 [0, 6, 10, 5, 0, 6, 10, 5] = some ((2,0,2,0,0), [(1,0,1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact tetra_node_0 R H bad (show R (1,0,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr))

private theorem tetra_node_6 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (1,0,0,0,0)) (h1 : R (0,1,1,0,0)) : False := by
  have cl : R (0,1,1,0,0) := h1
  have ok : certWalk tetra 0 [0, 6, 10, 5, 2, 7, 8, 5] = some ((0,1,1,0,0), [(1,0,1,0,0), (0,0,1,0,0), (1,-1,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv
  · subst v
    exact tetra_node_3 R H bad (show R (1,0,0,0,0) from h0) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h1) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr))
  · subst v
    exact tetra_node_3 R H bad (show R (1,0,0,0,0) from h0) (show R (0,1,0,0,0) from (H.add_mem _ _ h1 (H.neg_mem _ hr))) (show R (0,0,1,0,0) from hr)
  · subst v
    exact tetra_node_3 R H bad (show R (1,0,0,0,0) from h0) (show R (0,1,0,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) h1) hr))

private theorem tetra_node_7 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (1,0,0,0,0)) : False := by
  have cl : R (2,0,0,0,0) := (H.add_mem _ _ h0 h0)
  have ok : certWalk tetra 0 [0, 6, 10, 5, 0, 8, 11, 3, 4, 11, 3, 4, 9, 6, 10, 5] = some ((2,0,0,0,0), [(1,0,1,0,0), (1,1,0,0,0), (1,1,-1,0,0), (1,0,-1,0,0), (0,1,0,0,0), (0,1,-1,0,0), (0,1,-2,0,0), (0,0,2,0,0), (0,0,1,0,0), (1,-1,-1,0,0), (1,-1,0,0,0), (1,-1,1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv
  · subst v
    exact tetra_node_0 R H bad (show R (1,0,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr))
  · subst v
    exact tetra_node_1 R H bad (show R (1,0,0,0,0) from h0) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr))
  · subst v
    exact tetra_node_2 R H bad (show R (1,0,0,0,0) from h0) (show R (0,-1,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr)))
  · subst v
    exact tetra_node_0 R H bad (show R (1,0,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr)))
  · subst v
    exact tetra_node_1 R H bad (show R (1,0,0,0,0) from h0) (show R (0,1,0,0,0) from hr)
  · subst v
    exact tetra_node_2 R H bad (show R (1,0,0,0,0) from h0) (show R (0,-1,1,0,0) from (H.neg_mem _ hr))
  · subst v
    exact tetra_node_4 R H bad (show R (1,0,0,0,0) from h0) (show R (0,-1,2,0,0) from (H.neg_mem _ hr))
  · subst v
    exact tetra_node_5 R H bad (show R (1,0,0,0,0) from h0) (show R (0,0,2,0,0) from hr)
  · subst v
    exact tetra_node_0 R H bad (show R (1,0,0,0,0) from h0) (show R (0,0,1,0,0) from hr)
  · subst v
    exact tetra_node_6 R H bad (show R (1,0,0,0,0) from h0) (show R (0,1,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr)))
  · subst v
    exact tetra_node_1 R H bad (show R (1,0,0,0,0) from h0) (show R (0,1,0,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr)))
  · subst v
    exact tetra_node_2 R H bad (show R (1,0,0,0,0) from h0) (show R (0,-1,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr))

private theorem tetra_node_8 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (2,0,0,0,0)) (h1 : R (0,-1,1,0,0)) : False := by
  have cl : R (0,1,-1,0,0) := (H.neg_mem _ h1)
  have ok : certWalk tetra 0 [0, 8, 11, 3] = some ((0,1,-1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem tetra_node_9 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (2,0,0,0,0)) (h1 : R (0,-2,2,0,0)) : False := by
  have cl : R (0,2,-2,0,0) := (H.neg_mem _ h1)
  have ok : certWalk tetra 0 [0, 8, 11, 3, 0, 8, 11, 3] = some ((0,2,-2,0,0), [(0,1,-1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact tetra_node_8 R H bad (show R (2,0,0,0,0) from h0) (show R (0,-1,1,0,0) from (H.neg_mem _ hr))

private theorem tetra_node_10 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (2,0,0,0,0)) (h1 : R (1,-1,1,0,0)) : False := by
  have cl : R (0,2,-2,0,0) := (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) (H.neg_mem _ h1))
  have ok : certWalk tetra 0 [0, 8, 11, 3, 0, 8, 11, 3] = some ((0,2,-2,0,0), [(0,1,-1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact tetra_node_2 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ h1 hr)) (show R (0,-1,1,0,0) from (H.neg_mem _ hr))

private theorem tetra_node_11 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (1,0,0,0,0)) (h1 : R (0,-2,2,0,0)) : False := by
  have cl : R (0,2,-2,0,0) := (H.neg_mem _ h1)
  have ok : certWalk tetra 0 [0, 8, 11, 3, 0, 8, 11, 3] = some ((0,2,-2,0,0), [(0,1,-1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact tetra_node_2 R H bad (show R (1,0,0,0,0) from h0) (show R (0,-1,1,0,0) from (H.neg_mem _ hr))

private theorem tetra_node_12 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (2,0,0,0,0)) (h1 : R (1,-2,2,0,0)) : False := by
  have cl : R (0,4,-4,0,0) := (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) (H.neg_mem _ h1))
  have ok : certWalk tetra 0 [0, 8, 11, 3, 0, 8, 11, 3, 0, 8, 11, 3, 0, 8, 11, 3] = some ((0,4,-4,0,0), [(0,1,-1,0,0), (0,2,-2,0,0), (0,3,-3,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv
  · subst v
    exact tetra_node_2 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h1 hr) hr)) (show R (0,-1,1,0,0) from (H.neg_mem _ hr))
  · subst v
    exact tetra_node_11 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ h1 hr)) (show R (0,-2,2,0,0) from (H.neg_mem _ hr))
  · subst v
    exact tetra_node_2 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) h1) h1) h1) hr) hr)) (show R (0,-1,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) h1) h1) hr))

private theorem tetra_node_13 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (2,0,0,0,0)) : False := by
  have cl : R (0,0,0,0,0) := H.zero_mem
  have ok : certWalk tetra 0 [0, 6, 10, 9, 6, 10, 9, 1, 2, 7, 8, 11, 7, 8, 11, 3] = some ((0,0,0,0,0), [(2,-2,2,0,0), (1,-1,1,0,0), (1,-2,2,0,0), (0,1,-1,0,0), (1,0,0,0,0), (2,-1,1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv
  · subst v
    exact tetra_node_9 R H bad (show R (2,0,0,0,0) from h0) (show R (0,-2,2,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr))
  · subst v
    exact tetra_node_10 R H bad (show R (2,0,0,0,0) from h0) (show R (1,-1,1,0,0) from hr)
  · subst v
    exact tetra_node_12 R H bad (show R (2,0,0,0,0) from h0) (show R (1,-2,2,0,0) from hr)
  · subst v
    exact tetra_node_8 R H bad (show R (2,0,0,0,0) from h0) (show R (0,-1,1,0,0) from (H.neg_mem _ hr))
  · subst v
    exact tetra_node_7 R H bad (show R (1,0,0,0,0) from hr)
  · subst v
    exact tetra_node_8 R H bad (show R (2,0,0,0,0) from h0) (show R (0,-1,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr))

private theorem tetra_node_14 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (3,0,0,0,0)) (h1 : R (1,1,0,0,0)) (h2 : R (1,0,1,0,0)) : False := by
  have cl : R (1,0,1,0,0) := h2
  have ok : certWalk tetra 0 [0, 6, 10, 5] = some ((1,0,1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem tetra_node_15 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (3,0,0,0,0)) (h1 : R (1,1,0,0,0)) : False := by
  have cl : R (1,1,0,0,0) := h1
  have ok : certWalk tetra 0 [0, 6, 10, 5, 0, 8, 11, 3] = some ((1,1,0,0,0), [(1,0,1,0,0), (0,1,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv
  · subst v
    exact tetra_node_14 R H bad (show R (3,0,0,0,0) from h0) (show R (1,1,0,0,0) from h1) (show R (1,0,1,0,0) from hr)
  · subst v
    exact tetra_node_1 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ h1 (H.neg_mem _ hr))) (show R (0,1,0,0,0) from hr)

private theorem tetra_node_16 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (2,0,0,0,0)) (h1 : R (0,1,0,0,0)) : False := by
  have cl : R (-2,2,0,0,0) := (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) h1) h1)
  have ok : certWalk tetra 0 [2, 7, 8, 5, 2, 7, 8, 5] = some ((-2,2,0,0,0), [(1,-1,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact tetra_node_1 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ h1 hr)) (show R (0,1,0,0,0) from h1)

private theorem tetra_node_17 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (4,0,0,0,0)) (h1 : R (2,1,0,0,0)) : False := by
  have cl : R (-4,4,0,0,0) := (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) h1) h1) h1)
  have ok : certWalk tetra 0 [2, 7, 8, 5, 2, 7, 8, 5, 2, 7, 8, 5, 2, 7, 8, 5] = some ((-4,4,0,0,0), [(1,-1,0,0,0), (2,-2,0,0,0), (3,-3,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv
  · subst v
    exact tetra_node_1 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) (H.neg_mem _ hr))) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact tetra_node_16 R H bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) h1) h1) hr)) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) (H.neg_mem _ hr)))
  · subst v
    exact tetra_node_1 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) h1) h1) h1) hr)) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) h0) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ hr)) (H.neg_mem _ hr)))

private theorem tetra_node_18 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (-2,1,0,0,0)) : False := by
  have cl : R (0,0,0,0,0) := H.zero_mem
  have ok : certWalk tetra 0 [0, 6, 3, 4, 9, 1, 4, 9, 1, 2, 7, 8, 5, 0, 8, 5] = some ((0,0,0,0,0), [(1,0,0,0,0), (1,-1,0,0,0), (1,-2,0,0,0), (0,1,0,0,0), (0,2,0,0,0), (1,1,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv
  · subst v
    exact tetra_node_1 R H bad (show R (1,0,0,0,0) from hr) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 hr) hr))
  · subst v
    exact tetra_node_1 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact tetra_node_15 R H bad (show R (3,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ hr))) (show R (1,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)))
  · subst v
    exact tetra_node_16 R H bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr)) (show R (0,1,0,0,0) from hr)
  · subst v
    exact tetra_node_17 R H bad (show R (4,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) hr)) (show R (2,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr))
  · subst v
    exact tetra_node_15 R H bad (show R (3,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr)) (show R (1,1,0,0,0) from hr)

private theorem tetra_node_19 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (-1,1,0,0,0)) : False := by
  have cl : R (-1,1,0,0,0) := h0
  have ok : certWalk tetra 0 [2, 7, 8, 5] = some ((-1,1,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem tetra_node_20 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (0,1,0,0,0)) (h1 : R (-1,0,1,0,0)) : False := by
  have cl : R (1,0,-1,0,0) := (H.neg_mem _ h1)
  have ok : certWalk tetra 0 [0, 8, 11, 3, 4, 9, 6, 3] = some ((1,0,-1,0,0), [(0,1,-1,0,0), (0,0,1,0,0), (1,-1,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv
  · subst v
    exact tetra_node_3 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) (H.neg_mem _ hr))) (show R (0,1,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr)))
  · subst v
    exact tetra_node_3 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h1) hr)) (show R (0,1,0,0,0) from h0) (show R (0,0,1,0,0) from hr)
  · subst v
    exact tetra_node_3 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (0,1,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h1) hr))

private theorem tetra_node_21 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (0,1,0,0,0)) (h1 : R (0,0,1,0,0)) : False := by
  have cl : R (0,1,-1,0,0) := (H.add_mem _ _ h0 (H.neg_mem _ h1))
  have ok : certWalk tetra 0 [0, 8, 11, 3] = some ((0,1,-1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem tetra_node_22 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (0,1,0,0,0)) (h1 : R (1,0,1,0,0)) : False := by
  have cl : R (1,0,1,0,0) := h1
  have ok : certWalk tetra 0 [0, 6, 10, 5] = some ((1,0,1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem tetra_node_23 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (0,1,0,0,0)) (h1 : R (2,0,1,0,0)) : False := by
  have cl : R (2,-1,1,0,0) := (H.add_mem _ _ (H.neg_mem _ h0) h1)
  have ok : certWalk tetra 0 [0, 6, 3, 4, 9, 6, 10, 5] = some ((2,-1,1,0,0), [(1,0,0,0,0), (1,-1,0,0,0), (1,-1,1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv
  · subst v
    exact tetra_node_3 R H bad (show R (1,0,0,0,0) from hr) (show R (0,1,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h1 (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact tetra_node_3 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (0,1,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) h1) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact tetra_node_3 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) h1) (H.neg_mem _ hr))) (show R (0,1,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) (H.neg_mem _ h1)) hr) hr))

private theorem tetra_node_24 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (0,1,0,0,0)) : False := by
  have cl : R (0,0,0,0,0) := H.zero_mem
  have ok : certWalk tetra 0 [0, 6, 3, 0, 6, 3, 4, 11, 7, 1, 2, 7, 1, 2, 10, 5] = some ((0,0,0,0,0), [(1,0,0,0,0), (2,0,0,0,0), (1,0,-1,0,0), (0,0,1,0,0), (1,0,1,0,0), (2,0,1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv
  · subst v
    exact tetra_node_1 R H bad (show R (1,0,0,0,0) from hr) (show R (0,1,0,0,0) from h0)
  · subst v
    exact tetra_node_16 R H bad (show R (2,0,0,0,0) from hr) (show R (0,1,0,0,0) from h0)
  · subst v
    exact tetra_node_20 R H bad (show R (0,1,0,0,0) from h0) (show R (-1,0,1,0,0) from (H.neg_mem _ hr))
  · subst v
    exact tetra_node_21 R H bad (show R (0,1,0,0,0) from h0) (show R (0,0,1,0,0) from hr)
  · subst v
    exact tetra_node_22 R H bad (show R (0,1,0,0,0) from h0) (show R (1,0,1,0,0) from hr)
  · subst v
    exact tetra_node_23 R H bad (show R (0,1,0,0,0) from h0) (show R (2,0,1,0,0) from hr)

private theorem tetra_node_25 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (1,1,0,0,0)) (h1 : R (1,0,1,0,0)) : False := by
  have cl : R (1,0,1,0,0) := h1
  have ok : certWalk tetra 0 [0, 6, 10, 5] = some ((1,0,1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem tetra_node_26 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R) (h0 : R (1,1,0,0,0)) : False := by
  have cl : R (1,1,0,0,0) := h0
  have ok : certWalk tetra 0 [0, 6, 10, 5, 0, 8, 11, 3] = some ((1,1,0,0,0), [(1,0,1,0,0), (0,1,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv
  · subst v
    exact tetra_node_25 R H bad (show R (1,1,0,0,0) from h0) (show R (1,0,1,0,0) from hr)
  · subst v
    exact tetra_node_1 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr))) (show R (0,1,0,0,0) from hr)

private theorem tetra_node_27 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness tetra R)  : False := by
  have cl : R (0,0,0,0,0) := H.zero_mem
  have ok : certWalk tetra 0 [0, 6, 3, 0, 6, 3, 4, 9, 1, 2, 7, 1, 2, 7, 8, 5] = some ((0,0,0,0,0), [(1,0,0,0,0), (2,0,0,0,0), (2,-1,0,0,0), (1,-1,0,0,0), (0,1,0,0,0), (1,1,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv
  · subst v
    exact tetra_node_7 R H bad (show R (1,0,0,0,0) from hr)
  · subst v
    exact tetra_node_13 R H bad (show R (2,0,0,0,0) from hr)
  · subst v
    exact tetra_node_18 R H bad (show R (-2,1,0,0,0) from (H.neg_mem _ hr))
  · subst v
    exact tetra_node_19 R H bad (show R (-1,1,0,0,0) from (H.neg_mem _ hr))
  · subst v
    exact tetra_node_24 R H bad (show R (0,1,0,0,0) from hr)
  · subst v
    exact tetra_node_26 R H bad (show R (1,1,0,0,0) from hr)

theorem tetra_witness (R : V → Prop) (H : Closed R)  : HasWitness tetra R := by
  classical
  by_cases bad : HasWitness tetra R
  · exact bad
  · exact False.elim (tetra_node_27 R H bad)

#print axioms tetra_witness

def doubled : List Edge := [⟨0,1,(0,0,0,0,0)⟩, ⟨1,0,(0,0,0,0,0)⟩, ⟨0,1,(1,0,0,0,0)⟩, ⟨1,0,(-1,0,0,0,0)⟩, ⟨1,3,(0,0,0,0,0)⟩, ⟨3,1,(0,0,0,0,0)⟩, ⟨3,2,(0,1,0,0,0)⟩, ⟨2,3,(0,-1,0,0,0)⟩, ⟨3,2,(0,0,1,0,0)⟩, ⟨2,3,(0,0,-1,0,0)⟩, ⟨2,0,(0,0,0,0,0)⟩, ⟨0,2,(0,0,0,0,0)⟩]

-- 22 exact subgroup case nodes. Each closure and child membership is proved
-- by explicit integer addition and negation; the kernel recomputes all walks.

private theorem doubled_node_0 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (1,0,0,0,0)) : False := by
  exact f0 (show R (1,0,0,0,0) from h0)

private theorem doubled_node_1 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (2,0,0,0,0)) : False := by
  have cl : R (-2,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk doubled 0 [0, 3, 0, 3] = some ((-2,0,0,0,0), [(1,0,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact doubled_node_0 R H f0 f1 bad (show R (1,0,0,0,0) from hr)

private theorem doubled_node_2 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (1,0,0,0,0)) (h1 : R (0,-1,1,0,0)) : False := by
  exact f0 (show R (1,0,0,0,0) from h0)

private theorem doubled_node_3 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (2,0,0,0,0)) (h1 : R (0,-1,1,0,0)) : False := by
  exact f1 (show R (0,1,-1,0,0) from (H.neg_mem _ h1))

private theorem doubled_node_4 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (-2,-1,1,0,0)) : False := by
  have cl : R (-2,-1,1,0,0) := h0
  have ok : certWalk doubled 0 [0, 3, 0, 3, 11, 7, 8, 10] = some ((-2,-1,1,0,0), [(1,0,0,0,0), (2,0,0,0,0), (0,1,-1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv
  · subst v
    exact doubled_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from hr) (show R (0,-1,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 hr) hr))
  · subst v
    exact doubled_node_3 R H f0 f1 bad (show R (2,0,0,0,0) from hr) (show R (0,-1,1,0,0) from (H.add_mem _ _ h0 hr))
  · subst v
    exact doubled_node_3 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (0,-1,1,0,0) from (H.neg_mem _ hr))

private theorem doubled_node_5 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (2,0,0,0,0)) (h1 : R (1,-1,1,0,0)) : False := by
  have cl : R (-2,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk doubled 0 [0, 3, 0, 3] = some ((-2,0,0,0,0), [(1,0,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact doubled_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from hr) (show R (0,-1,1,0,0) from (H.add_mem _ _ h1 (H.neg_mem _ hr)))

private theorem doubled_node_6 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (2,1,0,0,0)) (h1 : R (1,0,1,0,0)) : False := by
  have cl : R (1,0,1,0,0) := h1
  have ok : certWalk doubled 0 [2, 4, 8, 10] = some ((1,0,1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem doubled_node_7 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (1,1,0,0,0)) (h1 : R (0,0,1,0,0)) : False := by
  have cl : R (0,0,1,0,0) := h1
  have ok : certWalk doubled 0 [0, 4, 8, 10] = some ((0,0,1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem doubled_node_8 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (0,1,0,0,0)) (h1 : R (-1,0,1,0,0)) : False := by
  have cl : R (0,1,0,0,0) := h0
  have ok : certWalk doubled 0 [0, 4, 6, 10] = some ((0,1,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem doubled_node_9 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (1,0,0,0,0)) (h1 : R (0,1,0,0,0)) (h2 : R (0,0,1,0,0)) : False := by
  exact f0 (show R (1,0,0,0,0) from h0)

private theorem doubled_node_10 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (2,0,0,0,0)) (h1 : R (1,1,0,0,0)) (h2 : R (0,0,1,0,0)) : False := by
  have cl : R (0,0,1,0,0) := h2
  have ok : certWalk doubled 0 [0, 4, 8, 10] = some ((0,0,1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem doubled_node_11 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (-1,1,0,0,0)) (h1 : R (-2,0,1,0,0)) : False := by
  have cl : R (-2,0,1,0,0) := h1
  have ok : certWalk doubled 0 [0, 3, 0, 3, 0, 4, 8, 10] = some ((-2,0,1,0,0), [(1,0,0,0,0), (2,0,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv
  · subst v
    exact doubled_node_9 R H f0 f1 bad (show R (1,0,0,0,0) from hr) (show R (0,1,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h1 hr) hr))
  · subst v
    exact doubled_node_10 R H f0 f1 bad (show R (2,0,0,0,0) from hr) (show R (1,1,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (0,0,1,0,0) from (H.add_mem _ _ h1 hr))

private theorem doubled_node_12 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (-1,-1,1,0,0)) : False := by
  have cl : R (-2,-2,2,0,0) := (H.add_mem _ _ h0 h0)
  have ok : certWalk doubled 0 [0, 3, 0, 3, 11, 7, 5, 1, 11, 7, 8, 10, 0, 4, 8, 10] = some ((-2,-2,2,0,0), [(1,0,0,0,0), (2,0,0,0,0), (2,1,0,0,0), (2,2,-1,0,0), (1,1,0,0,0), (1,2,-1,0,0), (0,1,0,0,0), (0,2,-1,0,0), (0,2,-2,0,0), (0,1,-1,0,0), (0,1,-2,0,0), (0,0,1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv
  · subst v
    exact doubled_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from hr) (show R (0,-1,1,0,0) from (H.add_mem _ _ h0 hr))
  · subst v
    exact doubled_node_5 R H f0 f1 bad (show R (2,0,0,0,0) from hr) (show R (1,-1,1,0,0) from (H.add_mem _ _ h0 hr))
  · subst v
    exact doubled_node_6 R H f0 f1 bad (show R (2,1,0,0,0) from hr) (show R (1,0,1,0,0) from (H.add_mem _ _ h0 hr))
  · subst v
    exact doubled_node_7 R H f0 f1 bad (show R (1,1,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) hr))
  · subst v
    exact doubled_node_7 R H f0 f1 bad (show R (1,1,0,0,0) from hr) (show R (0,0,1,0,0) from (H.add_mem _ _ h0 hr))
  · subst v
    exact doubled_node_8 R H f0 f1 bad (show R (0,1,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (-1,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) hr))
  · subst v
    exact doubled_node_8 R H f0 f1 bad (show R (0,1,0,0,0) from hr) (show R (-1,0,1,0,0) from (H.add_mem _ _ h0 hr))
  · subst v
    exact doubled_node_11 R H f0 f1 bad (show R (-1,1,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (-2,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) hr))
  · subst v
    exact doubled_node_5 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ hr))) (show R (1,-1,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)))
  · subst v
    exact doubled_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (0,-1,1,0,0) from (H.neg_mem _ hr))
  · subst v
    exact doubled_node_6 R H f0 f1 bad (show R (2,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ hr))) (show R (1,0,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)))
  · subst v
    exact doubled_node_7 R H f0 f1 bad (show R (1,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr)) (show R (0,0,1,0,0) from hr)

private theorem doubled_node_13 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (0,-1,1,0,0)) : False := by
  exact f1 (show R (0,1,-1,0,0) from (H.neg_mem _ h0))

private theorem doubled_node_14 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (2,0,0,0,0)) (h1 : R (0,1,0,0,0)) (h2 : R (1,0,1,0,0)) : False := by
  have cl : R (0,1,0,0,0) := h1
  have ok : certWalk doubled 0 [0, 4, 6, 10] = some ((0,1,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem doubled_node_15 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (2,1,0,0,0)) (h1 : R (3,0,1,0,0)) : False := by
  have cl : R (-3,0,-1,0,0) := (H.neg_mem _ h1)
  have ok : certWalk doubled 0 [0, 3, 0, 3, 11, 9, 5, 3] = some ((-3,0,-1,0,0), [(1,0,0,0,0), (2,0,0,0,0), (2,0,1,0,0), (1,0,1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv
  · subst v
    exact doubled_node_9 R H f0 f1 bad (show R (1,0,0,0,0) from hr) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ hr)) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h1 (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact doubled_node_14 R H f0 f1 bad (show R (2,0,0,0,0) from hr) (show R (0,1,0,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr))) (show R (1,0,1,0,0) from (H.add_mem _ _ h1 (H.neg_mem _ hr)))
  · subst v
    exact doubled_node_9 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ h1 (H.neg_mem _ hr))) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) (H.neg_mem _ h1)) hr) hr)) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h1) (H.neg_mem _ h1)) hr) hr) hr))
  · subst v
    exact doubled_node_14 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ h1 (H.neg_mem _ hr))) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) hr)) (show R (1,0,1,0,0) from hr)

private theorem doubled_node_16 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (1,1,0,0,0)) (h1 : R (2,0,1,0,0)) : False := by
  have cl : R (1,1,0,0,0) := h0
  have ok : certWalk doubled 0 [2, 4, 6, 10] = some ((1,1,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem doubled_node_17 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (0,1,0,0,0)) (h1 : R (1,0,1,0,0)) : False := by
  have cl : R (0,1,0,0,0) := h0
  have ok : certWalk doubled 0 [0, 4, 6, 10] = some ((0,1,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem doubled_node_18 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (-1,1,0,0,0)) (h1 : R (0,0,1,0,0)) : False := by
  have cl : R (0,0,1,0,0) := h1
  have ok : certWalk doubled 0 [0, 4, 8, 10] = some ((0,0,1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem doubled_node_19 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (1,-1,1,0,0)) : False := by
  have cl : R (-1,1,-1,0,0) := (H.neg_mem _ h0)
  have ok : certWalk doubled 0 [0, 3, 0, 3, 11, 7, 5, 1, 11, 9, 6, 10, 2, 4, 6, 10] = some ((-1,1,-1,0,0), [(1,0,0,0,0), (2,0,0,0,0), (2,1,0,0,0), (2,0,1,0,0), (1,0,1,0,0), (1,1,0,0,0), (0,0,1,0,0), (0,1,0,0,0), (1,1,-1,0,0), (0,1,-1,0,0), (1,2,-1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv
  · subst v
    exact doubled_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from hr) (show R (0,-1,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr)))
  · subst v
    exact doubled_node_5 R H f0 f1 bad (show R (2,0,0,0,0) from hr) (show R (1,-1,1,0,0) from h0)
  · subst v
    exact doubled_node_15 R H f0 f1 bad (show R (2,1,0,0,0) from hr) (show R (3,0,1,0,0) from (H.add_mem _ _ h0 hr))
  · subst v
    exact doubled_node_16 R H f0 f1 bad (show R (1,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr)) (show R (2,0,1,0,0) from hr)
  · subst v
    exact doubled_node_17 R H f0 f1 bad (show R (0,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr)) (show R (1,0,1,0,0) from hr)
  · subst v
    exact doubled_node_16 R H f0 f1 bad (show R (1,1,0,0,0) from hr) (show R (2,0,1,0,0) from (H.add_mem _ _ h0 hr))
  · subst v
    exact doubled_node_18 R H f0 f1 bad (show R (-1,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr)) (show R (0,0,1,0,0) from hr)
  · subst v
    exact doubled_node_17 R H f0 f1 bad (show R (0,1,0,0,0) from hr) (show R (1,0,1,0,0) from (H.add_mem _ _ h0 hr))
  · subst v
    exact doubled_node_5 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (1,-1,1,0,0) from h0)
  · subst v
    exact doubled_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (0,-1,1,0,0) from (H.neg_mem _ hr))
  · subst v
    exact doubled_node_15 R H f0 f1 bad (show R (2,1,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (3,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) hr))

private theorem doubled_node_20 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R) (h0 : R (2,-1,1,0,0)) : False := by
  have cl : R (-2,1,-1,0,0) := (H.neg_mem _ h0)
  have ok : certWalk doubled 0 [0, 3, 0, 3, 11, 9, 6, 10] = some ((-2,1,-1,0,0), [(1,0,0,0,0), (2,0,0,0,0), (0,1,-1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv
  · subst v
    exact doubled_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from hr) (show R (0,-1,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact doubled_node_3 R H f0 f1 bad (show R (2,0,0,0,0) from hr) (show R (0,-1,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr)))
  · subst v
    exact doubled_node_3 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (0,-1,1,0,0) from (H.neg_mem _ hr))

private theorem doubled_node_21 (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0))
    (bad : ¬ HasWitness doubled R)  : False := by
  have cl : R (0,0,0,0,0) := H.zero_mem
  have ok : certWalk doubled 0 [0, 3, 0, 3, 11, 7, 8, 10, 2, 1, 2, 1, 11, 9, 6, 10] = some ((0,0,0,0,0), [(1,0,0,0,0), (2,0,0,0,0), (2,1,-1,0,0), (1,1,-1,0,0), (0,1,-1,0,0), (1,-1,1,0,0), (2,-1,1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv | hv
  · subst v
    exact doubled_node_0 R H f0 f1 bad (show R (1,0,0,0,0) from hr)
  · subst v
    exact doubled_node_1 R H f0 f1 bad (show R (2,0,0,0,0) from hr)
  · subst v
    exact doubled_node_4 R H f0 f1 bad (show R (-2,-1,1,0,0) from (H.neg_mem _ hr))
  · subst v
    exact doubled_node_12 R H f0 f1 bad (show R (-1,-1,1,0,0) from (H.neg_mem _ hr))
  · subst v
    exact doubled_node_13 R H f0 f1 bad (show R (0,-1,1,0,0) from (H.neg_mem _ hr))
  · subst v
    exact doubled_node_19 R H f0 f1 bad (show R (1,-1,1,0,0) from hr)
  · subst v
    exact doubled_node_20 R H f0 f1 bad (show R (2,-1,1,0,0) from hr)

theorem doubled_witness (R : V → Prop) (H : Closed R) (f0 : ¬ R (1,0,0,0,0)) (f1 : ¬ R (0,1,-1,0,0)) : HasWitness doubled R := by
  classical
  by_cases bad : HasWitness doubled R
  · exact bad
  · exact False.elim (doubled_node_21 R H f0 f1 bad)

#print axioms doubled_witness

end AbelianCover79
