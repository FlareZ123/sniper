import DenseCyclic8

/-! Equality in the dense cyclic alphabet gap bound. -/
namespace DenseCyclic8

theorem product_balance (x y : Nat) (he : x*y = (x+y)*(x+y)/4) :
    x ≤ y+1 ∧ y ≤ x+1 := by
  have oneSide : ∀ a b : Nat, a*b = (a+b)*(a+b)/4 → b ≤ a+1 := by
    intro a b e
    apply Classical.byContradiction
    intro hb
    have hb' : a+2 ≤ b := by omega
    obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hb'
    have hdiff : b = a+2+d := hd
    have p := product_quarter (a+1) (b-1)
    have es : a+1+(b-1)=a+b := by omega
    rw [es, ← e] at p
    rw [hdiff] at p
    have e2 : a+2+d-1 = a+1+d := by omega
    rw [e2] at p
    simp only [Nat.mul_add,Nat.add_mul,Nat.one_mul,Nat.mul_one] at p
    omega
  exact ⟨oneSide y x (by simpa [Nat.mul_comm y x,Nat.add_comm y x] using he),oneSide x y he⟩

theorem weight_eq_range (R a : Nat) (xs : List Nat)
    (hl : ∀ g ∈ xs, a ≤ g) (hu : ∀ g ∈ xs, g ≤ R)
    (hs : spaced xs)
    (he : weight R xs + xs.length*(a+xs.length-1) = xs.length*R) :
    xs = List.range' a xs.length 2 := by
  induction xs generalizing a with
  | nil => simp
  | cons g ys ih =>
    have hp := List.pairwise_cons.mp hs
    have low : ∀ b ∈ ys, a+2 ≤ b := fun b hb => by
      have h := hp.1 b hb
      have hg := hl g (by simp)
      omega
    have high : ∀ b ∈ ys, b ≤ R := fun b hb => hu b (by simp [hb])
    have ht := weight_bound R (a+2) ys low high hp.2
    have hg := hl g (by simp)
    have hgu := hu g (by simp)
    have e1 : a+2+ys.length-1 = a+ys.length+1 := by omega
    rw [e1] at ht
    have e2 : a+(ys.length+1)-1=a+ys.length := by omega
    have e3 : (ys.length+1)*(a+ys.length) = a+ys.length*(a+ys.length+1) := by
      rw [Nat.add_mul,Nat.one_mul,Nat.mul_add ys.length (a+ys.length) 1,Nat.mul_one]
      omega
    simp only [weight,List.map_cons,List.sum_cons,List.length_cons] at he
    rw [e2,e3,Nat.add_mul,Nat.one_mul] at he
    unfold weight at ht
    have ega : g=a := by omega
    have htail : weight R ys+ys.length*(a+2+ys.length-1)=ys.length*R := by
      unfold weight
      rw [e1]
      omega
    have heq := ih (a+2) low high hp.2 htail
    rw [List.length_cons,List.range'_succ,ega,heq]
    simp only [List.length_range']

-- Cardinality saturation upgrades a subset to equal membership.
theorem subset_full {α : Type} [DecidableEq α] {xs ys : List α}
    (hn : xs.Nodup) (hs : xs ⊆ ys) (he : xs.length=ys.length) :
    ∀ x, x ∈ xs ↔ x ∈ ys := by
  intro x
  refine ⟨fun hm => hs hm,?_⟩
  intro hy
  apply Classical.byContradiction
  intro hx
  have hsub : xs ⊆ ys.erase x := by
    intro a ha
    have hne : a ≠ x := by intro e; exact hx (e ▸ ha)
    exact (List.mem_erase_of_ne hne).mpr (hs ha)
  have hle := hn.length_le_of_subset hsub
  rw [List.length_erase_of_mem hy,he] at hle
  have hp : 0 < ys.length := List.length_pos_of_mem hy
  omega

def allowedEdges (R : Nat) (G K : List Nat) : List (Nat×Nat) :=
  G.flatMap (fun g => (List.range' g (R-g)).map (fun u => (u,u-g))) ++
    K.map (fun g => (R,R-g))

theorem allowed_sub {R : Nat} {E : List (Nat×Nat)} {G K : List Nat}
    (hedge : ∀ e ∈ E, e.2+2 ≤ e.1 ∧ e.1 ≤ R ∧
       (if e.1=R then e.1-e.2 ∈ K else e.1-e.2 ∈ G)) :
    E ⊆ allowedEdges R G K := by
  intro e hem
  have h := hedge e hem
  rcases e with ⟨u,v⟩
  change v+2≤u ∧ u≤R ∧ (if u=R then u-v∈K else u-v∈G) at h
  unfold allowedEdges
  rw [List.mem_append]
  by_cases eq : u=R
  · subst u
    apply Or.inr
    apply List.mem_map.mpr
    refine ⟨R-v,by simpa using h.2.2,?_⟩
    congr 1
    omega
  · simp only [ite_eq_right eq] at h
    apply Or.inl
    rw [List.mem_flatMap]
    refine ⟨u-v,h.2.2,?_⟩
    apply List.mem_map.mpr
    refine ⟨u,?_,?_⟩
    · rw [List.mem_range']
      exact ⟨v,by omega,by simp; omega⟩
    · congr 1
      omega

-- All equality information: G is the initial even-gap sequence;
-- the two product factors are balanced, K saturates the residual budget,
-- and every possible edge in the corresponding gap classes is present.
theorem edge_equality (R : Nat) (E : List (Nat×Nat)) (G K : List Nat)
    (hR : 2 ≤ R) (he : E.Nodup) (hg : G.Nodup) (hk : K.Nodup)
    (hgr : ∀ g ∈ G, 2≤g ∧ g<R) (hkr : ∀ k ∈ K, 2≤k ∧ k≤R)
    (hgap : ∀ g ∈ G, g+1∉G ∧ g+1∉K)
    (hedge : ∀ e ∈ E, e.2+2≤e.1 ∧ e.1≤R ∧
      (if e.1=R then e.1-e.2∈K else e.1-e.2∈G))
    (hex : E.length=R*R/4) :
    (G.mergeSort (fun a b => decide (a≤b)) = List.range' 2 G.length 2) ∧
    (G.length+1 ≤ R-(G.length+1)+1 ∧ R-(G.length+1) ≤ G.length+2) ∧
    (K.length+G.length=R-1) ∧
    (∀ e, e∈E ↔ e∈allowedEdges R G K) := by
  have sub := allowed_sub hedge
  have hlen := he.length_le_of_subset sub
  have plen : (allowedEdges R G K).length = weight R G + K.length := by
    simp only [allowedEdges,List.length_append,List.length_flatMap,List.length_map,List.length_range',weight]
  rw [plen] at hlen
  let S := G.mergeSort (fun a b => decide (a≤b))
  have perm : S.Perm G := List.mergeSort_perm _ _
  have sh : S.Pairwise (·≤·) := by
    have p := List.pairwise_mergeSort (le := fun (a b : Nat) => decide (a≤b))
      (fun a b c hab hbc => by simp at *; omega)
      (fun a b => by simp; omega) G
    exact p.imp (by intro a b hh; simpa using hh)
  have sd := perm.nodup_iff.mpr hg
  have ss := spaced_of_sorted S sh sd (fun g gm gn => (hgap g (perm.mem_iff.mp gm)).1 (perm.mem_iff.mp gn))
  have low := fun g (gm : g∈S) => (hgr g (perm.mem_iff.mp gm)).1
  have high := fun g (gm : g∈S) => Nat.le_of_lt (hgr g (perm.mem_iff.mp gm)).2
  have wb := weight_bound R 2 S low high ss
  have ew : weight R S=weight R G := by
    unfold weight
    exact perm_sum (perm.map _)
  rw [ew,perm.length_eq] at wb
  have t := top_budget R G K hg hk hgr hkr (fun g gm => (hgap g gm).2)
  have hG : G.length+1≤R := by omega
  have e1 : 2+G.length-1=G.length+1 := by omega
  rw [e1] at wb
  have e2 : (G.length+1)*(R-(G.length+1)) = (G.length+1)*R-(G.length+1)*(G.length+1) := by rw [Nat.mul_sub_left_distrib]
  have e3 : (G.length+1)*R=G.length*R+R := by simp [Nat.add_mul]
  have e4 : (G.length+1)*(G.length+1)=G.length*(G.length+1)+G.length+1 := by
    rw [Nat.add_mul,Nat.one_mul]
    omega
  have prod := product_quarter (G.length+1) (R-(G.length+1))
  have e5 : G.length+1+(R-(G.length+1))=R := by omega
  rw [e5] at prod
  have prodeq : (G.length+1)*(R-(G.length+1))=R*R/4 := by
    rw [e2,e3,e4]
    have pb := prod
    rw [e2,e3,e4] at pb
    omega
  have wbeq : weight R G + G.length*(2+G.length-1)=G.length*R := by
    rw [e1]
    rw [e2,e3,e4] at prodeq
    omega
  have topEq : K.length+G.length=R-1 := by
    rw [e2,e3,e4] at prodeq
    omega
  have lenEq : E.length=weight R G+K.length := by
    rw [e2,e3,e4] at prodeq
    omega
  have gEq := weight_eq_range R 2 S low high ss (by rw [ew,perm.length_eq]; exact wbeq)
  have bal := product_balance (G.length+1) (R-(G.length+1)) (by rw [e5]; exact prodeq)
  refine ⟨?_,by omega,topEq,?_⟩
  · rw [← perm.length_eq]
    exact gEq
  · exact subset_full he sub (by rw [plen]; exact lenEq)

-- A saturated top-row gap list is the exact complement of G+1.
theorem top_full (R : Nat) (G K : List Nat)
    (hg : G.Nodup) (hk : K.Nodup)
    (hgr : ∀ g ∈ G, 2≤g ∧ g<R)
    (hkr : ∀ k ∈ K, 2≤k ∧ k≤R)
    (havoid : ∀ g ∈ G, g+1∉K)
    (hlen : K.length+G.length=R-1) :
    ∀ k, k∈K ↔ 2≤k ∧ k≤R ∧ ¬∃ g∈G, g+1=k := by
  have hmap : (G.map (·+1)).Nodup := by
    clear hlen hgr hkr havoid hk R K
    induction G with
    | nil => simp
    | cons g gs ih =>
      have hn := List.nodup_cons.mp hg
      rw [List.map_cons,List.nodup_cons]
      refine ⟨?_,ih hn.2⟩
      intro hm
      obtain ⟨a,ha,he⟩ := List.mem_map.mp hm
      have : a=g := by omega
      exact hn.1 (this ▸ ha)
  have hn : (K ++ G.map (·+1)).Nodup := by
    rw [List.nodup_append]
    refine ⟨hk,hmap,?_⟩
    intro k hkm a ham he
    obtain ⟨g,hgm,eg⟩ := List.mem_map.mp ham
    exact havoid g hgm (eg ▸ he ▸ hkm)
  have sub : K ++ G.map (·+1) ⊆ List.range' 2 (R-1) := by
    intro a ha
    rw [List.mem_append] at ha
    have har : 2≤a ∧ a≤R := by
      rcases ha with ha | ha
      · exact hkr a ha
      · obtain ⟨g,hg,eg⟩ := List.mem_map.mp ha
        have := hgr g hg
        omega
    rw [List.mem_range']
    exact ⟨a-2,by omega,by simp; omega⟩
  have full := subset_full hn sub (by simpa only [List.length_append,List.length_map,List.length_range'] using hlen)
  intro k
  constructor
  · intro hm
    have h := hkr k hm
    refine ⟨h.1,h.2,?_⟩
    intro ⟨g,hgm,eg⟩
    exact havoid g hgm (eg.symm ▸ hm)
  · intro ⟨hl,hu,ha⟩
    have hmem : k∈List.range' 2 (R-1) := List.mem_range'.mpr ⟨k-2,by omega,by simp; omega⟩
    have h := (full k).mpr hmem
    rw [List.mem_append] at h
    rcases h with hm | hm
    · exact hm
    · exact False.elim (ha (List.mem_map.mp hm))

#print axioms product_balance
#print axioms weight_eq_range
#print axioms subset_full
#print axioms edge_equality
#print axioms top_full
end DenseCyclic8
