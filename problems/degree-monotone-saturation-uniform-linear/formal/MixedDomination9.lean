/- Source-faithful domination obstruction for attachment ports. -/
import MixedRootGate9
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

namespace MixedDomination9
open MixedInterface9 MixedOverlap9 MixedRootGate9

/-- Reverse just the right component of an exact two-path cover. -/
def reverseRightCover {V : Type} {L R : Nat} {E : V → V → Prop} {S : V → Prop}
    (hsymm : ∀u v, E u v → E v u) (Q : TwoPathCover L R E S) :
    TwoPathCover L R E S where
  left := Q.left
  right i := Q.right (R-1-i)
  left_pos := Q.left_pos
  right_pos := Q.right_pos
  left_injective := Q.left_injective
  right_injective := by
    intro i j hi hj he
    have hh := Q.right_injective (R-1-i) (R-1-j) (by omega) (by omega) he
    omega
  disjoint := by
    intro i j hi hj he
    exact Q.disjoint i (R-1-j) hi (by omega) he
  support := by
    intro v
    constructor
    · intro hv
      rcases (Q.support v).mp hv with hl | ⟨j,hj,hjv⟩
      · exact Or.inl hl
      · exact Or.inr ⟨R-1-j,by omega,by simpa [show R-1-(R-1-j)=j by omega] using hjv⟩
    · rintro (hl | ⟨j,hj,hjv⟩)
      · exact (Q.support v).mpr (Or.inl hl)
      · exact (Q.support v).mpr (Or.inr ⟨R-1-j,by omega,hjv⟩)
  left_step := Q.left_step
  right_step := by
    intro i hi
    have he := hsymm _ _ (Q.right_step (R-2-i) (by omega))
    rw [show R-2-i+1=R-1-i by omega] at he
    rw [show R-2-i=R-1-(i+1) by omega] at he
    exact he

/-- If the inserted upper vertex sees every upper neighbor of the promoted
low vertex, either exact mixed witness reconstructs a forbidden old path. -/
theorem dominated_attachment_no_certificate {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b x : V}
    (hn : 5≤n) (hsymm : ∀u v, E u v → E v u)
    (hxa : x≠a) (hxb : x≠b)
    (hdom : ∀v, v≠a → v≠b → E a v → E x v)
    (hno : ¬OldCertificate n E a b)
    (hc : MixedCertificate n E a b x) : False := by
  rcases hc with ⟨Q,hroot,htail⟩ | ⟨k,hk,hkn,Q,hroot,hleft,hright,hend⟩
  · have hlastgood := (Q.support (Q.vertex (n-4))).mpr ⟨n-4,by omega,rfl⟩
    have hlastx : E (Q.vertex ((n-3)-1)) x := by
      rw [show (n-3)-1=n-4 by omega]
      exact hsymm _ _ (hdom _ hlastgood.1 hlastgood.2.1 (hsymm _ _ htail))
    have hx : ¬(x≠a ∧ x≠b ∧ x≠x) := by simp
    obtain ⟨T,ht0,_⟩ := MixedRootGate9.append_one
      (y := x) (S := fun v : V => v≠a ∧ v≠b ∧ v≠x)
      (by omega : 0<n-3) hx Q hlastx
    have hs : ∀v, ((v≠a ∧ v≠b ∧ v≠x) ∨ v=x) ↔ (v≠a ∧ v≠b) := by
      intro v
      constructor
      · rintro (hv | rfl)
        · exact ⟨hv.1,hv.2.1⟩
        · exact ⟨hxa,hxb⟩
      · intro hv
        by_cases hvx : v=x
        · exact Or.inr hvx
        · exact Or.inl ⟨hv.1,hv.2,hvx⟩
    let P : PathOn (n-2) E (fun v => v≠a ∧ v≠b) :=
      ⟨T.vertex,
       fun i j hi hj he => T.injective i j (by omega) (by omega) he,
       fun v => by
         have hh := (hs v).symm.trans (T.support v)
         simpa [show n-3+1=n-2 by omega] using hh,
       fun i hi => T.step i (by omega)⟩
    apply hno
    refine ⟨P,Or.inr ?_⟩
    change E b (T.vertex 0)
    simpa [ht0] using hroot
  · have hleftgood := (Q.support (Q.left (k-2))).mpr (Or.inl ⟨k-2,by omega,rfl⟩)
    have hj : E (Q.left (k-2)) x :=
      hsymm _ _ (hdom _ hleftgood.1 hleftgood.2 (hsymm _ _ hleft))
    let R := reverseRightCover hsymm Q
    have hjoin : E (R.left ((k-1)-1)) (R.right 0) := by
      change E (Q.left ((k-1)-1)) (Q.right ((n-k-1)-1-0))
      simpa [show (k-1)-1=k-2 by omega,show (n-k-1)-1-0=n-k-2 by omega,hend] using hj
    obtain ⟨T,ht0⟩ := concatenate_cover R hjoin
    let P : PathOn (n-2) E (fun v => v≠a ∧ v≠b) :=
      ⟨T.vertex,
       fun i j hi hj he => T.injective i j (by omega) (by omega) he,
       fun v => by
         simpa [show (k-1)+(n-k-1)=n-2 by omega] using T.support v,
       fun i hi => T.step i (by omega)⟩
    apply hno
    refine ⟨P,Or.inr ?_⟩
    change E b (T.vertex 0)
    simpa [ht0,R,reverseRightCover] using hroot

/-- The literal original saturation predicate rules out a nonedge a-x when
x dominates all upper attachments of a. Degrees are actual neighbor counts. -/
theorem actual_no_dominated_attachment {n : Nat} (E : Fin n → Fin n → Bool)
    {a b x : Fin n} (hn : 5≤n)
    (hsymm : ∀u v, E u v=E v u) (hloop : ∀u, E u u=false)
    (hab : a≠b) (habE : E a b=true)
    (hprofile : ∀v, Degree E v=OldDegree a b v)
    (hxa : x≠a) (hxb : x≠b) (hmissing : E a x=false)
    (hdom : ∀v, v≠a → v≠b → E a v=true → E x v=true)
    (hsat : SaturatedEither E) : False := by
  obtain ⟨hno,hmix,_,_⟩ :=
    (source_saturation_interface_iff E hn hsymm hloop hab habE hprofile).mp hsat
  exact dominated_attachment_no_certificate hn
    (fun u v he => by rw [hsymm v u]; exact he)
    hxa hxb hdom hno (hmix x hxa hxb hmissing)

/-- Two named upper attachments have disjoint upper neighborhoods. The
three-entry row is the complete actual neighborhood of the low vertex a. -/
theorem actual_attachment_pair_no_common_neighbor {n : Nat}
    (E : Fin n → Fin n → Bool) {a b p q x : Fin n} (hn : 5≤n)
    (hsymm : ∀u v, E u v=E v u) (hloop : ∀u, E u u=false)
    (hab : a≠b) (habE : E a b=true)
    (hprofile : ∀v, Degree E v=OldDegree a b v)
    (ha : ∀v, E a v=true ↔ v=b ∨ v=p ∨ v=q)
    (hxa : x≠a) (hxb : x≠b)
    (hxp : E x p=true) (hxq : E x q=true)
    (hsat : SaturatedEither E) : False := by
  have hxpne : x≠p := by intro hh; subst x; simp [hloop] at hxp
  have hxqne : x≠q := by intro hh; subst x; simp [hloop] at hxq
  have hmissing : E a x=false := by
    cases he : E a x
    · rfl
    · rcases (ha x).mp he with hh | hh | hh
      · exact False.elim (hxb hh)
      · exact False.elim (hxpne hh)
      · exact False.elim (hxqne hh)
  apply actual_no_dominated_attachment E hn hsymm hloop hab habE hprofile hxa hxb hmissing ?_ hsat
  intro v hva hvb hav
  rcases (ha v).mp hav with rfl | rfl | rfl
  · exact False.elim (hvb rfl)
  · exact hxp
  · exact hxq

/-- Exchange the two nonempty components without changing their orders. -/
def swapCover {V : Type} {L R : Nat} {E : V → V → Prop} {S : V → Prop}
    (Q : TwoPathCover L R E S) : TwoPathCover R L E S where
  left := Q.right
  right := Q.left
  left_pos := Q.right_pos
  right_pos := Q.left_pos
  left_injective := Q.right_injective
  right_injective := Q.left_injective
  disjoint := by intro i j hi hj he; exact Q.disjoint j i hj hi he.symm
  support := by intro v; exact (Q.support v).trans or_comm
  left_step := Q.right_step
  right_step := Q.left_step

/-- A missing edge from b to one attachment p cannot repair saturation if
p is adjacent to its other attachment q. Singleton cover components are kept. -/
theorem exclusive_adjacent_pair_no_certificate {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b p q : V}
    (hn : 5≤n) (hsymm : ∀u v, E u v → E v u)
    (hpa : p≠a) (hpb : p≠b) (hpq : E p q)
    (ha : ∀v, E a v ↔ v=b ∨ v=p ∨ v=q)
    (hno : ¬OldCertificate n E a b)
    (hc : MixedCertificate n E b a p) : False := by
  have hap : E a p := (ha p).mpr (Or.inr (Or.inl rfl))
  rcases hc with ⟨Q,hroot,htail⟩ | ⟨k,hk,hkn,Q,hroot,hleft,hright,hend⟩
  · have hfirstgood := (Q.support (Q.vertex 0)).mpr ⟨0,by omega,rfl⟩
    have hfirstq : Q.vertex 0=q := by
      rcases (ha _).mp hroot with hh | hh | hh
      · exact False.elim (hfirstgood.1 hh)
      · exact False.elim (hfirstgood.2.2 hh)
      · exact hh
    let R := reversePathOn (by omega : 0<n-3) hsymm Q
    have hlast : R.vertex ((n-3)-1)=q := by
      change Q.vertex ((n-3)-1-((n-3)-1))=q
      simpa using hfirstq
    have hrootR : E b (R.vertex 0) := by
      change E b (Q.vertex ((n-3)-1-0))
      simpa [show (n-3)-1-0=n-4 by omega] using hsymm _ _ htail
    have hx : ¬(p≠b ∧ p≠a ∧ p≠p) := by simp
    obtain ⟨T,ht0,_⟩ := MixedRootGate9.append_one
      (y := p) (S := fun v : V => v≠b ∧ v≠a ∧ v≠p)
      (by omega : 0<n-3) hx R (by rw [hlast]; exact hsymm _ _ hpq)
    have hs : ∀v, ((v≠b ∧ v≠a ∧ v≠p) ∨ v=p) ↔ (v≠a ∧ v≠b) := by
      intro v
      constructor
      · rintro (hv | rfl)
        · exact ⟨hv.2.1,hv.1⟩
        · exact ⟨hpa,hpb⟩
      · intro hv
        by_cases hvp : v=p
        · exact Or.inr hvp
        · exact Or.inl ⟨hv.2,hv.1,hvp⟩
    let P : PathOn (n-2) E (fun v => v≠a ∧ v≠b) :=
      ⟨T.vertex,
       fun i j hi hj he => T.injective i j (by omega) (by omega) he,
       fun v => by
         have hh := (hs v).symm.trans (T.support v)
         simpa [show n-3+1=n-2 by omega] using hh,
       fun i hi => T.step i (by omega)⟩
    apply hno
    refine ⟨P,Or.inr ?_⟩
    change E b (T.vertex 0)
    simpa [ht0] using hrootR
  · have hfirstgood := (Q.support (Q.left 0)).mpr (Or.inl ⟨0,Q.left_pos,rfl⟩)
    have hfirstp : Q.left 0≠p := by
      intro he
      exact Q.disjoint 0 (n-k-2) Q.left_pos (by omega) (he.trans hend.symm)
    have hfirstq : Q.left 0=q := by
      rcases (ha _).mp hroot with hh | hh | hh
      · exact False.elim (hfirstgood.1 hh)
      · exact False.elim (hfirstp hh)
      · exact hh
    let R := reverseRightCover hsymm (swapCover (reverseRightCover hsymm (swapCover Q)))
    have hjoin : E (R.left ((k-1)-1)) (R.right 0) := by
      change E (Q.left ((k-1)-1-((k-1)-1))) (Q.right ((n-k-1)-1-0))
      simpa [show (n-k-1)-1-0=n-k-2 by omega,hfirstq,hend] using hsymm _ _ hpq
    obtain ⟨T,ht0⟩ := concatenate_cover R hjoin
    have hstart : E b (T.vertex 0) := by
      rw [ht0]
      change E b (Q.left ((k-1)-1-0))
      simpa [show (k-1)-1-0=k-2 by omega] using hsymm _ _ hleft
    let P : PathOn (n-2) E (fun v => v≠a ∧ v≠b) :=
      ⟨T.vertex,
       fun i j hi hj he => T.injective i j (by omega) (by omega) he,
       fun v => by
         simpa [show (k-1)+(n-k-1)=n-2 by omega,and_comm] using T.support v,
       fun i hi => T.step i (by omega)⟩
    exact hno ⟨P,Or.inr hstart⟩

/-- Exact graph-level independence of an attachment pair when p is exclusive
to a. This covers disjoint attachment sets and the single-overlap branch. -/
theorem actual_exclusive_attachment_pair_independent {n : Nat}
    (E : Fin n → Fin n → Bool) {a b p q : Fin n} (hn : 5≤n)
    (hsymm : ∀u v, E u v=E v u) (hloop : ∀u, E u u=false)
    (hab : a≠b) (habE : E a b=true)
    (hprofile : ∀v, Degree E v=OldDegree a b v)
    (ha : ∀v, E a v=true ↔ v=b ∨ v=p ∨ v=q)
    (hpa : p≠a) (hpb : p≠b) (hexclusive : E b p=false)
    (hsat : SaturatedEither E) : E p q=false := by
  obtain ⟨hno,_,hmix,_⟩ :=
    (source_saturation_interface_iff E hn hsymm hloop hab habE hprofile).mp hsat
  cases he : E p q
  · rfl
  · exact False.elim (exclusive_adjacent_pair_no_certificate hn
      (fun u v he => by rw [hsymm v u]; exact he)
      hpa hpb he ha hno (hmix p hpa hpb hexclusive))

#print axioms reverseRightCover
#print axioms dominated_attachment_no_certificate
#print axioms actual_no_dominated_attachment
#print axioms actual_attachment_pair_no_common_neighbor
#print axioms exclusive_adjacent_pair_no_certificate
#print axioms actual_exclusive_attachment_pair_independent
end MixedDomination9
