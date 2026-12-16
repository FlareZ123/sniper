/-
Complete exclusion of identical attachment pairs in the mixed cubic/quartic
branch.  Depends only on the exact interface in MixedInterface9.lean.
-/
import MixedInterface9
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

namespace MixedOverlap9
open MixedInterface9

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

/-- A literal degree-four neighbor row with three distinct known neighbors
has exactly one remaining neighbor.  No finite graph classification is assumed. -/
theorem fourth_neighbor {n : Nat} (f : Fin n → Bool)
    {a b q : Fin n} (hab : a≠b) (haq : a≠q) (hbq : b≠q)
    (hfa : f a=true) (hfb : f b=true) (hfq : f q=true)
    (hcount : (List.finRange n).countP f=4) :
    ∃ x, x≠a ∧ x≠b ∧ x≠q ∧ f x=true ∧
      (∀ v, f v=true ↔ v=a ∨ v=b ∨ v=q ∨ v=x) := by
  let l := List.finRange n
  let f1 := fun v => f v && decide (v≠a)
  let f2 := fun v => f1 v && decide (v≠b)
  let f3 := fun v => f2 v && decide (v≠q)
  have h1 := count_remove_point l a f (List.nodup_finRange n) (List.mem_finRange a) hfa
  have hfb1 : f1 b=true := by simp [f1,hfb,hab.symm]
  have h2 := count_remove_point l b f1 (List.nodup_finRange n) (List.mem_finRange b) hfb1
  have hfq2 : f2 q=true := by simp [f2,f1,hfq,haq.symm,hbq.symm]
  have h3 := count_remove_point l q f2 (List.nodup_finRange n) (List.mem_finRange q) hfq2
  have hcf3 : l.countP f3=1 := by
    change l.countP f1+1=l.countP f at h1
    change l.countP f2+1=l.countP f1 at h2
    change l.countP f3+1=l.countP f2 at h3
    change l.countP f=4 at hcount
    omega
  have hlen : (l.filter f3).length=1 := by
    rw [←List.countP_eq_length_filter]
    exact hcf3
  obtain ⟨x,hlist⟩ := List.length_eq_one_iff.mp hlen
  have hx3 : f3 x=true := by
    have hm : x∈l.filter f3 := by rw [hlist]; simp
    exact (List.mem_filter.mp hm).2
  have hxprops : x≠a ∧ x≠b ∧ x≠q ∧ f x=true := by
    simpa [f3,f2,f1,and_assoc,and_comm,and_left_comm] using hx3
  refine ⟨x,hxprops.1,hxprops.2.1,hxprops.2.2.1,hxprops.2.2.2,?_⟩
  intro v
  constructor
  · intro hfv
    by_cases hva : v=a
    · exact Or.inl hva
    · by_cases hvb : v=b
      · exact Or.inr (Or.inl hvb)
      · by_cases hvq : v=q
        · exact Or.inr (Or.inr (Or.inl hvq))
        · have hv3 : f3 v=true := by simp [f3,f2,f1,hfv,hva,hvb,hvq]
          have hvlist : v∈l.filter f3 := List.mem_filter.mpr ⟨List.mem_finRange v,hv3⟩
          have hvx : v=x := by simpa [hlist] using hvlist
          exact Or.inr (Or.inr (Or.inr hvx))
  · intro hv
    rcases hv with rfl | rfl | rfl | rfl
    · exact hfa
    · exact hfb
    · exact hfq
    · exact hxprops.2.2.2

/-- Concatenation is an exact graph-theoretic operation on disjoint exhaustive
path covers, with all support and injectivity conditions retained. -/
theorem concatenate_cover {V : Type} {L R : Nat} {E : V → V → Prop} {S : V → Prop}
    (Q : TwoPathCover L R E S) (hjoin : E (Q.left (L-1)) (Q.right 0)) :
    ∃ P : PathOn (L+R) E S, P.vertex 0=Q.left 0 := by
  let p := fun i => if i<L then Q.left i else Q.right (i-L)
  have pl : ∀ i, i<L → p i=Q.left i := by intro i hi; simp [p,hi]
  have pr : ∀ i, L≤i → p i=Q.right (i-L) := by intro i hi; simp [p,show ¬i<L by omega]
  have pi : ∀ i j, i<L+R → j<L+R → p i=p j → i=j := by
    intro i j hi hj he
    by_cases hil : i<L <;> by_cases hjl : j<L
    · rw [pl _ hil,pl _ hjl] at he
      exact Q.left_injective i j hil hjl he
    · rw [pl _ hil,pr _ (by omega)] at he
      exact False.elim (Q.disjoint i (j-L) hil (by omega) he)
    · rw [pr _ (by omega),pl _ hjl] at he
      exact False.elim (Q.disjoint j (i-L) hjl (by omega) he.symm)
    · rw [pr _ (by omega),pr _ (by omega)] at he
      have hh := Q.right_injective (i-L) (j-L) (by omega) (by omega) he
      omega
  have ps : ∀ v, S v ↔ ∃ i, i<L+R ∧ p i=v := by
    intro v
    constructor
    · intro hv
      rcases (Q.support v).mp hv with ⟨i,hi,hiv⟩ | ⟨j,hj,hjv⟩
      · exact ⟨i,by omega,(pl i hi).trans hiv⟩
      · refine ⟨j+L,by omega,?_⟩
        rw [pr _ (by omega)]
        simpa using hjv
    · rintro ⟨i,hi,hiv⟩
      apply (Q.support v).mpr
      by_cases hil : i<L
      · exact Or.inl ⟨i,hil,(pl i hil).symm.trans hiv⟩
      · exact Or.inr ⟨i-L,by omega,(pr i (by omega)).symm.trans hiv⟩
  have pe : ∀ i, i+1<L+R → E (p i) (p (i+1)) := by
    intro i hi
    by_cases hil : i+1<L
    · rw [pl _ (by omega),pl _ hil]
      exact Q.left_step i hil
    · by_cases hib : i+1=L
      · rw [pl _ (by omega),pr _ (by omega)]
        simpa [show i=L-1 by omega,show L-1+1-L=0 by omega] using hjoin
      · have hir : L≤i := by omega
        rw [pr _ hir,pr _ (by omega)]
        simpa [show i-L+1=i+1-L by omega] using Q.right_step (i-L) (by omega)
  exact ⟨⟨p,pi,ps,pe⟩,pl 0 Q.left_pos⟩


/-- An internal promoted vertex cannot create a path when its two upper
attachment ports are already adjacent: concatenate the cover across that edge. -/
theorem adjacent_ports_no_internal {V : Type} [DecidableEq V]
    {n k : Nat} {E : V → V → Prop} {a b p q x : V}
    (hn : 5≤n) (hk : 2≤k) (hkn : k+2<n)
    (hsymm : ∀ u v, E u v → E v u)
    (hpq : p≠q) (hpqE : E p q)
    (ha : ∀ v, E a v ↔ v=b ∨ v=p ∨ v=q)
    (hno : ¬OldCertificate n E a b)
    (Q : TwoPathCover (k-1) (n-k-1) E (fun v => v≠a ∧ v≠b))
    (hf : E b (Q.left 0)) (hl : E (Q.left (k-2)) a)
    (hr : E a (Q.right 0)) (hx : Q.right (n-k-2)=x) : False := by
  have hleftgood : Q.left (k-2)≠a ∧ Q.left (k-2)≠b :=
    (Q.support _).mpr (Or.inl ⟨k-2,by omega,rfl⟩)
  have hrightgood : Q.right 0≠a ∧ Q.right 0≠b :=
    (Q.support _).mpr (Or.inr ⟨0,by omega,rfl⟩)
  have hlport : Q.left (k-2)=p ∨ Q.left (k-2)=q := by
    rcases (ha _).mp (hsymm _ _ hl) with hb | hp | hq
    · exact False.elim (hleftgood.2 hb)
    · exact Or.inl hp
    · exact Or.inr hq
  have hrport : Q.right 0=p ∨ Q.right 0=q := by
    rcases (ha _).mp hr with hb | hp | hq
    · exact False.elim (hrightgood.2 hb)
    · exact Or.inl hp
    · exact Or.inr hq
  have hdist : Q.left (k-2)≠Q.right 0 := Q.disjoint (k-2) 0 (by omega) (by omega)
  have hj : E (Q.left ((k-1)-1)) (Q.right 0) := by
    rw [show (k-1)-1=k-2 by omega]
    rcases hlport with hlp | hlq <;> rcases hrport with hrp | hrq
    · exact False.elim (hdist (hlp.trans hrp.symm))
    · simpa [hlp,hrq] using hpqE
    · simpa [hlq,hrp] using hsymm p q hpqE
    · exact False.elim (hdist (hlq.trans hrq.symm))
  obtain ⟨R,hr0⟩ := concatenate_cover Q hj
  have hlen : (k-1)+(n-k-1)=n-2 := by omega
  let R' : PathOn (n-2) E (fun v => v≠a ∧ v≠b) :=
    ⟨R.vertex,
     fun i j hi hj he => R.injective i j (by omega) (by omega) he,
     fun v => by simpa only [hlen] using R.support v,
     fun i hi => R.step i (by omega)⟩
  apply hno
  refine ⟨R',Or.inr ?_⟩
  change E b (R.vertex 0)
  simpa [hr0] using hf

/-- A spanning H-x path cannot have the two attachment ports as its endpoints
when one port's sole surviving H-neighbor is the other and at least three
vertices must be covered. -/
theorem leaf_port_no_terminal {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b p q x : V}
    (hn : 6≤n) (hsymm : ∀ u v, E u v → E v u)
    (ha : ∀ v, E a v ↔ v=b ∨ v=p ∨ v=q)
    (hb : ∀ v, E b v ↔ v=a ∨ v=p ∨ v=q)
    (hp : ∀ v, E p v ↔ v=a ∨ v=b ∨ v=q ∨ v=x)
    (Q : PathOn (n-3) E (fun v => v≠a ∧ v≠b ∧ v≠x))
    (hf : E b (Q.vertex 0)) (hl : E (Q.vertex (n-4)) a) : False := by
  have qgood : ∀ i, i<n-3 → Q.vertex i≠a ∧ Q.vertex i≠b ∧ Q.vertex i≠x := by
    intro i hi
    exact (Q.support _).mpr ⟨i,hi,rfl⟩
  have hroot : Q.vertex 0=p ∨ Q.vertex 0=q := by
    rcases (hb _).mp hf with ha | hp | hq
    · exact False.elim ((qgood 0 (by omega)).1 ha)
    · exact Or.inl hp
    · exact Or.inr hq
  have hend : Q.vertex (n-4)=p ∨ Q.vertex (n-4)=q := by
    rcases (ha _).mp (hsymm _ _ hl) with hb | hp | hq
    · exact False.elim ((qgood (n-4) (by omega)).2.1 hb)
    · exact Or.inl hp
    · exact Or.inr hq
  have onlyq : ∀ i, i<n-3 → E p (Q.vertex i) → Q.vertex i=q := by
    intro i hi he
    rcases (hp _).mp he with ha | hb | hq | hx
    · exact False.elim ((qgood i hi).1 ha)
    · exact False.elim ((qgood i hi).2.1 hb)
    · exact hq
    · exact False.elim ((qgood i hi).2.2 hx)
  rcases hroot with h0p | h0q <;> rcases hend with hnp | hnq
  · have hh := Q.injective 0 (n-4) (by omega) (by omega) (h0p.trans hnp.symm)
    omega
  · have he := Q.step 0 (by omega)
    rw [h0p] at he
    have h1q := onlyq 1 (by omega) he
    have hh := Q.injective 1 (n-4) (by omega) (by omega) (h1q.trans hnq.symm)
    omega
  · have he := Q.step (n-5) (by omega)
    rw [show n-5+1=n-4 by omega,hnp] at he
    have hnq := onlyq (n-5) (by omega) (hsymm _ _ he)
    have hh := Q.injective (n-5) 0 (by omega) (by omega) (hnq.trans h0q.symm)
    omega
  · have hh := Q.injective 0 (n-4) (by omega) (by omega) (h0q.trans hnq.symm)
    omega

/-- Complete actual-graph exclusion of the identical two-port attachment
branch, for every n≥6.  This is a genuine structural nonexistence theorem, not
a finite enumeration or a conditional statement about precomputed witnesses. -/
theorem full_overlap_not_saturated {n : Nat} (E : Fin n → Fin n → Bool)
    {a b p q : Fin n} (hn : 6≤n)
    (hsymm : ∀ u v, E u v=E v u) (hloop : ∀ u, E u u=false)
    (hab : a≠b) (hpq : p≠q) (hpa : p≠a) (hpb : p≠b) (hqa : q≠a) (hqb : q≠b)
    (hprofile : ∀ v, Degree E v=OldDegree a b v)
    (ha : ∀ v, E a v=true ↔ v=b ∨ v=p ∨ v=q)
    (hb : ∀ v, E b v=true ↔ v=a ∨ v=p ∨ v=q) :
    ¬ SaturatedEither E := by
  intro hsat
  have habE : E a b=true := (ha b).mpr (Or.inl rfl)
  obtain ⟨hno,hamix,hbmix,hupper⟩ :=
    (source_saturation_interface_iff E (by omega) hsymm hloop hab habE hprofile).mp hsat
  have hsymprop : ∀ u v, (E u v=true) → E v u=true := by
    intro u v he
    rw [hsymm v u]
    exact he
  have hpqE : E p q=true := by
    by_cases h : E p q=true
    · exact h
    · have hpq0 : E p q=false := by cases he : E p q <;> simp_all
      obtain ⟨Q,hroot,_⟩ := hupper p q hpa hpb hqa hqb hpq hpq0
      have hg := (Q.support (Q.vertex 0)).mpr ⟨0,by omega,rfl⟩
      rcases hroot with hroot | hroot
      · rcases (ha _).mp hroot with hb | hp | hq
        · exact False.elim (hg.2.1 hb)
        · exact False.elim (hg.2.2.1 hp)
        · exact False.elim (hg.2.2.2 hq)
      · rcases (hb _).mp hroot with ha | hp | hq
        · exact False.elim (hg.1 ha)
        · exact False.elim (hg.2.2.1 hp)
        · exact False.elim (hg.2.2.2 hq)
  have hpaE : E p a=true := hsymprop a p ((ha p).mpr (Or.inr (Or.inl rfl)))
  have hpbE : E p b=true := hsymprop b p ((hb p).mpr (Or.inr (Or.inl rfl)))
  have hpdegree : (List.finRange n).countP (E p)=4 := by
    have hh := hprofile p
    simpa [Degree,OldDegree,hpa,hpb] using hh
  obtain ⟨x,hxa,hxb,hxq,hpx,hprow⟩ := fourth_neighbor (E p) hab hqa.symm hqb.symm hpaE hpbE hpqE hpdegree
  have hxp : x≠p := by
    intro e
    subst x
    simp [hloop p] at hpx
  have hax0 : E a x=false := by
    by_cases hax : E a x=true
    · rcases (ha x).mp hax with h | h | h
      · exact False.elim (hxb h)
      · exact False.elim (hxp h)
      · exact False.elim (hxq h)
    · cases he : E a x <;> simp_all
  have hc := hamix x hxa hxb hax0
  rcases hc with ⟨Q,hf,hl⟩ | ⟨k,hk,hkn,Q,hf,hl,hr,hx⟩
  · exact leaf_port_no_terminal hn hsymprop ha hb hprow Q hf hl
  · exact adjacent_ports_no_internal (by omega) hk hkn hsymprop hpq hpqE ha hno Q hf hl hr hx

#print axioms full_overlap_not_saturated
#print axioms adjacent_ports_no_internal
#print axioms leaf_port_no_terminal
#print axioms fourth_neighbor
#print axioms concatenate_cover
end MixedOverlap9
