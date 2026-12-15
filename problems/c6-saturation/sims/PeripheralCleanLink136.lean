import Std

namespace PeripheralCleanLink136

variable {V : Type}

/-- A simple path with exactly three edges. -/
def Path3 (E : V → V → Prop) (a b : V) : Prop :=
  ∃ p q, [a,p,q,b].Nodup ∧ E a p ∧ E p q ∧ E q b

/-- A simple path with exactly four edges. -/
def Path4 (E : V → V → Prop) (a b : V) : Prop :=
  ∃ p q r, [a,p,q,r,b].Nodup ∧ E a p ∧ E p q ∧ E q r ∧ E r b

/-- A simple path with exactly five edges. -/
def Path5 (E : V → V → Prop) (a b : V) : Prop :=
  ∃ p q r s, [a,p,q,r,s,b].Nodup ∧ E a p ∧ E p q ∧ E q r ∧ E r s ∧ E s b

/-- A simple six-cycle, not necessarily induced. -/
def SixCycle (E : V → V → Prop) : Prop :=
  ∃ a b c d e f, [a,b,c,d,e,f].Nodup ∧
    E a b ∧ E b c ∧ E c d ∧ E d e ∧ E e f ∧ E f a

/-- A clean five-edge chain e-x-u-v-y-f forces an outside four-path
    by saturation of the nonedge e-y.  Only the last four vertices'
    clean-neighbor restrictions and the existence of the five-path enter. -/
theorem clean_link_four (E : V → V → Prop) (e x u v y f : V)
    (sym : ∀ a b, E a b → E b a)
    (nx : ∀ w, E x w → w = e ∨ w = u)
    (nu : ∀ w, E u w → w = x ∨ w = v)
    (nv : ∀ w, E v w → w = u ∨ w = y)
    (ny : ∀ w, E y w → w = v ∨ w = f)
    (hp : Path5 E e y) : Path4 E e f := by
  rcases hp with ⟨p,q,r,s,nd,hep,hpq,hqr,hrs,hsy⟩
  rcases ny s (sym s y hsy) with hs | hs
  · subst s
    rcases nv r (sym r v hrs) with hr | hr
    · subst r
      rcases nu q (sym q u hqr) with hq | hq
      · subst q
        rcases nx p (sym p x hpq) with h | h <;> subst p <;> simp at nd
      · subst q; simp at nd
    · subst r; simp at nd
  · subst s
    refine ⟨p,q,r,?_,hep,hpq,hqr,hrs⟩
    simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or] at nd ⊢
    grind

/-- Saturation of the nonedge x-y of the same chain forces an outside
    three-path between the two marks. -/
theorem clean_link_three (E : V → V → Prop) (e x u v y f : V)
    (sym : ∀ a b, E a b → E b a)
    (nx : ∀ w, E x w → w = e ∨ w = u)
    (nu : ∀ w, E u w → w = x ∨ w = v)
    (nv : ∀ w, E v w → w = u ∨ w = y)
    (ny : ∀ w, E y w → w = v ∨ w = f)
    (hp : Path5 E x y) : Path3 E e f := by
  rcases hp with ⟨p,q,r,s,nd,hxp,hpq,hqr,hrs,hsy⟩
  rcases nx p hxp with hpe | hpu
  · subst p
    rcases ny s (sym s y hsy) with hsv | hsf
    · subst s
      rcases nv r (sym r v hrs) with hru | hry
      · subst r
        rcases nu q (sym q u hqr) with hqx | hqv <;> subst q <;> simp at nd
      · subst r; simp at nd
    · subst s
      refine ⟨q,r,?_,hpq,hqr,hrs⟩
      simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or] at nd ⊢
      grind
  · subst p
    rcases nu q hpq with hqx | hqv
    · subst q; simp at nd
    · subst q
      rcases nv r hqr with hru | hry <;> subst r <;> simp at nd

/-- In a C6-free graph, every common neighbor distinct from the endpoints
    is one of the three internal vertices of any simple four-path. -/
theorem common_neighbor_on_four (E : V → V → Prop) (e f p q r h : V)
    (sym : ∀ a b, E a b → E b a) (free : ¬ SixCycle E)
    (nd : [e,p,q,r,f].Nodup)
    (hep : E e p) (hpq : E p q) (hqr : E q r) (hrf : E r f)
    (heh : E e h) (hfh : E f h) (hne : h ≠ e) (hnf : h ≠ f) :
    h = p ∨ h = q ∨ h = r := by
  classical
  by_cases hn : h = p ∨ h = q ∨ h = r
  · exact hn
  · exfalso
    apply free
    refine ⟨e,p,q,r,f,h,?_,hep,hpq,hqr,hrf,hfh,sym e h heh⟩
    simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or] at nd ⊢
    grind

/-- Two nonadjacent common neighbors of e,f must have a third common
    neighbor outside e,f if a simple four-path exists.  No classifications
    of other paths or hub traversals are needed. -/
theorem separated_common_neighbors (E : V → V → Prop) (e f h D : V)
    (sym : ∀ a b, E a b → E b a) (free : ¬ SixCycle E)
    (heh : E e h) (hfh : E f h) (heD : E e D) (hfD : E f D)
    (hne : h ≠ e) (hnf : h ≠ f) (Dne : D ≠ e) (Dnf : D ≠ f)
    (hD : h ≠ D) (notAdj : ¬ E h D)
    (path : Path4 E e f) :
    ∃ z, z ≠ e ∧ z ≠ f ∧ E h z ∧ E D z := by
  rcases path with ⟨p,q,r,nd,hep,hpq,hqr,hrf⟩
  have hOn := common_neighbor_on_four E e f p q r h sym free nd hep hpq hqr hrf heh hfh hne hnf
  have dOn := common_neighbor_on_four E e f p q r D sym free nd hep hpq hqr hrf heD hfD Dne Dnf
  have qne : q ≠ e := by intro h; subst q; simp at nd
  have qnf : q ≠ f := by intro h; subst q; simp at nd
  rcases hOn with h1|h2|h3 <;> rcases dOn with d1|d2|d3
  · exact False.elim (hD (h1.trans d1.symm))
  · subst h; subst D; exact False.elim (notAdj hpq)
  · subst h; subst D; exact ⟨q,qne,qnf,hpq,sym q r hqr⟩
  · subst h; subst D; exact False.elim (notAdj (sym p q hpq))
  · exact False.elim (hD (h2.trans d2.symm))
  · subst h; subst D; exact False.elim (notAdj hqr)
  · subst h; subst D; exact ⟨q,qne,qnf,sym q r hqr,hpq⟩
  · subst h; subst D; exact False.elim (notAdj (sym q r hqr))
  · exact False.elim (hD (h3.trans d3.symm))

/-- An isolated monochromatic double cannot contain both marks of L.
    Here h is their hub, D the double, and the common-neighbor condition
    expresses that the only hub-neighbor ports of D are e and f. -/
theorem isolated_double_no_four (E : V → V → Prop) (e f h D : V)
    (sym : ∀ a b, E a b → E b a) (free : ¬ SixCycle E)
    (heh : E e h) (hfh : E f h) (heD : E e D) (hfD : E f D)
    (hne : h ≠ e) (hnf : h ≠ f) (Dne : D ≠ e) (Dnf : D ≠ f)
    (hD : h ≠ D) (notAdj : ¬ E h D)
    (onlyPorts : ∀ z, E h z → E D z → z = e ∨ z = f) :
    ¬ Path4 E e f := by
  intro path
  rcases separated_common_neighbors E e f h D sym free heh hfh heD hfD hne hnf Dne Dnf hD notAdj path with
    ⟨z,zne,znf,hz,Dz⟩
  rcases onlyPorts z hz Dz with h|h
  · exact zne h
  · exact znf h

/-- A common-neighbor independent triple is incompatible with a
    simple four-path in a C6-free graph.  In particular a same-hue
    L pair can have at most one common B, since its hub is anticomplete
    to B, and if two common B are adjacent one still has no place for
    the hub among the three internal positions.  The anticomplete-hub
    variant below needs no assumption on the edge between the B vertices. -/
theorem common_triple_hub_anticomplete (E : V → V → Prop) (e f h b c : V)
    (sym : ∀ a b, E a b → E b a) (free : ¬ SixCycle E)
    (heh : E e h) (hfh : E f h) (heb : E e b) (hfb : E f b)
    (hec : E e c) (hfc : E f c)
    (hne : h ≠ e) (hnf : h ≠ f) (bne : b ≠ e) (bnf : b ≠ f)
    (cne : c ≠ e) (cnf : c ≠ f)
    (hb : h ≠ b) (hc : h ≠ c) (bc : b ≠ c)
    (noHB : ¬ E h b) (noHC : ¬ E h c) : ¬ Path4 E e f := by
  intro path
  rcases path with ⟨p,q,r,nd,hep,hpq,hqr,hrf⟩
  have hOn := common_neighbor_on_four E e f p q r h sym free nd hep hpq hqr hrf heh hfh hne hnf
  have bOn := common_neighbor_on_four E e f p q r b sym free nd hep hpq hqr hrf heb hfb bne bnf
  have cOn := common_neighbor_on_four E e f p q r c sym free nd hep hpq hqr hrf hec hfc cne cnf
  have hbp : ¬ E b h := fun h => noHB (sym b _ h)
  have hcp : ¬ E c h := fun h => noHC (sym c _ h)
  grind

/-- The clean-link obstruction, in one theorem, needs only the common
    hub, the double and its exact hub-neighbor ports.  It does not
    assume resource isolation or absence of other marked edges. -/
theorem clean_link_mono_double (E : V → V → Prop) (e x u v y f h D : V)
    (sym : ∀ a b, E a b → E b a) (free : ¬ SixCycle E)
    (nx : ∀ w, E x w → w = e ∨ w = u)
    (nu : ∀ w, E u w → w = x ∨ w = v)
    (nv : ∀ w, E v w → w = u ∨ w = y)
    (ny : ∀ w, E y w → w = v ∨ w = f)
    (hp : Path5 E e y)
    (heh : E e h) (hfh : E f h) (heD : E e D) (hfD : E f D)
    (hne : h ≠ e) (hnf : h ≠ f) (Dne : D ≠ e) (Dnf : D ≠ f)
    (hD : h ≠ D) (notAdj : ¬ E h D)
    (onlyPorts : ∀ z, E h z → E D z → z = e ∨ z = f) : False :=
  isolated_double_no_four E e f h D sym free heh hfh heD hfD hne hnf Dne Dnf hD notAdj onlyPorts
    (clean_link_four E e x u v y f sym nx nu nv ny hp)

/-- Marked-group cost: two distinct leafless marks in a connected group
    of at least three marks force cost at least three. -/
theorem two_leafless_cost (m edges leafed cost : Int)
    (hm : 3 ≤ m) (he : m-1 ≤ edges) (hl : leafed ≤ m-2)
    (hc : cost = 2*edges-leafed) : 3 ≤ cost := by omega

/-- Contact with both reflected L far vertices is impossible for a
    singleton length-two terminal and empty length-three terminals,
    unless the singleton sends marked edges to both endpoint marks. -/
theorem singleton_terminal (M : V → V → Prop) (e f d : V)
    (hef : e ≠ f) (loopless : ∀ v, ¬ M v v)
    (contactE : d = f ∨ M d e) (contactF : d = e ∨ M d f) :
    M d e ∧ M d f := by
  rcases contactE with h|h <;> rcases contactF with k|k
  · exact False.elim (hef (k.symm.trans h))
  · subst d; exact False.elim (loopless f k)
  · subst d; exact False.elim (loopless e h)
  · exact ⟨h,k⟩

/-- Exact positive-connector charge budget. -/
theorem charge_cap (r s t h c B : Int)
    (ht : c ≤ t)
    (hs : 2*c+2*h ≤ s) (he : r+s+t=h+B+1) :
    3*c+h+r ≤ B+1 := by omega

theorem split_positive_no_charge (r s t h c : Int)
    (hr : 0 ≤ r) (hh : 0 ≤ h) (hc : 0 ≤ c) (ht : c ≤ t)
    (hs : 2*c+2*h ≤ s) (he : r+s+t=h+2) : c=0 := by omega

theorem sole_positive_equality (r s t h c : Int)
    (hr : 0 ≤ r) (hh : 0 ≤ h) (hc : 1 ≤ c) (ht : c ≤ t)
    (hs : 2*c+2*h ≤ s) (he : r+s+t=h+3) :
    c=1 ∧ h=0 ∧ r=0 ∧ t=1 ∧ s=2 := by omega

end PeripheralCleanLink136

#print axioms PeripheralCleanLink136.clean_link_four
#print axioms PeripheralCleanLink136.clean_link_three
#print axioms PeripheralCleanLink136.common_neighbor_on_four
#print axioms PeripheralCleanLink136.separated_common_neighbors
#print axioms PeripheralCleanLink136.isolated_double_no_four
#print axioms PeripheralCleanLink136.common_triple_hub_anticomplete
#print axioms PeripheralCleanLink136.clean_link_mono_double
#print axioms PeripheralCleanLink136.two_leafless_cost
#print axioms PeripheralCleanLink136.singleton_terminal
#print axioms PeripheralCleanLink136.charge_cap
#print axioms PeripheralCleanLink136.split_positive_no_charge
#print axioms PeripheralCleanLink136.sole_positive_equality
