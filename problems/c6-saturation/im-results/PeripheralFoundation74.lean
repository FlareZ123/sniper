import Std

namespace PeripheralFoundation74

universe u
variable {V : Type u}

-- Literal vertex-simple paths.  Nothing here bounds the size of V.
def P3 (E : V -> V -> Prop) (a b : V) : Prop :=
  exists x y, E a x /\ E x y /\ E y b /\ [a,x,y,b].Nodup

def P4 (E : V -> V -> Prop) (a b : V) : Prop :=
  exists x y z, E a x /\ E x y /\ E y z /\ E z b /\ [a,x,y,z,b].Nodup

def P5 (E : V -> V -> Prop) (a b : V) : Prop :=
  exists x y z w, E a x /\ E x y /\ E y z /\ E z w /\ E w b /\ [a,x,y,z,w,b].Nodup

-- A clean connector has a unique mark at every B vertex and a unique B
-- neighbor and C mate at every C vertex.  Adjacencies of the external
-- marks are unrestricted.  A repeated-end pair is allowed by this model.
structure Clean (V : Type u) where
  E : V -> V -> Prop
  B : V -> Prop
  C : V -> Prop
  port : V -> V
  owner : V -> V
  mate : V -> V
  sym : forall x y, E x y -> E y x
  bc : forall x, B x -> Not (C x)
  portOut : forall x, B x -> Not (B (port x)) /\ Not (C (port x))
  ownB : forall x, C x -> B (owner x)
  mateC : forall x, C x -> C (mate x)
  inv : forall x, C x -> mate (mate x) = x
  bEdge : forall x y, B x -> E x y -> y = port x \/ (C y /\ owner y = x)
  cEdge : forall x y, C x -> E x y -> y = owner x \/ y = mate x

variable (G : Clean V)

-- A path that starts at B along a clean C pair must return to B after 3
-- edges; a fourth edge cannot end at another B.  Thus a 4-path with
-- endpoints of identical single mark is impossible.
theorem four_same_port (a b : V) (ha : G.B a) (hb : G.B b)
    (hp : G.port a = G.port b) : Not (P4 G.E a b) := by
  rintro ⟨x,y,z,hax,hxy,hyz,hzb,hn⟩
  simp [List.nodup_cons] at hn
  have hstart : x = G.port a := by
    rcases G.bEdge a x ha hax with h | ⟨hc,ho⟩
    · exact h
    · rcases G.cEdge x y hc hxy with h | h
      · grind
      · have hyc : G.C y := h ▸ G.mateC x hc
        rcases G.cEdge y z hyc hyz with hz | hz
        · have hzb' : G.B z := hz ▸ G.ownB y hyc
          rcases G.bEdge z b hzb' hzb with k | ⟨k,_⟩
          · exact False.elim ((G.portOut z hzb').1 (k ▸ hb))
          · exact False.elim (G.bc b hb k)
        · have hi := G.inv x hc
          grind
  have hend : z = G.port b := by
    rcases G.bEdge b z hb (G.sym z b hzb) with h | ⟨hc,ho⟩
    · exact h
    · rcases G.cEdge z y hc (G.sym y z hyz) with h | h
      · grind
      · have hyc : G.C y := h ▸ G.mateC z hc
        rcases G.cEdge y x hyc (G.sym x y hxy) with hx | hx
        · have hxb' : G.B x := hx ▸ G.ownB y hyc
          rcases G.bEdge x a hxb' (G.sym a x hax) with k | ⟨k,_⟩
          · exact False.elim ((G.portOut x hxb').1 (k ▸ ha))
          · exact False.elim (G.bc a ha k)
        · have hi := G.inv z hc
          grind
  grind

-- Actual saturation forces different marks on the two B ends of every
-- distinct-end clean link.  This uses the nonedge a--v, not just parity.
theorem clean_link_distinct_marks (a b u v : V)
    (ha : G.B a) (hb : G.B b) (hu : G.C u) (hv : G.C v)
    (hou : G.owner u = a) (hov : G.owner v = b)
    (hm : G.mate v = u) (hmu : G.mate u = v)
    (hab : a ≠ b) (hsat : forall p q, p ≠ q -> Not (G.E p q) -> P5 G.E p q) :
    G.port a ≠ G.port b := by
  intro hp
  have hne : a ≠ v := by intro h; exact G.bc a ha (h ▸ hv)
  have he : Not (G.E a v) := by
    intro h
    rcases G.cEdge v a hv (G.sym a v h) with h' | h'
    · exact hab (h'.trans hov)
    · exact G.bc a ha ((h'.trans hm) ▸ hu)
  obtain ⟨x,y,z,w,hax,hxy,hyz,hzw,hwv,hn⟩ := hsat a v hne he
  rcases G.cEdge v w hv (G.sym w v hwv) with hw | hw
  · have hw' : w = b := hw.trans hov
    apply four_same_port G a b ha hb hp
    refine ⟨x,y,z,hax,hxy,hyz,?_,?_⟩
    · exact hw' ▸ hzw
    · have h : [a,x,y,z,w].Nodup := by
        simp [List.nodup_cons] at hn ⊢
        grind
      exact hw' ▸ h
  · have hw' : w = u := hw.trans hm
    have hzu : G.E u z := G.sym z u (hw' ▸ hzw)
    rcases G.cEdge u z hu hzu with hz | hz
    · have hz' : z = a := hz.trans hou
      simp [List.nodup_cons] at hn
      grind
    · have hz' : z = v := hz.trans hmu
      simp [List.nodup_cons] at hn
      grind

-- The mark of a B vertex has no length-three simple route to that B
-- in the clean model.  This includes routes through arbitrary outside marks.
theorem mark_to_B_no_three (a : V) (ha : G.B a) :
    Not (P3 G.E (G.port a) a) := by
  rintro ⟨x,y,hpx,hxy,hya,hn⟩
  simp [List.nodup_cons] at hn
  rcases G.bEdge a y ha (G.sym y a hya) with h | ⟨hyc,hyo⟩
  · grind
  · rcases G.cEdge y x hyc (G.sym x y hxy) with h | h
    · grind
    · have hxc : G.C x := h ▸ G.mateC y hyc
      rcases G.cEdge x (G.port a) hxc (G.sym _ _ hpx) with k | k
      · exact (G.portOut a ha).1 (k ▸ G.ownB x hxc)
      · exact (G.portOut a ha).2 (k ▸ G.mateC x hxc)

-- If every distinct-end clean link has different marks, the mark of a B
-- has no length-four simple route to it either.
theorem mark_to_B_no_four (a : V) (ha : G.B a)
    (hd : forall b u v, G.B b -> G.C u -> G.C v ->
      G.owner u = a -> G.owner v = b -> G.mate u = v ->
      a ≠ b -> G.port a ≠ G.port b) : Not (P4 G.E (G.port a) a) := by
  rintro ⟨x,y,z,hpx,hxy,hyz,hza,hn⟩
  simp [List.nodup_cons] at hn
  rcases G.bEdge a z ha (G.sym z a hza) with h | ⟨hzc,hzo⟩
  · grind
  · rcases G.cEdge z y hzc (G.sym y z hyz) with h | h
    · grind
    · have hyc : G.C y := h ▸ G.mateC z hzc
      rcases G.cEdge y x hyc (G.sym x y hxy) with k | k
      · have hxb : G.B x := k ▸ G.ownB y hyc
        have hne : a ≠ x := by grind
        have hport : G.port a ≠ G.port x := hd x z y hxb hzc hyc hzo k.symm h.symm hne
        rcases G.bEdge x (G.port a) hxb (G.sym _ _ hpx) with l | ⟨l,_⟩
        · exact hport l
        · exact (G.portOut a ha).2 l
      · have hi := G.inv z hzc
        grind

-- Direct obstruction to a repeated-end clean pair: saturation from the
-- common mark would need a 3- or 4-path to the B endpoint.
theorem repeated_end_no_five (a u v : V)
    (ha : G.B a) (hu : G.C u) (hv : G.C v)
    (hou : G.owner u = a) (hov : G.owner v = a)
    (hm : G.mate u = v) (hmv : G.mate v = u)
    (hd : forall b p q, G.B b -> G.C p -> G.C q ->
      G.owner p = a -> G.owner q = b -> G.mate p = q ->
      a ≠ b -> G.port a ≠ G.port b) : Not (P5 G.E (G.port a) u) := by
  rintro ⟨ x,y,z,w,hpx,hxy,hyz,hzw,hwu,hn ⟩
  simp [List.nodup_cons] at hn
  rcases G.cEdge u w hu (G.sym w u hwu) with hw | hw
  . have hwa : w = a := hw.trans hou
    apply mark_to_B_no_four G a ha hd
    refine ⟨ x,y,z,hpx,hxy,hyz,?_,?_ ⟩
    . exact hwa ▸ hzw
    . simp [List.nodup_cons]
      grind
  . have hwv : w = v := hw.trans hm
    rcases G.cEdge v z hv (G.sym z v (hwv ▸ hzw)) with hz | hz
    . have hza : z = a := hz.trans hov
      apply mark_to_B_no_three G a ha
      refine ⟨ x,y,hpx,hxy,?_,?_ ⟩
      . exact hza ▸ hyz
      . simp [List.nodup_cons]
        grind
    . have hzu : z = u := hz.trans hmv
      grind

-- A two-edge path joining distinct B endpoints has to use their common
-- mark.  A C midpoint cannot have two distinct B owners.
theorem two_B_common_mark (a b x : V) (ha : G.B a) (hb : G.B b)
    (hab : a ≠ b) (hax : G.E a x) (hxb : G.E x b) : G.port a = G.port b := by
  rcases G.bEdge a x ha hax with h | ⟨ hc,ho ⟩
  . rcases G.bEdge b x hb (G.sym x b hxb) with h' | ⟨ hc',_ ⟩
    . exact h.symm.trans h'
    . exact False.elim ((G.portOut a ha).2 (h ▸ hc'))
  . rcases G.cEdge x b hc hxb with h | h
    . exact False.elim (hab (ho.symm.trans h.symm))
    . exact False.elim (G.bc b hb (h ▸ G.mateC x hc))

-- A clean two-link wedge x-u-v-y-w-t-z has a required five-path
-- between v and w.  That path forces one of the two neighboring mark
-- equalities, with no external-path hypothesis.
theorem clean_wedge_no_five (a b c u v w t : V)
    (ha : G.B a) (hb : G.B b) (hc : G.B c)
    (hu : G.C u) (hv : G.C v) (hw : G.C w) (ht : G.C t)
    (hou : G.owner u = a) (hov : G.owner v = b)
    (how : G.owner w = b) (hot : G.owner t = c)
    (hvu : G.mate v = u) (huv : G.mate u = v)
    (hwt : G.mate w = t) (htw : G.mate t = w)
    (hab : a ≠ b) (hbc : b ≠ c)
    (hpab : G.port a ≠ G.port b) (hpbc : G.port b ≠ G.port c) :
    Not (P5 G.E v w) := by
  rintro ⟨ x,y,z,k,hvx,hxy,hyz,hzk,hkw,hn ⟩
  simp [List.nodup_cons] at hn
  rcases G.cEdge v x hv hvx with hx | hx <;>
    rcases G.cEdge w k hw (G.sym k w hkw) with hk | hk
  . have hxb := hx.trans hov
    have hkb := hk.trans how
    grind
  . have hxb := hx.trans hov
    have hkt := hk.trans hwt
    have htz : G.E t z := G.sym z t (hkt ▸ hzk)
    rcases G.cEdge t z ht htz with hz | hz
    . have hzc := hz.trans hot
      exact hpbc (two_B_common_mark G b c y hb hc hbc (hxb ▸ hxy) (hzc ▸ hyz))
    . have hzw := hz.trans htw
      grind
  . have hxu := hx.trans hvu
    have hkb := hk.trans how
    have huy : G.E u y := hxu ▸ hxy
    rcases G.cEdge u y hu huy with hy | hy
    . have hya := hy.trans hou
      exact hpab (two_B_common_mark G a b z ha hb hab (hya ▸ hyz) (hkb ▸ hzk))
    . have hyv := hy.trans huv
      grind
  . have hxu := hx.trans hvu
    have hkt := hk.trans hwt
    have huy : G.E u y := hxu ▸ hxy
    have htz : G.E t z := G.sym z t (hkt ▸ hzk)
    rcases G.cEdge u y hu huy with hy | hy <;>
      rcases G.cEdge t z ht htz with hz | hz
    . have hya := hy.trans hou
      have hzc := hz.trans hot
      have hac : G.E a c := hya ▸ hzc ▸ hyz
      rcases G.bEdge a c ha hac with h | ⟨ h,_ ⟩
      . exact (G.portOut a ha).1 (h ▸ hc)
      . exact G.bc c hc h
    . have hzw := hz.trans htw
      grind
    . have hyv := hy.trans huv
      grind
    . have hyv := hy.trans huv
      grind

-- A high-C square in a zero-slack single-port connector: the four marks
-- of opposite supports must be adjacent; consecutive supports cannot have
-- a marked edge; the 4-path from a pendant support to its own C forces an
-- equality with one neighboring mark.  These obligations are inconsistent.
theorem high_square (M : V -> V -> Prop) (a b c d : V)
    (msym : forall x y, M x y -> M y x)
    (hac : M a c)
    (hbc : Not (M b c)) (hcd : Not (M c d))
    (he : a = b \/ a = d) : False := by
  rcases he with h | h
  · exact hbc (h ▸ hac)
  · exact hcd (msym _ _ (h ▸ hac))

-- Reflected far profiles for two separate connectors.  A 5-path can use
-- a shared mark with terminal lengths 2+3 or one marked edge with 2+1+2.
def Contact (M : V -> V -> Prop) (a b e f : V) : Prop :=
  a = f \/ b = e \/ M a e

theorem singleton_no_contact_both (M : V -> V -> Prop) (a e f : V)
    (hef : Not (e = f)) (hirr : forall x, Not (M x x))
    (hcommon : forall x, Not (M x e /\ M x f)) :
    Not ((a = f \/ M a e) /\ (a = e \/ M a f)) := by
  intro h
  rcases h with ⟨h1,h2⟩
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
  . exact hef (h2.symm.trans h1)
  . exact hirr f (h1.symm.symm ▸ h2)
  . exact hirr e (h2.symm.symm ▸ h1)
  . exact hcommon a ⟨h1,h2⟩

-- All four reflected contacts of distinct-end clean links force the four
-- cross marked edges and disjoint endpoint sets.  This is valid for
-- arbitrary label types, not just the two possible hub hues.
theorem reflected_contacts (M : V -> V -> Prop) (a b e f : V)
    (hab : Not (a = b)) (hef : Not (e = f))
    (hirr : forall x, Not (M x x))
    (h1 : Contact M a b e f) (h2 : Contact M a b f e)
    (h3 : Contact M b a e f) (h4 : Contact M b a f e) :
    Not (a = e) /\ Not (a = f) /\ Not (b = e) /\ Not (b = f) /\
    M a e /\ M a f /\ M b e /\ M b f := by
  unfold Contact at h1 h2 h3 h4
  have hae : Not (a = e) := by
    intro h
    have hir := hirr a
    grind
  have haf : Not (a = f) := by
    intro h
    have hir := hirr a
    grind
  have hbe : Not (b = e) := by
    intro h
    have hir := hirr b
    grind
  have hbf : Not (b = f) := by
    intro h
    have hir := hirr b
    grind
  grind

#print axioms four_same_port
#print axioms clean_link_distinct_marks
#print axioms mark_to_B_no_three
#print axioms mark_to_B_no_four
#print axioms repeated_end_no_five
#print axioms two_B_common_mark
#print axioms clean_wedge_no_five
#print axioms high_square
#print axioms singleton_no_contact_both
#print axioms reflected_contacts

end PeripheralFoundation74
