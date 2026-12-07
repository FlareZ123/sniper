import JoinProjection41

namespace ExactWitness41
open AssociatedRadicals6 ThreeCycleRadical41 ExactRadical41 JoinProjection41
open CoverProjection41 (Mask PowMem RadTest)

def edgeMask (v : V) : Color := fun w => decide (w=v ∨ w=next v)
def singleMask (v : V) : Color := fun w => decide (w=v)
def fullMask : Color := fun _ => true

theorem edge_mask_not_full (v : V) : ¬Full (edgeMask v) := by
  intro h
  have hw := h (next (next v))
  rcases fin5_cases v with he | he | he | he | he <;> subst v <;> contradiction

theorem edge_mask_edge (v : V) : HasEdge (edgeMask v) := by
  exact ⟨v,by simp [edgeMask],by simp [edgeMask]⟩

theorem single_mask_not_full (v : V) : ¬Full (singleMask v) := by
  intro h
  have hv := h (next v)
  simp [singleMask,next_ne v] at hv

theorem single_mask_no_edge (v : V) : ¬HasEdge (singleMask v) := by
  rintro ⟨w,hw,hn⟩
  simp [singleMask] at hw hn
  subst w
  exact next_ne v hn

theorem single_mask_nonempty (v : V) : Nonempty (singleMask v) := ⟨v,by simp [singleMask]⟩

theorem full_mask_full : Full fullMask := fun _ => rfl

theorem edge_indicators (v : V) : f (edgeMask v)=0 ∧ e (edgeMask v)=1 ∧ i (edgeMask v)=0 := by
  classical
  simp [f,e,i,edge_mask_not_full v,edge_mask_edge v]

theorem single_indicators (v : V) : f (singleMask v)=0 ∧ e (singleMask v)=0 ∧ i (singleMask v)=1 := by
  classical
  simp [f,e,i,single_mask_not_full v,single_mask_no_edge v,single_mask_nonempty v]

theorem full_indicators : f fullMask=1 ∧ e fullMask=0 ∧ i fullMask=0 := by
  classical
  simp [f,e,i,full_mask_full]

def posMask (vs : W → V) : Mask U := fun p => edgeMask (vs p.1) p.2

def negMask (j : W) (v : V) : Mask U := fun p => if p.1=j then singleMask v p.2 else fullMask p.2

theorem pos_pattern (vs : W → V) : Pattern (fun j v => posMask vs (j,v)) := by
  have h0 := edge_indicators (vs 0)
  have h1 := edge_indicators (vs 1)
  have h2 := edge_indicators (vs 2)
  have hf : F (fun j v => posMask vs (j,v))=0 := by
    change f (edgeMask (vs 0))+f (edgeMask (vs 1))+f (edgeMask (vs 2))=0
    simp [h0.1,h1.1,h2.1]
  have he : E (fun j v => posMask vs (j,v))=3 := by
    change e (edgeMask (vs 0))+e (edgeMask (vs 1))+e (edgeMask (vs 2))=3
    simp [h0.2.1,h1.2.1,h2.2.1]
  have hi : I (fun j v => posMask vs (j,v))=0 := by
    change i (edgeMask (vs 0))+i (edgeMask (vs 1))+i (edgeMask (vs 2))=0
    simp [h0.2.2,h1.2.2,h2.2.2]
  simp [Pattern,hf,he,hi]

theorem neg_pattern (j : W) (v : V) : ¬Pattern (fun l w => negMask j v (l,w)) := by
  have hs := single_indicators v
  have hf := full_indicators
  rcases fin3_cases j with hj | hj | hj <;> subst j <;> simp [Pattern,F,E,I,sum3,negMask,hs.1,hs.2.1,hs.2.2,hf.1,hf.2.1,hf.2.2]

theorem pos_restriction (b : U → Nat) (vs : W → V) :
    restrictDemand b (posMask vs)=Edge3 (fun j v => b (j,v)) vs := by
  funext j v
  simp [restrictDemand,posMask,edgeMask,Edge3]

theorem neg_restriction (b : U → Nat) (j : W) (v : V) :
    restrictDemand b (negMask j v)=FullFullSingle (fun l w => b (l,w)) j v := by
  funext l w
  by_cases h : l=j
  · subst l
    by_cases hw : w=v
    · subst w
      simp [restrictDemand,negMask,FullFullSingle,singleMask,singletonDemand]
    · simp [restrictDemand,negMask,FullFullSingle,singleMask,singletonDemand,hw]
  · simp [restrictDemand,negMask,FullFullSingle,h,fullMask]

-- Fixed proper radical membership, represented by tests on all squarefree
-- monomials (the support is the complement of the mask).
def FixedWitness (s : Nat) (a : U → Nat) : Prop :=
    ∀ T : Mask U, RadTest JoinEdge s a T ↔ Pattern (fun j v => T (j,v))

theorem fixed_witness_necessary (s : Nat) (a : U → Nat) (h : FixedWitness s a) :
    ∃ k : Nat, s=12*k+6 ∧ ∀ u, a u=10*k+5 := by
  have hs : Shape3 (fun j v => s-a (j,v)) s := by
    constructor
    · intro vs
      have hp := (h (posMask vs)).mpr (pos_pattern vs)
      rw [radical_join_iff,pos_restriction] at hp
      exact hp
    · intro j v hn
      have hp := (h (negMask j v)).mp ((radical_join_iff s a (negMask j v)).mpr (by rwa [neg_restriction]))
      exact neg_pattern j v hp
  obtain ⟨k,hk,hb⟩ := (shape3_iff _ _).mp hs
  refine ⟨k,hk,?_⟩
  intro u
  obtain ⟨j,v⟩ := u
  have hv := hb j v
  omega

theorem fixed_witness_uniform (k : Nat) : FixedWitness (12*k+6) (fun _ => 10*k+5) := by
  intro T
  rw [radical_join_iff]
  have he : restrictDemand (fun _ => 12*k+6-(10*k+5)) T = (fun j => Restrict (2*k+1) (fun v => T (j,v))) := by
    funext j v
    simp only [restrictDemand,Restrict]
    split <;> omega
  rw [he]
  exact uniform_fixed_pattern k (fun j v => T (j,v))

theorem fixed_witness_iff (s : Nat) (a : U → Nat) :
    FixedWitness s a ↔ ∃ k : Nat, s=12*k+6 ∧ ∀ u, a u=10*k+5 := by
  constructor
  · exact fixed_witness_necessary s a
  · rintro ⟨k,hs,ha⟩
    have he : a=(fun _ => 10*k+5) := funext ha
    rw [hs,he]
    exact fixed_witness_uniform k

theorem fixed_witness_proper (s : Nat) (a : U → Nat) (h : FixedWitness s a) : ¬PowMem JoinEdge s a := by
  intro hp
  let T : Mask U := fun _ => true
  have hr : RadTest JoinEdge s a T := by
    refine ⟨1,by omega,?_⟩
    simpa [T] using hp
  have ht := (h T).mp hr
  have hf := full_indicators
  change Pattern (fun _ => fullMask) at ht
  simp [Pattern,F,E,I,sum3,hf.1,hf.2.1,hf.2.2] at ht

-- All positive exponents realizing one exact proper radical are precisely
-- 6 modulo 12. The witness is unique at each such exponent.
theorem exact_period (s : Nat) : (∃ a : U → Nat, FixedWitness s a ∧ ¬PowMem JoinEdge s a) ↔ ∃ k : Nat, s=12*k+6 := by
  constructor
  · rintro ⟨a,h,_⟩
    obtain ⟨k,hk,_⟩ := fixed_witness_necessary s a h
    exact ⟨k,hk⟩
  · rintro ⟨k,rfl⟩
    exact ⟨_,fixed_witness_uniform k,fixed_witness_proper _ _ (fixed_witness_uniform k)⟩

#print axioms fixed_witness_iff
#print axioms exact_period
end ExactWitness41
