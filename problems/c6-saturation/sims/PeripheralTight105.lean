import Std

namespace PeripheralTight105

variable {V : Type}

abbrev Graph (V : Type) := V → V → Prop

def Path3 (E : Graph V) (a b : V) : Prop :=
  ∃ p q, [a,p,q,b].Nodup ∧ E a p ∧ E p q ∧ E q b

def Path4 (E : Graph V) (a b : V) : Prop :=
  ∃ p q r, [a,p,q,r,b].Nodup ∧ E a p ∧ E p q ∧ E q r ∧ E r b

def Path5 (E : Graph V) (a b : V) : Prop :=
  ∃ p q r s, [a,p,q,r,s,b].Nodup ∧ E a p ∧ E p q ∧ E q r ∧ E r s ∧ E s b

def N2 (E : Graph V) (x a b : V) : Prop :=
  ∀ w, E x w → w = a ∨ w = b

def N3 (E : Graph V) (x a b c : V) : Prop :=
  ∀ w, E x w → w = a ∨ w = b ∨ w = c

def Sym (E : Graph V) : Prop := ∀ a b, E a b → E b a

/-- If all non-port neighbors of a singleton B are low C, with no
    second neighbor adjacent to its mark, there is no 3-path from
    the mark to that B. This is a literal path statement. -/
theorem no_three_to_single (E : Graph V) (a y : V) (sym : Sym E)
    (localShape : ∀ z, E y z → z = a ∨
      (∀ w, E z w → w = y ∨ ¬ E a w)) : ¬ Path3 E a y := by
  rintro ⟨p,q,nd,hap,hpq,hqy⟩
  rcases localShape q (sym q y hqy) with hq | hq
  · subst q; simp at nd
  rcases hq p (sym p q hpq) with hp | hp
  · subst p; simp at nd
  · exact hp hap

/-- A repeated-end triple, whose pendant and attachment have the same
    sole port, cannot satisfy saturation of a--H. -/
theorem triple_singletons_missing (E : Graph V) (a x y u H w : V)
    (sym : Sym E) (nx : N2 E x a H) (nu : N2 E u y H)
    (nw : N2 E w y H) (nh : N3 E H x u w)
    (no3 : ¬ Path3 E a y) : ¬ Path5 E a H := by
  rintro ⟨p,q,r,s,nd,hap,hpq,hqr,hrs,hsH⟩
  rcases nh s (sym s H hsH) with hs | hs | hs
  · subst s
    rcases nx r (sym r x hrs) with hr | hr <;> subst r <;> simp at nd
  · subst s
    rcases nu r (sym r u hrs) with hr | hr
    · subst r
      exact no3 ⟨p,q,by
        simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or] at nd ⊢
        grind,hap,hpq,hqr⟩
    · subst r; simp at nd
  · subst s
    rcases nw r (sym r w hrs) with hr | hr
    · subst r
      exact no3 ⟨p,q,by
        simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or] at nd ⊢
        grind,hap,hpq,hqr⟩
    · subst r; simp at nd

/-- A pendant BB edge with equal singleton labels cannot support an
    actual leaf at its pendant vertex, when the other B has only low-C
    neighbors apart from the port and the pendant vertex. -/
theorem pendant_same_mark_missing (E : Graph V) (l z x a : V)
    (sym : Sym E) (nl : ∀ w, E l w → w = z) (nz : N3 E z a x l)
    (localShape : ∀ v, E x v → v = a ∨ v = z ∨
      (∀ w, E v w → w = x ∨ ¬ E a w)) : ¬ Path5 E l x := by
  rintro ⟨p,q,r,s,nd,hlp,hpq,hqr,hrs,hsx⟩
  have hp := nl p hlp
  subst p
  rcases nz q hpq with hq | hq | hq
  · subst q
    rcases localShape s (sym s x hsx) with hs | hs | hs
    · subst s; simp at nd
    · subst s; simp at nd
    · rcases hs r (sym r s hrs) with hr | hr
      · subst r; simp at nd
      · exact hr hqr
  · subst q; simp at nd
  · subst q; simp at nd

/-- A clean two-C passage or a repeated-end triple passage. The exact
    neighbor restrictions are on the C vertices, not on the B endpoints. -/
def Passage (E : Graph V) (B : V → Prop) (x u : V) : Prop :=
  (∃ v y, N2 E u x v ∧ N2 E v u y ∧ B y) ∨
  (∃ H w z, N2 E u x H ∧ N3 E H u w z ∧ N2 E w H x ∧ B z ∧ ¬ B H)

/-- Four-path between B endpoints cannot begin in a clean/tight
    internal passage, even if a triple is present. -/
theorem internal_four_impossible (E : Graph V) (B : V → Prop)
    (x u v w y : V) (noBB : ∀ a b, B a → B b → ¬ E a b)
    (by' : B y) (nd : [x,u,v,w,y].Nodup) (huv : E u v)
    (hvw : E v w) (hwy : E w y) (pass : Passage E B x u) : False := by
  rcases pass with ⟨c,b,nu,nc,hb⟩ | ⟨H,d,b,nu,nH,nd',hb,nBH⟩
  · rcases nu v huv with hv | hv
    · subst v; simp at nd
    · subst v
      rcases nc w hvw with hw | hw
      · subst w; simp at nd
      · subst w; exact noBB _ _ hb by' hwy
  · rcases nu v huv with hv | hv
    · subst v; simp at nd
    · subst v
      rcases nH w hvw with hw | hw | hw
      · subst w; simp at nd
      · subst w
        rcases nd' y hwy with hy | hy
        · subst y; exact nBH by'
        · subst y; simp at nd
      · subst w; exact noBB _ _ hb by' hwy

/-- A four-path between singleton B endpoints of the same mark cannot
    exist if every internal neighbor starts a tight passage. -/
theorem no_four_same_mark (E : Graph V) (B : V → Prop) (x y a : V)
    (sym : Sym E) (noBB : ∀ a b, B a → B b → ¬ E a b)
    (bx : B x) (by' : B y)
    (nx : ∀ u, E x u → u = a ∨ Passage E B x u)
    (ny : ∀ u, E y u → u = a ∨ Passage E B y u) : ¬ Path4 E x y := by
  rintro ⟨p,q,r,nd,hxp,hpq,hqr,hry⟩
  rcases nx p hxp with hp | hp
  · subst p
    rcases ny r (sym r y hry) with hr | hr
    · subst r; simp at nd
    · have revnd : [y,r,q,a,x].Nodup := by
        simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or] at nd ⊢
        grind
      exact internal_four_impossible E B y r q a x noBB bx revnd
        (sym q r hqr) (sym a q hpq) (sym x a hxp) hr
  · exact internal_four_impossible E B x p q r y noBB by' nd hpq hqr hry hp

/-- For a clean link x-u-v-y, saturation of x--v forces a four-path
    between its B endpoints. -/
theorem clean_requires_four (E : Graph V) (x u v y : V)
    (sym : Sym E) (nu : N2 E u x v) (nv : N2 E v u y)
    (hp : Path5 E x v) : Path4 E x y := by
  rcases hp with ⟨p,q,r,s,nd,hxp,hpq,hqr,hrs,hsv⟩
  rcases nv s (sym s v hsv) with hs | hs
  · subst s
    rcases nu r (sym r u hrs) with hr | hr <;> subst r <;> simp at nd
  · subst s
    exact ⟨p,q,r,by
      simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or] at nd ⊢
      grind,hxp,hpq,hqr,hrs⟩

/-- Two consecutive clean links x-u-v-y-w-z-t cannot coexist when
    adjacent endpoints have no common neighbor and there is no x--t edge.
    The proof checks the literal missing v--w five-path, with no global
    assumption about paths elsewhere in the graph. -/
theorem consecutive_links_missing (E : Graph V) (x u v y w z t : V)
    (sym : Sym E) (nu : N2 E u x v) (nv : N2 E v u y)
    (nw : N2 E w y z) (nz : N2 E z w t)
    (nxy : ∀ p, E x p → E p y → False)
    (nyt : ∀ p, E y p → E p t → False)
    (nxt : ¬ E x t) : ¬ Path5 E v w := by
  rintro ⟨p,q,r,s,nd,hvp,hpq,hqr,hrs,hsw⟩
  rcases nv p hvp with hp | hp
  · subst p
    rcases nu q hpq with hq | hq
    · subst q
      rcases nw s (sym s w hsw) with hs | hs
      · subst s; exact nxy r hqr hrs
      · subst s
        rcases nz r (sym r z hrs) with hr | hr
        · subst r; simp at nd
        · subst r; exact nxt hqr
    · subst q; simp at nd
  · subst p
    rcases nw s (sym s w hsw) with hs | hs
    · subst s; simp at nd
    · subst s
      rcases nz r (sym r z hrs) with hr | hr
      · subst r; simp at nd
      · subst r; exact nyt q hpq hqr

/-- A repeated-end pair x-u-v-x and an incident clean link x-w-z-y
    cannot coexist if x,y have no common neighbor and are nonadjacent. -/
theorem repeat_and_link_missing (E : Graph V) (x u v w z y : V)
    (sym : Sym E) (nu : N2 E u x v) (nv : N2 E v x u)
    (nw : N2 E w x z) (nz : N2 E z w y)
    (nxy2 : ∀ p, E x p → E p y → False) (nxy : ¬ E x y) :
    ¬ Path5 E u w := by
  rintro ⟨p,q,r,s,nd,hup,hpq,hqr,hrs,hsw⟩
  rcases nu p hup with hp | hp
  · subst p
    rcases nw s (sym s w hsw) with hs | hs
    · subst s; simp at nd
    · subst s
      rcases nz r (sym r z hrs) with hr | hr
      · subst r; simp at nd
      · subst r; exact nxy2 q hpq hqr
  · subst p
    rcases nv q hpq with hq | hq
    · subst q
      rcases nw s (sym s w hsw) with hs | hs
      · subst s; simp at nd
      · subst s
        rcases nz r (sym r z hrs) with hr | hr
        · subst r; simp at nd
        · subst r; exact nxy hqr
    · subst q; simp at nd

/-- A B with a single port and only repeated-end pairs cannot be
    saturated at its mark and a C vertex of one such pair. -/
theorem only_repeats_missing (E : Graph V) (a x u v : V)
    (sym : Sym E) (nu : N2 E u x v) (nv : N2 E v x u)
    (nx : ∀ w, E x w → w = a ∨ ∃ c, N2 E w x c ∧ N2 E c x w ∧ ¬ E a c) :
    ¬ Path5 E a u := by
  rintro ⟨p,q,r,s,nd,hap,hpq,hqr,hrs,hsu⟩
  rcases nu s (sym s u hsu) with hs | hs
  · subst s
    rcases nx r (sym r x hrs) with hr | ⟨c,nr,nc,_⟩
    · subst r; simp at nd
    · rcases nr q (sym q r hqr) with hq | hq
      · subst q; simp at nd
      · subst q
        rcases nc p (sym p c hpq) with hp | hp <;> subst p <;> simp at nd
  · subst s
    rcases nv r (sym r v hrs) with hr | hr
    · subst r
      rcases nx q (sym q x hqr) with hq | ⟨c,nq,_,hnac⟩
      · subst q; simp at nd
      · rcases nq p (sym p q hpq) with hp | hp
        · subst p; simp at nd
        · subst p; exact hnac hap
    · subst r; simp at nd

end PeripheralTight105

#print axioms PeripheralTight105.no_three_to_single
#print axioms PeripheralTight105.triple_singletons_missing
#print axioms PeripheralTight105.pendant_same_mark_missing
#print axioms PeripheralTight105.internal_four_impossible
#print axioms PeripheralTight105.no_four_same_mark
#print axioms PeripheralTight105.clean_requires_four
#print axioms PeripheralTight105.consecutive_links_missing
#print axioms PeripheralTight105.repeat_and_link_missing
#print axioms PeripheralTight105.only_repeats_missing
