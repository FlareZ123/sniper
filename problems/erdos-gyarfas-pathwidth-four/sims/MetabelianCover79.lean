import Std

namespace MetabelianCover79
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
  if !(w.length == 4 || w.length == 8 || w.length == 16 || w.length == 32) then none else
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


def prism : List Edge := [⟨0,1,(0,0,0,0,0)⟩, ⟨1,0,(0,0,0,0,0)⟩, ⟨2,3,(1,0,0,0,0)⟩, ⟨3,2,(-1,0,0,0,0)⟩, ⟨4,5,(0,1,0,0,0)⟩, ⟨5,4,(0,-1,0,0,0)⟩, ⟨0,2,(0,0,0,0,0)⟩, ⟨2,0,(0,0,0,0,0)⟩, ⟨1,3,(0,0,0,0,0)⟩, ⟨3,1,(0,0,0,0,0)⟩, ⟨2,4,(0,0,1,0,0)⟩, ⟨4,2,(0,0,-1,0,0)⟩, ⟨3,5,(0,0,0,1,0)⟩, ⟨5,3,(0,0,0,-1,0)⟩, ⟨4,0,(0,0,0,0,0)⟩, ⟨0,4,(0,0,0,0,0)⟩, ⟨5,1,(0,0,0,0,0)⟩, ⟨1,5,(0,0,0,0,0)⟩]

-- 20 exact subgroup case nodes. Each closure and child membership is proved
-- by explicit integer addition and negation; the kernel recomputes all walks.

private theorem prism_node_0 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (-1,1,1,0,0)) (h1 : R (0,0,0,1,0)) : False := by
  have cl : R (1,-1,-1,1,0) := (H.add_mem _ _ (H.neg_mem _ h0) h1)
  have ok : certWalk prism 2 [2, 12, 5, 11] = some ((1,-1,-1,1,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem prism_node_1 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (1,0,0,0,0)) (h1 : R (0,0,0,1,0)) : False := by
  have cl : R (-1,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk prism 0 [0, 8, 3, 7] = some ((-1,0,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem prism_node_2 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (1,0,0,0,0)) (h1 : R (0,1,1,0,0)) (h2 : R (0,0,0,1,0)) : False := by
  have cl : R (-1,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk prism 0 [0, 8, 3, 7] = some ((-1,0,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem prism_node_3 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (0,1,0,0,0)) (h1 : R (0,0,1,0,0)) (h2 : R (0,0,0,1,0)) : False := by
  have cl : R (0,-1,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk prism 0 [0, 17, 5, 14] = some ((0,-1,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem prism_node_4 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (1,0,0,0,0)) (h1 : R (0,1,0,0,0)) (h2 : R (0,0,1,0,0)) (h3 : R (0,0,0,1,0)) : False := by
  have cl : R (-1,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk prism 0 [0, 8, 3, 7] = some ((-1,0,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem prism_node_5 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (1,1,0,0,0)) (h1 : R (-1,0,1,0,0)) (h2 : R (0,0,0,1,0)) : False := by
  have cl : R (-1,-1,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk prism 0 [0, 8, 3, 7, 0, 17, 5, 14] = some ((-1,-1,0,0,0), [(1,0,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact prism_node_4 R H bad (show R (1,0,0,0,0) from hr) (show R (0,1,0,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ h1 hr)) (show R (0,0,0,1,0) from h2)

private theorem prism_node_6 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (0,1,1,0,0)) (h1 : R (0,0,0,1,0)) : False := by
  have cl : R (0,1,1,-1,0) := (H.add_mem _ _ h0 (H.neg_mem _ h1))
  have ok : certWalk prism 0 [0, 8, 3, 10, 4, 13, 9, 1, 15, 11, 2, 9, 1, 6, 10, 14] = some ((0,1,1,-1,0), [(1,-1,-1,1,0), (0,1,0,-1,0), (1,1,0,-1,0), (1,0,-1,0,0), (1,0,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv
  · subst v
    exact prism_node_2 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) hr)) (show R (0,1,1,0,0) from h0) (show R (0,0,0,1,0) from h1)
  · subst v
    exact prism_node_3 R H bad (show R (0,1,0,0,0) from (H.add_mem _ _ h1 hr)) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) (H.neg_mem _ hr))) (show R (0,0,0,1,0) from h1)
  · subst v
    exact prism_node_5 R H bad (show R (1,1,0,0,0) from (H.add_mem _ _ h1 hr)) (show R (-1,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) (H.neg_mem _ hr))) (show R (0,0,0,1,0) from h1)
  · subst v
    exact prism_node_5 R H bad (show R (1,1,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (-1,0,1,0,0) from (H.neg_mem _ hr)) (show R (0,0,0,1,0) from h1)
  · subst v
    exact prism_node_2 R H bad (show R (1,0,0,0,0) from hr) (show R (0,1,1,0,0) from h0) (show R (0,0,0,1,0) from h1)

private theorem prism_node_7 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (0,0,0,1,0)) : False := by
  have cl : R (0,0,0,2,0) := (H.add_mem _ _ h0 h0)
  have ok : certWalk prism 0 [0, 8, 12, 5, 11, 2, 12, 16, 1, 6, 10, 4, 16, 8, 3, 7] = some ((0,0,0,2,0), [(1,-1,-1,2,0), (1,0,0,2,0), (1,-1,-1,1,0), (1,0,0,1,0), (0,1,1,1,0), (0,1,1,0,0), (1,-1,-1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv | hv
  · subst v
    exact prism_node_0 R H bad (show R (-1,1,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) (H.neg_mem _ hr))) (show R (0,0,0,1,0) from h0)
  · subst v
    exact prism_node_1 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) hr)) (show R (0,0,0,1,0) from h0)
  · subst v
    exact prism_node_0 R H bad (show R (-1,1,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr))) (show R (0,0,0,1,0) from h0)
  · subst v
    exact prism_node_1 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr)) (show R (0,0,0,1,0) from h0)
  · subst v
    exact prism_node_6 R H bad (show R (0,1,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr)) (show R (0,0,0,1,0) from h0)
  · subst v
    exact prism_node_6 R H bad (show R (0,1,1,0,0) from hr) (show R (0,0,0,1,0) from h0)
  · subst v
    exact prism_node_0 R H bad (show R (-1,1,1,0,0) from (H.neg_mem _ hr)) (show R (0,0,0,1,0) from h0)

private theorem prism_node_8 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (1,0,0,0,0)) (h1 : R (0,0,1,0,0)) (h2 : R (0,0,0,1,0)) : False := by
  have cl : R (-1,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk prism 0 [0, 8, 3, 7] = some ((-1,0,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem prism_node_9 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (-1,1,0,0,0)) (h1 : R (0,0,1,0,0)) (h2 : R (0,0,0,1,0)) : False := by
  have cl : R (1,-1,-1,1,0) := (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h1)) h2)
  have ok : certWalk prism 2 [2, 12, 5, 11] = some ((1,-1,-1,1,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem prism_node_10 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (0,0,1,0,0)) (h1 : R (0,0,0,1,0)) : False := by
  have cl : R (0,0,-1,-1,0) := (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h1))
  have ok : certWalk prism 0 [0, 8, 3, 7, 15, 4, 13, 9, 1, 6, 2, 9, 17, 5, 11, 7] = some ((0,0,-1,-1,0), [(1,0,0,0,0), (1,-1,0,1,0), (0,1,0,-1,0), (1,0,-1,-1,0), (1,0,0,-1,0), (1,-1,-1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv
  · subst v
    exact prism_node_8 R H bad (show R (1,0,0,0,0) from hr) (show R (0,0,1,0,0) from h0) (show R (0,0,0,1,0) from h1)
  · subst v
    exact prism_node_9 R H bad (show R (-1,1,0,0,0) from (H.add_mem _ _ h1 (H.neg_mem _ hr))) (show R (0,0,1,0,0) from h0) (show R (0,0,0,1,0) from h1)
  · subst v
    exact prism_node_3 R H bad (show R (0,1,0,0,0) from (H.add_mem _ _ h1 hr)) (show R (0,0,1,0,0) from h0) (show R (0,0,0,1,0) from h1)
  · subst v
    exact prism_node_8 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h1) hr)) (show R (0,0,1,0,0) from h0) (show R (0,0,0,1,0) from h1)
  · subst v
    exact prism_node_8 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ h1 hr)) (show R (0,0,1,0,0) from h0) (show R (0,0,0,1,0) from h1)
  · subst v
    exact prism_node_9 R H bad (show R (-1,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from h0) (show R (0,0,0,1,0) from h1)

private theorem prism_node_11 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (0,0,1,1,0)) : False := by
  have cl : R (0,0,1,1,0) := h0
  have ok : certWalk prism 0 [0, 8, 12, 16, 1, 6, 10, 14] = some ((0,0,1,1,0), [(0,0,0,1,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact prism_node_10 R H bad (show R (0,0,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr))) (show R (0,0,0,1,0) from hr)

private theorem prism_node_12 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (1,0,0,0,0)) (h1 : R (0,0,1,0,0)) : False := by
  have cl : R (-1,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk prism 0 [0, 8, 3, 7] = some ((-1,0,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem prism_node_13 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (0,0,1,0,0)) (h1 : R (1,-1,0,1,0)) : False := by
  have cl : R (1,-1,-1,1,0) := (H.add_mem _ _ (H.neg_mem _ h0) h1)
  have ok : certWalk prism 2 [2, 12, 5, 11] = some ((1,-1,-1,1,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem prism_node_14 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (1,0,0,0,0)) (h1 : R (0,0,1,0,0)) (h2 : R (0,-1,0,1,0)) : False := by
  have cl : R (-1,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk prism 0 [0, 8, 3, 7] = some ((-1,0,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem prism_node_15 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (-1,1,0,0,0)) (h1 : R (0,0,1,0,0)) (h2 : R (-1,0,0,1,0)) : False := by
  have cl : R (-1,0,1,1,0) := (H.add_mem _ _ h1 h2)
  have ok : certWalk prism 0 [0, 8, 12, 16, 8, 3, 10, 14] = some ((-1,0,1,1,0), [(0,0,0,1,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact prism_node_4 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h2) hr)) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h2)) hr)) (show R (0,0,1,0,0) from h1) (show R (0,0,0,1,0) from hr)

private theorem prism_node_16 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (0,0,1,0,0)) (h1 : R (0,-1,0,1,0)) : False := by
  have cl : R (0,0,-2,0,0) := (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0))
  have ok : certWalk prism 0 [0, 8, 3, 7, 15, 4, 16, 1, 15, 11, 2, 9, 17, 5, 11, 7] = some ((0,0,-2,0,0), [(1,0,0,0,0), (1,-1,0,0,0), (0,1,-1,0,0), (1,0,-2,0,0), (0,1,0,0,0), (1,0,-1,0,0), (1,-1,-1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv | hv
  · subst v
    exact prism_node_14 R H bad (show R (1,0,0,0,0) from hr) (show R (0,0,1,0,0) from h0) (show R (0,-1,0,1,0) from h1)
  · subst v
    exact prism_node_15 R H bad (show R (-1,1,0,0,0) from (H.neg_mem _ hr)) (show R (0,0,1,0,0) from h0) (show R (-1,0,0,1,0) from (H.add_mem _ _ h1 (H.neg_mem _ hr)))
  · subst v
    exact prism_node_3 R H bad (show R (0,1,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (0,0,1,0,0) from h0) (show R (0,0,0,1,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h1) hr))
  · subst v
    exact prism_node_14 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) hr)) (show R (0,0,1,0,0) from h0) (show R (0,-1,0,1,0) from h1)
  · subst v
    exact prism_node_3 R H bad (show R (0,1,0,0,0) from hr) (show R (0,0,1,0,0) from h0) (show R (0,0,0,1,0) from (H.add_mem _ _ h1 hr))
  · subst v
    exact prism_node_14 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (0,0,1,0,0) from h0) (show R (0,-1,0,1,0) from h1)
  · subst v
    exact prism_node_15 R H bad (show R (-1,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from h0) (show R (-1,0,0,1,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) h1) (H.neg_mem _ hr)))

private theorem prism_node_17 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (0,0,1,0,0)) : False := by
  have cl : R (0,0,-2,0,0) := (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0))
  have ok : certWalk prism 0 [0, 8, 3, 7, 15, 4, 13, 9, 1, 15, 11, 2, 12, 5, 11, 7] = some ((0,0,-2,0,0), [(1,0,0,0,0), (1,-1,0,1,0), (0,1,-1,-1,0), (1,0,-2,0,0), (0,1,0,-1,0), (1,0,-1,0,0), (1,-1,-1,1,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv | hv
  · subst v
    exact prism_node_12 R H bad (show R (1,0,0,0,0) from hr) (show R (0,0,1,0,0) from h0)
  · subst v
    exact prism_node_13 R H bad (show R (0,0,1,0,0) from h0) (show R (1,-1,0,1,0) from hr)
  · subst v
    exact prism_node_16 R H bad (show R (0,0,1,0,0) from h0) (show R (0,-1,0,1,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)))
  · subst v
    exact prism_node_12 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) hr)) (show R (0,0,1,0,0) from h0)
  · subst v
    exact prism_node_16 R H bad (show R (0,0,1,0,0) from h0) (show R (0,-1,0,1,0) from (H.neg_mem _ hr))
  · subst v
    exact prism_node_12 R H bad (show R (1,0,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (0,0,1,0,0) from h0)
  · subst v
    exact prism_node_13 R H bad (show R (0,0,1,0,0) from h0) (show R (1,-1,0,1,0) from (H.add_mem _ _ h0 hr))

private theorem prism_node_18 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R) (h0 : R (0,0,-1,1,0)) : False := by
  have cl : R (0,0,-1,1,0) := h0
  have ok : certWalk prism 0 [0, 8, 12, 16, 1, 15, 11, 7] = some ((0,0,-1,1,0), [(0,0,0,1,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact prism_node_10 R H bad (show R (0,0,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr)) (show R (0,0,0,1,0) from hr)

private theorem prism_node_19 (R : V → Prop) (H : Closed R) 
    (bad : ¬ HasWitness prism R)  : False := by
  have cl : R (0,0,0,0,0) := H.zero_mem
  have ok : certWalk prism 0 [0, 8, 12, 16, 1, 6, 10, 14, 0, 17, 13, 9, 1, 15, 11, 7] = some ((0,0,0,0,0), [(0,0,0,1,0), (0,0,1,1,0), (0,0,1,0,0), (0,0,1,-1,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv
  · subst v
    exact prism_node_7 R H bad (show R (0,0,0,1,0) from hr)
  · subst v
    exact prism_node_11 R H bad (show R (0,0,1,1,0) from hr)
  · subst v
    exact prism_node_17 R H bad (show R (0,0,1,0,0) from hr)
  · subst v
    exact prism_node_18 R H bad (show R (0,0,-1,1,0) from (H.neg_mem _ hr))

theorem prism_witness (R : V → Prop) (H : Closed R)  : HasWitness prism R := by
  classical
  by_cases bad : HasWitness prism R
  · exact bad
  · exact False.elim (prism_node_19 R H bad)

#print axioms prism_witness

def ladder : List Edge := [⟨0,1,(0,0,0,0,0)⟩, ⟨1,0,(0,0,0,0,0)⟩, ⟨2,3,(1,0,0,0,0)⟩, ⟨3,2,(-1,0,0,0,0)⟩, ⟨4,5,(0,1,0,0,0)⟩, ⟨5,4,(0,-1,0,0,0)⟩, ⟨6,7,(0,0,1,0,0)⟩, ⟨7,6,(0,0,-1,0,0)⟩, ⟨0,2,(0,0,0,0,0)⟩, ⟨2,0,(0,0,0,0,0)⟩, ⟨1,3,(0,0,0,0,0)⟩, ⟨3,1,(0,0,0,0,0)⟩, ⟨2,4,(0,0,0,0,0)⟩, ⟨4,2,(0,0,0,0,0)⟩, ⟨3,5,(0,0,0,0,0)⟩, ⟨5,3,(0,0,0,0,0)⟩, ⟨4,6,(0,0,0,0,0)⟩, ⟨6,4,(0,0,0,0,0)⟩, ⟨5,7,(0,0,0,0,0)⟩, ⟨7,5,(0,0,0,0,0)⟩]

-- 45 exact subgroup case nodes. Each closure and child membership is proved
-- by explicit integer addition and negation; the kernel recomputes all walks.

private theorem ladder_node_0 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (-1,1,0,0,0)) : False := by
  have cl : R (1,-1,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk ladder 2 [2, 14, 5, 13] = some ((1,-1,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem ladder_node_1 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (1,0,0,0,0)) (h1 : R (0,-2,1,0,0)) : False := by
  have cl : R (-1,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk ladder 0 [0, 10, 3, 9] = some ((-1,0,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem ladder_node_2 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (1,0,0,0,0)) (h1 : R (0,1,0,0,0)) (h2 : R (0,0,1,0,0)) : False := by
  exact f0 (show R (0,1,0,0,0) from h1)

private theorem ladder_node_3 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (-2,1,0,0,0)) (h1 : R (-4,0,1,0,0)) : False := by
  have cl : R (-2,1,0,0,0) := h0
  have ok : certWalk ladder 0 [0, 10, 3, 12, 4, 15, 3, 9] = some ((-2,1,0,0,0), [(1,-1,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact ladder_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)))

private theorem ladder_node_4 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (0,1,0,0,0)) (h1 : R (0,0,1,0,0)) : False := by
  exact f0 (show R (0,1,0,0,0) from h0)

private theorem ladder_node_5 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (-1,1,0,0,0)) (h1 : R (-2,0,1,0,0)) : False := by
  have cl : R (1,-1,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk ladder 2 [2, 14, 5, 13] = some ((1,-1,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem ladder_node_6 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (2,0,0,0,0)) (h1 : R (1,1,0,0,0)) (h2 : R (0,0,1,0,0)) : False := by
  have cl : R (1,-1,0,0,0) := (H.add_mem _ _ h0 (H.neg_mem _ h1))
  have ok : certWalk ladder 2 [2, 14, 5, 13] = some ((1,-1,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem ladder_node_7 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (1,1,0,0,0)) (h1 : R (2,0,1,0,0)) : False := by
  have cl : R (-2,0,-1,0,0) := (H.neg_mem _ h1)
  have ok : certWalk ladder 0 [0, 10, 3, 9, 0, 10, 3, 9, 0, 10, 14, 18, 7, 17, 13, 9] = some ((-2,0,-1,0,0), [(1,0,0,0,0), (2,0,0,0,0), (1,0,1,0,0), (0,0,1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv
  · subst v
    exact ladder_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from hr) (show R (0,1,0,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h1 (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_6 R H f0 f1 bad (show R (2,0,0,0,0) from hr) (show R (1,1,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ h1 (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ h1 (H.neg_mem _ hr))) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) hr)) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h1) hr) hr))
  · subst v
    exact ladder_node_6 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ h1 (H.neg_mem _ hr))) (show R (1,1,0,0,0) from h0) (show R (0,0,1,0,0) from hr)

private theorem ladder_node_8 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (4,0,0,0,0)) (h1 : R (2,1,0,0,0)) (h2 : R (0,0,1,0,0)) : False := by
  have cl : R (0,0,-1,0,0) := (H.neg_mem _ h2)
  have ok : certWalk ladder 0 [0, 10, 14, 18, 7, 17, 13, 9] = some ((0,0,-1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem ladder_node_9 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (3,0,0,0,0)) (h1 : R (2,1,0,0,0)) (h2 : R (1,0,1,0,0)) : False := by
  have cl : R (1,-1,0,0,0) := (H.add_mem _ _ h0 (H.neg_mem _ h1))
  have ok : certWalk ladder 2 [2, 14, 5, 13] = some ((1,-1,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem ladder_node_10 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (2,1,0,0,0)) (h1 : R (4,0,1,0,0)) : False := by
  have cl : R (-2,1,-1,0,0) := (H.add_mem _ _ h0 (H.neg_mem _ h1))
  have ok : certWalk ladder 0 [0, 10, 3, 12, 4, 15, 3, 9, 0, 10, 14, 18, 7, 17, 13, 9] = some ((-2,1,-1,0,0), [(2,-1,0,0,0), (1,-1,0,0,0), (1,-1,1,0,0), (1,0,0,0,0), (0,0,1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv
  · subst v
    exact ladder_node_8 R H f0 f1 bad (show R (4,0,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (2,1,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) h1) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_9 R H f0 f1 bad (show R (3,0,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (2,1,0,0,0) from h0) (show R (1,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) h1) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) h1) (H.neg_mem _ hr))) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) (H.neg_mem _ h1)) (H.neg_mem _ h1)) hr) hr)) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) h0) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) hr) hr) hr) hr))
  · subst v
    exact ladder_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from hr) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ hr)) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h1 (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_8 R H f0 f1 bad (show R (4,0,0,0,0) from (H.add_mem _ _ h1 (H.neg_mem _ hr))) (show R (2,1,0,0,0) from h0) (show R (0,0,1,0,0) from hr)

private theorem ladder_node_11 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (2,0,0,0,0)) (h1 : R (0,-2,1,0,0)) : False := by
  have cl : R (-2,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk ladder 0 [0, 10, 3, 9, 0, 10, 3, 9] = some ((-2,0,0,0,0), [(1,0,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact ladder_node_1 R H f0 f1 bad (show R (1,0,0,0,0) from hr) (show R (0,-2,1,0,0) from h1)

private theorem ladder_node_12 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (0,-2,1,0,0)) : False := by
  have cl : R (0,0,0,0,0) := H.zero_mem
  have ok : certWalk ladder 0 [0, 10, 3, 9, 0, 10, 3, 12, 4, 15, 11, 1, 8, 2, 14, 5, 16, 6, 19, 5, 13, 2, 11, 1, 8, 12, 4, 18, 7, 17, 13, 9] = some ((0,0,0,0,0), [(1,0,0,0,0), (2,-1,0,0,0), (0,1,-1,0,0), (1,-1,0,0,0), (1,-1,1,0,0), (0,1,0,0,0), (2,-1,1,0,0), (2,0,0,0,0), (2,-2,1,0,0), (1,-2,1,0,0), (1,1,-1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv
  · subst v
    exact ladder_node_1 R H f0 f1 bad (show R (1,0,0,0,0) from hr) (show R (0,-2,1,0,0) from h0)
  · subst v
    exact ladder_node_3 R H f0 f1 bad (show R (-2,1,0,0,0) from (H.neg_mem _ hr)) (show R (-4,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_4 R H f0 f1 bad (show R (0,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_5 R H f0 f1 bad (show R (-1,1,0,0,0) from (H.neg_mem _ hr)) (show R (-2,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_7 R H f0 f1 bad (show R (1,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr)) (show R (2,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) hr) hr))
  · subst v
    exact ladder_node_4 R H f0 f1 bad (show R (0,1,0,0,0) from hr) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 hr) hr))
  · subst v
    exact ladder_node_10 R H f0 f1 bad (show R (2,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr)) (show R (4,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) hr) hr))
  · subst v
    exact ladder_node_11 R H f0 f1 bad (show R (2,0,0,0,0) from hr) (show R (0,-2,1,0,0) from h0)
  · subst v
    exact ladder_node_11 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr)) (show R (0,-2,1,0,0) from h0)
  · subst v
    exact ladder_node_1 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr)) (show R (0,-2,1,0,0) from h0)
  · subst v
    exact ladder_node_5 R H f0 f1 bad (show R (-1,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (-2,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)) (H.neg_mem _ hr)))

private theorem ladder_node_13 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (0,1,0,0,0)) : False := by
  exact f0 (show R (0,1,0,0,0) from h0)

private theorem ladder_node_14 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (0,1,0,0,0)) (h1 : R (-1,0,1,0,0)) : False := by
  exact f0 (show R (0,1,0,0,0) from h0)

private theorem ladder_node_15 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (1,1,0,0,0)) (h1 : R (1,0,1,0,0)) : False := by
  have cl : R (0,1,-1,0,0) := (H.add_mem _ _ h0 (H.neg_mem _ h1))
  have ok : certWalk ladder 4 [4, 18, 7, 17] = some ((0,1,-1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem ladder_node_16 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (-1,-2,1,0,0)) : False := by
  have cl : R (-1,-2,1,0,0) := h0
  have ok : certWalk ladder 0 [0, 10, 3, 12, 16, 6, 19, 5, 13, 9, 0, 10, 14, 5, 13, 9] = some ((-1,-2,1,0,0), [(1,1,-1,0,0), (0,1,-1,0,0), (0,2,-1,0,0), (0,1,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv
  · subst v
    exact ladder_node_14 R H f0 f1 bad (show R (0,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (-1,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_15 R H f0 f1 bad (show R (1,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (1,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_1 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (0,-2,1,0,0) from (H.neg_mem _ hr))
  · subst v
    exact ladder_node_14 R H f0 f1 bad (show R (0,1,0,0,0) from hr) (show R (-1,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 hr) hr))

private theorem ladder_node_17 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (1,0,0,0,0)) (h1 : R (0,1,0,0,0)) : False := by
  exact f0 (show R (0,1,0,0,0) from h1)

private theorem ladder_node_18 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (2,0,0,0,0)) (h1 : R (1,1,0,0,0)) : False := by
  have cl : R (1,-1,0,0,0) := (H.add_mem _ _ h0 (H.neg_mem _ h1))
  have ok : certWalk ladder 2 [2, 14, 5, 13] = some ((1,-1,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem ladder_node_19 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (2,0,0,0,0)) (h1 : R (1,1,0,0,0)) (h2 : R (1,0,1,0,0)) : False := by
  exact f1 (show R (-1,0,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) h2))

private theorem ladder_node_20 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (1,1,0,0,0)) (h1 : R (3,0,1,0,0)) : False := by
  have cl : R (1,-2,1,0,0) := (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) h1)
  have ok : certWalk ladder 2 [2, 14, 5, 16, 6, 19, 5, 13] = some ((1,-2,1,0,0), [(0,1,-1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact ladder_node_19 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) h1) hr)) (show R (1,1,0,0,0) from h0) (show R (1,0,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr)))

private theorem ladder_node_21 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (3,0,0,0,0)) (h1 : R (1,1,0,0,0)) (h2 : R (1,0,1,0,0)) : False := by
  have cl : R (0,1,-1,0,0) := (H.add_mem _ _ h1 (H.neg_mem _ h2))
  have ok : certWalk ladder 4 [4, 18, 7, 17] = some ((0,1,-1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem ladder_node_22 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (4,0,0,0,0)) (h1 : R (1,1,0,0,0)) (h2 : R (0,0,1,0,0)) : False := by
  have cl : R (0,0,-1,0,0) := (H.neg_mem _ h2)
  have ok : certWalk ladder 0 [0, 10, 14, 18, 7, 17, 13, 9] = some ((0,0,-1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem ladder_node_23 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (5,0,0,0,0)) (h1 : R (1,1,0,0,0)) (h2 : R (4,0,1,0,0)) : False := by
  exact f1 (show R (-1,0,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) h2))

private theorem ladder_node_24 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (1,1,0,0,0)) (h1 : R (4,0,1,0,0)) : False := by
  have cl : R (0,-4,1,0,0) := (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1)
  have ok : certWalk ladder 0 [0, 10, 3, 9, 0, 10, 3, 9, 0, 10, 14, 5, 16, 6, 19, 5, 13, 2, 14, 5, 16, 6, 19, 5, 13, 2, 14, 18, 7, 17, 13, 9] = some ((0,-4,1,0,0), [(1,0,0,0,0), (2,0,0,0,0), (1,2,-1,0,0), (0,4,-2,0,0), (1,-4,1,0,0), (0,2,-1,0,0), (1,-4,2,0,0), (2,-4,1,0,0), (1,-2,1,0,0), (2,-4,2,0,0), (0,1,-1,0,0), (1,-3,2,0,0), (2,-3,1,0,0), (1,-1,0,0,0), (2,-2,0,0,0), (1,0,-1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv
  · subst v
    exact ladder_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from hr) (show R (0,1,0,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h1 (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_6 R H f0 f1 bad (show R (2,0,0,0,0) from hr) (show R (1,1,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h1 (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_21 R H f0 f1 bad (show R (3,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) h1) hr)) (show R (1,1,0,0,0) from h0) (show R (1,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_22 R H f0 f1 bad (show R (4,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) h1) hr)) (show R (1,1,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) h0) (H.neg_mem _ h1)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) h0) (H.neg_mem _ h1)) hr)) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) h1) h1) h1) h1) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_6 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) h1) hr)) (show R (1,1,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) h0) (H.neg_mem _ h1)) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_21 R H f0 f1 bad (show R (3,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) h1) (H.neg_mem _ hr))) (show R (1,1,0,0,0) from h0) (show R (1,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) h0) (H.neg_mem _ h1)) hr))
  · subst v
    exact ladder_node_6 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) h0) (H.neg_mem _ h1)) hr)) (show R (1,1,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) h1) h1) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) h1) (H.neg_mem _ hr))) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) (H.neg_mem _ h1)) hr)) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) h0) h0) h0) h0) h0) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) hr) hr) hr) hr))
  · subst v
    exact ladder_node_6 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) h1) (H.neg_mem _ hr))) (show R (1,1,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) h0) h0) h0) h0) h0) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) hr) hr))
  · subst v
    exact ladder_node_21 R H f0 f1 bad (show R (3,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) h1) hr)) (show R (1,1,0,0,0) from h0) (show R (1,0,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_22 R H f0 f1 bad (show R (4,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) h1) (H.neg_mem _ hr))) (show R (1,1,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) (H.neg_mem _ h1)) hr))
  · subst v
    exact ladder_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) (H.neg_mem _ h1)) hr)) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) h1) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) h1) h1) h1) h1) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_6 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (1,1,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) h1) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_22 R H f0 f1 bad (show R (4,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) hr)) (show R (1,1,0,0,0) from h0) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) h1) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_23 R H f0 f1 bad (show R (5,0,0,0,0) from (H.add_mem _ _ h1 hr)) (show R (1,1,0,0,0) from h0) (show R (4,0,1,0,0) from h1)

private theorem ladder_node_25 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (1,1,0,0,0)) (h1 : R (0,0,1,0,0)) : False := by
  have cl : R (0,0,-1,0,0) := (H.neg_mem _ h1)
  have ok : certWalk ladder 0 [0, 10, 14, 18, 7, 17, 13, 9] = some ((0,0,-1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem ladder_node_26 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (1,1,0,0,0)) : False := by
  have cl : R (-2,-2,0,0,0) := (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0))
  have ok : certWalk ladder 0 [0, 10, 3, 9, 0, 10, 3, 9, 0, 10, 14, 5, 16, 6, 19, 5, 13, 2, 14, 5, 13, 9, 0, 10, 3, 12, 4, 18, 7, 17, 13, 9] = some ((-2,-2,0,0,0), [(1,0,0,0,0), (2,0,0,0,0), (1,3,-1,0,0), (1,2,-1,0,0), (0,3,-1,0,0), (1,2,0,0,0), (0,2,-1,0,0), (1,-3,1,0,0), (0,2,0,0,0), (1,-2,1,0,0), (0,1,-1,0,0), (0,1,0,0,0), (1,-1,0,0,0), (0,0,1,0,0), (1,-1,1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv
  · subst v
    exact ladder_node_17 R H f0 f1 bad (show R (1,0,0,0,0) from hr) (show R (0,1,0,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_18 R H f0 f1 bad (show R (2,0,0,0,0) from hr) (show R (1,1,0,0,0) from h0)
  · subst v
    exact ladder_node_7 R H f0 f1 bad (show R (1,1,0,0,0) from h0) (show R (2,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_15 R H f0 f1 bad (show R (1,1,0,0,0) from h0) (show R (1,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_20 R H f0 f1 bad (show R (1,1,0,0,0) from h0) (show R (3,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_17 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) (H.neg_mem _ hr))) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr))
  · subst v
    exact ladder_node_7 R H f0 f1 bad (show R (1,1,0,0,0) from h0) (show R (2,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_24 R H f0 f1 bad (show R (1,1,0,0,0) from h0) (show R (4,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) hr))
  · subst v
    exact ladder_node_18 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) (H.neg_mem _ hr))) (show R (1,1,0,0,0) from h0)
  · subst v
    exact ladder_node_20 R H f0 f1 bad (show R (1,1,0,0,0) from h0) (show R (3,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) hr))
  · subst v
    exact ladder_node_15 R H f0 f1 bad (show R (1,1,0,0,0) from h0) (show R (1,0,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_17 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr))) (show R (0,1,0,0,0) from hr)
  · subst v
    exact ladder_node_18 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (1,1,0,0,0) from h0)
  · subst v
    exact ladder_node_25 R H f0 f1 bad (show R (1,1,0,0,0) from h0) (show R (0,0,1,0,0) from hr)
  · subst v
    exact ladder_node_7 R H f0 f1 bad (show R (1,1,0,0,0) from h0) (show R (2,0,1,0,0) from (H.add_mem _ _ h0 hr))

private theorem ladder_node_27 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (1,0,0,0,0)) : False := by
  have cl : R (-1,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk ladder 0 [0, 10, 3, 9] = some ((-1,0,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem ladder_node_28 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (1,0,0,0,0)) (h1 : R (0,-1,1,0,0)) : False := by
  have cl : R (-1,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk ladder 0 [0, 10, 3, 9] = some ((-1,0,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem ladder_node_29 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (-2,1,0,0,0)) (h1 : R (-3,0,1,0,0)) : False := by
  have cl : R (-2,1,0,0,0) := h0
  have ok : certWalk ladder 0 [0, 10, 3, 12, 4, 15, 3, 9] = some ((-2,1,0,0,0), [(1,-1,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact ladder_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)))

private theorem ladder_node_30 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (2,0,0,0,0)) (h1 : R (1,-1,1,0,0)) : False := by
  have cl : R (-2,0,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk ladder 0 [0, 10, 3, 9, 0, 10, 3, 9] = some ((-2,0,0,0,0), [(1,0,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact ladder_node_28 R H f0 f1 bad (show R (1,0,0,0,0) from hr) (show R (0,-1,1,0,0) from (H.add_mem _ _ h1 (H.neg_mem _ hr)))

private theorem ladder_node_31 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (3,0,0,0,0)) (h1 : R (0,1,0,0,0)) (h2 : R (2,0,1,0,0)) : False := by
  exact f0 (show R (0,1,0,0,0) from h1)

private theorem ladder_node_32 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (-3,1,0,0,0)) (h1 : R (-4,0,1,0,0)) : False := by
  have cl : R (-2,2,-1,0,0) := (H.add_mem _ _ (H.add_mem _ _ h0 h0) (H.neg_mem _ h1))
  have ok : certWalk ladder 0 [0, 10, 3, 9, 0, 10, 3, 12, 4, 15, 11, 1, 8, 2, 14, 5, 16, 6, 19, 15, 3, 12, 4, 18, 7, 17, 4, 18, 7, 17, 13, 9] = some ((-2,2,-1,0,0), [(1,0,0,0,0), (2,-1,0,0,0), (1,-1,0,0,0), (1,0,-1,0,0), (1,-2,1,0,0), (0,1,0,0,0), (0,0,1,0,0), (0,2,-1,0,0), (1,-1,1,0,0), (0,1,-1,0,0), (0,2,-2,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv
  · subst v
    exact ladder_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from hr) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 hr) hr) hr)) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h1 hr) hr) hr) hr))
  · subst v
    exact ladder_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_6 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (1,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) h1) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_31 R H f0 f1 bad (show R (3,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h1) (H.neg_mem _ hr))) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) (H.neg_mem _ hr))) (show R (2,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h1) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) h1) (H.neg_mem _ hr))) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) h1) h1) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) h1) h1) h1) h1) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_31 R H f0 f1 bad (show R (3,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr)) (show R (0,1,0,0,0) from hr) (show R (2,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) h1) hr) hr))
  · subst v
    exact ladder_node_22 R H f0 f1 bad (show R (4,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h1) hr)) (show R (1,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) hr)) (show R (0,0,1,0,0) from hr)
  · subst v
    exact ladder_node_6 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) h1) hr)) (show R (1,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) h1) hr) hr)) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) h1) h1) hr) hr))
  · subst v
    exact ladder_node_6 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) hr)) (show R (1,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) (H.neg_mem _ h1)) (H.neg_mem _ h1)) hr) hr)) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) (H.neg_mem _ h1)) hr) hr))
  · subst v
    exact ladder_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) (H.neg_mem _ hr))) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) h0) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) h0) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_6 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ hr))) (show R (1,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) h0) h0) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ hr)) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) h0) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ hr)) (H.neg_mem _ hr)))

private theorem ladder_node_33 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (-1,-1,1,0,0)) : False := by
  have cl : R (-3,-3,3,0,0) := (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0)
  have ok : certWalk ladder 0 [0, 10, 3, 9, 0, 10, 3, 12, 4, 15, 3, 12, 16, 6, 19, 5, 16, 6, 19, 5, 13, 9, 0, 10, 14, 5, 16, 6, 19, 5, 13, 9] = some ((-3,-3,3,0,0), [(1,0,0,0,0), (3,1,-2,0,0), (2,-1,0,0,0), (2,1,-2,0,0), (2,3,-3,0,0), (1,-1,0,0,0), (1,1,-2,0,0), (1,3,-3,0,0), (1,0,-1,0,0), (1,2,-2,0,0), (0,2,-2,0,0), (0,4,-3,0,0), (0,1,-1,0,0), (0,3,-2,0,0), (0,2,-1,0,0), (0,1,0,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv
  · subst v
    exact ladder_node_28 R H f0 f1 bad (show R (1,0,0,0,0) from hr) (show R (0,-1,1,0,0) from (H.add_mem _ _ h0 hr))
  · subst v
    exact ladder_node_5 R H f0 f1 bad (show R (-1,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ hr))) (show R (-2,0,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_29 R H f0 f1 bad (show R (-2,1,0,0,0) from (H.neg_mem _ hr)) (show R (-3,0,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_14 R H f0 f1 bad (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ hr))) (show R (-1,0,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_28 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ hr))) (show R (0,-1,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_5 R H f0 f1 bad (show R (-1,1,0,0,0) from (H.neg_mem _ hr)) (show R (-2,0,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_25 R H f0 f1 bad (show R (1,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_30 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ hr))) (show R (1,-1,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_14 R H f0 f1 bad (show R (0,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (-1,0,1,0,0) from (H.neg_mem _ hr))
  · subst v
    exact ladder_node_28 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ hr))) (show R (0,-1,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_30 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ hr))) (show R (1,-1,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_32 R H f0 f1 bad (show R (-3,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) hr)) (show R (-4,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) h0) hr))
  · subst v
    exact ladder_node_28 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (0,-1,1,0,0) from (H.neg_mem _ hr))
  · subst v
    exact ladder_node_29 R H f0 f1 bad (show R (-2,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) hr)) (show R (-3,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) hr))
  · subst v
    exact ladder_node_5 R H f0 f1 bad (show R (-1,1,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (-2,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) hr))
  · subst v
    exact ladder_node_14 R H f0 f1 bad (show R (0,1,0,0,0) from hr) (show R (-1,0,1,0,0) from (H.add_mem _ _ h0 hr))

private theorem ladder_node_34 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (0,-1,1,0,0)) : False := by
  have cl : R (0,1,-1,0,0) := (H.neg_mem _ h0)
  have ok : certWalk ladder 4 [4, 18, 7, 17] = some ((0,1,-1,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem ladder_node_35 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (-3,1,0,0,0)) (h1 : R (-2,0,1,0,0)) : False := by
  have cl : R (0,2,-3,0,0) := (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1))
  have ok : certWalk ladder 0 [0, 10, 14, 18, 7, 17, 4, 18, 7, 17, 4, 18, 7, 17, 13, 9] = some ((0,2,-3,0,0), [(0,1,-1,0,0), (0,2,-2,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv
  · subst v
    exact ladder_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) h1) hr)) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) h1) h1) h1) hr) hr) hr)) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) h1) h1) h1) hr) hr))
  · subst v
    exact ladder_node_6 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) h1) h1) hr)) (show R (1,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) h1) h1) h1) hr) hr)) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) h1) h1) h1) hr))

private theorem ladder_node_36 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (-2,1,0,0,0)) (h1 : R (-1,0,1,0,0)) : False := by
  exact f1 (show R (-1,0,1,0,0) from h1)

private theorem ladder_node_37 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (-1,1,0,0,0)) (h1 : R (0,0,1,0,0)) : False := by
  have cl : R (1,-1,0,0,0) := (H.neg_mem _ h0)
  have ok : certWalk ladder 2 [2, 14, 5, 13] = some ((1,-1,0,0,0), []) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp at hv

private theorem ladder_node_38 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (0,1,0,0,0)) (h1 : R (1,0,1,0,0)) : False := by
  exact f0 (show R (0,1,0,0,0) from h0)

private theorem ladder_node_39 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (2,0,0,0,0)) (h1 : R (0,1,0,0,0)) (h2 : R (1,0,1,0,0)) : False := by
  exact f0 (show R (0,1,0,0,0) from h1)

private theorem ladder_node_40 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (-4,1,0,0,0)) (h1 : R (-3,0,1,0,0)) : False := by
  have cl : R (-2,-1,2,0,0) := (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) h1) h1)
  have ok : certWalk ladder 0 [0, 10, 3, 12, 16, 6, 19, 15, 3, 12, 16, 6, 19, 5, 13, 9] = some ((-2,-1,2,0,0), [(1,0,-1,0,0), (1,1,-2,0,0), (0,1,-1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv
  · subst v
    exact ladder_node_39 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h1) (H.neg_mem _ hr))) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ hr)) (H.neg_mem _ hr))) (show R (1,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h1) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ hr))) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) h0) h0) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ h1)) (H.neg_mem _ hr)) (H.neg_mem _ hr)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_2 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) h1) hr)) (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) h1) h1) h1) hr) hr) hr) hr)) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) h1) h1) h1) h1) hr) hr) hr))

private theorem ladder_node_41 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (1,-1,1,0,0)) : False := by
  have cl : R (-3,3,-3,0,0) := (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0))
  have ok : certWalk ladder 0 [0, 10, 3, 9, 0, 10, 3, 12, 4, 15, 3, 9, 0, 10, 3, 12, 4, 18, 7, 17, 4, 18, 7, 17, 13, 2, 14, 18, 7, 17, 13, 9] = some ((-3,3,-3,0,0), [(1,0,0,0,0), (3,-1,0,0,0), (2,-1,0,0,0), (3,-3,2,0,0), (2,-3,3,0,0), (1,-1,0,0,0), (2,-3,2,0,0), (1,-3,3,0,0), (2,-2,1,0,0), (1,-2,2,0,0), (0,2,-3,0,0), (0,2,-2,0,0), (1,2,-3,0,0), (0,1,-1,0,0), (1,1,-2,0,0), (1,0,-1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv | hv
  · subst v
    exact ladder_node_28 R H f0 f1 bad (show R (1,0,0,0,0) from hr) (show R (0,-1,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_35 R H f0 f1 bad (show R (-3,1,0,0,0) from (H.neg_mem _ hr)) (show R (-2,0,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_36 R H f0 f1 bad (show R (-2,1,0,0,0) from (H.neg_mem _ hr)) (show R (-1,0,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_37 R H f0 f1 bad (show R (-1,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_28 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) (H.neg_mem _ hr))) (show R (0,-1,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) hr))
  · subst v
    exact ladder_node_37 R H f0 f1 bad (show R (-1,1,0,0,0) from (H.neg_mem _ hr)) (show R (0,0,1,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_38 R H f0 f1 bad (show R (0,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) (H.neg_mem _ hr))) (show R (1,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_30 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ h0 h0) h0) (H.neg_mem _ hr))) (show R (1,-1,1,0,0) from h0)
  · subst v
    exact ladder_node_37 R H f0 f1 bad (show R (-1,1,0,0,0) from (H.add_mem _ _ h0 (H.neg_mem _ hr))) (show R (0,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_28 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) (H.neg_mem _ hr))) (show R (0,-1,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) hr))
  · subst v
    exact ladder_node_35 R H f0 f1 bad (show R (-3,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ hr))) (show R (-2,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_30 R H f0 f1 bad (show R (2,0,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ h0 h0) hr)) (show R (1,-1,1,0,0) from h0)
  · subst v
    exact ladder_node_40 R H f0 f1 bad (show R (-4,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ h0)) (H.neg_mem _ hr))) (show R (-3,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_28 R H f0 f1 bad (show R (1,0,0,0,0) from (H.add_mem _ _ h0 hr)) (show R (0,-1,1,0,0) from (H.neg_mem _ hr))
  · subst v
    exact ladder_node_35 R H f0 f1 bad (show R (-3,1,0,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ h0)) (H.neg_mem _ hr))) (show R (-2,0,1,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)))
  · subst v
    exact ladder_node_36 R H f0 f1 bad (show R (-2,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (-1,0,1,0,0) from (H.neg_mem _ hr))

private theorem ladder_node_42 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (-1,1,0,0,0)) (h1 : R (-1,0,1,0,0)) : False := by
  exact f1 (show R (-1,0,1,0,0) from h1)

private theorem ladder_node_43 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R) (h0 : R (1,-2,1,0,0)) : False := by
  have cl : R (1,-2,1,0,0) := h0
  have ok : certWalk ladder 2 [2, 14, 5, 16, 6, 19, 5, 13] = some ((1,-2,1,0,0), [(0,1,-1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  subst v
  exact ladder_node_42 R H f0 f1 bad (show R (-1,1,0,0,0) from (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr))) (show R (-1,0,1,0,0) from (H.add_mem _ _ (H.add_mem _ _ (H.neg_mem _ h0) (H.neg_mem _ hr)) (H.neg_mem _ hr)))

private theorem ladder_node_44 (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0))
    (bad : ¬ HasWitness ladder R)  : False := by
  have cl : R (0,0,0,0,0) := H.zero_mem
  have ok : certWalk ladder 0 [0, 10, 3, 12, 4, 15, 11, 1, 8, 12, 4, 18, 7, 17, 13, 2, 11, 1, 8, 12, 16, 6, 19, 5, 13, 9, 0, 10, 14, 5, 13, 9] = some ((0,0,0,0,0), [(1,-1,0,0,0), (0,2,-1,0,0), (0,1,0,0,0), (1,2,-1,0,0), (1,1,0,0,0), (1,0,0,0,0), (1,1,-1,0,0), (0,1,-1,0,0), (1,-1,1,0,0), (1,-2,1,0,0)]) := by rfl
  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv
  rcases hv with hv | hv | hv | hv | hv | hv | hv | hv | hv | hv
  · subst v
    exact ladder_node_0 R H f0 f1 bad (show R (-1,1,0,0,0) from (H.neg_mem _ hr))
  · subst v
    exact ladder_node_12 R H f0 f1 bad (show R (0,-2,1,0,0) from (H.neg_mem _ hr))
  · subst v
    exact ladder_node_13 R H f0 f1 bad (show R (0,1,0,0,0) from hr)
  · subst v
    exact ladder_node_16 R H f0 f1 bad (show R (-1,-2,1,0,0) from (H.neg_mem _ hr))
  · subst v
    exact ladder_node_26 R H f0 f1 bad (show R (1,1,0,0,0) from hr)
  · subst v
    exact ladder_node_27 R H f0 f1 bad (show R (1,0,0,0,0) from hr)
  · subst v
    exact ladder_node_33 R H f0 f1 bad (show R (-1,-1,1,0,0) from (H.neg_mem _ hr))
  · subst v
    exact ladder_node_34 R H f0 f1 bad (show R (0,-1,1,0,0) from (H.neg_mem _ hr))
  · subst v
    exact ladder_node_41 R H f0 f1 bad (show R (1,-1,1,0,0) from hr)
  · subst v
    exact ladder_node_43 R H f0 f1 bad (show R (1,-2,1,0,0) from hr)

theorem ladder_witness (R : V → Prop) (H : Closed R) (f0 : ¬ R (0,1,0,0,0)) (f1 : ¬ R (-1,0,1,0,0)) : HasWitness ladder R := by
  classical
  by_cases bad : HasWitness ladder R
  · exact bad
  · exact False.elim (ladder_node_44 R H f0 f1 bad)

#print axioms ladder_witness

end MetabelianCover79
