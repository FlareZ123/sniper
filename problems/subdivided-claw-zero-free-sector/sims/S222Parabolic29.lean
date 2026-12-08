import S222Charges29

/-! Graph and scalar kernel for the degree-four parabolic zero-free theorem.
    Build the pinned S222Charges29 source first.  Analytic steps remain in the
    accompanying mathematical proof. -/
namespace S222Parabolic29
open S222Charges29
variable {V : Type}

/-- On an independent choice S, two parent's forward neighborhoods restrict
    to comparable sets.  This uses the literal private-side complete join. -/
theorem nested_restrictions (G : Graph V) (X Y S : V → Prop)
    (hjoin : ∀ u v, X u → ¬ Y u → Y v → ¬ X v → G.adj u v)
    (hind : ∀ u v, S u → S v → ¬ G.adj u v) :
    (∀ v, S v → X v → Y v) ∨ (∀ v, S v → Y v → X v) := by
  classical
  have hj : ∀ u v, (S u ∧ X u) → ¬ (S u ∧ Y u) →
      (S v ∧ Y v) → ¬ (S v ∧ X v) → G.adj u v := by
    intro u v hu hnu hv hnv
    exact hjoin u v hu.2 (fun hy => hnu ⟨hu.1,hy⟩)
      hv.2 (fun hx => hnv ⟨hv.1,hx⟩)
  have hi : ∀ u v, (S u ∧ X u ∨ S u ∧ Y u) →
      (S v ∧ X v ∨ S v ∧ Y v) → ¬ G.adj u v := by
    intro u v hu hv
    have su : S u := hu.elim And.left And.left
    have sv : S v := hv.elim And.left And.left
    exact hind u v su sv
  rcases nested_sides G (fun v => S v ∧ X v) (fun v => S v ∧ Y v) hj hi with h | h
  · exact Or.inl (fun v hs hx => (h v ⟨hs,hx⟩).2)
  · exact Or.inr (fun v hs hy => (h v ⟨hs,hy⟩).2)

/-- Finite pairwise nested sets have a largest member.  We choose a parent
    that contains every restricted neighborhood in the nonempty list. -/
theorem greatest_projection (N : V → V → Prop) (S : V → Prop)
    (p : V) (ps : List V)
    (hcomp : ∀ a ∈ p::ps, ∀ b ∈ p::ps,
      (∀ v, S v → N a v → N b v) ∨ (∀ v, S v → N b v → N a v)) :
    ∃ c ∈ p::ps, ∀ a ∈ p::ps, ∀ v, S v → N a v → N c v := by
  induction ps generalizing p with
  | nil =>
    refine ⟨p, by simp, ?_⟩
    intro a ha v hs hv
    simp at ha
    subst a
    exact hv
  | cons q qs ih =>
    have htail : ∀ a ∈ q::qs, ∀ b ∈ q::qs,
      (∀ v, S v → N a v → N b v) ∨ (∀ v, S v → N b v → N a v) := by
      intro a ha b hb
      exact hcomp a (List.mem_cons_of_mem _ ha) b (List.mem_cons_of_mem _ hb)
    obtain ⟨c,hc,hmax⟩ := ih q htail
    rcases hcomp p (by simp) c (List.mem_cons_of_mem _ hc) with hpc | hcp
    · refine ⟨c,List.mem_cons_of_mem _ hc,?_⟩
      intro a ha v hs hv
      rcases List.mem_cons.mp ha with h | h
      · subst a; exact hpc v hs hv
      · exact hmax a h v hs hv
    · refine ⟨p,by simp,?_⟩
      intro a ha v hs hv
      rcases List.mem_cons.mp ha with h | h
      · subst a; exact hv
      · exact hcp v hs (hmax a h v hs hv)

/-- The selected independent set has a common predecessor.  The common
    predecessor of the parents is what supplies hjoin in the marked history. -/
theorem common_parent (G : Graph V) (N : V → V → Prop) (S : V → Prop)
    (p : V) (ps : List V)
    (hjoin : ∀ a ∈ p::ps, ∀ b ∈ p::ps, ∀ u v,
       N a u → ¬ N b u → N b v → ¬ N a v → G.adj u v)
    (hind : ∀ u v, S u → S v → ¬ G.adj u v)
    (hcover : ∀ v, S v → ∃ a ∈ p::ps, N a v) :
    ∃ c ∈ p::ps, ∀ v, S v → N c v := by
  have hcomp : ∀ a ∈ p::ps, ∀ b ∈ p::ps,
      (∀ v, S v → N a v → N b v) ∨ (∀ v, S v → N b v → N a v) := by
    intro a ha b hb
    exact nested_restrictions G (N a) (N b) S (hjoin a ha b hb) hind
  obtain ⟨c,hc,hmax⟩ := greatest_projection N S p ps hcomp
  refine ⟨c,hc,?_⟩
  intro v hv
  obtain ⟨a,ha,hn⟩ := hcover v hv
  exact hmax a ha v hv hn

/-- No vertex has five distinct neighbors. -/
def MaxDegreeFour (G : Graph V) : Prop :=
  ∀ v a b c d e, [a,b,c,d,e].Nodup → G.adj v a → G.adj v b →
    G.adj v c → G.adj v d → G.adj v e → False

/-- One predecessor precludes four distinct future neighbors. -/
theorem at_most_three (G : Graph V) (hd : MaxDegreeFour G)
    (v p a b c d : V) (hn : [p,a,b,c,d].Nodup)
    (hp : G.adj v p) (ha : G.adj v a) (hb : G.adj v b)
    (hc : G.adj v c) (he : G.adj v d) : False :=
  hd v p a b c d hn hp ha hb hc he

/-- Two used neighbors preclude three distinct future neighbors. -/
theorem at_most_two_future (G : Graph V) (hd : MaxDegreeFour G)
    (v p q a b c : V) (hn : [p,q,a,b,c].Nodup)
    (hp : G.adj v p) (hq : G.adj v q) (ha : G.adj v a)
    (hb : G.adj v b) (hc : G.adj v c) : False :=
  hd v p q a b c hn hp hq ha hb hc

/-- An extra boundary vertex forces every member of a selected triple to
    have two used neighbors, hence the next selected set cannot be a triple
    if it has a common predecessor.  This checks the per-vertex degree step. -/
theorem triple_reset_vertex (G : Graph V) (hd : MaxDegreeFour G)
    (x y w s a b c : V)
    (hjoin : ∀ u v, G.adj x u → ¬ G.adj y u →
      G.adj y v → ¬ G.adj x v → G.adj u v)
    (hxs : G.adj x s) (hyw : G.adj y w) (hxw : ¬ G.adj x w)
    (hsa : G.adj s a) (hsb : G.adj s b) (hsc : G.adj s c)
    (hn1 : [x,y,a,b,c].Nodup) (hn2 : [x,w,a,b,c].Nodup) : False := by
  classical
  by_cases hys : G.adj y s
  · exact at_most_two_future G hd s x y a b c hn1 (G.symm hxs)
      (G.symm hys) hsa hsb hsc
  · exact at_most_two_future G hd s x w a b c hn2 (G.symm hxs)
      (hjoin s w hxs hys hyw hxw) hsa hsb hsc

/-! A finite algebraic potential proves the stopping-charge amortization.
    s_i = sigma_i at the parent; t_i = weighted sum of sigma_i at its
    children, so t_i=s_{i+1}. q = sum of nonstopping probabilities.
    F = 5-4s0-3s1-2s2-s3 is bounded above by 5 and has exactly the desired
    one-step drift. The same polynomial identity applies over the reals. -/
theorem five_stop_potential (q s0 s1 s2 s3 s4 t0 t1 t2 t3 : Rat)
    (hq : q+s0=1) (h0 : t0=s1) (h1 : t1=s2) (h2 : t2=s3)
    (h3 : t3=s4) :
    (5-4*s0-3*s1-2*s2-s3) - (5*q-4*t0-3*t1-2*t2-t3) =
      s0+s1+s2+s3+s4 := by grind

/-- Nonnegative stopping probabilities imply the upper bound 5. -/
theorem potential_le_five (s0 s1 s2 s3 : Rat)
    (h0 : 0 ≤ s0) (h1 : 0 ≤ s1) (h2 : 0 ≤ s2) (h3 : 0 ≤ s3) :
    5-4*s0-3*s1-2*s2-s3 ≤ 5 := by grind

/-- Exact rational constant comparison for Cauchy with at most 21 terms. -/
theorem cauchy_coefficients :
    (1/160 : Rat) ≤ 9/(64*21) ∧
    (1/40 : Rat) ≤ 9/(16*21) := by grind

/-- The universal stop lower bound, multiplied by 640 M t^2, where
    t=r^(3/2). Uses only square nonnegativity. -/
theorem universal_stop_num (M t : Rat) :
    40*M*t ≤ 480*t*t + 4*M*M := by
  have h := square_nonneg (M-5*t)
  have h' := square_nonneg t
  grind

/-- Singleton mass charge: 2 sqrt(r) S <= r+S^2. -/
theorem singleton_mass_num (s S : Rat) : 2*s*S ≤ s*s+S*S := by
  have h := square_nonneg (S-s)
  grind

/-- The large-modulus condition forces a triple when lower mass is small. -/
theorem triple_mass (M L T : Rat) (hM : 8 ≤ M)
    (hL : L ≤ M/2) (hT : M ≤ 1+L+T) : (3/8)*M ≤ T := by grind

/-- All four-step charge constants, gauge bounds, and angle bookkeeping. -/
theorem parabolic_constants :
    (1/8192 : Rat) ≤ 1/640 ∧
    (1/8192 : Rat) ≤ 3/640 ∧
    (1/8192 : Rat) ≤ 9/1024 ∧
    (1/8192 : Rat) ≤ 81/655360 ∧
    (1/8192 : Rat) ≤ 243/655360 ∧
    (294*8192 : Nat) ≤ 2500000 ∧
    (556 : Nat) ≤ 2500000 ∧
    (2240 : Nat) ≤ 2500000 ∧
    (392 : Nat) ≤ 2500000 ∧
    5*2500000+4 < 12600000 ∧
    (12600007 : Rat)/1000000000 < 1/4 ∧
    (4*(4+3*12600004) : Rat)/1000000000 < 3/2 ∧
    (3 : Rat)/(4*(1+21*32*32*32)) > 1/1000000 := by grind

#print axioms nested_restrictions
#print axioms greatest_projection
#print axioms common_parent
#print axioms at_most_three
#print axioms at_most_two_future
#print axioms triple_reset_vertex
#print axioms five_stop_potential
#print axioms potential_le_five
#print axioms cauchy_coefficients
#print axioms universal_stop_num
#print axioms singleton_mass_num
#print axioms triple_mass
#print axioms parabolic_constants
end S222Parabolic29

namespace S222Cell29

/-! Independent exact cell transfer coefficients, using all masks, including
    the blocked-boundary conditions. The seven entropy vertices are
    L0,L1,R0,R1,x0,x1,c. The five special vertices are L0,L1,R0,R1,b. -/
def entropyEdges : List (Nat × Nat) :=
  [(4,5),(6,0),(6,1),(6,2),(6,3),(4,0),(4,2),(5,1),(5,3)]
def specialEdges : List (Nat × Nat) := [(4,0),(4,1),(4,2),(4,3)]
def blocked (l r : Bool) : List Nat :=
  (if l then [0,1] else []) ++ (if r then [2,3] else [])
def valid (es : List (Nat × Nat)) (ban : List Nat) (m : Nat) : Bool :=
  ban.all (fun i => !(m.testBit i)) &&
  es.all (fun e => !(m.testBit e.1 && m.testBit e.2))
def cardinality (n m : Nat) : Nat := ((List.range n).filter m.testBit).length
def coefficients (n : Nat) (es : List (Nat × Nat)) (ban : List Nat) : List Nat :=
  (List.range (n+1)).map (fun k =>
    ((List.range (2^n)).filter (fun m => valid es ban m && cardinality n m == k)).length)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem entropy00 : coefficients 7 entropyEdges (blocked false false) =
    [1,7,12,6,1,0,0,0] := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem entropy01 : coefficients 7 entropyEdges (blocked false true) =
    [1,5,5,0,0,0,0,0] := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem entropy10 : coefficients 7 entropyEdges (blocked true false) =
    [1,5,5,0,0,0,0,0] := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem entropy11 : coefficients 7 entropyEdges (blocked true true) =
    [1,3,2,0,0,0,0,0] := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem special00 : coefficients 5 specialEdges (blocked false false) =
    [1,5,6,4,1,0] := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem special01 : coefficients 5 specialEdges (blocked false true) =
    [1,3,1,0,0,0] := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem special10 : coefficients 5 specialEdges (blocked true false) =
    [1,3,1,0,0,0] := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem special11 : coefficients 5 specialEdges (blocked true true) =
    [1,1,0,0,0,0] := by decide

#print axioms entropy00
#print axioms entropy01
#print axioms entropy10
#print axioms entropy11
#print axioms special00
#print axioms special01
#print axioms special10
#print axioms special11
end S222Cell29
