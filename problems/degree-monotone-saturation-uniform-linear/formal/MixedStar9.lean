/- Literal saturation in the mixed cubic/quartic branch forces an induced K1,4. -/
import MixedPortCount9
import K4Tip9
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace MixedStar9
open MixedInterface9 MixedOverlap9 MixedRootGate9 MixedNeighborhood9 MixedPortCount9

/-- Five distinct vertices inducing a four-leaf star centered at p. The six
leaf pairs are absent; symmetry of the ambient graph is imposed by the results
that use this predicate. -/
def InducedK14At {n : Nat} (E : Fin n → Fin n → Bool) (p : Fin n) : Prop :=
  ∃a r s t, [p,a,r,s,t].Nodup ∧
    E p a=true ∧ E p r=true ∧ E p s=true ∧ E p t=true ∧
    E a r=false ∧ E a s=false ∧ E a t=false ∧
    E r s=false ∧ E r t=false ∧ E s t=false

/-- A graph is induced-K1,4-free when no vertex can be the center of the
explicit five-vertex induced-star certificate above. -/
def K14Free {n : Nat} (E : Fin n → Fin n → Bool) : Prop :=
  ∀p, ¬InducedK14At E p

theorem independent_four_neighbors_give_induced_star {n : Nat}
    (E : Fin n → Fin n → Bool) {p a r s t : Fin n}
    (hloop : ∀u, E u u=false)
    (hra : r≠a) (hsa : s≠a) (hta : t≠a)
    (hrs : r≠s) (hrt : r≠t) (hst : s≠t)
    (hpaE : E p a=true) (hprE : E p r=true) (hpsE : E p s=true) (hptE : E p t=true)
    (har : E a r=false) (has : E a s=false) (hat : E a t=false)
    (hrsf : E r s=false) (hrtf : E r t=false) (hstf : E s t=false) :
    InducedK14At E p := by
  have hpa : p≠a := by intro he; rw [←he,hloop] at hpaE; contradiction
  have hpr : p≠r := by intro he; rw [←he,hloop] at hprE; contradiction
  have hps : p≠s := by intro he; rw [←he,hloop] at hpsE; contradiction
  have hpt : p≠t := by intro he; rw [←he,hloop] at hptE; contradiction
  refine ⟨a,r,s,t,?_,hpaE,hprE,hpsE,hptE,har,has,hat,hrsf,hrtf,hstf⟩
  simp [List.nodup_cons,hpa,hpr,hps,hpt,Ne.symm hra,Ne.symm hsa,Ne.symm hta,hrs,hrt,hst]

/-- A clique neighborhood at an upper port is incompatible with literal
saturation as soon as one support is ordinary (adjacent to neither low vertex).
The fourth neighbor of that support is derived from its counted degree four. -/
theorem actual_clique_port_with_ordinary_support_not_saturated {n : Nat}
    (E : Fin n → Fin n → Bool) {a b p r s t : Fin n} (hn : 6≤n)
    (hsymm : ∀u v, E u v=E v u) (hloop : ∀u, E u u=false)
    (hab : a≠b) (habE : E a b=true)
    (hpa : p≠a) (hpb : p≠b)
    (hra : r≠a) (hrb : r≠b) (hsa : s≠a) (hsb : s≠b) (hta : t≠a) (htb : t≠b)
    (hrs : r≠s) (hrt : r≠t) (hst : s≠t)
    (hprofile : ∀v, Degree E v=OldDegree a b v)
    (hport : E a p=true ∨ E b p=true)
    (hneighbors : ∀v, v≠a → v≠b → (E p v=true ↔ v=r ∨ v=s ∨ v=t))
    (har : E a r=false) (hbr : E b r=false)
    (hrsE : E r s=true) (hrtE : E r t=true) (hstE : E s t=true) :
    ¬SaturatedEither E := by
  intro hsat
  have hsymprop : ∀u v, E u v=true → E v u=true := by
    intro u v he
    rw [hsymm v u]
    exact he
  have hprE : E p r=true := (hneighbors r hra hrb).mpr (Or.inl rfl)
  have hpsE : E p s=true := (hneighbors s hsa hsb).mpr (Or.inr (Or.inl rfl))
  have hptE : E p t=true := (hneighbors t hta htb).mpr (Or.inr (Or.inr rfl))
  have hpr : p≠r := by intro he; rw [←he,hloop] at hprE; contradiction
  have hps : p≠s := by intro he; rw [←he,hloop] at hpsE; contradiction
  have hpt : p≠t := by intro he; rw [←he,hloop] at hptE; contradiction
  have hdr : (List.finRange n).countP (E r)=4 := by
    simpa [Degree,OldDegree,hra,hrb] using hprofile r
  obtain ⟨w,hwp,hws,hwt,hrwE,hrrow⟩ := MixedOverlap9.fourth_neighbor (E r)
    hps hpt hst (hsymprop _ _ hprE) hrsE hrtE hdr
  have hwr : w≠r := by intro he; rw [he,hloop] at hrwE; contradiction
  have hwa : w≠a := by
    intro he
    rw [he,hsymm r a,har] at hrwE
    contradiction
  have hwb : w≠b := by
    intro he
    rw [he,hsymm r b,hbr] at hrwE
    contradiction
  have hpw0 : E p w=false := by
    cases he : E p w
    · rfl
    · rcases (hneighbors w hwa hwb).mp he with heq | heq | heq
      · exact False.elim (hwr heq)
      · exact False.elim (hws heq)
      · exact False.elim (hwt heq)
  obtain ⟨hno,_,_,hu⟩ :=
    (source_saturation_interface_iff E (by omega) hsymm hloop hab habE hprofile).mp hsat
  obtain ⟨Q,hroot,htail⟩ := hu p w hpa hpb hwa hwb (Ne.symm hwp) hpw0
  have hrootr : Q.vertex 0≠r := by
    intro he
    rcases hroot with ha | hb
    · rw [he,har] at ha
      contradiction
    · rw [he,hbr] at hb
      contradiction
  let R : PathOn (n-4) (fun u v => E u v=true)
      (fun v => (v≠a ∧ v≠b) ∧ v≠p ∧ v≠w) :=
    recastPath Q rfl (by intro v; simp [and_assoc])
  obtain ⟨T,ht0⟩ := K4Tip9.k4_tip_path_extension_on hsymprop
    ⟨hpa,hpb⟩ ⟨hra,hrb⟩ ⟨hsa,hsb⟩ ⟨hta,htb⟩ ⟨hwa,hwb⟩
    (Ne.symm hwp) (Ne.symm hpr) (Ne.symm hwr)
    hprE hpsE hptE hrwE hstE
    (fun v hv he => (hneighbors v hv.1 hv.2).mp he)
    (fun v hv he => (hrrow v).mp he)
    R hrootr (by simpa [R,recastPath,show (n-4)-1=n-5 by omega] using htail)
  let P := recastPath T (by omega : n-4+2=n-2) (fun v => Iff.rfl)
  apply hno
  refine ⟨P,?_⟩
  change E a (T.vertex 0)=true ∨ E b (T.vertex 0)=true
  simpa [ht0,R,recastPath] using hroot

/-- Every exclusive attachment is the center of an induced K1,4 in the
original graph. All row descriptions and degree information used below are
derived from the literal counted-degree profile. -/
theorem exclusive_attachment_is_induced_star {n : Nat}
    (E : Fin n → Fin n → Bool) {a b p : Fin n} (hn : 6≤n)
    (hsymm : ∀u v, E u v=E v u) (hloop : ∀u, E u u=false)
    (hab : a≠b) (habE : E a b=true)
    (hpa : p≠a) (hpb : p≠b) (hap : E a p=true) (hbp : E b p=false)
    (hprofile : ∀v, Degree E v=OldDegree a b v)
    (hsat : SaturatedEither E) : InducedK14At E p := by
  have hda : Degree E a=3 := by simpa [OldDegree] using hprofile a
  obtain ⟨q,hqa,hqb,hqp,ha⟩ := low_row_for_attachment E hloop habE hap hpb hda
  obtain ⟨r,s,t,hra,hrb,hsa,hsb,hta,htb,hrs,hrt,hst,hrow,hneighbors⟩ :=
    exclusive_attachment_three_upper_neighbors E hsymm hloop hpa hpb hap hbp hprofile
  have hprE : E p r=true := (hneighbors r hra hrb).mpr (Or.inl rfl)
  have hpsE : E p s=true := (hneighbors s hsa hsb).mpr (Or.inr (Or.inl rfl))
  have hptE : E p t=true := (hneighbors t hta htb).mpr (Or.inr (Or.inr rfl))
  have hmissA := exclusive_upper_neighbors_miss_low E hn hsymm hloop hab habE
    hpa hpb hprofile ha hbp hsat
  have har := hmissA r hra hrb hprE
  have has := hmissA s hsa hsb hpsE
  have hat := hmissA t hta htb hptE
  rcases degree_three_port_empty_or_complete E hn hsymm hloop hab habE hpa hpb
    hra hrb hsa hsb hta htb hrs hrt hst hprofile (Or.inl hap) hneighbors hsat with
      ⟨hrsf,hrtf,hstf⟩ | ⟨hrsE,hrtE,hstE⟩
  · have hpaE : E p a=true := by rw [hsymm p a]; exact hap
    exact independent_four_neighbors_give_induced_star E hloop hra hsa hta hrs hrt hst
      hpaE hprE hpsE hptE har has hat hrsf hrtf hstf
  · have hdb : Degree E b=3 := by simpa [OldDegree] using hprofile b
    have hba : E b a=true := by rw [hsymm b a]; exact habE
    rcases among_three_one_misses_low E hba hra hsa hta hrs hrt hst hdb with hbr | hbs | hbt
    · exact False.elim (actual_clique_port_with_ordinary_support_not_saturated E hn hsymm hloop hab habE
        hpa hpb hra hrb hsa hsb hta htb hrs hrt hst hprofile (Or.inl hap)
        hneighbors har hbr hrsE hrtE hstE hsat)
    · exact False.elim (actual_clique_port_with_ordinary_support_not_saturated E hn hsymm hloop hab habE
        hpa hpb hsa hsb hra hrb hta htb (Ne.symm hrs) hst hrt hprofile (Or.inl hap)
        (by intro v hva hvb; simpa [or_assoc,or_comm,or_left_comm] using hneighbors v hva hvb)
        has hbs (by rw [hsymm s r]; exact hrsE) hstE hrtE hsat)
    · exact False.elim (actual_clique_port_with_ordinary_support_not_saturated E hn hsymm hloop hab habE
        hpa hpb hta htb hra hrb hsa hsb (Ne.symm hrt) (Ne.symm hst) hrs hprofile (Or.inl hap)
        (by intro v hva hvb; simpa [or_assoc,or_comm,or_left_comm] using hneighbors v hva hvb)
        hat hbt (by rw [hsymm t r]; exact hrtE) (by rw [hsymm t s]; exact hstE) hrsE hsat)

/-- Full literal source theorem: an adjacent cubic pair and all other vertices
quartic force an induced K1,4 whenever every missing edge creates a
degree-monotone Hamilton path using the recomputed degrees. -/
theorem literal_mixed_saturation_forces_induced_K14 {n : Nat}
    (E : Fin n → Fin n → Bool) {a b : Fin n} (hn : 6≤n)
    (hsymm : ∀u v, E u v=E v u) (hloop : ∀u, E u u=false)
    (hab : a≠b) (habE : E a b=true)
    (hprofile : ∀v, Degree E v=OldDegree a b v)
    (hsat : SaturatedEither E) : ∃p, InducedK14At E p := by
  obtain ⟨p,q,hpa,hpb,hqa,hqb,hpq,hbp,ha⟩ :=
    exclusive_attachment_exists E hn hsymm hloop hab habE hprofile hsat
  have hap : E a p=true := (ha p).mpr (Or.inr (Or.inl rfl))
  exact ⟨p,exclusive_attachment_is_induced_star E hn hsymm hloop hab habE
    hpa hpb hap hbp hprofile hsat⟩

/-- The entire mixed cubic/quartic profile is excluded in induced-K1,4-free
graphs. This statement assumes no port lists or path-interface axioms. -/
theorem mixed_profile_K14_free_not_saturated {n : Nat}
    (E : Fin n → Fin n → Bool) {a b : Fin n} (hn : 6≤n)
    (hsymm : ∀u v, E u v=E v u) (hloop : ∀u, E u u=false)
    (hab : a≠b) (habE : E a b=true)
    (hprofile : ∀v, Degree E v=OldDegree a b v)
    (hfree : K14Free E) : ¬SaturatedEither E := by
  intro hsat
  obtain ⟨p,hp⟩ := literal_mixed_saturation_forces_induced_K14 E hn hsymm hloop hab habE hprofile hsat
  exact hfree p hp

#print axioms actual_clique_port_with_ordinary_support_not_saturated
#print axioms exclusive_attachment_is_induced_star
#print axioms literal_mixed_saturation_forces_induced_K14
#print axioms mixed_profile_K14_free_not_saturated
end MixedStar9
