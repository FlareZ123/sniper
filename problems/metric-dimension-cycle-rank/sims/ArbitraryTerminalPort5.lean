import Std

/- Degree-free arithmetic and ancestry-group core of the arbitrary-terminal
   endpoint-rounding proof. The actual graph-path and one-down instantiations
   are in complete-arbitrary-terminal-agent5.md and its exact-candidate
   dependency. No claim that these lemmas model a graph by themselves. -/
namespace ArbitraryTerminalPort5

variable {I R : Type}

-- A private subtree can branch: the exterior formula depends only on the
-- upper port and the common alternative through the terminal sink.
def code (g : I → Int) (m H j : Int) (a : I) : Int :=
  min (g a) (2 * (H-j) + m)

-- Propagation down private subtrees with arbitrary other ports.
theorem propagate (g : I → Int) (m H j k : Int) (a b : I)
    (hjk : j ≤ k) (he : code g m H j a = code g m H j b) :
    code g m H k a = code g m H k b := by
  unfold code at *
  omega

-- A minimum port is not clipped strictly before the sink.
theorem min_survives (g : I → Int) (m H j : Int) (a : I)
    (ha : g a = m) (hj : j < H) : code g m H j a = m := by
  unfold code
  omega

-- A comparison to a minimum port recovers the raw value of any other port.
theorem recover_raw (g : I → Int) (m H j : Int) (a b : I)
    (ha : g a = m) (hb : m ≤ g b) (hj : j < H)
    (he : code g m H j a = code g m H j b) : g b = m := by
  unfold code at he
  omega

-- Arbitrary cardinality of parent set. The minimum-attainment premise is
-- automatic for the finite nonempty set of actual ports in the manuscript.
theorem all_raw_equal (g : I → Int) (m H j : Int)
    (hmin : ∀ a, m ≤ g a) (hex : ∃ a, g a = m) (hj : j < H)
    (he : ∀ a b, code g m H j a = code g m H j b) :
    ∀ a, g a = m := by
  obtain ⟨a, ha⟩ := hex
  intro b
  exact recover_raw g m H j a b ha (hmin b) hj (he a b)

-- Deepest pure support. Raw distance bounds are normalized: a tight mark
-- at depth L gives S-2L, every shallower port strictly larger, and every
-- equally deep distinct nonancestor pure port has positive even excess.
theorem deepest_pure_support (g : I → Int) (ell : I → Int)
    (m H j L S : Int) (a b : I)
    (hL : ∀ i, ell i ≤ L) (hbnd : ∀ i, S-2*(ell i) ≤ g i)
    (ha : g a = S-2*L) (hex : ∃ i, g i = m)
    (hmin : ∀ i, m ≤ g i) (hj : j < H)
    (hb : ell b < L ∨ S-2*L < g b) :
    code g m H j a < code g m H j b := by
  obtain ⟨i, hi⟩ := hex
  have h1 := hbnd i
  have h2 := hL i
  have h3 := hmin a
  have hm : m = S-2*L := by omega
  have h4 := hbnd b
  unfold code
  omega

-- Marked sink: equality with its deepest touched port forces the comparator
-- also deepest and tight. This rules out every shallower port, regardless
-- of how many other parents share a physical root.
theorem deepest_sink_exclusion (g : I → Int) (ell : I → Int)
    (m H j L S : Int) (a b : I)
    (hL : ∀ i, ell i ≤ L) (hbnd : ∀ i, S-2*(ell i) ≤ g i)
    (ha : g a = S-2*L) (hex : ∃ i, g i = m)
    (hmin : ∀ i, m ≤ g i) (hj : j < H)
    (he : code g m H j a = code g m H j b) :
    ell b = L ∧ g b = S-2*L := by
  obtain ⟨i, hi⟩ := hex
  have h1 := hbnd i
  have h2 := hL i
  have h3 := hmin a
  have hm : m = S-2*L := by omega
  have h4 := hbnd b
  have h5 := hL b
  unfold code at he
  omega

-- An omitted deepest contact has raw code S-2L+2; when compared to a
-- shallower port equality forces exactly depth L-1 and tight ancestry.
theorem omitted_shallow_tight (g : I → Int) (ell : I → Int)
    (m H j L S : Int) (a b : I)
    (ha : g a = S-2*L+2) (hmin : m = g a)
    (hbnd : S-2*(ell b) ≤ g b)
    (hdepth : ell b < L) (hj : j < H)
    (he : code g m H j a = code g m H j b) :
    ell b = L-1 ∧ g b = S-2*(ell b) := by
  unfold code at he
  omega

-- Global minimum at omitted cotree contact follows from the one-down
-- lower bound at deepest ports, and the height bound elsewhere.
theorem omitted_minimum (g : I → Int) (ell : I → Int)
    (L S : Int) (a : I)
    (hL : ∀ i, ell i ≤ L) (hbnd : ∀ i, S-2*(ell i) ≤ g i)
    (hdeep : ∀ i, ell i = L → S-2*L+2 ≤ g i)
    (ha : g a = S-2*L+2) : ∀ i, g a ≤ g i := by
  intro i
  have h1 := hL i
  have h2 := hbnd i
  by_cases h : ell i = L
  · have h3 := hdeep i h
    omega
  · omega

-- Shared base port: all child codes can differ from the parent code only
-- by 0 or -2. This arbitrary-index version excludes a -2 comparison.
theorem shared_base_port (g : I → Int) (p a : I) (m H j : Int)
    (hchild : ∀ i, g i = g p ∨ g i = g p - 2)
    (hex : ∃ i, g i = m) (hmin : ∀ i, m ≤ g i)
    (hj : j < H) (he : code g m H j p = code g m H j a) :
    g a = g p := by
  obtain ⟨i, hi⟩ := hex
  have h1 := hchild i
  have h2 := hchild a
  have h3 := hmin a
  unfold code at he
  omega

-- Equal-root ascent with two upper exits: a positive internal cross route
-- cannot mask different exterior distances.
theorem two_exit (u v l : Int) (hl : 0 < l) :
    min u (l+v) = min (l+u) v ↔ u = v := by
  omega

-- Private variables have exactly two raw values, not necessarily two
-- individual cotree parents. Distinct effective ports separate every
-- private ordinary family whose arms use the two respective ports.
theorem two_values (a b H j : Int) (hj : j < H) (hne : a ≠ b) :
    min a (2*(H-j)+min a b) ≠ min b (2*(H-j)+min a b) := by
  omega

-- At least two distinct cotree groups guarantee a group avoiding any
-- single external unmarked parent. No equality decidability assumption.
theorem avoid_root (root : I → R) (v : R)
    (h : ∃ a b, root a ≠ root b) : ∃ a, root a ≠ v := by
  classical
  obtain ⟨a,b,hab⟩ := h
  by_cases ha : root a = v
  · exact ⟨b, fun hb => hab (ha.trans hb.symm)⟩
  · exact ⟨a,ha⟩

-- The two BFS groups can choose omissions with distinct shallow roots.
theorem different_omissions {J : Type} (root1 : I → R) (root2 : J → R)
    (hne : Nonempty I) (h : ∃ a b, root2 a ≠ root2 b) :
    ∃ a b, root1 a ≠ root2 b := by
  obtain ⟨a⟩ := hne
  obtain ⟨b,hb⟩ := avoid_root root2 (root1 a) h
  exact ⟨a,b,Ne.symm hb⟩

-- Distinct narrow ordinary families: a single unmarked parent cannot be
-- in two disjoint narrow subtrees. Express the disjointness by membership.
theorem avoid_narrow (bad : I → Prop)
    (hpair : ∀ a b, bad a → bad b → a=b)
    (hne : ∃ a b : I, a ≠ b) : ∃ a, ¬ bad a := by
  classical
  obtain ⟨a,b,hab⟩ := hne
  by_cases ha : bad a
  · exact ⟨b, fun hb => hab (hpair a b ha hb)⟩
  · exact ⟨a,ha⟩

-- Abstract ancestry consistency: if a potential support parent v is in
-- a depth-L group W containing another cotree parent a', and belongs to
-- the comparator at j<=L, then a' belongs to that comparator too.
-- The graph instantiation is the unique pure-tree ancestry identity.
theorem group_isolation {V : Type} (anc : V → Nat → V)
    (q a' v : V) (j L : Nat) (hjl : j ≤ L)
    (hstable : ∀ x y i k, i ≤ k → anc x k = anc y k → anc x i = anc y i)
    (hv : anc v L = anc a' L) (hq : anc v j = anc q j)
    (hisolate : anc a' j ≠ anc q j) : False := by
  exact hisolate ((hstable v a' j L hjl hv).symm.trans hq)

-- Maximal effective level converts the nondecreasing contact inequality
-- to equality, without assuming contact depths themselves are symmetric.
theorem max_contact_level (level : I → Nat) (a b : I)
    (hmax : ∀ i, level i ≤ level a) (hcontact : level a ≤ level b) :
    level a = level b := by
  exact Nat.le_antisymm hcontact (hmax b)

#print axioms propagate
#print axioms min_survives
#print axioms recover_raw
#print axioms all_raw_equal
#print axioms deepest_pure_support
#print axioms deepest_sink_exclusion
#print axioms omitted_shallow_tight
#print axioms omitted_minimum
#print axioms shared_base_port
#print axioms two_exit
#print axioms two_values
#print axioms avoid_root
#print axioms different_omissions
#print axioms avoid_narrow
#print axioms group_isolation
#print axioms max_contact_level
end ArbitraryTerminalPort5
