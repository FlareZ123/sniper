import Lean

namespace TotalCover86
variable {V : Type} (adj : V → V → Prop)

def Closed (S : V → Prop) : Prop :=
  ∀ u v, S u → adj u v → (∀ w, adj u w → w ≠ v → S w) → S v

def Cl (S : V → Prop) (v : V) : Prop :=
  ∀ X : V → Prop, Closed adj X → (∀ w, S w → X w) → X v

theorem incl {S : V → Prop} {v : V} (h : S v) : Cl adj S v :=
  fun _ _ hsub => hsub v h

theorem closedCl (S : V → Prop) : Closed adj (Cl adj S) := by
  intro u v hu huv hall X hX hsub
  exact hX u v (hu X hX hsub) huv (fun w hw hne => hall w hw hne X hX hsub)

def Independent (S : V → Prop) : Prop := ∀ u v, S u → S v → ¬ adj u v

def ClawFree : Prop := ∀ u x y z, adj u x → adj u y → adj u z →
  x ≠ y → x ≠ z → y ≠ z → adj x y ∨ adj x z ∨ adj y z

def Total (S : V → Prop) : Prop := ∀ v, S v → ∃ w, S w ∧ adj v w

inductive Conn {W : Type} (E : W → W → Prop) : W → W → Prop where
  | refl (a : W) : Conn E a a
  | edge {a b : W} : E a b → Conn E a b
  | symm {a b : W} : Conn E a b → Conn E b a
  | trans {a b c : W} : Conn E a b → Conn E b c → Conn E a c

def connSetoid {W : Type} (E : W → W → Prop) : Setoid W :=
  ⟨Conn E, Conn.refl, Conn.symm, Conn.trans⟩

-- The hypotheses quantify over an arbitrary vertex type, not a bounded census.
-- No perfect matching, and no finiteness hypothesis, is needed for this relational theorem.
theorem totalCoverExchange
    (hsym : ∀ {u v}, adj u v → adj v u)
    (hirr : ∀ v, ¬ adj v v)
    (hiso : ∀ v, ∃ u, adj v u)
    (hcf : ClawFree adj)
    (S : V → Prop) (hcover : Independent adj (fun v => ¬ S v))
    (htotal : Total adj S) :
    ∃ B : V → Prop, Total adj B ∧ (∀ v, Cl adj B v) ∧
      ∃ f : {v // S v} → V, Function.Injective f ∧
        (∀ v, B v ↔ ∃ u, f u = v) := by
  classical
  let W := {v : V // ¬ Cl adj S v}
  let E : W → W → Prop := fun x y => ∃ u, S u ∧ adj u x.val ∧ adj u y.val
  let st : Setoid W := connSetoid E
  let Q := Quotient st
  let cls : W → Q := fun x => Quotient.mk st x
  have hnS : ∀ x : W, ¬ S x.val := fun x h => x.property (incl adj h)
  have hi : ∀ x y : W, ¬ adj x.val y.val := fun x y => hcover _ _ (hnS x) (hnS y)
  have heq : ∀ x y : W, E x y → cls x = cls y :=
    fun _ _ h => Quotient.sound (Conn.edge h)
  have second : ∀ (u : V) (x : W), S u → adj u x.val →
      ∃ y : W, adj u y.val ∧ y.val ≠ x.val := by
    intro u x hu hx
    apply Classical.byContradiction; intro h
    apply x.property
    apply closedCl adj S u x.val (incl adj hu) hx
    intro y huy hyx
    apply Classical.byContradiction; intro hy
    exact h ⟨⟨y,hy⟩,huy,hyx⟩
  have third : ∀ (u : V) (x y : W), adj u x.val → adj u y.val → x.val ≠ y.val →
      ∀ z, adj u z → z ≠ x.val → z ≠ y.val → adj z x.val ∨ adj z y.val := by
    intro u x y hux huy hxy z huz hzx hzy
    rcases hcf u x.val y.val z hux huy huz hxy (Ne.symm hzx) (Ne.symm hzy) with h | h | h
    · exact False.elim (hi x y h)
    · exact Or.inl (hsym h)
    · exact Or.inr (hsym h)
  -- Every internal neighbor of an active cover vertex belongs to the same white class.
  have activeNeighbor : ∀ (u v : V) (x : W), S u → S v → adj u v → adj u x.val →
      ∃ y : W, adj v y.val ∧ cls y = cls x := by
    intro u v x hu hv huv hux
    obtain ⟨y,huy,hyx⟩ := second u x hu hux
    rcases third u x y hux huy (Ne.symm hyx) v huv
      (fun h => hnS x (h ▸ hv)) (fun h => hnS y (h ▸ hv)) with hx | hy
    · exact ⟨x,hx,rfl⟩
    · exact ⟨y,hy,heq y x ⟨u,hu,huy,hux⟩⟩
  have avail : ∀ q : Q, ∃ u : V, ∃ x : W, S u ∧ adj u x.val ∧ cls x = q := by
    intro q
    refine Quotient.inductionOn q ?_
    intro x
    obtain ⟨u,hxu⟩ := hiso x.val
    have hu : S u := by
      apply Classical.byContradiction; intro h
      exact hcover x.val u (hnS x) h hxu
    exact ⟨u,x,hu,hsym hxu,rfl⟩
  let Leaf (u : V) : Prop := ∃ v, S v ∧ adj u v ∧ ∀ w, S w → adj u w → w = v
  -- Choose a leaf of the active induced-cover class if one exists. If none
  -- exists, no cover neighbor of any selected vertex can depend solely on it.
  have chooseSafe : ∀ q : Q, ∃ u : V, ∃ x : W, ∃ v : V,
      S u ∧ adj u x.val ∧ cls x = q ∧ S v ∧ adj u v ∧ adj x.val v ∧
      (∀ w, S w → adj u w → (∀ z, S z → adj w z → z = u) → adj x.val w) := by
    intro q
    by_cases hleaf : ∃ u : V, ∃ x : W, S u ∧ adj u x.val ∧ cls x = q ∧ Leaf u
    · obtain ⟨u,x,hu,hux,hcl,v,hv,huv,huniq⟩ := hleaf
      obtain ⟨y,huy,hyx⟩ := second u x hu hux
      rcases third u x y hux huy (Ne.symm hyx) v huv
        (fun h => hnS x (h ▸ hv)) (fun h => hnS y (h ▸ hv)) with hx | hy
      · refine ⟨u,x,v,hu,hux,hcl,hv,huv,hsym hx,?_⟩
        intro w hw huw _
        exact (huniq w hw huw).symm ▸ hsym hx
      · refine ⟨u,y,v,hu,huy,(heq y x ⟨u,hu,huy,hux⟩).trans hcl,hv,huv,hsym hy,?_⟩
        intro w hw huw _
        exact (huniq w hw huw).symm ▸ hsym hy
    · obtain ⟨u,x,hu,hux,hcl⟩ := avail q
      obtain ⟨v,hv,huv⟩ := htotal u hu
      obtain ⟨y,huy,hyx⟩ := second u x hu hux
      have noPrivate : ∀ w, S w → adj u w → (∀ z, S z → adj w z → z = u) → False := by
        intro w hw huw huniq
        obtain ⟨z,hwz,hzcl⟩ := activeNeighbor u w x hu hw huw hux
        exact hleaf ⟨w,z,hw,hwz,hzcl.trans hcl,u,hu,hsym huw,huniq⟩
      rcases third u x y hux huy (Ne.symm hyx) v huv
        (fun h => hnS x (h ▸ hv)) (fun h => hnS y (h ▸ hv)) with hx | hy
      · exact ⟨u,x,v,hu,hux,hcl,hv,huv,hsym hx,fun w hw huw h => False.elim (noPrivate w hw huw h)⟩
      · exact ⟨u,y,v,hu,huy,(heq y x ⟨u,hu,huy,hux⟩).trans hcl,hv,huv,hsym hy,
          fun w hw huw h => False.elim (noPrivate w hw huw h)⟩
  let a : Q → V := fun q => Classical.choose (chooseSafe q)
  let x : Q → W := fun q => Classical.choose (Classical.choose_spec (chooseSafe q))
  let v : Q → V := fun q => Classical.choose (Classical.choose_spec (Classical.choose_spec (chooseSafe q)))
  have spec (q : Q) : S (a q) ∧ adj (a q) (x q).val ∧ cls (x q) = q ∧ S (v q) ∧
      adj (a q) (v q) ∧ adj (x q).val (v q) ∧
      (∀ w, S w → adj (a q) w → (∀ z, S z → adj w z → z = a q) → adj (x q).val w) :=
    Classical.choose_spec (Classical.choose_spec (Classical.choose_spec (chooseSafe q)))
  have across (q r : Q) (h : adj (a q) (x r).val) : q = r := by
    have hh := heq (x q) (x r) ⟨a q,(spec q).1,(spec q).2.1,h⟩
    rwa [(spec q).2.2.1,(spec r).2.2.1] at hh
  have aa (q r : Q) (h : a q = a r) : q = r := across q r (h.symm ▸ (spec r).2.1)
  have xx (q r : Q) (h : (x q).val = (x r).val) : q = r := by
    exact (spec q).2.2.1.symm.trans ((congrArg cls (Subtype.ext h)).trans (spec r).2.2.1)
  have neighborClass (q r : Q) {w : V} (hw : S w) (hq : adj (a q) w) (hr : adj (a r) w) : q = r := by
    obtain ⟨z,hz,hcl⟩ := activeNeighbor (a q) w (x q) (spec q).1 hw hq (spec q).2.1
    obtain ⟨t,ht,htcl⟩ := activeNeighbor (a r) w (x r) (spec r).1 hw hr (spec r).2.1
    have e := heq z t ⟨w,hw,hz,ht⟩
    exact (hcl.trans (spec q).2.2.1).symm.trans (e.trans (htcl.trans (spec r).2.2.1))
  let B : V → Prop := fun w => (S w ∧ ∀ q, w ≠ a q) ∨ ∃ q, w = (x q).val
  have bx (q : Q) : B (x q).val := Or.inr ⟨q,rfl⟩
  have bv (q : Q) : B (v q) := by
    refine Or.inl ⟨(spec q).2.2.2.1,?_⟩
    intro r he
    have h := across r q (he ▸ hsym (spec q).2.2.2.2.2.1)
    subst r
    exact hirr _ (he ▸ (spec q).2.2.2.2.1)
  have btotal : Total adj B := by
    intro w hw
    rcases hw with ⟨hs,hkept⟩ | ⟨q,rfl⟩
    · by_cases h : ∃ z, S z ∧ adj w z ∧ ∀ q, z ≠ a q
      · obtain ⟨z,hz,hwz,hk⟩ := h
        exact ⟨z,Or.inl ⟨hz,hk⟩,hwz⟩
      · have removed : ∀ z, S z → adj w z → ∃ q, z = a q := by
          intro z hz hwz
          apply Classical.byContradiction; intro hn
          exact h ⟨z,hz,hwz,fun q hq => hn ⟨q,hq⟩⟩
        obtain ⟨z,hz,hwz⟩ := htotal w hs
        obtain ⟨q,rfl⟩ := removed z hz hwz
        have unique : ∀ t, S t → adj w t → t = a q := by
          intro t ht hwt
          obtain ⟨r,rfl⟩ := removed t ht hwt
          exact congrArg a (neighborClass r q hs (hsym hwt) (hsym hwz))
        have hmeet := (spec q).2.2.2.2.2.2 w hs (hsym hwz) unique
        exact ⟨(x q).val,bx q,hsym hmeet⟩
    · exact ⟨v q,bv q,(spec q).2.2.2.2.2.1⟩
  have recoverA (q : Q) : Cl adj B (a q) := by
    apply closedCl adj B (x q).val (a q) (incl adj (bx q)) (hsym (spec q).2.1)
    intro w hne hneq
    apply incl adj
    have hw : S w := by
      apply Classical.byContradiction; intro h
      exact hcover _ _ (hnS (x q)) h hne
    refine Or.inl ⟨hw,?_⟩
    intro r he
    have e := across r q (he ▸ hsym hne)
    exact hneq (e ▸ he)
  have recoverS : ∀ w, S w → Cl adj B w := by
    intro w hw
    by_cases h : ∃ q, w = a q
    · obtain ⟨q,rfl⟩ := h
      exact recoverA q
    · exact incl adj (Or.inl ⟨hw,fun q hq => h ⟨q,hq⟩⟩)
  have recoverT : ∀ w, Cl adj S w → Cl adj B w :=
    fun w h => h _ (closedCl adj B) recoverS
  have propagate : ∀ z t : W, E z t → Cl adj B z.val → Cl adj B t.val := by
    intro z t he hz
    by_cases hzt : z.val = t.val
    · exact hzt ▸ hz
    obtain ⟨u,hu,huz,hut⟩ := he
    apply closedCl adj B u t.val (recoverS u hu) hut
    intro w huw hwt
    by_cases hwz : w = z.val
    · exact hwz.symm ▸ hz
    by_cases hw : Cl adj S w
    · exact recoverT w hw
    · have h := third u z t huz hut hzt w huw hwz hwt
      exact False.elim (h.elim (fun h => hi ⟨w,hw⟩ z h) (fun h => hi ⟨w,hw⟩ t h))
  have propagateConn : ∀ z t : W, Conn E z t → (Cl adj B z.val ↔ Cl adj B t.val) := by
    intro z t h
    induction h with
    | refl => exact Iff.rfl
    | @edge z t h =>
      obtain ⟨u,hu,huz,hut⟩ := h
      exact ⟨propagate z t ⟨u,hu,huz,hut⟩,propagate t z ⟨u,hu,hut,huz⟩⟩
    | symm _ ih => exact ih.symm
    | trans _ _ ih ih' => exact ih.trans ih'
  have recoverAll : ∀ w, Cl adj B w := by
    intro w
    by_cases h : Cl adj S w
    · exact recoverT w h
    · let z : W := ⟨w,h⟩
      let q := cls z
      have e : Conn E (x q) z := Quotient.exact (spec q).2.2.1
      exact (propagateConn (x q) z e).mp (incl adj (bx q))
  let f : {w // S w} → V := fun w => if h : ∃ q, a q = w.val then (x (Classical.choose h)).val else w.val
  have fa (q : Q) (w : {w // S w}) (h : a q = w.val) : f w = (x q).val := by
    have hh : ∃ r, a r = w.val := ⟨q,h⟩
    have e := aa (Classical.choose hh) q ((Classical.choose_spec hh).trans h.symm)
    simp [f,hh,e]
  have fk (w : {w // S w}) (h : ∀ q, w.val ≠ a q) : f w = w.val := by
    have hh : ¬ ∃ q, a q = w.val := fun ⟨q,hq⟩ => h q hq.symm
    simp [f,hh]
  refine ⟨B,btotal,recoverAll,f,?_,?_⟩
  · intro u w he
    by_cases hu : ∃ q, a q = u.val
    · obtain ⟨q,hq⟩ := hu
      by_cases hw : ∃ r, a r = w.val
      · obtain ⟨r,hr⟩ := hw
        rw [fa q u hq,fa r w hr] at he
        exact Subtype.ext (hq.symm.trans ((congrArg a (xx q r he)).trans hr))
      · rw [fa q u hq,fk w (fun r hr => hw ⟨r,hr.symm⟩)] at he
        exact False.elim (hnS (x q) (he ▸ w.property))
    · rw [fk u (fun r hr => hu ⟨r,hr.symm⟩)] at he
      by_cases hw : ∃ r, a r = w.val
      · obtain ⟨r,hr⟩ := hw
        rw [fa r w hr] at he
        exact False.elim (hnS (x r) (he ▸ u.property))
      · rw [fk w (fun r hr => hw ⟨r,hr.symm⟩)] at he
        exact Subtype.ext he
  · intro w
    constructor
    · intro hw
      rcases hw with ⟨hs,hk⟩ | ⟨q,rfl⟩
      · exact ⟨⟨w,hs⟩,fk ⟨w,hs⟩ hk⟩
      · exact ⟨⟨a q,(spec q).1⟩,fa q ⟨a q,(spec q).1⟩ rfl⟩
    · intro ⟨u,he⟩
      by_cases h : ∃ q, a q = u.val
      · obtain ⟨q,hq⟩ := h
        rw [fa q u hq] at he
        exact he ▸ bx q
      · have hk : ∀ q, u.val ≠ a q := fun q hq => h ⟨q,hq.symm⟩
        rw [fk u hk] at he
        exact he ▸ (Or.inl ⟨u.property,hk⟩ : B u.val)

-- In particular, a cover equipped with an involutive matching partner has
-- a total forcing image of exactly the same cardinality.
theorem matchedCoverCorollary
    (hsym : ∀ {u v}, adj u v → adj v u) (hirr : ∀ v, ¬ adj v v)
    (hiso : ∀ v, ∃ u, adj v u) (hcf : ClawFree adj)
    (S : V → Prop) (hcover : Independent adj (fun v => ¬ S v))
    (p : V → V) (hp : ∀ u, S u → S (p u) ∧ adj u (p u) ∧ p (p u) = u) :
    ∃ B : V → Prop, Total adj B ∧ (∀ v, Cl adj B v) ∧
      ∃ f : {v // S v} → V, Function.Injective f ∧ (∀ v, B v ↔ ∃ u, f u = v) :=
  totalCoverExchange adj hsym hirr hiso hcf S hcover
    (fun u hu => ⟨p u,(hp u hu).1,(hp u hu).2.1⟩)

#print axioms totalCoverExchange
#print axioms matchedCoverCorollary
end TotalCover86
