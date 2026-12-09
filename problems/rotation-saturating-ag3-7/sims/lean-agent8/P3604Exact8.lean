import Lower8
namespace RotationSaturating8

def cartRot (p : Pt) : Pt := (p.2.1,p.2.2,p.1)
def CartInvariant (s : List Pt) : Prop := ∀ p ∈ s, cartRot p ∈ s
def toCart (p : Pt) : Pt := (p.1+p.2.1+p.2.2,p.1+2*p.2.1+4*p.2.2,p.1+4*p.2.1+2*p.2.2)
def fromCart (p : Pt) : Pt := (5*(p.1+p.2.1+p.2.2),5*(p.1+4*p.2.1+2*p.2.2),5*(p.1+2*p.2.1+4*p.2.2))

set_option maxHeartbeats 0 in
theorem cartCheck : allPt.all (fun p => fromCart (toCart p) == p && toCart (fromCart p) == p && toCart (rotate p) == cartRot (toCart p)) = true := by decide +kernel

theorem cartFacts (p : Pt) : fromCart (toCart p) = p ∧ toCart (fromCart p) = p ∧ toCart (rotate p) = cartRot (toCart p) := by
  have h := List.all_eq_true.mp cartCheck p (allPt_mem p)
  simp only [Bool.and_eq_true,beq_iff_eq] at h
  exact ⟨h.1.1,h.1.2,h.2⟩

theorem toCart_inj (p q : Pt) (h : toCart p = toCart q) : p = q := by
  have h' := congrArg fromCart h
  rwa [(cartFacts p).1,(cartFacts q).1] at h'
theorem fromCart_inj (p q : Pt) (h : fromCart p = fromCart q) : p = q := by
  have h' := congrArg toCart h
  rwa [(cartFacts p).2.1,(cartFacts q).2.1] at h'

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem affAddCheck : allF.all (fun a => allF.all (fun b => allF.all (fun c => allF.all (fun d => allF.all (fun t => aff (a+b) (c+d) t == aff a c t + aff b d t))))) = true := by decide +kernel

theorem aff_add (a b c d t : F) : aff (a+b) (c+d) t = aff a c t + aff b d t := by
  have h := List.all_eq_true.mp affAddCheck a (allF_mem a)
  have h := List.all_eq_true.mp h b (allF_mem b)
  have h := List.all_eq_true.mp h c (allF_mem c)
  have h := List.all_eq_true.mp h d (allF_mem d)
  exact beq_iff_eq.mp (List.all_eq_true.mp h t (allF_mem t))

theorem toCart_line (p q : Pt) (t : F) : toCart (lineP p q t) = lineP (toCart p) (toCart q) t := by
  apply Prod.ext
  · simp only [toCart,lineP,lineV,aff_add]
  · apply Prod.ext
    · simp only [toCart,lineP,lineV,aff_add,← (affFacts p.2.1 q.2.1 t).2.1,← (affFacts p.2.2 q.2.2 t).2.2.1]
    · simp only [toCart,lineP,lineV,aff_add,← (affFacts p.2.1 q.2.1 t).2.2.1,← (affFacts p.2.2 q.2.2 t).2.1]

/-- Exact Cartesian lower bound, with no restriction on the input invariant set. -/
theorem cart_lower (s : List Pt) (hn : s.Nodup) (hi : CartInvariant s) (hs : Saturates s) : 14 ≤ s.length := by
  let e := s.map fromCart
  have hnodup : e.Nodup := List.Pairwise.map fromCart (fun a b h hab => h (fromCart_inj a b hab)) hn
  have hinv : Invariant e := by
    intro p hp
    obtain ⟨q,hq,h⟩ := List.mem_map.mp hp
    subst p
    refine List.mem_map.mpr ⟨cartRot q,hi q hq,?_⟩
    apply toCart_inj
    rw [(cartFacts (cartRot q)).2.1,(cartFacts (fromCart q)).2.2,(cartFacts q).2.1]
  have hsat : Saturates e := by
    intro x
    obtain ⟨p,hp,q,hq,hne,t,ht⟩ := hs (toCart x)
    refine ⟨fromCart p,List.mem_map.mpr ⟨p,hp,rfl⟩,fromCart q,List.mem_map.mpr ⟨q,hq,rfl⟩,fun h => hne (fromCart_inj p q h),t,?_⟩
    apply toCart_inj
    rw [toCart_line,(cartFacts p).2.1,(cartFacts q).2.1]
    exact ht
  have h := eigen_lower e hnodup hinv hsat
  simpa [e] using h

-- Agent 19's exact Cartesian witness.
def witness : List Pt := [(0,0,0),(1,1,1),(0,0,1),(0,1,0),(1,0,0),(0,3,6),(3,6,0),(6,0,3),(1,1,2),(1,2,1),(2,1,1),(2,5,6),(5,6,2),(6,2,5)]
set_option maxHeartbeats 0 in
theorem witness_nodup : witness.Nodup := by decide +kernel
theorem witness_size : witness.length = 14 := by decide +kernel
set_option maxHeartbeats 0 in
theorem witnessInvariantCheck : witness.all (fun p => witness.contains (cartRot p)) = true := by decide +kernel
theorem witness_invariant : CartInvariant witness := by
  intro p hp
  exact List.contains_iff_mem.mp (List.all_eq_true.mp witnessInvariantCheck p hp)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witnessSatCheck : allPt.all (fun x => (pairs witness).any (fun pq => pq.1 != pq.2 && allF.any (fun t => lineP pq.1 pq.2 t == x))) = true := by decide +kernel

theorem witness_sat : Saturates witness := by
  intro x
  obtain ⟨pq,hpq,h⟩ := List.any_eq_true.mp (List.all_eq_true.mp witnessSatCheck x (allPt_mem x))
  simp only [Bool.and_eq_true,bne_iff_ne] at h
  obtain ⟨t,_,ht⟩ := List.any_eq_true.mp h.2
  have hm := pair_members _ _ hpq
  exact ⟨pq.1,hm.1,pq.2,hm.2,h.1,t,beq_iff_eq.mp ht⟩

/-- P3604, precisely: every finite subset of F_7^3 invariant under
    (x,y,z) -> (y,z,x), and covering every point by a line through distinct
    members, has size at least 14, and a set of size 14 exists.
    Fin 7 arithmetic is arithmetic modulo 7; Nodup lists represent sets. -/
theorem P3604_exact :
    (∀ s : List Pt, s.Nodup → CartInvariant s → Saturates s → 14 ≤ s.length) ∧
    (∃ s : List Pt, s.Nodup ∧ CartInvariant s ∧ Saturates s ∧ s.length = 14) :=
  ⟨cart_lower,⟨witness,witness_nodup,witness_invariant,witness_sat,witness_size⟩⟩

#print axioms P3604_exact
#print axioms cart_lower
#print axioms witness_sat
end RotationSaturating8
