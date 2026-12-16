import Std

/- Literal row predicates and the two buffer existence lemmas for the
   strict paving star-deadlock theorem. No Mathlib or native reflection. -/
namespace StrictPavingStar60
abbrev Label := Nat
abbrev Hyper := Label → Bool
abbrev Row := List Label

def InHyper (H : Hyper) (B : Row) : Prop := ∀ x ∈ B, H x = true

def Basis (r : Nat) (hs : List Hyper) (B : Row) : Prop :=
  B.Nodup ∧ B.length = r ∧ ∀ H ∈ hs, ∃ x ∈ B, H x = false

def Strict (r : Nat) (hs : List Hyper) : Prop :=
  ∀ H ∈ hs, ∀ J ∈ hs, H ≠ J → ∀ C : Row,
    C.Nodup → InHyper H C → InHyper J C → C.length + 3 ≤ r

def rep (B : Row) (a z : Label) : Row := z :: B.erase a

theorem not_mem_erase_nodup (B : Row) (h : B.Nodup) (a : Label) :
    a ∉ B.erase a := by
  induction B with
  | nil => simp
  | cons b B ih =>
    have hb := List.nodup_cons.mp h
    by_cases hab : a = b
    · subst b; simpa using hb.1
    · simp [hab, Ne.symm hab, ih hb.2]

theorem rep_shape {r : Nat} {hs : List Hyper} {B : Row} {a z : Label}
    (hB : Basis r hs B) (ha : a ∈ B) (hz : z ∉ B) :
    (rep B a z).Nodup ∧ (rep B a z).length = r := by
  constructor
  · apply List.nodup_cons.mpr
    exact ⟨fun h => hz (List.mem_of_mem_erase h), hB.1.erase a⟩
  · simp [rep, List.length_erase_of_mem ha, hB.2.1]
    have hr := List.length_pos_of_mem ha
    rw [hB.2.1] at hr
    omega

theorem guard {r : Nat} {hs : List Hyper} (strict : Strict r hs)
    {B C : Row} {H : Hyper} (hH : H ∈ hs) (nB : B.Nodup)
    (lB : B.length = r) (nC : C.Nodup) (sub : C ⊆ B)
    (large : r ≤ C.length + 2) (inside : InHyper H C)
    (outside : ∃ x ∈ B, H x = false) : Basis r hs B := by
  refine ⟨nB,lB,?_⟩
  intro J hJ
  by_cases eq : H = J
  · subst J; exact outside
  · apply Classical.byContradiction; intro hn
    have hin : InHyper J C := by
      intro x hx
      cases hj : J x with
      | false => exact False.elim (hn ⟨x, sub hx, hj⟩)
      | true => rfl
    have bound := strict H hH J hJ eq C nC inside hin
    omega

theorem bad_rep {r : Nat} {hs : List Hyper} {B : Row} {a z : Label}
    (hB : Basis r hs B) (ha : a ∈ B) (hz : z ∉ B)
    (bad : ¬ Basis r hs (rep B a z)) :
    ∃ H ∈ hs, H a = false ∧ H z = true ∧ InHyper H (B.erase a) := by
  classical
  have shape := rep_shape hB ha hz
  have hbad : ¬ ∀ H ∈ hs, ∃ x ∈ rep B a z, H x = false := by
    intro h; exact bad ⟨shape.1,shape.2,h⟩
  obtain ⟨H,hbadH⟩ := Classical.not_forall.mp hbad
  have hH : H ∈ hs := by
    apply Classical.byContradiction; intro h
    exact hbadH (fun hh => False.elim (h hh))
  have hall : InHyper H (rep B a z) := by
    intro x hx
    cases h : H x with
    | false => exact False.elim (hbadH (fun _ => ⟨x,hx,h⟩))
    | true => rfl
  have hzH : H z = true := by
    exact hall z (by simp [rep])
  have inside : InHyper H (B.erase a) := by
    intro x hx
    exact hall x (List.mem_cons_of_mem _ hx)
  obtain ⟨x,hx,hxH⟩ := hB.2.2 H hH
  have eq : x = a := by
    apply Classical.byContradiction; intro ne
    have hx' := (List.mem_erase_of_ne ne).mpr hx
    have := inside x hx'
    rw [hxH] at this; contradiction
  subst x
  exact ⟨H,hH,hxH,hzH,inside⟩

-- All invalid available moves have the same outgoing actual label.
theorem unique_bad_outgoing {r : Nat} {hs : List Hyper} (strict : Strict r hs)
    {B : Row} {a b z w : Label} (hB : Basis r hs B)
    (ha : a ∈ B) (hb : b ∈ B) (hz : z ∉ B) (hw : w ∉ B)
    (badA : ¬ Basis r hs (rep B a z)) (badB : ¬ Basis r hs (rep B b w)) : a = b := by
  classical
  obtain ⟨H,hH,haH,_,inH⟩ := bad_rep hB ha hz badA
  obtain ⟨J,hJ,hbJ,_,inJ⟩ := bad_rep hB hb hw badB
  apply Classical.byContradiction; intro ne
  by_cases eq : H = J
  · subst J
    have := inH b ((List.mem_erase_of_ne (Ne.symm ne)).mpr hb)
    rw [hbJ] at this; contradiction
  · let C := (B.erase a).erase b
    have hba := (List.mem_erase_of_ne (Ne.symm ne)).mpr hb
    have hlength : C.length = r-2 := by
      simp [C, List.length_erase_of_mem hba, List.length_erase_of_mem ha, hB.2.1]
      omega
    have nC : C.Nodup := (hB.1.erase a).erase b
    have subH : InHyper H C := fun x hx => inH x (List.mem_of_mem_erase hx)
    have subJ : InHyper J C := by
      intro x hx
      have xne : x ≠ b := by
        intro e; subst x; exact not_mem_erase_nodup (B.erase a) (hB.1.erase a) b hx
      exact inJ x ((List.mem_erase_of_ne xne).mpr (List.mem_of_mem_erase (List.mem_of_mem_erase hx)))
    have bound := strict H hH J hJ eq C nC subH subJ
    have lr := List.length_pos_of_mem hba
    rw [List.length_erase_of_mem ha,hB.2.1] at lr
    omega

-- A tight pivot has one outsider u, so its H-core supplies a donor buffer.
theorem forward_buffer {r : Nat} {hs : List Hyper} (strict : Strict r hs)
    {B D : Row} {H : Hyper} (hH : H ∈ hs) {u z y : Label}
    (hB : Basis r hs B) (hu : u ∈ B) (uH : H u = false)
    (core : InHyper H (B.erase u))
    (hD : Basis r hs D) (hz : z ∈ D) (hy : y ∉ D)
    (zH : H z = false) (yH : H y = true)
    (goalD : Basis r hs (rep D z y)) :
    ∃ b ∈ B, H b = true ∧ b ∉ D ∧ Basis r hs (rep D z b) := by
  classical
  have cLen : (B.erase u).length = r-1 := by rw [List.length_erase_of_mem hu,hB.2.1]
  have dLen : (D.erase z).length = r-1 := by rw [List.length_erase_of_mem hz,hD.2.1]
  have nC : (B.erase u).Nodup := hB.1.erase u
  obtain ⟨x,hx,xH⟩ := goalD.2.2 H hH
  have xne : x ≠ y := by intro e; subst x; rw [yH] at xH; contradiction
  have hxD : x ∈ D.erase z := by
    rcases List.mem_cons.mp hx with e|h
    · exact False.elim (xne e)
    · exact h
  have xnot : x ∉ B.erase u := by
    intro h; have := core x h; rw [xH] at this; contradiction
  have ex : ∃ b ∈ B.erase u, b ∉ D := by
    apply Classical.byContradiction; intro hn
    have allIn : ∀ b ∈ B.erase u, b ∈ D := by
      intro b hb
      apply Classical.byContradiction; intro h
      exact hn ⟨b,hb,h⟩
    have sub : (x :: B.erase u) ⊆ D.erase z := by
      intro b hb
      rcases List.mem_cons.mp hb with e|h
      · subst b; exact hxD
      · have bne : b ≠ z := by
          intro e; subst b; have := core z h; rw [zH] at this; contradiction
        exact (List.mem_erase_of_ne bne).mpr (allIn b h)
    have len := (List.nodup_cons.mpr ⟨xnot,nC⟩).length_le_of_subset sub
    simp only [List.length_cons,cLen,dLen] at len
    omega
  obtain ⟨b,hb,bnot⟩ := ex
  by_cases good : Basis r hs (rep D z b)
  · exact ⟨b,List.mem_of_mem_erase hb,core b hb,bnot,good⟩
  · obtain ⟨J,hJ,zJ,bJ,dcore⟩ := bad_rep hD hz bnot good
    have yJ : J y = false := by
      obtain ⟨w,hw,hwJ⟩ := goalD.2.2 J hJ
      rcases List.mem_cons.mp hw with e|h
      · subst w; exact hwJ
      · have := dcore w h; rw [hwJ] at this; contradiction
    have ne : H ≠ J := by intro e; subst J; rw [yH] at yJ; contradiction
    have ex' : ∃ b' ∈ B.erase u, J b' = false := by
      apply Classical.byContradiction; intro hn
      have inJ : InHyper J (B.erase u) := by
        intro t ht
        cases h : J t with
        | false => exact False.elim (hn ⟨t,ht,h⟩)
        | true => rfl
      have bound := strict H hH J hJ ne (B.erase u) nC core inJ
      rw [cLen] at bound; omega
    obtain ⟨b',hb',b'J⟩ := ex'
    have b'not : b' ∉ D := by
      intro hd
      by_cases e : b'=z
      · subst b'; have := core z hb'; rw [zH] at this; contradiction
      · have := dcore b' ((List.mem_erase_of_ne e).mpr hd)
        rw [b'J] at this; contradiction
    have shape := rep_shape hD hz b'not
    have newGood : Basis r hs (rep D z b') := by
      apply guard strict hJ shape.1 shape.2 (hD.1.erase z)
      · intro w hw; exact List.mem_cons_of_mem _ hw
      · rw [dLen]; omega
      · exact dcore
      · exact ⟨b',by simp [rep],b'J⟩
    exact ⟨b',List.mem_of_mem_erase hb',core b' hb',b'not,newGood⟩

-- Backward donor: an outside-to-inside legal move permits a different outside
-- label as the outgoing. This avoids a second buffer in the no-exit case.
theorem backward_buffer {r : Nat} {hs : List Hyper} (strict : Strict r hs)
    {D : Row} {H : Hyper} (hH : H ∈ hs) {u y : Label}
    (hD : Basis r hs D) (hu : u ∈ D) (hy : y ∉ D)
    (uH : H u = false) (yH : H y = true)
    (goalD : Basis r hs (rep D u y)) :
    ∃ c ∈ D, c ≠ u ∧ H c = false ∧ Basis r hs (rep D c y) := by
  classical
  obtain ⟨c,hc,cH⟩ := goalD.2.2 H hH
  have hc' : c ∈ D.erase u := by
    rcases List.mem_cons.mp hc with e|h
    · subst c; rw [yH] at cH; contradiction
    · exact h
  have cne : c ≠ u := by
    intro e; subst c; exact not_mem_erase_nodup D hD.1 u hc'
  have hcD := List.mem_of_mem_erase hc'
  by_cases good : Basis r hs (rep D c y)
  · exact ⟨c,hcD,cne,cH,good⟩
  · obtain ⟨J,hJ,cJ,yJ,core⟩ := bad_rep hD hcD hy good
    have hu' := (List.mem_erase_of_ne (Ne.symm cne)).mpr hu
    have uJ := core u hu'
    have ne : H ≠ J := by intro e; subst J; rw [uH] at uJ; contradiction
    let C := (D.erase c).erase u
    have nC : C.Nodup := (hD.1.erase c).erase u
    have cLen : C.length = r-2 := by
      simp [C,List.length_erase_of_mem hu',List.length_erase_of_mem hcD,hD.2.1]
      omega
    have inJ : InHyper J C := fun x hx => core x (List.mem_of_mem_erase hx)
    have ex : ∃ w ∈ C, H w = false := by
      apply Classical.byContradiction; intro hn
      have inH : InHyper H C := by
        intro w hw
        cases h : H w with
        | false => exact False.elim (hn ⟨w,hw,h⟩)
        | true => rfl
      have bound := strict H hH J hJ ne C nC inH inJ
      rw [cLen] at bound; omega
    obtain ⟨w,hw,wH⟩ := ex
    have hwD' : w ∈ D.erase c := List.mem_of_mem_erase hw
    have hwD : w ∈ D := List.mem_of_mem_erase hwD'
    have wne : w ≠ u := by intro e; subst w; exact not_mem_erase_nodup (D.erase c) (hD.1.erase c) u hw
    have wcne : w ≠ c := by intro e; subst w; exact not_mem_erase_nodup D hD.1 c hwD'
    let L := y :: (D.erase c).erase w
    have nL : L.Nodup := by
      apply List.nodup_cons.mpr
      exact ⟨fun h => hy (List.mem_of_mem_erase (List.mem_of_mem_erase h)),(hD.1.erase c).erase w⟩
    have lL : L.length = r-1 := by
      simp [L,List.length_erase_of_mem hwD',List.length_erase_of_mem hcD,hD.2.1]
      have hh := List.length_pos_of_mem hwD'
      rw [List.length_erase_of_mem hcD,hD.2.1] at hh
      omega
    have sub : L ⊆ rep D w y := by
      intro x hx
      rcases List.mem_cons.mp hx with e|h
      · subst x; simp [rep]
      · apply List.mem_cons_of_mem
        have xne : x ≠ w := by intro e; subst x; exact not_mem_erase_nodup (D.erase c) (hD.1.erase c) w h
        exact (List.mem_erase_of_ne xne).mpr (List.mem_of_mem_erase (List.mem_of_mem_erase h))
    have inside : InHyper J L := by
      intro x hx
      rcases List.mem_cons.mp hx with e|h
      · subst x; exact yJ
      · exact core x (List.mem_of_mem_erase h)
    have shape := rep_shape hD hwD hy
    have newGood : Basis r hs (rep D w y) := by
      apply guard strict hJ shape.1 shape.2 nL sub
      · rw [lL]; omega
      · exact inside
      · exact ⟨c,List.mem_cons_of_mem _ ((List.mem_erase_of_ne (Ne.symm wcne)).mpr hcD),cJ⟩
    exact ⟨w,hwD,wne,wH,newGood⟩

#print axioms guard
#print axioms unique_bad_outgoing
#print axioms forward_buffer
#print axioms backward_buffer
end StrictPavingStar60
