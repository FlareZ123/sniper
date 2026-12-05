import Std

/-! A source-faithful universal edit obstruction for finite simple graphs.
The vertex type is enumerated without repetitions. Edits are unordered pairs
represented by arbitrarily oriented distinct endpoints. A partial isomorphism
is an injection on its domain preserving every induced adjacency and moving
at least one domain vertex; its range is exactly its image. -/
namespace AsymmetryDepthAgent35
set_option linter.unusedSectionVars false

structure Graph (V : Type) where
  adj : V → V → Bool
  symm : ∀ u v, adj u v = adj v u
  loopless : ∀ u, adj u u = false

variable {V : Type} [BEq V] [LawfulBEq V]

def removeMany (xs : List V) : List V → List V
  | [] => xs
  | a :: as => removeMany (xs.erase a) as

theorem removeMany_nodup (xs ys : List V) (hn : xs.Nodup) :
    (removeMany xs ys).Nodup := by
  induction ys generalizing xs with
  | nil => exact hn
  | cons a as ih => exact ih _ (hn.erase a)

theorem mem_removeMany (xs ys : List V) (hn : xs.Nodup) (x : V) :
    x ∈ removeMany xs ys ↔ x ∈ xs ∧ x ∉ ys := by
  induction ys generalizing xs with
  | nil => simp [removeMany]
  | cons a as ih =>
    rw [removeMany, ih _ (hn.erase a), hn.mem_erase_iff]
    simp only [List.mem_cons, not_or]
    exact ⟨fun h => ⟨h.1.2,h.1.1,h.2⟩, fun h => ⟨⟨h.2.1,h.1⟩,h.2.2⟩⟩

theorem length_removeMany (xs ys : List V) :
    xs.length ≤ (removeMany xs ys).length + ys.length := by
  induction ys generalizing xs with
  | nil => simp [removeMany]
  | cons a as ih =>
    have h := ih (xs.erase a)
    have h' : xs.length - 1 ≤ (xs.erase a).length := List.le_length_erase
    simp only [removeMany, List.length_cons]
    omega

def PairIs (p : V × V) (u v : V) : Prop :=
    (p.1 = u ∧ p.2 = v) ∨ (p.1 = v ∧ p.2 = u)

/-- Every changed unordered pair is recorded by the edit list.  The list
    may overcount, so a bound proved using its length is valid in particular
    for an exact, once-per-unordered-pair edit list. -/
def CoversEdits (G H : Graph V) (edits : List (V × V)) : Prop :=
  (∀ p ∈ edits, p.1 ≠ p.2) ∧
  (∀ u v, G.adj u v ≠ H.adj u v → ∃ p ∈ edits, PairIs p u v)

structure PartialIso (G : Graph V) (vertices : List V) where
  domain : List V
  nodup : domain.Nodup
  subset : ∀ u ∈ domain, u ∈ vertices
  toFun : V → V
  injOn : ∀ u ∈ domain, ∀ v ∈ domain, toFun u = toFun v → u = v
  rangeSubset : ∀ u ∈ domain, toFun u ∈ vertices
  preserves : ∀ u ∈ domain, ∀ v ∈ domain, G.adj u v = G.adj (toFun u) (toFun v)
  nontrivial : ∃ u ∈ domain, toFun u ≠ u

/-- The list of range vertices has exactly the same order as the domain. -/
theorem partial_range_rank (G : Graph V) (vertices : List V)
    (P : PartialIso G vertices) : (P.domain.map P.toFun).length = P.domain.length :=
  List.length_map _

theorem nodup_map_on (xs : List V) (f : V → V) (h : xs.Nodup)
    (hi : ∀ u ∈ xs, ∀ v ∈ xs, f u = f v → u = v) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.nodup_cons] at h
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨y, hy, heq⟩ := List.mem_map.mp hm
      have hyx := hi y (by simp [hy]) x (by simp) heq
      exact h.1 (hyx ▸ hy)
    · apply ih h.2
      intro u hu v hv heq
      exact hi u (by simp [hu]) v (by simp [hv]) heq

theorem partial_range_nodup (G : Graph V) (vertices : List V)
    (P : PartialIso G vertices) : (P.domain.map P.toFun).Nodup :=
  nodup_map_on _ _ P.nodup P.injOn

def DepthAtMost (G : Graph V) (vertices : List V) (k : Nat) : Prop :=
  ∃ P : PartialIso G vertices, vertices.length ≤ P.domain.length + k

def AdjustedDepthAtMost (G : Graph V) (vertices : List V) (k : Nat) : Prop :=
  ∃ P : PartialIso G vertices, (∀ u ∈ P.domain, P.toFun u ∈ P.domain) ∧
    vertices.length ≤ P.domain.length + k

theorem adjusted_implies_depth (G : Graph V) (vertices : List V) (k : Nat)
    (h : AdjustedDepthAtMost G vertices k) : DepthAtMost G vertices k := by
  obtain ⟨P, _, hP⟩ := h
  exact ⟨P, hP⟩

/-- Select an endpoint other than the moved vertex we must retain. -/
def chooseEndpoint (x : V) (p : V × V) : V :=
  if p.1 == x then p.2 else p.1

theorem chooseEndpoint_ne (x : V) (p : V × V) (hp : p.1 ≠ p.2) :
    chooseEndpoint x p ≠ x := by
  unfold chooseEndpoint
  split
  · rename_i h
    have h' : p.1 = x := eq_of_beq h
    intro hx
    exact hp (h'.trans hx.symm)
  · rename_i h
    intro hx
    exact h (by simp [hx])

theorem chooseEndpoint_mem (x : V) (p : V × V) :
    chooseEndpoint x p = p.1 ∨ chooseEndpoint x p = p.2 := by
  unfold chooseEndpoint
  split <;> simp

theorem pair_has_chosen_endpoint (x : V) (p : V × V) (u v : V)
    (h : PairIs p u v) : chooseEndpoint x p = u ∨ chooseEndpoint x p = v := by
  rcases chooseEndpoint_mem x p with h' | h' <;>
    rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩ <;> simp_all

/-- Literal source depth is at most twice any mixed edit cost that produces
    a nonidentity automorphism. No assumptions on connectedness or degree. -/
theorem edit_obstruction (G H : Graph V) (vertices : List V)
    (hn : vertices.Nodup) (hall : ∀ u : V, u ∈ vertices)
    (edits : List (V × V)) (he : CoversEdits G H edits)
    (f inv : V → V) (hleft : ∀ u, inv (f u) = u)
    (hright : ∀ u, f (inv u) = u)
    (hpres : ∀ u v, H.adj u v = H.adj (f u) (f v))
    (x : V) (hm : f x ≠ x) : DepthAtMost G vertices (2 * edits.length) := by
  have hf : Function.Injective f := by
    intro u v huv
    rw [← hleft u, ← hleft v, huv]
  let pre := edits.map (fun p => (inv p.1, inv p.2))
  let pairs := edits ++ pre
  let blocked := pairs.map (chooseEndpoint x)
  let dom := removeMany vertices blocked
  have hpre : ∀ p ∈ pre, p.1 ≠ p.2 := by
    intro p hp
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
    intro h
    apply he.1 q hq
    have heq := congrArg f h
    simpa [hright] using heq
  have hpair : ∀ p ∈ pairs, p.1 ≠ p.2 := by
    intro p hp
    rcases List.mem_append.mp hp with he' | hp'
    · exact he.1 p he'
    · exact hpre p hp'
  have hkeep : x ∉ blocked := by
    intro hx
    obtain ⟨p,hp,hx'⟩ := List.mem_map.mp hx
    exact chooseEndpoint_ne x p (hpair p hp) hx'
  have hxdom : x ∈ dom := (mem_removeMany _ _ hn x).2 ⟨hall x,hkeep⟩
  have hdom (u : V) (hu : u ∈ dom) : u ∈ vertices ∧ u ∉ blocked :=
    (mem_removeMany _ _ hn u).1 hu
  have hno (u v : V) (hu : u ∈ dom) (hv : v ∈ dom) :
      ∀ p ∈ pairs, ¬ PairIs p u v := by
    intro p hp hp'
    have hb : chooseEndpoint x p ∈ blocked := List.mem_map.mpr ⟨p,hp,rfl⟩
    rcases pair_has_chosen_endpoint x p u v hp' with h | h
    · exact (hdom u hu).2 (h ▸ hb)
    · exact (hdom v hv).2 (h ▸ hb)
  have hagree (u v : V) (hu : u ∈ dom) (hv : v ∈ dom) :
      G.adj u v = H.adj u v := by
    apply Classical.byContradiction
    intro h
    obtain ⟨p,hp,hp'⟩ := he.2 u v h
    exact hno u v hu hv p (List.mem_append.mpr (Or.inl hp)) hp'
  have hagreeImage (u v : V) (hu : u ∈ dom) (hv : v ∈ dom) :
      G.adj (f u) (f v) = H.adj (f u) (f v) := by
    apply Classical.byContradiction
    intro h
    obtain ⟨p,hp,hp'⟩ := he.2 (f u) (f v) h
    let q := (inv p.1, inv p.2)
    have hq : q ∈ pre := List.mem_map.mpr ⟨p,hp,rfl⟩
    have hq' : PairIs q u v := by
      rcases hp' with ⟨h1,h2⟩ | ⟨h1,h2⟩
      · left; simp [q,h1,h2,hleft]
      · right; simp [q,h1,h2,hleft]
    exact hno u v hu hv q (List.mem_append.mpr (Or.inr hq)) hq'
  refine ⟨{
    domain := dom
    nodup := removeMany_nodup _ _ hn
    subset := fun u hu => (hdom u hu).1
    toFun := f
    injOn := fun u _ v _ h => hf h
    rangeSubset := fun u _ => hall (f u)
    preserves := ?_
    nontrivial := ⟨x,hxdom,hm⟩ }, ?_⟩
  · intro u hu v hv
    rw [hagree u v hu hv, hagreeImage u v hu hv, hpres]
  · have h := length_removeMany vertices blocked
    have hb : blocked.length = 2 * edits.length := by simp [blocked,pairs,pre]; omega
    simpa [dom,hb] using h

/-- A mixed edit budget is feasible precisely when the modified graph admits
    a nonidentity full permutation. A deletion-only budget adds the subgraph
    condition (the modified graph may have lost but not gained edges). -/
def MixedAtMost (G : Graph V) (a : Nat) : Prop :=
  ∃ (H : Graph V) (edits : List (V × V)) (f inv : V → V),
    CoversEdits G H edits ∧ edits.length ≤ a ∧
    (∀ u, inv (f u) = u) ∧ (∀ u, f (inv u) = u) ∧
    (∀ u v, H.adj u v = H.adj (f u) (f v)) ∧ ∃ x, f x ≠ x

def DeleteAtMost (G : Graph V) (a : Nat) : Prop :=
  ∃ (H : Graph V) (edits : List (V × V)) (f inv : V → V),
    CoversEdits G H edits ∧ edits.length ≤ a ∧
    (∀ u v, H.adj u v = true → G.adj u v = true) ∧
    (∀ u, inv (f u) = u) ∧ (∀ u, f (inv u) = u) ∧
    (∀ u v, H.adj u v = H.adj (f u) (f v)) ∧ ∃ x, f x ≠ x

def ExactDepth (G : Graph V) (vertices : List V) (d : Nat) : Prop :=
  DepthAtMost G vertices d ∧ ∀ k < d, ¬ DepthAtMost G vertices k

def ExactAdjustedDepth (G : Graph V) (vertices : List V) (e : Nat) : Prop :=
  AdjustedDepthAtMost G vertices e ∧ ∀ k < e, ¬ AdjustedDepthAtMost G vertices k

def ExactDeletion (G : Graph V) (a : Nat) : Prop :=
  DeleteAtMost G a ∧ ∀ k < a, ¬ DeleteAtMost G k

def ExactMixed (G : Graph V) (a : Nat) : Prop :=
  MixedAtMost G a ∧ ∀ k < a, ¬ MixedAtMost G k

theorem deletion_implies_mixed (G : Graph V) (a : Nat)
    (h : DeleteAtMost G a) : MixedAtMost G a := by
  obtain ⟨H,es,f,inv,he,hb,_,hl,hr,hp,hm⟩ := h
  exact ⟨H,es,f,inv,he,hb,hl,hr,hp,hm⟩

theorem depth_mono (G : Graph V) (vertices : List V) (k l : Nat)
    (h : k ≤ l) (hk : DepthAtMost G vertices k) : DepthAtMost G vertices l := by
  obtain ⟨P,hP⟩ := hk
  exact ⟨P,by omega⟩

theorem mixed_depth_bound (G : Graph V) (vertices : List V)
    (hn : vertices.Nodup) (hall : ∀ u : V, u ∈ vertices) (a : Nat)
    (h : MixedAtMost G a) : DepthAtMost G vertices (2*a) := by
  obtain ⟨H,es,f,inv,he,hb,hl,hr,hp,x,hm⟩ := h
  exact depth_mono _ _ _ _ (by omega)
    (edit_obstruction G H vertices hn hall es he f inv hl hr hp x hm)

theorem exact_mixed_obstruction (G : Graph V) (vertices : List V)
    (hn : vertices.Nodup) (hall : ∀ u : V, u ∈ vertices) (a d : Nat)
    (ha : MixedAtMost G a) (hd : ExactDepth G vertices d) : d ≤ 2*a := by
  by_cases h : d ≤ 2*a
  · exact h
  · exact False.elim (hd.2 (2*a) (by omega) (mixed_depth_bound G vertices hn hall a ha))

theorem exact_adjusted_obstruction (G : Graph V) (vertices : List V)
    (d e : Nat) (hd : ExactDepth G vertices d)
    (he : ExactAdjustedDepth G vertices e) : d ≤ e := by
  by_cases h : d ≤ e
  · exact h
  · exact False.elim (hd.2 e (by omega) (adjusted_implies_depth G vertices e he.1))

/-- The actual pair (1,3) is impossible for the formal D of the source.
    Every finite graph can be relabelled on Fin n. -/
theorem impossible_one_three (n : Nat) (G : Graph (Fin n)) :
    ¬ (ExactDeletion G 1 ∧ ExactDepth G (List.finRange n) 3) := by
  intro h
  have h' := exact_mixed_obstruction G (List.finRange n) (List.nodup_finRange n)
    List.mem_finRange 1 3 (deletion_implies_mixed G 1 h.1.1) h.2
  omega

/-- Negative answer to the literal universal Q5, with the exact source
    order/rank and the edge-DELETION (not mixed) metric. -/
theorem literal_Q5_negative : ¬ (∀ a d : Nat, 0 < a → 0 < d →
    ∃ (n : Nat) (G : Graph (Fin n)), 2 ≤ n ∧
      ExactDeletion G a ∧ ExactDepth G (List.finRange n) d) := by
  intro h
  obtain ⟨n,G,_,ha,hd⟩ := h 1 3 (by decide) (by decide)
  exact impossible_one_three n G ⟨ha,hd⟩

#print axioms edit_obstruction
#print axioms exact_mixed_obstruction
#print axioms exact_adjusted_obstruction
#print axioms literal_Q5_negative
end AsymmetryDepthAgent35
