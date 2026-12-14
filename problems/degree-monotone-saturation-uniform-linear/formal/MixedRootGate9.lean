/- Graph-semantic root restriction for upper-pair insertion witnesses. -/
import MixedInterface9
import MixedOverlap9
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace MixedRootGate9
open MixedInterface9 MixedOverlap9

/-- Reverse an exact spanning path on a specified vertex subset. -/
def reversePathOn {V : Type} {L : Nat} {E : V → V → Prop} {S : V → Prop}
    (hL : 0<L) (hsymm : ∀u v, E u v → E v u) (Q : PathOn L E S) : PathOn L E S where
  vertex i := Q.vertex (L-1-i)
  injective := by
    intro i j hi hj he
    have hh := Q.injective (L-1-i) (L-1-j) (by omega) (by omega) he
    omega
  support := by
    intro v
    constructor
    · intro hv
      obtain ⟨j,hj,hjv⟩ := (Q.support v).mp hv
      refine ⟨L-1-j,by omega,?_⟩
      simpa [show L-1-(L-1-j)=j by omega] using hjv
    · rintro ⟨j,hj,hjv⟩
      exact (Q.support v).mpr ⟨L-1-j,by omega,hjv⟩
  step := by
    intro i hi
    have he := hsymm _ _ (Q.step (L-2-i) (by omega))
    rw [show L-2-i+1=L-1-i by omega] at he
    rw [show L-2-i=L-1-(i+1) by omega] at he
    exact he

/-- Add one new endpoint at each end of an exact path. -/
theorem extend_two_ends {V : Type} [DecidableEq V]
    {L : Nat} {E : V → V → Prop} {S : V → Prop} {x y : V}
    (hL : 0<L) (hxy : x≠y) (hx : ¬S x) (hy : ¬S y)
    (Q : PathOn L E S) (hxq : E x (Q.vertex 0)) (hqy : E (Q.vertex (L-1)) y) :
    ∃ P : PathOn (L+2) E (fun v => S v ∨ v=x ∨ v=y), P.vertex 0=x := by
  let p := fun i => if i=0 then x else if i≤L then Q.vertex (i-1) else y
  have p0 : p 0=x := by simp [p]
  have py : p (L+1)=y := by simp [p,show L+1≠0 by omega,show ¬L+1≤L by omega]
  have pq : ∀i, 0<i → i≤L → p i=Q.vertex (i-1) := by
    intro i hi hiL
    simp [p,show i≠0 by omega,hiL]
  have qgood : ∀i, i<L → Q.vertex i≠x ∧ Q.vertex i≠y := by
    intro i hi
    have hh := (Q.support (Q.vertex i)).mpr ⟨i,hi,rfl⟩
    exact ⟨fun h => hx (by simpa [h] using hh),fun h => hy (by simpa [h] using hh)⟩
  have loc : ∀i, i<L+2 → i=0 ∨ (0<i ∧ i≤L) ∨ i=L+1 := by intro i hi; omega
  have pi : ∀i j, i<L+2 → j<L+2 → p i=p j → i=j := by
    intro i j hi hj he
    rcases loc i hi with rfl | ⟨hi0,hiL⟩ | rfl <;>
      rcases loc j hj with rfl | ⟨hj0,hjL⟩ | rfl
    · rfl
    · rw [p0,pq _ hj0 hjL] at he; exact False.elim ((qgood (j-1) (by omega)).1 he.symm)
    · rw [p0,py] at he; exact False.elim (hxy he)
    · rw [pq _ hi0 hiL,p0] at he; exact False.elim ((qgood (i-1) (by omega)).1 he)
    · rw [pq _ hi0 hiL,pq _ hj0 hjL] at he
      have := Q.injective (i-1) (j-1) (by omega) (by omega) he
      omega
    · rw [pq _ hi0 hiL,py] at he; exact False.elim ((qgood (i-1) (by omega)).2 he)
    · rw [py,p0] at he; exact False.elim (hxy he.symm)
    · rw [py,pq _ hj0 hjL] at he; exact False.elim ((qgood (j-1) (by omega)).2 he.symm)
    · rfl
  have ps : ∀v, (S v ∨ v=x ∨ v=y) ↔ ∃i, i<L+2 ∧ p i=v := by
    intro v
    constructor
    · rintro (hv | rfl | rfl)
      · obtain ⟨i,hi,hiv⟩ := (Q.support v).mp hv
        refine ⟨i+1,by omega,?_⟩
        rw [pq _ (by omega) (by omega)]
        simpa using hiv
      · exact ⟨0,by omega,p0⟩
      · exact ⟨L+1,by omega,py⟩
    · rintro ⟨i,hi,hiv⟩
      rcases loc i hi with rfl | ⟨hi0,hiL⟩ | rfl
      · exact Or.inr (Or.inl (hiv.symm.trans p0))
      · apply Or.inl
        exact (Q.support v).mpr ⟨i-1,by omega,(pq i hi0 hiL).symm.trans hiv⟩
      · exact Or.inr (Or.inr (hiv.symm.trans py))
  have pe : ∀i, i+1<L+2 → E (p i) (p (i+1)) := by
    intro i hi
    by_cases hi0 : i=0
    · subst i; rw [p0,pq _ (by omega) (by omega)]; exact (by simpa using hxq)
    · by_cases hiL : i=L
      · subst i; rw [pq _ hL (by omega),py]; exact hqy
      · rw [pq _ (by omega) (by omega),pq _ (by omega) (by omega)]
        simpa [show i-1+1=i by omega] using Q.step (i-1) (by omega)
  exact ⟨⟨p,pi,ps,pe⟩,p0⟩


/-- Append a new endpoint to an exact path. -/
theorem append_one {V : Type} [DecidableEq V]
    {L : Nat} {E : V → V → Prop} {S : V → Prop} {y : V}
    (hL : 0<L) (hy : ¬S y) (Q : PathOn L E S) (hqy : E (Q.vertex (L-1)) y) :
    ∃ P : PathOn (L+1) E (fun v => S v ∨ v=y),
      P.vertex 0=Q.vertex 0 ∧ P.vertex L=y := by
  let p := fun i => if i<L then Q.vertex i else y
  have pq : ∀i, i<L → p i=Q.vertex i := by intro i hi; simp [p,hi]
  have py : p L=y := by simp [p]
  have qne : ∀i, i<L → Q.vertex i≠y := by
    intro i hi he
    apply hy
    have hh := (Q.support _).mpr ⟨i,hi,rfl⟩
    simpa [he] using hh
  have pi : ∀i j, i<L+1 → j<L+1 → p i=p j → i=j := by
    intro i j hi hj he
    by_cases hil : i<L <;> by_cases hjl : j<L
    · rw [pq _ hil,pq _ hjl] at he; exact Q.injective i j hil hjl he
    · have hje : j=L := by omega
      subst j
      rw [pq _ hil,py] at he
      exact False.elim (qne i hil he)
    · have hie : i=L := by omega
      subst i
      rw [py,pq _ hjl] at he
      exact False.elim (qne j hjl he.symm)
    · omega
  have ps : ∀v, (S v ∨ v=y) ↔ ∃i, i<L+1 ∧ p i=v := by
    intro v
    constructor
    · rintro (hv | rfl)
      · obtain ⟨i,hi,hiv⟩ := (Q.support v).mp hv
        exact ⟨i,by omega,(pq i hi).trans hiv⟩
      · exact ⟨L,by omega,py⟩
    · rintro ⟨i,hi,hiv⟩
      by_cases hil : i<L
      · exact Or.inl ((Q.support v).mpr ⟨i,hil,(pq i hil).symm.trans hiv⟩)
      · have hie : i=L := by omega
        subst i
        exact Or.inr (hiv.symm.trans py)
  have pe : ∀i, i+1<L+1 → E (p i) (p (i+1)) := by
    intro i hi
    by_cases hit : i+1=L
    · rw [pq _ (by omega),hit,py]
      simpa [show i=L-1 by omega] using hqy
    · rw [pq _ (by omega),pq _ (by omega)]
      exact Q.step i (by omega)
  exact ⟨⟨p,pi,ps,pe⟩,pq 0 hL,py⟩

/-- A closed spanning ordering can be started at any one of its vertices.
The two-vertex case is deliberately included: no false simple-cycle claim. -/
theorem rotate_closed_path {V : Type} [DecidableEq V]
    {M j : Nat} {E : V → V → Prop} {S : V → Prop}
    (hM : 0<M) (hj : j<M) (C : PathOn M E S)
    (hclose : E (C.vertex (M-1)) (C.vertex 0)) :
    ∃ P : PathOn M E S, P.vertex 0=C.vertex j := by
  let cut := M-j
  let p := fun i => if i<cut then C.vertex (i+j) else C.vertex (i-cut)
  have hc : 0<cut := by dsimp [cut]; omega
  have pf : ∀i, i<cut → p i=C.vertex (i+j) := by intro i hi; simp [p,hi]
  have ps : ∀i, cut≤i → p i=C.vertex (i-cut) := by intro i hi; simp [p,show ¬i<cut by omega]
  have pi : ∀i k, i<M → k<M → p i=p k → i=k := by
    intro i k hi hk he
    by_cases hif : i<cut <;> by_cases hkf : k<cut
    · rw [pf _ hif,pf _ hkf] at he
      have hh := C.injective (i+j) (k+j) (by dsimp [cut] at hif; omega) (by dsimp [cut] at hkf; omega) he
      omega
    · rw [pf _ hif,ps _ (by omega)] at he
      have hh := C.injective (i+j) (k-cut) (by dsimp [cut] at hif; omega) (by omega) he
      dsimp [cut] at *
      omega
    · rw [ps _ (by omega),pf _ hkf] at he
      have hh := C.injective (i-cut) (k+j) (by omega) (by dsimp [cut] at hkf; omega) he
      dsimp [cut] at *
      omega
    · rw [ps _ (by omega),ps _ (by omega)] at he
      have hh := C.injective (i-cut) (k-cut) (by omega) (by omega) he
      omega
  have pc : ∀v, S v ↔ ∃i, i<M ∧ p i=v := by
    intro v
    constructor
    · intro hv
      obtain ⟨k,hk,hkv⟩ := (C.support v).mp hv
      by_cases hkj : j≤k
      · refine ⟨k-j,by omega,?_⟩
        rw [pf _ (by dsimp [cut]; omega)]
        simpa [show k-j+j=k by omega] using hkv
      · refine ⟨k+cut,by dsimp [cut]; omega,?_⟩
        rw [ps _ (by omega)]
        simpa using hkv
    · rintro ⟨i,hi,hiv⟩
      by_cases hif : i<cut
      · exact (C.support v).mpr ⟨i+j,by dsimp [cut] at hif; omega,(pf i hif).symm.trans hiv⟩
      · exact (C.support v).mpr ⟨i-cut,by omega,(ps i (by omega)).symm.trans hiv⟩
  have pe : ∀i, i+1<M → E (p i) (p (i+1)) := by
    intro i hi
    by_cases hif : i+1<cut
    · rw [pf _ (by omega),pf _ hif]
      simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using C.step (i+j) (by dsimp [cut] at hif; omega)
    · by_cases hib : i+1=cut
      · rw [pf _ (by omega),ps _ (by omega)]
        have ht : i+j=M-1 := by dsimp [cut] at hib; omega
        have hs : i+1-cut=0 := by omega
        simpa [ht,hs] using hclose
      · rw [ps _ (by omega),ps _ (by omega)]
        simpa [show i-cut+1=i+1-cut by omega] using C.step (i-cut) (by omega)
  refine ⟨⟨p,pi,pc,pe⟩,?_⟩
  change p 0=C.vertex j
  simpa using pf 0 hc

/-- Attach an exterior vertex to a closed spanning ordering and start the
new Hamilton path at that exterior vertex. All support quantifiers are exact. -/
theorem attach_closed_path {V : Type} [DecidableEq V]
    {M : Nat} {E : V → V → Prop} {S : V → Prop} {x z : V}
    (hM : 0<M) (hsymm : ∀u v, E u v → E v u)
    (hx : ¬S x) (hz : S z) (hxz : E x z)
    (C : PathOn M E S) (hclose : E (C.vertex (M-1)) (C.vertex 0)) :
    ∃ P : PathOn (M+1) E (fun v => S v ∨ v=x), P.vertex 0=x := by
  obtain ⟨j,hj,hjz⟩ := (C.support z).mp hz
  obtain ⟨D,hd0⟩ := rotate_closed_path hM hj C hclose
  let Drev := reversePathOn hM hsymm D
  have hlast : Drev.vertex (M-1)=z := by
    change D.vertex (M-1-(M-1))=z
    simpa using hd0.trans hjz
  have hex : E (Drev.vertex (M-1)) x := by
    rw [hlast]
    exact hsymm x z hxz
  obtain ⟨T,_,htlast⟩ := append_one hM hx Drev hex
  let P := reversePathOn (by omega : 0<M+1) hsymm T
  refine ⟨P,?_⟩
  change T.vertex (M+1-1-0)=x
  simpa using htlast


/-- A port x deleted by an upper-pair insertion forces the surviving path
root to miss the other inserted endpoint y. Both possible tail orders are
proved, including the two-vertex closed-ordering degeneracy. -/
theorem deleted_pair_root_not_neighbor {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b x y : V}
    (hn : 5≤n) (hsymm : ∀u v, E u v → E v u)
    (hxy : x≠y) (hxa : x≠a) (hxb : x≠b) (hya : y≠a) (hyb : y≠b)
    (hport : E a x ∨ E b x)
    (hneigh : ∃z, z≠a ∧ z≠b ∧ z≠x ∧ E x z)
    (hno : ¬OldCertificate n E a b)
    (Q : PathOn (n-4) E (fun v => v≠a ∧ v≠b ∧ v≠x ∧ v≠y))
    (htail : E (Q.vertex (n-5)) x ∨ E (Q.vertex (n-5)) y) :
    ¬ E (Q.vertex 0) y := by
  intro hrooty
  let S := fun v => v≠a ∧ v≠b ∧ v≠x ∧ v≠y
  have hxS : ¬S x := by simp [S]
  have hyS : ¬S y := by simp [S]
  rcases htail with htailx | htaily
  · let Qrev := reversePathOn (by omega : 0<n-4) hsymm Q
    have hfirst : Qrev.vertex 0=Q.vertex (n-5) := by
      change Q.vertex (n-4-1-0)=Q.vertex (n-5)
      congr 1 <;> omega
    have hlast : Qrev.vertex ((n-4)-1)=Q.vertex 0 := by
      change Q.vertex (n-4-1-(n-4-1))=Q.vertex 0
      simp
    have hex : E x (Qrev.vertex 0) := by rw [hfirst]; exact hsymm _ _ htailx
    have hey : E (Qrev.vertex ((n-4)-1)) y := by rw [hlast]; exact hrooty
    obtain ⟨T,ht0⟩ := extend_two_ends (by omega) hxy hxS hyS Qrev hex hey
    have hs : ∀v, (S v ∨ v=x ∨ v=y) ↔ (v≠a ∧ v≠b) := by
      intro v
      constructor
      · rintro (hv | rfl | rfl)
        · exact ⟨hv.1,hv.2.1⟩
        · exact ⟨hxa,hxb⟩
        · exact ⟨hya,hyb⟩
      · intro ⟨hva,hvb⟩
        by_cases hvx : v=x
        · exact Or.inr (Or.inl hvx)
        · by_cases hvy : v=y
          · exact Or.inr (Or.inr hvy)
          · exact Or.inl ⟨hva,hvb,hvx,hvy⟩
    let P : PathOn (n-2) E (fun v => v≠a ∧ v≠b) :=
      ⟨T.vertex,
       fun i j hi hj he => T.injective i j (by omega) (by omega) he,
       fun v => by
         have hh := (hs v).symm.trans (T.support v)
         simpa [show n-4+2=n-2 by omega] using hh,
       fun i hi => T.step i (by omega)⟩
    apply hno
    refine ⟨P,?_⟩
    change E a (T.vertex 0) ∨ E b (T.vertex 0)
    simpa [ht0] using hport
  · obtain ⟨C,hc0,hcy⟩ := append_one (by omega : 0<n-4) hyS Q (by
      simpa [show n-4-1=n-5 by omega] using htaily)
    have hclose : E (C.vertex ((n-4+1)-1)) (C.vertex 0) := by
      rw [show (n-4+1)-1=n-4 by omega,hcy,hc0]
      exact hsymm _ _ hrooty
    have hxC : ¬(S x ∨ x=y) := by
      rintro (h | h)
      · exact hxS h
      · exact hxy h
    obtain ⟨z,hza,hzb,hzx,hxz⟩ := hneigh
    have hzC : S z ∨ z=y := by
      by_cases hzy : z=y
      · exact Or.inr hzy
      · exact Or.inl ⟨hza,hzb,hzx,hzy⟩
    obtain ⟨T,ht0⟩ := attach_closed_path (by omega : 0<n-4+1) hsymm hxC hzC hxz C hclose
    have hs : ∀v, ((S v ∨ v=y) ∨ v=x) ↔ (v≠a ∧ v≠b) := by
      intro v
      constructor
      · rintro ((hv | rfl) | rfl)
        · exact ⟨hv.1,hv.2.1⟩
        · exact ⟨hya,hyb⟩
        · exact ⟨hxa,hxb⟩
      · intro ⟨hva,hvb⟩
        by_cases hvx : v=x
        · exact Or.inr hvx
        · by_cases hvy : v=y
          · exact Or.inl (Or.inr hvy)
          · exact Or.inl (Or.inl ⟨hva,hvb,hvx,hvy⟩)
    let P : PathOn (n-2) E (fun v => v≠a ∧ v≠b) :=
      ⟨T.vertex,
       fun i j hi hj he => T.injective i j (by omega) (by omega) he,
       fun v => by
         have hh := (hs v).symm.trans (T.support v)
         simpa [show n-4+1+1=n-2 by omega] using hh,
       fun i hi => T.step i (by omega)⟩
    apply hno
    refine ⟨P,?_⟩
    change E a (T.vertex 0) ∨ E b (T.vertex 0)
    simpa [ht0] using hport

private theorem countP_point_le_one {V : Type} [DecidableEq V]
    (l : List V) (x : V) (hnd : l.Nodup) :
    l.countP (fun v => decide (v=x)) ≤ 1 := by
  induction l with
  | nil => simp
  | cons y ys ih =>
    obtain ⟨hymem,hys⟩ := List.nodup_cons.mp hnd
    by_cases hyx : y=x
    · subst y
      have hz : ys.countP (fun v => decide (v=x))=0 := by
        apply List.countP_eq_zero.mpr
        intro v hv he
        have hvx : v=x := by simpa using he
        subst v
        exact hymem hv
      rw [List.countP_cons,hz]
      simp
    · rw [List.countP_cons]
      simpa [hyx] using ih hys

private theorem countP_or_le {V : Type} (l : List V) (f g : V → Bool) :
    l.countP (fun v => f v || g v) ≤ l.countP f + l.countP g := by
  induction l with
  | nil => simp
  | cons y ys ih =>
    simp only [List.countP_cons]
    cases hf : f y <;> cases hg : g y <;> simp [hf,hg] <;> omega

private theorem countP_three_le {V : Type} [DecidableEq V]
    (l : List V) (a b x : V) (hnd : l.Nodup) :
    l.countP (fun v => decide (v=a ∨ v=b ∨ v=x)) ≤ 3 := by
  have ha := countP_point_le_one l a hnd
  have hb := countP_point_le_one l b hnd
  have hx := countP_point_le_one l x hnd
  have hbx := countP_or_le l (fun v => decide (v=b)) (fun v => decide (v=x))
  have habx := countP_or_le l (fun v => decide (v=a)) (fun v => decide (v=b)||decide (v=x))
  have heq : l.countP (fun v => decide (v=a ∨ v=b ∨ v=x)) =
      l.countP (fun v => decide (v=a) || (decide (v=b) || decide (v=x))) := by
    apply List.countP_congr
    intro v hv
    simp
  rw [heq]
  omega

/-- Four counted neighbors cannot all be three specified forbidden vertices. -/
theorem neighbor_outside_three {n : Nat} (f : Fin n → Bool) (a b x : Fin n)
    (hcount : (List.finRange n).countP f=4) :
    ∃z, z≠a ∧ z≠b ∧ z≠x ∧ f z=true := by
  by_cases h : ∃z, z≠a ∧ z≠b ∧ z≠x ∧ f z=true
  · exact h
  · exfalso
    have hbnd := List.countP_mono_left (l:=List.finRange n)
      (p:=f) (q:=fun v => decide (v=a ∨ v=b ∨ v=x)) (by
        intro v hv hfv
        have hd : v=a ∨ v=b ∨ v=x := by
          by_cases hva : v=a
          · exact Or.inl hva
          · by_cases hvb : v=b
            · exact Or.inr (Or.inl hvb)
            · by_cases hvx : v=x
              · exact Or.inr (Or.inr hvx)
              · exact False.elim (h ⟨v,hva,hvb,hvx,hfv⟩)
        simpa using hd)
    have ht := countP_three_le (List.finRange n) a b x (List.nodup_finRange n)
    omega

/-- Actual counted-degree specialization of the root gate. -/
theorem actual_port_root_gate {n : Nat} (E : Fin n → Fin n → Bool)
    {a b x y : Fin n} (hn : 5≤n)
    (hsymm : ∀u v, E u v=E v u) (hloop : ∀u, E u u=false)
    (hab : a≠b) (habE : E a b=true) (hxy : x≠y)
    (hxa : x≠a) (hxb : x≠b) (hya : y≠a) (hyb : y≠b)
    (hprofile : ∀v, Degree E v=OldDegree a b v)
    (hport : E a x=true ∨ E b x=true) (hno : ¬HasIncreasing E)
    (Q : PathOn (n-4) (fun u v => E u v=true)
      (fun v => v≠a ∧ v≠b ∧ v≠x ∧ v≠y))
    (htail : E (Q.vertex (n-5)) x=true ∨ E (Q.vertex (n-5)) y=true) :
    E (Q.vertex 0) y=false := by
  have hsymprop : ∀u v, E u v=true → E v u=true := by
    intro u v he
    rw [hsymm v u]
    exact he
  have hd : (List.finRange n).countP (E x)=4 := by
    have hh := hprofile x
    simpa [Degree,OldDegree,hxa,hxb] using hh
  have hneigh := neighbor_outside_three (E x) a b x hd
  have hnoOld : ¬OldCertificate n (fun u v => E u v=true) a b := by
    intro hc
    exact hno ((actual_old_interface_iff E (by omega) hsymm hab habE hprofile).mpr hc)
  have hnot := deleted_pair_root_not_neighbor hn hsymprop hxy hxa hxb hya hyb hport hneigh hnoOld Q htail
  cases he : E (Q.vertex 0) y <;> simp_all

/-- A saturated mixed graph cannot have an upper vertex adjacent to every
surviving attachment port after deleting a nonneighbor port x. -/
theorem surviving_port_nonneighbor {n : Nat} (E : Fin n → Fin n → Bool)
    {a b x y : Fin n} (hn : 5≤n)
    (hsymm : ∀u v, E u v=E v u) (hloop : ∀u, E u u=false)
    (hab : a≠b) (habE : E a b=true) (hxy : x≠y)
    (hxa : x≠a) (hxb : x≠b) (hya : y≠a) (hyb : y≠b)
    (hprofile : ∀v, Degree E v=OldDegree a b v)
    (hport : E a x=true ∨ E b x=true) (hmissing : E x y=false)
    (hsat : SaturatedEither E) :
    ∃z, z≠a ∧ z≠b ∧ z≠x ∧ z≠y ∧
      (E a z=true ∨ E b z=true) ∧ E z y=false := by
  have hs := (saturation_orientation_iff E (by omega) hsymm).mp hsat
  have hno := hs.1
  have hnew := hs.2 x y hxy hmissing
  obtain ⟨Q,hroot,htail⟩ :=
    (actual_upper_interface_iff E hn hsymm hloop hab habE hxy hxa hxb hya hyb hmissing hprofile).mp hnew
  have hg := (Q.support (Q.vertex 0)).mpr ⟨0,by omega,rfl⟩
  refine ⟨Q.vertex 0,hg.1,hg.2.1,hg.2.2.1,hg.2.2.2,hroot,?_⟩
  exact actual_port_root_gate E hn hsymm hloop hab habE hxy hxa hxb hya hyb hprofile hport hno Q htail

#print axioms surviving_port_nonneighbor
#print axioms actual_port_root_gate
#print axioms neighbor_outside_three
#print axioms deleted_pair_root_not_neighbor
#print axioms attach_closed_path
#print axioms rotate_closed_path
#print axioms extend_two_ends
end MixedRootGate9
