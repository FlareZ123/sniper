/- Local triangle-or-independent dichotomy at every degree-three upper port. -/
import MixedRootGate9
import SparseBoundary9
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace MixedNeighborhood9
open MixedInterface9 MixedRootGate9

/-- Retype an exact path by a proved cardinality and support equivalence. -/
def recastPath {V : Type} {L M : Nat} {E : V → V → Prop} {S T : V → Prop}
    (Q : PathOn L E S) (hL : L=M) (hS : ∀v, T v ↔ S v) : PathOn M E T where
  vertex := Q.vertex
  injective := by
    intro i j hi hj he
    exact Q.injective i j (by omega) (by omega) he
  support := by
    intro v
    have hh := (hS v).trans (Q.support v)
    simpa only [hL] using hh
  step := by
    intro i hi
    exact Q.step i (by omega)

/-- Delete the first endpoint of an exact path. -/
def dropFirst {V : Type} {L : Nat} {E : V → V → Prop} {S : V → Prop} {p : V}
    (hL : 2≤L) (Q : PathOn L E S) (hfirst : Q.vertex 0=p) :
    PathOn (L-1) E (fun v => S v ∧ v≠p) where
  vertex i := Q.vertex (i+1)
  injective := by
    intro i j hi hj he
    have := Q.injective (i+1) (j+1) (by omega) (by omega) he
    omega
  support := by
    intro v
    constructor
    · intro ⟨hv,hvp⟩
      obtain ⟨i,hi,hiv⟩ := (Q.support v).mp hv
      have hi0 : i≠0 := by
        intro e
        exact hvp (hiv.symm.trans (by simpa [e] using hfirst))
      refine ⟨i-1,by omega,?_⟩
      simpa [show i-1+1=i by omega] using hiv
    · rintro ⟨i,hi,hiv⟩
      refine ⟨(Q.support v).mpr ⟨i+1,by omega,hiv⟩,?_⟩
      intro hvp
      have hh := Q.injective (i+1) 0 (by omega) (by omega) ((hiv.trans hvp).trans hfirst.symm)
      omega
  step := by
    intro i hi
    exact Q.step (i+1) (by omega)

/-- Delete the last endpoint of an exact path. -/
def dropLast {V : Type} {L : Nat} {E : V → V → Prop} {S : V → Prop} {p : V}
    (hL : 2≤L) (Q : PathOn L E S) (hlast : Q.vertex (L-1)=p) :
    PathOn (L-1) E (fun v => S v ∧ v≠p) where
  vertex := Q.vertex
  injective := by
    intro i j hi hj he
    exact Q.injective i j (by omega) (by omega) he
  support := by
    intro v
    constructor
    · intro ⟨hv,hvp⟩
      obtain ⟨i,hi,hiv⟩ := (Q.support v).mp hv
      have hil : i≠L-1 := by
        intro e
        exact hvp (hiv.symm.trans (by simpa [e] using hlast))
      exact ⟨i,by omega,hiv⟩
    · rintro ⟨i,hi,hiv⟩
      refine ⟨(Q.support v).mpr ⟨i,by omega,hiv⟩,?_⟩
      intro hvp
      have hh := Q.injective i (L-1) (by omega) (by omega) ((hiv.trans hvp).trans hlast.symm)
      omega
  step := by
    intro i hi
    exact Q.step i (by omega)

theorem prepend_one {V : Type} [DecidableEq V]
    {L : Nat} {E : V → V → Prop} {S : V → Prop} {x : V}
    (hL : 0<L) (hsymm : ∀u v, E u v → E v u)
    (hx : ¬S x) (Q : PathOn L E S) (hxq : E x (Q.vertex 0)) :
    ∃P : PathOn (L+1) E (fun v => S v ∨ v=x), P.vertex 0=x := by
  let R := reversePathOn hL hsymm Q
  have hr : R.vertex (L-1)=Q.vertex 0 := by
    change Q.vertex (L-1-(L-1))=Q.vertex 0
    simp
  obtain ⟨T,_,htlast⟩ := append_one hL hx R (by rw [hr]; exact hsymm _ _ hxq)
  let P := reversePathOn (by omega : 0<L+1) hsymm T
  refine ⟨P,?_⟩
  change T.vertex (L+1-1-0)=x
  simpa using htlast

/-- A vertex with only one available neighbor cannot be internal in a simple
path that covers it. This does not assume either endpoint in advance. -/
theorem leaf_is_endpoint {V : Type} {L : Nat} {E : V → V → Prop} {S : V → Prop} {p s : V}
    (hL : 2≤L) (hsymm : ∀u v, E u v → E v u) (Q : PathOn L E S)
    (hp : S p) (hleaf : ∀v, S v → E p v → v=s) :
    Q.vertex 0=p ∨ Q.vertex (L-1)=p := by
  obtain ⟨i,hi,hip⟩ := (Q.support p).mp hp
  by_cases hi0 : i=0
  · exact Or.inl (by simpa [hi0] using hip)
  · by_cases hil : i=L-1
    · exact Or.inr (by simpa [hil] using hip)
    · have hprev := Q.step (i-1) (by omega)
      rw [show i-1+1=i by omega,hip] at hprev
      have hnext := Q.step i (by omega)
      rw [hip] at hnext
      have hpv := hleaf (Q.vertex (i-1)) ((Q.support _).mpr ⟨i-1,by omega,rfl⟩) (hsymm _ _ hprev)
      have hnv := hleaf (Q.vertex (i+1)) ((Q.support _).mpr ⟨i+1,by omega,rfl⟩) hnext
      have hh := Q.injective (i-1) (i+1) (by omega) (by omega) (hpv.trans hnv.symm)
      omega

/-- The U-witness at r,t cannot coexist with an upper leaf-port p, an r-s
shortcut, and a second upper neighbor of t. This includes the smallest closed
ordering case, so it does not silently assume every closure is a simple cycle. -/
theorem leaf_witness_shortcut {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b p r s t : V}
    (hn : 6≤n) (hsymm : ∀u v, E u v → E v u)
    (hpa : p≠a) (hpb : p≠b) (hra : r≠a) (hrb : r≠b) (hta : t≠a) (htb : t≠b)
    (hpr : p≠r) (hpt : p≠t) (hrt : r≠t)
    (hprE : E p r) (hptE : E p t) (hrsE : E r s)
    (hport : E a p ∨ E b p)
    (hneighT : ∃z, z≠a ∧ z≠b ∧ z≠p ∧ z≠t ∧ E t z)
    (hno : ¬OldCertificate n E a b)
    (Q : PathOn (n-4) E (fun v => v≠a ∧ v≠b ∧ v≠r ∧ v≠t))
    (hleaf : ∀v, (v≠a ∧ v≠b ∧ v≠r ∧ v≠t) → E p v → v=s)
    (hroot : E a (Q.vertex 0) ∨ E b (Q.vertex 0))
    (htail : E (Q.vertex (n-5)) r ∨ E (Q.vertex (n-5)) t) : False := by
  let S := fun v => v≠a ∧ v≠b ∧ v≠r ∧ v≠t
  have hpS : S p := ⟨hpa,hpb,hpr,hpt⟩
  have hrS : ¬S r := by simp [S]
  have htS : ¬S t := by simp [S]
  have support1 : ∀v, (v≠a ∧ v≠b) ↔ (((S v ∧ v≠p) ∨ v=r) ∨ v=p) ∨ v=t := by
    intro v
    constructor
    · intro ⟨hva,hvb⟩
      by_cases hvp : v=p
      · exact Or.inl (Or.inr hvp)
      · by_cases hvr : v=r
        · exact Or.inl (Or.inl (Or.inr hvr))
        · by_cases hvt : v=t
          · exact Or.inr hvt
          · exact Or.inl (Or.inl (Or.inl ⟨⟨hva,hvb,hvr,hvt⟩,hvp⟩))
    · rintro (((⟨hv,_⟩ | rfl) | rfl) | rfl)
      · exact ⟨hv.1,hv.2.1⟩
      · exact ⟨hra,hrb⟩
      · exact ⟨hpa,hpb⟩
      · exact ⟨hta,htb⟩
  have support2 : ∀v, (v≠a ∧ v≠b) ↔ (S v ∨ v=r) ∨ v=t := by
    intro v
    constructor
    · intro ⟨hva,hvb⟩
      by_cases hvr : v=r
      · exact Or.inl (Or.inr hvr)
      · by_cases hvt : v=t
        · exact Or.inr hvt
        · exact Or.inl (Or.inl ⟨hva,hvb,hvr,hvt⟩)
    · rintro ((hv | rfl) | rfl)
      · exact ⟨hv.1,hv.2.1⟩
      · exact ⟨hra,hrb⟩
      · exact ⟨hta,htb⟩
  have support3 : ∀v, (v≠a ∧ v≠b) ↔ (((S v ∧ v≠p) ∨ v=r) ∨ v=t) ∨ v=p := by
    intro v
    simpa [or_assoc,or_comm,or_left_comm] using support1 v
  have hpend := leaf_is_endpoint (by omega : 2≤n-4) hsymm Q hpS hleaf
  rcases hpend with hfirst | hlast
  · have hq1 : Q.vertex 1=s := by
      have he := Q.step 0 (by omega)
      rw [hfirst] at he
      exact hleaf (Q.vertex 1) ((Q.support _).mpr ⟨1,by omega,rfl⟩) he
    have noTailT : ¬E (Q.vertex (n-5)) t := by
      intro hqt
      obtain ⟨R,hr0,hrOld⟩ := SparseBoundary9.subdivide_path Q r hrS (by omega : 0+1<n-4)
        (by simpa [hfirst] using hprE) (by simpa [hq1] using hrsE)
      have hrLast : R.vertex (n-4)=Q.vertex (n-5) := by
        have hh := hrOld (n-5) (by omega)
        simpa [SparseBoundary9.shifted,show ¬n-5≤0 by omega,show n-5+1=n-4 by omega] using hh
      have htR : ¬(S t ∨ t=r) := by
        rintro (hh | hh)
        · exact htS hh
        · exact hrt hh.symm
      obtain ⟨T,ht0,_⟩ := append_one (y:=t) (by omega : 0<n-4+1) htR R (by
        rw [show (n-4+1)-1=n-4 by omega,hrLast]
        exact hqt)
      let P := recastPath T (by omega : n-4+1+1=n-2) support2
      apply hno
      refine ⟨P,?_⟩
      change E a (T.vertex 0) ∨ E b (T.vertex 0)
      simpa [ht0,hr0,hfirst] using hport
    have htailr : E (Q.vertex (n-5)) r := by
      rcases htail with h | h
      · exact h
      · exact False.elim (noTailT h)
    let D := dropFirst (by omega : 2≤n-4) Q hfirst
    have hdr : E (D.vertex ((n-4-1)-1)) r := by
      change E (Q.vertex ((n-4-1)-1+1)) r
      simpa [show (n-4-1)-1+1=n-5 by omega] using htailr
    have hrD : ¬(S r ∧ r≠p) := by intro hh; exact hrS hh.1
    obtain ⟨C,hc0,hcr⟩ := append_one (y:=r) (by omega : 0<n-4-1) hrD D hdr
    have hcs : C.vertex 0=s := by
      rw [hc0]
      change Q.vertex (0+1)=s
      exact hq1
    have hclose : E (C.vertex ((n-4-1+1)-1)) (C.vertex 0) := by
      rw [show (n-4-1+1)-1=n-4-1 by omega,hcr,hcs]
      exact hrsE
    obtain ⟨z,hza,hzb,hzp,hzt,htz⟩ := hneighT
    have hzC : (S z ∧ z≠p) ∨ z=r := by
      by_cases hzr : z=r
      · exact Or.inr hzr
      · exact Or.inl ⟨⟨hza,hzb,hzr,hzt⟩,hzp⟩
    have htC : ¬((S t ∧ t≠p) ∨ t=r) := by
      rintro (hh | hh)
      · exact htS hh.1
      · exact hrt hh.symm
    obtain ⟨T,ht0⟩ := attach_closed_path (by omega : 0<n-4-1+1) hsymm htC hzC htz C hclose
    have hpT : ¬(((S p ∧ p≠p) ∨ p=r) ∨ p=t) := by simp [hpr,hpt]
    obtain ⟨U,hu0⟩ := prepend_one (by omega : 0<n-4-1+1+1) hsymm hpT T (by rw [ht0]; exact hptE)
    let P := recastPath U (by omega : n-4-1+1+1+1=n-2) support3
    apply hno
    refine ⟨P,?_⟩
    change E a (U.vertex 0) ∨ E b (U.vertex 0)
    simpa [hu0] using hport
  · let D := dropLast (by omega : 2≤n-4) Q hlast
    have hqprev : Q.vertex (n-6)=s := by
      have he := Q.step (n-6) (by omega)
      rw [show n-6+1=(n-4)-1 by omega,hlast] at he
      exact hleaf (Q.vertex (n-6)) ((Q.support _).mpr ⟨n-6,by omega,rfl⟩) (hsymm _ _ he)
    have hds : D.vertex ((n-4-1)-1)=s := by
      change Q.vertex ((n-4-1)-1)=s
      simpa [show (n-4-1)-1=n-6 by omega] using hqprev
    have hrD : ¬(S r ∧ r≠p) := by intro hh; exact hrS hh.1
    obtain ⟨R,hr0,hrLast⟩ := append_one (y:=r) (by omega : 0<n-4-1) hrD D (by rw [hds]; exact hsymm _ _ hrsE)
    have hpR : ¬((S p ∧ p≠p) ∨ p=r) := by simp [hpr]
    obtain ⟨T,ht0,htLast⟩ := append_one (y:=p) (by omega : 0<n-4-1+1) hpR R (by
      rw [show (n-4-1+1)-1=n-4-1 by omega,hrLast]
      exact hsymm _ _ hprE)
    have htT : ¬(((S t ∧ t≠p) ∨ t=r) ∨ t=p) := by
      rintro ((hh | hh) | hh)
      · exact htS hh.1
      · exact hrt hh.symm
      · exact hpt hh.symm
    obtain ⟨U,hu0,_⟩ := append_one (y:=t) (by omega : 0<n-4-1+1+1) htT T (by
      rw [show (n-4-1+1+1)-1=n-4-1+1 by omega,htLast]
      exact hptE)
    let P := recastPath U (by omega : n-4-1+1+1+1=n-2) support1
    apply hno
    refine ⟨P,?_⟩
    change E a (U.vertex 0) ∨ E b (U.vertex 0)
    simpa [hu0,ht0,hr0,D,dropLast] using hroot

/-- Literal-graph local exclusion: the three H-neighbors of an attachment
port cannot contain both an edge and a missing incident pair. -/
theorem degree_three_port_no_mixed_neighborhood {n : Nat} (E : Fin n → Fin n → Bool)
    {a b p r s t : Fin n} (hn : 6≤n)
    (hsymm : ∀u v, E u v=E v u) (hloop : ∀u, E u u=false)
    (hab : a≠b) (habE : E a b=true)
    (hpa : p≠a) (hpb : p≠b)
    (hra : r≠a) (hrb : r≠b) (hsa : s≠a) (hsb : s≠b) (hta : t≠a) (htb : t≠b)
    (hrs : r≠s) (hrt : r≠t) (hst : s≠t)
    (hprofile : ∀v, Degree E v=OldDegree a b v)
    (hport : E a p=true ∨ E b p=true)
    (hneighbors : ∀v, v≠a → v≠b → (E p v=true ↔ v=r ∨ v=s ∨ v=t))
    (hrsE : E r s=true) (hrtE : E r t=false) :
    ¬ SaturatedEither E := by
  intro hsat
  have hsymprop : ∀u v, E u v=true → E v u=true := by
    intro u v he
    rw [hsymm v u]
    exact he
  have hprE : E p r=true := (hneighbors r hra hrb).mpr (Or.inl rfl)
  have hpsE : E p s=true := (hneighbors s hsa hsb).mpr (Or.inr (Or.inl rfl))
  have hptE : E p t=true := (hneighbors t hta htb).mpr (Or.inr (Or.inr rfl))
  have hpr : p≠r := by intro he; rw [←he,hloop p] at hprE; contradiction
  have hpt : p≠t := by intro he; rw [←he,hloop p] at hptE; contradiction
  have hdt : (List.finRange n).countP (E t)=4 := by
    have hh := hprofile t
    simpa [Degree,OldDegree,hta,htb] using hh
  obtain ⟨z,hza,hzb,hzp,htz⟩ := neighbor_outside_three (E t) a b p hdt
  have hzt : z≠t := by intro he; rw [he,hloop t] at htz; contradiction
  obtain ⟨hno,_,_,hu⟩ :=
    (source_saturation_interface_iff E (by omega) hsymm hloop hab habE hprofile).mp hsat
  obtain ⟨Q,hroot,htail⟩ := hu r t hra hrb hta htb hrt hrtE
  have hleaf : ∀v, (v≠a ∧ v≠b ∧ v≠r ∧ v≠t) → E p v=true → v=s := by
    intro v hv he
    rcases (hneighbors v hv.1 hv.2.1).mp he with hr | hs | ht
    · exact False.elim (hv.2.2.1 hr)
    · exact hs
    · exact False.elim (hv.2.2.2 ht)
  exact leaf_witness_shortcut hn hsymprop hpa hpb hra hrb hta htb hpr hpt hrt
    hprE hptE hrsE hport ⟨z,hza,hzb,hzp,hzt,htz⟩ hno Q hleaf hroot htail

/-- Every exact three-neighbor upper port has either an empty or a complete
induced neighborhood. This follows from literal source saturation,
uniformly in the order of the finite graph. -/
theorem degree_three_port_empty_or_complete {n : Nat} (E : Fin n → Fin n → Bool)
    {a b p r s t : Fin n} (hn : 6≤n)
    (hsymm : ∀u v, E u v=E v u) (hloop : ∀u, E u u=false)
    (hab : a≠b) (habE : E a b=true)
    (hpa : p≠a) (hpb : p≠b)
    (hra : r≠a) (hrb : r≠b) (hsa : s≠a) (hsb : s≠b) (hta : t≠a) (htb : t≠b)
    (hrs : r≠s) (hrt : r≠t) (hst : s≠t)
    (hprofile : ∀v, Degree E v=OldDegree a b v)
    (hport : E a p=true ∨ E b p=true)
    (hneighbors : ∀v, v≠a → v≠b → (E p v=true ↔ v=r ∨ v=s ∨ v=t))
    (hsat : SaturatedEither E) :
    (E r s=false ∧ E r t=false ∧ E s t=false) ∨
    (E r s=true ∧ E r t=true ∧ E s t=true) := by
  have hnoRS_RT (he : E r s=true) (hne : E r t=false) : False :=
    degree_three_port_no_mixed_neighborhood E hn hsymm hloop hab habE hpa hpb
      hra hrb hsa hsb hta htb hrs hrt hst hprofile hport hneighbors he hne hsat
  have hnoRT_RS (he : E r t=true) (hne : E r s=false) : False :=
    degree_three_port_no_mixed_neighborhood E hn hsymm hloop hab habE hpa hpb
      hra hrb hta htb hsa hsb hrt hrs (Ne.symm hst) hprofile hport
      (by intro v hva hvb; simpa [or_assoc,or_comm,or_left_comm] using hneighbors v hva hvb)
      he hne hsat
  have hnoST_SR (he : E s t=true) (hne : E r s=false) : False :=
    degree_three_port_no_mixed_neighborhood E hn hsymm hloop hab habE hpa hpb
      hsa hsb hta htb hra hrb hst (Ne.symm hrs) (Ne.symm hrt) hprofile hport
      (by intro v hva hvb; simpa [or_assoc,or_comm,or_left_comm] using hneighbors v hva hvb)
      he (by rw [hsymm s r]; exact hne) hsat
  have hnoSR_ST (he : E r s=true) (hne : E s t=false) : False :=
    degree_three_port_no_mixed_neighborhood E hn hsymm hloop hab habE hpa hpb
      hsa hsb hra hrb hta htb (Ne.symm hrs) hst hrt hprofile hport
      (by intro v hva hvb; simpa [or_assoc,or_comm,or_left_comm] using hneighbors v hva hvb)
      (by rw [hsymm s r]; exact he) hne hsat
  cases ers : E r s <;> cases ert : E r t <;> cases est : E s t
  · exact Or.inl ⟨rfl,rfl,rfl⟩
  · exact False.elim (hnoST_SR est ers)
  · exact False.elim (hnoRT_RS ert ers)
  · exact False.elim (hnoRT_RS ert ers)
  · exact False.elim (hnoRS_RT ers ert)
  · exact False.elim (hnoRS_RT ers ert)
  · exact False.elim (hnoSR_ST ers est)
  · exact Or.inr ⟨rfl,rfl,rfl⟩

#print axioms degree_three_port_empty_or_complete
#print axioms degree_three_port_no_mixed_neighborhood
#print axioms leaf_witness_shortcut
end MixedNeighborhood9
