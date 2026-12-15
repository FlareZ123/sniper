import Std

namespace TerminalMergeBoundary2

inductive Walk {V : Type} (adj : V → V → Prop) : V → V → Nat → Prop where
  | nil (x : V) : Walk adj x x 0
  | cons {x y z : V} {n : Nat} : adj x y → Walk adj y z n → Walk adj x z (n+1)

theorem append {V : Type} {adj : V → V → Prop} {x y z : V} {m n : Nat}
    (p : Walk adj x y m) (q : Walk adj y z n) : Walk adj x z (m+n) := by
  induction p with
  | nil => simpa using q
  | @cons a b c k e p ih =>
    have hp := Walk.cons e (ih q)
    simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using hp

theorem zero_walk {V : Type} {adj : V → V → Prop} {x y : V}
    (p : Walk adj x y 0) : x = y := by
  cases p
  rfl

-- A walk into a region must traverse a boundary edge. The displayed lengths
-- are exact, rather than assumptions on a distance table.
theorem first_entry {V : Type} {adj : V → V → Prop} (R : V → Prop)
    {s t : V} {n : Nat} (p : Walk adj s t n) (hs : ¬ R s) (ht : R t) :
    ∃ u v k l, ¬ R u ∧ R v ∧ adj u v ∧ Walk adj s u k ∧ Walk adj v t l ∧ k+1+l=n := by
  induction p with
  | nil x => exact False.elim (hs ht)
  | @cons a b c k e tail ih =>
    by_cases hb : R b
    · exact ⟨a,b,0,k,hs,hb,e,Walk.nil _,tail,by omega⟩
    · obtain ⟨u,v,i,j,hu,hv,he,hp,hq,hlen⟩ := ih hb ht
      exact ⟨u,v,i+1,j,hu,hv,he,Walk.cons e hp,hq,by omega⟩

-- If a shortest walk to x enters the region at the other port y, equality
-- of distances to x,y would force its remaining length to vanish.
theorem other_port_impossible {V : Type} {adj : V → V → Prop} (d : V → V → Nat)
    (minimal : ∀ s t n, Walk adj s t n → d s t ≤ n)
    {s u x y : V} {k l : Nat} (p : Walk adj s u k) (edge : adj u y)
    (tail : Walk adj y x l) (hlen : k+1+l=d s x) (eqd : d s x=d s y)
    (hne : x ≠ y) : False := by
  have pre := append p (Walk.cons edge (Walk.nil y))
  have hb := minimal s y (k+1) pre
  have hz : l=0 := by omega
  subst l
  exact hne (zero_walk tail).symm

theorem entry_parent_distance {V : Type} {adj : V → V → Prop} (R : V → Prop)
    (d : V → V → Nat) (shortest : ∀ s t, Walk adj s t (d s t))
    (minimal : ∀ s t n, Walk adj s t n → d s t ≤ n)
    (a b x y s : V) (hne : x ≠ y) (hs : ¬ R s) (hx : R x)
    (ea : adj a x)
    (boundary : ∀ u v, ¬ R u → R v → adj u v → (u=a ∧ v=x) ∨ (u=b ∧ v=y))
    (eqd : d s x=d s y) : d s a+1=d s x := by
  obtain ⟨u,v,k,l,hu,hv,he,hp,hq,hlen⟩ := first_entry R (shortest s x) hs hx
  rcases boundary u v hu hv he with ⟨hua,hvx⟩ | ⟨hub,hvy⟩
  · subst u; subst v
    have hl := minimal s a k hp
    have hpre := append (shortest s a) (Walk.cons ea (Walk.nil x))
    have hh := minimal s x (d s a+1) hpre
    omega
  · subst u; subst v
    exact False.elim (other_port_impossible d minimal hp he hq hlen eqd hne)

theorem two_port_parent_equal {V : Type} {adj : V → V → Prop} (R : V → Prop)
    (d : V → V → Nat) (shortest : ∀ s t, Walk adj s t (d s t))
    (minimal : ∀ s t n, Walk adj s t n → d s t ≤ n)
    (a b x y s : V) (hne : x ≠ y) (hs : ¬ R s) (hx : R x) (hy : R y)
    (ea : adj a x) (eb : adj b y)
    (boundary : ∀ u v, ¬ R u → R v → adj u v → (u=a ∧ v=x) ∨ (u=b ∧ v=y))
    (eqd : d s x=d s y) : d s a=d s b := by
  have ha := entry_parent_distance R d shortest minimal a b x y s hne hs hx ea boundary eqd
  have hb := entry_parent_distance R d shortest minimal b a y x s hne.symm hs hy eb
    (fun u v hu hv he => (boundary u v hu hv he).symm) eqd.symm
  omega

-- All internal marks have equal distances to the two parents by their
-- exact rising paths; the external part is established by the walk lemma.
theorem collision_propagates {V : Type} {adj : V → V → Prop} (R marked : V → Prop)
    (d : V → V → Nat) (shortest : ∀ s t, Walk adj s t (d s t))
    (minimal : ∀ s t n, Walk adj s t n → d s t ≤ n)
    (a b x y : V) (hne : x ≠ y) (hx : R x) (hy : R y)
    (ea : adj a x) (eb : adj b y)
    (boundary : ∀ u v, ¬ R u → R v → adj u v → (u=a ∧ v=x) ∨ (u=b ∧ v=y))
    (inside : ∀ s, marked s → R s → d s a=d s b)
    (eqd : ∀ s, marked s → d s x=d s y) : ∀ s, marked s → d s a=d s b := by
  intro s hm
  by_cases hr : R s
  · exact inside s hm hr
  · exact two_port_parent_equal R d shortest minimal a b x y s hne hr hx hy ea eb boundary (eqd s hm)

-- Two disjoint unmarked descendant subtrees cannot both reach a merge
-- which has at most one unmarked parent.
theorem shared_merge_needs_two {V : Type} (marked X Y : V → Prop) (inc : V → Prop)
    (disjoint : ∀ v, X v → ¬ Y v)
    (xun : ∀ v, X v → ¬ marked v) (yun : ∀ v, Y v → ¬ marked v)
    (one : ∀ u v, inc u → inc v → ¬ marked u → ¬ marked v → u=v)
    (reachX : ∃ u, X u ∧ inc u) (reachY : ∃ v, Y v ∧ inc v) : False := by
  obtain ⟨u,hu,hi⟩ := reachX
  obtain ⟨v,hv,hj⟩ := reachY
  have he := one u v hi hj (xun u hu) (yun v hv)
  exact disjoint u hu (he ▸ hv)

#print axioms append
#print axioms zero_walk
#print axioms first_entry
#print axioms other_port_impossible
#print axioms entry_parent_distance
#print axioms two_port_parent_equal
#print axioms collision_propagates
#print axioms shared_merge_needs_two

end TerminalMergeBoundary2
