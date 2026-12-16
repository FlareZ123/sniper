/- Counted port extraction for the mixed cubic/quartic saturation branch. -/
import MixedNeighborhood9
import MixedDomination9
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace MixedPortCount9
open MixedInterface9 MixedOverlap9 MixedRootGate9 MixedNeighborhood9 MixedDomination9

private theorem count_remove_point {V : Type} [DecidableEq V]
    (l : List V) (x : V) (f : V → Bool)
    (hnd : l.Nodup) (hx : x∈l) (hfx : f x=true) :
    l.countP (fun v => f v && decide (v≠x)) + 1 = l.countP f := by
  induction l with
  | nil => simp at hx
  | cons y ys ih =>
    obtain ⟨hynot,hys⟩ := List.nodup_cons.mp hnd
    by_cases hxy : y=x
    · subst y
      have heq : ys.countP (fun v => f v && decide (v≠x)) = ys.countP f := by
        apply List.countP_congr
        intro v hv
        have hvx : v≠x := by intro e; subst v; exact hynot hv
        simp [hvx]
      rw [List.countP_cons,List.countP_cons,heq]
      simp [hfx]
    · have hxy' : x≠y := Ne.symm hxy
      have hxys : x∈ys := by simpa [List.mem_cons,hxy'] using hx
      have hi := ih hys hxys
      rw [List.countP_cons,List.countP_cons]
      have hy : (f y && decide (y≠x))=f y := by simp [hxy]
      rw [hy]
      omega

/-- Three distinct counted neighbors exhaust a degree-three row. -/
theorem exact_three_neighbors {n : Nat} (f : Fin n → Bool)
    {z p q : Fin n} (hzp : z≠p) (hzq : z≠q) (hpq : p≠q)
    (hfz : f z=true) (hfp : f p=true) (hfq : f q=true)
    (hcount : (List.finRange n).countP f=3) :
    ∀v, f v=true ↔ v=z ∨ v=p ∨ v=q := by
  let l := List.finRange n
  let f1 := fun v => f v && decide (v≠z)
  let f2 := fun v => f1 v && decide (v≠p)
  let f3 := fun v => f2 v && decide (v≠q)
  have h1 := count_remove_point l z f (List.nodup_finRange n) (List.mem_finRange z) hfz
  have hp1 : f1 p=true := by simp [f1,hfp,Ne.symm hzp]
  have h2 := count_remove_point l p f1 (List.nodup_finRange n) (List.mem_finRange p) hp1
  have hq2 : f2 q=true := by simp [f2,f1,hfq,Ne.symm hzq,Ne.symm hpq]
  have h3 := count_remove_point l q f2 (List.nodup_finRange n) (List.mem_finRange q) hq2
  have hc : l.countP f3=0 := by
    change l.countP f1+1=l.countP f at h1
    change l.countP f2+1=l.countP f1 at h2
    change l.countP f3+1=l.countP f2 at h3
    change l.countP f=3 at hcount
    omega
  intro v
  constructor
  · intro hfv
    by_cases hvz : v=z
    · exact Or.inl hvz
    · by_cases hvp : v=p
      · exact Or.inr (Or.inl hvp)
      · by_cases hvq : v=q
        · exact Or.inr (Or.inr hvq)
        · have hv3 : f3 v=true := by simp [f3,f2,f1,hfv,hvz,hvp,hvq]
          exact False.elim ((List.countP_eq_zero.mp hc) v (List.mem_finRange v) hv3)
  · rintro (rfl | rfl | rfl)
    · exact hfz
    · exact hfp
    · exact hfq

/-- A degree-three row containing z has exactly two further named entries. -/
theorem three_neighbor_row {n : Nat} (f : Fin n → Bool) {z : Fin n}
    (hfz : f z=true) (hcount : (List.finRange n).countP f=3) :
    ∃p q, p≠z ∧ q≠z ∧ p≠q ∧
      (∀v, f v=true ↔ v=z ∨ v=p ∨ v=q) := by
  let l := List.finRange n
  let f1 := fun v => f v && decide (v≠z)
  have h1 := count_remove_point l z f (List.nodup_finRange n) (List.mem_finRange z) hfz
  have hc1 : l.countP f1=2 := by
    change l.countP f1+1=l.countP f at h1
    change l.countP f=3 at hcount
    omega
  obtain ⟨p,hpm,hp1⟩ := List.countP_pos_iff.mp (by omega : 0<l.countP f1)
  have hpprops : f p=true ∧ p≠z := by simpa [f1] using hp1
  have hpf : f p=true := hpprops.1
  have hpz : p≠z := hpprops.2
  let f2 := fun v => f1 v && decide (v≠p)
  have h2 := count_remove_point l p f1 (List.nodup_finRange n) (List.mem_finRange p) hp1
  have hc2 : l.countP f2=1 := by
    change l.countP f2+1=l.countP f1 at h2
    omega
  obtain ⟨q,hqm,hq2⟩ := List.countP_pos_iff.mp (by omega : 0<l.countP f2)
  have hqprops : f q=true ∧ q≠z ∧ q≠p := by
    simpa [f2,f1,and_assoc] using hq2
  refine ⟨p,q,hpz,hqprops.2.1,Ne.symm hqprops.2.2,?_⟩
  exact exact_three_neighbors f (Ne.symm hpz) (Ne.symm hqprops.2.1)
    (Ne.symm hqprops.2.2) hfz hpf hqprops.1 hcount

/-- Saturation forces an upper attachment of a that is not adjacent to b.
The named a-row is extracted from actual degree three. -/
theorem exclusive_attachment_exists {n : Nat} (E : Fin n → Fin n → Bool)
    {a b : Fin n} (hn : 6≤n)
    (hsymm : ∀u v, E u v=E v u) (hloop : ∀u, E u u=false)
    (hab : a≠b) (habE : E a b=true)
    (hprofile : ∀v, Degree E v=OldDegree a b v)
    (hsat : SaturatedEither E) :
    ∃p q, p≠a ∧ p≠b ∧ q≠a ∧ q≠b ∧ p≠q ∧
      E b p=false ∧ (∀v, E a v=true ↔ v=b ∨ v=p ∨ v=q) := by
  have hda : (List.finRange n).countP (E a)=3 := by
    simpa [Degree,OldDegree] using hprofile a
  have hdb : (List.finRange n).countP (E b)=3 := by
    simpa [Degree,OldDegree] using hprofile b
  obtain ⟨p,q,hpb,hqb,hpq,ha⟩ := three_neighbor_row (E a) habE hda
  have hpa : p≠a := by
    intro he
    have hh := (ha p).mpr (Or.inr (Or.inl rfl))
    rw [he,hloop] at hh
    contradiction
  have hqa : q≠a := by
    intro he
    have hh := (ha q).mpr (Or.inr (Or.inr rfl))
    rw [he,hloop] at hh
    contradiction
  cases hbp : E b p
  · exact ⟨p,q,hpa,hpb,hqa,hqb,hpq,hbp,ha⟩
  · cases hbq : E b q
    · refine ⟨q,p,hqa,hqb,hpa,hpb,Ne.symm hpq,hbq,?_⟩
      intro v
      simpa [or_assoc,or_comm,or_left_comm] using ha v
    · have hba : E b a=true := by rw [hsymm b a]; exact habE
      have hb := exact_three_neighbors (E b) (Ne.symm hpa) (Ne.symm hqa) hpq hba hbp hbq hdb
      exact False.elim (full_overlap_not_saturated E hn hsymm hloop hab hpq hpa hpb hqa hqb hprofile ha hb hsat)

/-- An exclusive upper attachment has exactly three upper neighbors, obtained
from its actual degree four rather than assumed as a separate degree profile. -/
theorem exclusive_attachment_three_upper_neighbors {n : Nat}
    (E : Fin n → Fin n → Bool) {a b p : Fin n}
    (hsymm : ∀u v, E u v=E v u) (hloop : ∀u, E u u=false)
    (hpa : p≠a) (hpb : p≠b) (hap : E a p=true) (hbp : E b p=false)
    (hprofile : ∀v, Degree E v=OldDegree a b v) :
    ∃r s t, r≠a ∧ r≠b ∧ s≠a ∧ s≠b ∧ t≠a ∧ t≠b ∧
      r≠s ∧ r≠t ∧ s≠t ∧
      (∀v, E p v=true ↔ v=a ∨ v=r ∨ v=s ∨ v=t) ∧
      (∀v, v≠a → v≠b → (E p v=true ↔ v=r ∨ v=s ∨ v=t)) := by
  have hcount : (List.finRange n).countP (E p)=4 := by
    simpa [Degree,OldDegree,hpa,hpb] using hprofile p
  have hpaE : E p a=true := by rw [hsymm p a]; exact hap
  obtain ⟨r,hra,hrb,hrp,hpr⟩ := neighbor_outside_three (E p) a b p hcount
  obtain ⟨s,hsa,hsb,hsr,hps⟩ := neighbor_outside_three (E p) a b r hcount
  obtain ⟨t,hta,htr,hts,hpt,hrow⟩ := fourth_neighbor (E p)
    (Ne.symm hra) (Ne.symm hsa) (Ne.symm hsr) hpaE hpr hps hcount
  have htb : t≠b := by
    intro he
    rw [he,hsymm p b,hbp] at hpt
    contradiction
  refine ⟨r,s,t,hra,hrb,hsa,hsb,hta,htb,Ne.symm hsr,Ne.symm htr,Ne.symm hts,hrow,?_⟩
  intro v hva hvb
  simpa [hva] using hrow v

/-- The two H-attachments in the a-row are nonadjacent when p is exclusive;
therefore a misses every H-neighbor of p. -/
theorem exclusive_upper_neighbors_miss_low {n : Nat}
    (E : Fin n → Fin n → Bool) {a b p q : Fin n} (hn : 6≤n)
    (hsymm : ∀u v, E u v=E v u) (hloop : ∀u, E u u=false)
    (hab : a≠b) (habE : E a b=true)
    (hpa : p≠a) (hpb : p≠b)
    (hprofile : ∀v, Degree E v=OldDegree a b v)
    (ha : ∀v, E a v=true ↔ v=b ∨ v=p ∨ v=q)
    (hexclusive : E b p=false) (hsat : SaturatedEither E) :
    ∀v, v≠a → v≠b → E p v=true → E a v=false := by
  have hpq := actual_exclusive_attachment_pair_independent E (by omega) hsymm hloop
    hab habE hprofile ha hpa hpb hexclusive hsat
  intro v hva hvb hpv
  cases he : E a v
  · rfl
  · rcases (ha v).mp he with heq | heq | heq
    · exact False.elim (hvb heq)
    · rw [heq,hloop] at hpv
      contradiction
    · rw [heq,hpq] at hpv
      contradiction

/-- Three distinct upper vertices cannot all be adjacent to a cubic low
vertex that is also adjacent to the other low vertex. -/
theorem among_three_one_misses_low {n : Nat}
    (E : Fin n → Fin n → Bool) {a b r s t : Fin n}
    (hba : E b a=true) (hra : r≠a) (hsa : s≠a) (hta : t≠a)
    (hrs : r≠s) (hrt : r≠t) (hst : s≠t)
    (hcount : Degree E b=3) :
    E b r=false ∨ E b s=false ∨ E b t=false := by
  cases hbr : E b r
  · exact Or.inl rfl
  · cases hbs : E b s
    · exact Or.inr (Or.inl rfl)
    · cases hbt : E b t
      · exact Or.inr (Or.inr rfl)
      · have hb := exact_three_neighbors (E b) (Ne.symm hra) (Ne.symm hsa) hrs hba hbr hbs hcount
        rcases (hb t).mp hbt with he | he | he
        · exact False.elim (hta he)
        · exact False.elim (hrt he.symm)
        · exact False.elim (hst he.symm)

/-- Reorder the actual cubic row so that a specified attachment comes first. -/
theorem low_row_for_attachment {n : Nat}
    (E : Fin n → Fin n → Bool) {a b p : Fin n}
    (hloop : ∀u, E u u=false) (habE : E a b=true) (hap : E a p=true)
    (hpb : p≠b) (hcount : Degree E a=3) :
    ∃q, q≠a ∧ q≠b ∧ q≠p ∧
      (∀v, E a v=true ↔ v=b ∨ v=p ∨ v=q) := by
  obtain ⟨u,v,hub,hvb,huv,ha⟩ := three_neighbor_row (E a) habE hcount
  have hua : u≠a := by
    intro he
    have hh := (ha u).mpr (Or.inr (Or.inl rfl))
    rw [he,hloop] at hh
    contradiction
  have hva : v≠a := by
    intro he
    have hh := (ha v).mpr (Or.inr (Or.inr rfl))
    rw [he,hloop] at hh
    contradiction
  rcases (ha p).mp hap with hp | hp | hp
  · exact False.elim (hpb hp)
  · subst u
    exact ⟨v,hva,hvb,Ne.symm huv,ha⟩
  · subst v
    refine ⟨u,hua,hub,huv,?_⟩
    intro w
    simpa [or_assoc,or_comm,or_left_comm] using ha w

#print axioms exclusive_upper_neighbors_miss_low
#print axioms among_three_one_misses_low
#print axioms exclusive_attachment_exists
#print axioms exclusive_attachment_three_upper_neighbors
end MixedPortCount9
