import Std

namespace PeripheralResourceRouting136

variable {V : Type}

def Path2 (E : V → V → Prop) (a b : V) : Prop :=
  ∃ p, [a,p,b].Nodup ∧ E a p ∧ E p b

def Path4 (E : V → V → Prop) (a b : V) : Prop :=
  ∃ p q r, [a,p,q,r,b].Nodup ∧ E a p ∧ E p q ∧ E q r ∧ E r b

def Path5 (E : V → V → Prop) (a b : V) : Prop :=
  ∃ p q r s, [a,p,q,r,s,b].Nodup ∧ E a p ∧ E p q ∧ E q r ∧ E r s ∧ E s b

def SixCycle (E : V → V → Prop) : Prop :=
  ∃ a b c d e f, [a,b,c,d,e,f].Nodup ∧
    E a b ∧ E b c ∧ E c d ∧ E d e ∧ E e f ∧ E f a

/-- On e-x-u-v-y-f, saturation of e-u forces a two-path e-f. -/
theorem clean_link_two (E : V → V → Prop) (e x u v y f : V)
    (sym : ∀ a b, E a b → E b a)
    (nx : ∀ w, E x w → w = e ∨ w = u)
    (nu : ∀ w, E u w → w = x ∨ w = v)
    (nv : ∀ w, E v w → w = u ∨ w = y)
    (ny : ∀ w, E y w → w = v ∨ w = f)
    (hp : Path5 E e u) : Path2 E e f := by
  rcases hp with ⟨p,q,r,s,nd,hep,hpq,hqr,hrs,hsu⟩
  rcases nu s (sym s u hsu) with hs|hs
  · subst s
    rcases nx r (sym r x hrs) with hr|hr <;> subst r <;> simp at nd
  · subst s
    rcases nv r (sym r v hrs) with hr|hr
    · subst r; simp at nd
    · subst r
      rcases ny q (sym q y hqr) with hq|hq
      · subst q; simp at nd
      · subst q
        refine ⟨p,?_,hep,hpq⟩
        simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or] at nd ⊢
        grind

/-- A five-path from an actual leaf forces a four-path from its support. -/
theorem leaf_four (E : V → V → Prop) (l a b : V)
    (nl : ∀ w, E l w → w = a) (hp : Path5 E l b) : Path4 E a b := by
  rcases hp with ⟨p,q,r,s,nd,hlp,hpq,hqr,hrs,hsb⟩
  have he := nl p hlp
  subst p
  exact ⟨q,r,s,(List.nodup_cons.mp nd).2,hpq,hqr,hrs,hsb⟩

/-- A four-path from a charged mark a to the near C of L forces a
    two-path a-e unless a is adjacent to the reflected endpoint f. -/
theorem charged_contact_two (E : V → V → Prop) (a e x u v y f : V)
    (sym : ∀ a b, E a b → E b a)
    (nx : ∀ w, E x w → w = e ∨ w = u)
    (nu : ∀ w, E u w → w = x ∨ w = v)
    (nv : ∀ w, E v w → w = u ∨ w = y)
    (ny : ∀ w, E y w → w = v ∨ w = f)
    (naf : ¬ E a f) (hp : Path4 E a u) : Path2 E a e := by
  rcases hp with ⟨p,q,r,nd,hap,hpq,hqr,hru⟩
  rcases nu r (sym r u hru) with hr|hr
  · subst r
    rcases nx q (sym q x hqr) with hq|hq
    · subst q
      refine ⟨p,?_,hap,hpq⟩
      simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or] at nd ⊢
      grind
    · subst q; simp at nd
  · subst r
    rcases nv q (sym q v hqr) with hq|hq
    · subst q; simp at nd
    · subst q
      rcases ny p (sym p y hpq) with hp|hp
      · subst p; simp at nd
      · subst p; exact False.elim (naf hap)

/-- Every common neighbor lies on any simple four-path in a C6-free graph. -/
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

/-- A common double D with no BB edges must route any four-path between
    its two ports through a shared C at D. The two possible orientations
    are returned explicitly, without a resource-isolation hypothesis. -/
theorem double_four_shared (E : V → V → Prop) (C : V → Prop) (a b D : V)
    (sym : ∀ x y, E x y → E y x) (free : ¬ SixCycle E)
    (haD : E a D) (hbD : E b D) (Dna : D ≠ a) (Dnb : D ≠ b)
    (onlyD : ∀ w, E D w → w = a ∨ w = b ∨ C w)
    (noMarkC : ∀ w, C w → ¬ E a w ∧ ¬ E b w)
    (path : Path4 E a b) :
    ∃ c x, C c ∧ x ≠ D ∧ E D c ∧ E c x ∧ (E x a ∨ E x b) := by
  rcases path with ⟨p,q,r,nd,hap,hpq,hqr,hrb⟩
  have hD := common_neighbor_on_four E a b p q r D sym free nd hap hpq hqr hrb haD hbD Dna Dnb
  rcases hD with hD|hD|hD
  · subst D
    rcases onlyD q hpq with hq|hq|hq
    · subst q; simp at nd
    · subst q; simp at nd
    · refine ⟨q,r,hq,?_,hpq,hqr,Or.inr hrb⟩
      intro eq; subst r; simp at nd
  · subst D
    rcases onlyD p (sym p q hpq) with hp|hp|hp
    · subst p; simp at nd
    · subst p; simp at nd
    · exact False.elim ((noMarkC p hp).1 hap)
  · subst D
    rcases onlyD q (sym q r hqr) with hq|hq|hq
    · subst q; simp at nd
    · subst q; simp at nd
    · refine ⟨q,p,hq,?_,sym q r hqr,sym p q hpq,Or.inl (sym a p hap)⟩
      intro eq; subst p; simp at nd

/-- Common-neighbor routing with a hub: distinct B witnesses from a mark
    to e and f would close a six-cycle with their common hub. -/
theorem two_opposite_routes_coincide (E : V → V → Prop) (e f a h D1 D2 : V)
    (sym : ∀ x y, E x y → E y x) (free : ¬ SixCycle E)
    (nd : [e,a,f,h].Nodup)
    (out1 : D1 ≠ e ∧ D1 ≠ a ∧ D1 ≠ f ∧ D1 ≠ h)
    (out2 : D2 ≠ e ∧ D2 ≠ a ∧ D2 ≠ f ∧ D2 ≠ h)
    (he1 : E e D1) (ha1 : E a D1) (hf2 : E f D2) (ha2 : E a D2)
    (heh : E e h) (hfh : E f h) : D1 = D2 := by
  classical
  by_cases hn : D1 = D2
  · exact hn
  · exfalso
    apply free
    refine ⟨e,D1,a,D2,f,h,?_,he1,sym a D1 ha1,ha2,sym f D2 hf2,hfh,sym e h heh⟩
    simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or] at nd ⊢
    grind

/-- Two reflected singleton terminal pairs with distinct labels can
    contact in all four pairings only by all four cross marked edges. -/
theorem reflected_distinct_contacts (M : V → V → Prop) (e f a b : V)
    (hef : e ≠ f) (hab : a ≠ b) (loopless : ∀ v, ¬ M v v)
    (c1 : e = b ∨ f = a ∨ M e a)
    (c2 : f = b ∨ e = a ∨ M f a)
    (c3 : e = a ∨ f = b ∨ M e b)
    (c4 : f = a ∨ e = b ∨ M f b) :
    M e a ∧ M f a ∧ M e b ∧ M f b := by
  grind

/-- Without marked edges a singleton pair that contacts both reflected
    L profiles must consist of one repeated endpoint label. -/
theorem reflected_no_edges (e f a b : V) (hef : e ≠ f)
    (c1 : e = b ∨ f = a) (c2 : f = b ∨ e = a) :
    (a = e ∧ b = e) ∨ (a = f ∧ b = f) := by
  grind

/-- The sum of extra ports in a connected union pays its vertex count
    minus one. Here the connected-union counting inequality is supplied
    as a premise; this declaration checks the resulting resource cost. -/
theorem connected_port_budget (m w U epsilon : Int)
    (hm : 2+epsilon ≤ m) (hw : m-1 ≤ w) (hU : w-1 ≤ U) : epsilon ≤ U := by omega

theorem four_port_budget (k U : Int) (hk : 4 ≤ k) (hU : k-2 ≤ U) : 2 ≤ U := by omega

theorem opposite_link_impossible (B U Q K epsilon : Int)
    (hb : 1 ≤ B) (hq : 0 ≤ Q) (hk : 0 ≤ K) (hu : epsilon ≤ U)
    (budget : B+U+Q+K ≤ epsilon) : False := by omega

theorem opposite_charge_impossible (B U Q K epsilon : Int)
    (hb : 1 ≤ B) (hq : 0 ≤ Q) (hk : 0 ≤ K) (hu : 2 ≤ U)
    (he : epsilon ≤ 2) (budget : B+U+Q+K ≤ epsilon) : False := by omega

theorem residual_budget (B U Q K epsilon N : Int)
    (hb : 1 ≤ B) (hu : 0 ≤ U) (hq : 0 ≤ Q) (hk : 0 ≤ K)
    (hn : 0 ≤ N ∧ N ≤ 1) (he : 0 ≤ epsilon ∧ epsilon ≤ 2)
    (hue : N = 1 → epsilon = 1) (budget : B+U+Q+K ≤ epsilon+N-1) :
    B=1 ∧ U=0 ∧ Q=0 ∧ K=0 ∧ ((N=0 ∧ epsilon=2) ∨ (N=1 ∧ epsilon=1)) := by omega

theorem positive_shape (r s t h : Int)
    (hr : 0 ≤ r) (hs : 2*h ≤ s) (ht : 1 ≤ t) (hh : 0 ≤ h)
    (budget : r+s+t=h+2) :
    (t=2 ∧ r=0 ∧ s=0 ∧ h=0) ∨
    (t=1 ∧ r=1 ∧ s=0 ∧ h=0) ∨
    (t=1 ∧ r=0 ∧ s=1 ∧ h=0) ∨
    (t=1 ∧ r=0 ∧ s=2 ∧ h=1) := by omega

end PeripheralResourceRouting136

#print axioms PeripheralResourceRouting136.clean_link_two
#print axioms PeripheralResourceRouting136.leaf_four
#print axioms PeripheralResourceRouting136.charged_contact_two
#print axioms PeripheralResourceRouting136.common_neighbor_on_four
#print axioms PeripheralResourceRouting136.double_four_shared
#print axioms PeripheralResourceRouting136.two_opposite_routes_coincide
#print axioms PeripheralResourceRouting136.reflected_distinct_contacts
#print axioms PeripheralResourceRouting136.reflected_no_edges
#print axioms PeripheralResourceRouting136.connected_port_budget
#print axioms PeripheralResourceRouting136.four_port_budget
#print axioms PeripheralResourceRouting136.opposite_link_impossible
#print axioms PeripheralResourceRouting136.opposite_charge_impossible
#print axioms PeripheralResourceRouting136.residual_budget
#print axioms PeripheralResourceRouting136.positive_shape
