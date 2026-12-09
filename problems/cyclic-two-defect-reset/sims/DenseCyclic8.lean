import Std

/-! Dense cyclic-reset theorem: exact unrestricted gap-packing bound,
    parity obstruction for the extremal construction, and scalar density gates.
    The graph-to-gap reduction is in the accompanying manuscript. -/
namespace DenseCyclic8

def spaced (xs : List Nat) : Prop := xs.Pairwise (fun a b => a + 2 ≤ b)

def weight (R : Nat) (xs : List Nat) : Nat := (xs.map (fun g => R - g)).sum

theorem weight_bound (R a : Nat) (xs : List Nat)
    (hl : ∀ g ∈ xs, a ≤ g) (hu : ∀ g ∈ xs, g ≤ R)
    (hs : spaced xs) : weight R xs + xs.length * (a + xs.length - 1) ≤ xs.length * R := by
  induction xs generalizing a with
  | nil => simp [weight]
  | cons g ys ih =>
    have hp := List.pairwise_cons.mp hs
    have ht := ih (a+2) (fun b hb => by have h := hp.1 b hb; have hg := hl g (by simp); omega)
      (fun b hb => hu b (by simp [hb])) hp.2
    have hg := hl g (by simp)
    have hgu := hu g (by simp)
    have hhead : R - g + a ≤ R := by omega
    have e1 : a + 2 + ys.length - 1 = a + ys.length + 1 := by omega
    rw [e1] at ht
    have e2 : a + (ys.length + 1) - 1 = a + ys.length := by omega
    have e3 : (ys.length+1)*(a+ys.length) = a+ys.length*(a+ys.length+1) := by
      rw [Nat.add_mul, Nat.one_mul, Nat.mul_add ys.length (a+ys.length) 1, Nat.mul_one]
      omega
    simp only [weight, List.map_cons, List.sum_cons, List.length_cons]
    rw [e2,e3,Nat.add_mul,Nat.one_mul]
    unfold weight at ht
    omega

theorem spaced_of_sorted (xs : List Nat) (h : xs.Pairwise (· ≤ ·))
    (hd : xs.Nodup) (hn : ∀ g ∈ xs, g+1 ∉ xs) : spaced xs := by
  induction xs with
  | nil => simp [spaced]
  | cons a ys ih =>
    rw [spaced, List.pairwise_cons]
    have hh := List.pairwise_cons.mp h
    have hdd := List.nodup_cons.mp hd
    refine ⟨?_,ih hh.2 hdd.2 (fun g hg hmem => hn g (by simp [hg]) (by simp [hmem]))⟩
    intro b hb
    have hle := hh.1 b hb
    have hne : a ≠ b := by intro e; exact hdd.1 (e ▸ hb)
    have hnc : b ≠ a+1 := by intro e; exact hn a (by simp) (by simp [← e,hb])
    omega

theorem product_quarter_order (x y : Nat) (hxy : x ≤ y) :
    x*y*4 ≤ (x+y)*(x+y) := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hxy
  simp only [Nat.mul_add,Nat.add_mul]
  simp only [Nat.mul_comm d x]
  omega

theorem product_quarter (x y : Nat) : x*y ≤ (x+y)*(x+y)/4 := by
  have h : x*y*4 ≤ (x+y)*(x+y) := by
    by_cases hxy : x ≤ y
    · exact product_quarter_order x y hxy
    · have h' := product_quarter_order y x (by omega)
      simpa [Nat.mul_comm y x, Nat.add_comm y x] using h'
  exact (Nat.le_div_iff_mul_le (by decide : 0 < 4)).2 h

theorem perm_sum {xs ys : List Nat} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [ih]
  | swap a b l => simp [Nat.add_left_comm]
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

-- A top-row gap must avoid 1 and every successor of an interior gap.
theorem top_budget (R : Nat) (G K : List Nat)
    (hg : G.Nodup) (hk : K.Nodup)
    (hgr : ∀ g ∈ G, 2 ≤ g ∧ g < R)
    (hkr : ∀ k ∈ K, 2 ≤ k ∧ k ≤ R)
    (havoid : ∀ g ∈ G, g+1 ∉ K) : K.length + G.length ≤ R-1 := by
  have hmap : (G.map (·+1)).Nodup := by
    induction G with
    | nil => simp
    | cons g gs ih =>
      have hn := List.nodup_cons.mp hg
      rw [List.map_cons,List.nodup_cons]
      refine ⟨?_,ih hn.2 (fun a ha => hgr a (by simp [ha])) (fun a ha => havoid a (by simp [ha]))⟩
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
    have har : 2 ≤ a ∧ a ≤ R := by
      rcases ha with ha | ha
      · exact hkr a ha
      · obtain ⟨g,hg,eg⟩ := List.mem_map.mp ha
        have := hgr g hg
        omega
    rw [List.mem_range']
    exact ⟨a-2, by omega, by simp; omega⟩
  have h := hn.length_le_of_subset sub
  simpa only [List.length_append,List.length_map,List.length_range'] using h

-- A purely finite, unbounded theorem on the actual directed edges of H=[0,R].
-- Every edge has source <=R, gap >=2; G and K are the gap sets of the
-- interior and top rows.  No consecutive G gaps, and no G+1 in K.
theorem edge_bound (R : Nat) (E : List (Nat × Nat)) (G K : List Nat)
    (hR : 2 ≤ R) (he : E.Nodup) (hg : G.Nodup) (hk : K.Nodup)
    (hgr : ∀ g ∈ G, 2 ≤ g ∧ g < R)
    (hkr : ∀ k ∈ K, 2 ≤ k ∧ k ≤ R)
    (hgap : ∀ g ∈ G, g+1 ∉ G ∧ g+1 ∉ K)
    (hedge : ∀ e ∈ E, e.2+2 ≤ e.1 ∧ e.1 ≤ R ∧
       (if e.1 = R then e.1-e.2 ∈ K else e.1-e.2 ∈ G)) :
    E.length ≤ R*R/4 := by
  let P := G.flatMap (fun g => (List.range' g (R-g)).map (fun u => (u,u-g))) ++
      K.map (fun g => (R,R-g))
  have hsub : E ⊆ P := by
    intro e hem
    have h := hedge e hem
    rcases e with ⟨u,v⟩
    change v+2 ≤ u ∧ u ≤ R ∧ (if u=R then u-v ∈ K else u-v ∈ G) at h
    change (u,v) ∈ _ ++ _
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
  have hlen := he.length_le_of_subset hsub
  have plen : P.length = weight R G + K.length := by
    simp only [P,List.length_append,List.length_flatMap,List.length_map,List.length_range',weight]
  rw [plen] at hlen
  let S := G.mergeSort (fun a b => decide (a ≤ b))
  have perm : S.Perm G := List.mergeSort_perm _ _
  have sh : S.Pairwise (· ≤ ·) := by
    have p := List.pairwise_mergeSort (le := fun (a b : Nat) => decide (a ≤ b))
      (fun a b c hab hbc => by simp at *; omega)
      (fun a b => by simp; omega) G
    exact p.imp (by intro a b hh; simpa using hh)
  have sd := perm.nodup_iff.mpr hg
  have ss := spaced_of_sorted S sh sd (fun g gm gn => (hgap g (perm.mem_iff.mp gm)).1 (perm.mem_iff.mp gn))
  have wb := weight_bound R 2 S
    (fun g gm => (hgr g (perm.mem_iff.mp gm)).1)
    (fun g gm => Nat.le_of_lt (hgr g (perm.mem_iff.mp gm)).2) ss
  have ew : weight R S = weight R G := by
    unfold weight
    exact perm_sum (perm.map _)
  rw [ew,perm.length_eq] at wb
  have t := top_budget R G K hg hk hgr hkr (fun g gm => (hgap g gm).2)
  have hG : G.length + 1 ≤ R := by omega
  have e1 : 2+G.length-1 = G.length+1 := by omega
  rw [e1] at wb
  have e2 : (G.length+1)*(R-(G.length+1)) = (G.length+1)*R - (G.length+1)*(G.length+1) := by
    rw [Nat.mul_sub_left_distrib]
  have e3 : (G.length+1)*R = G.length*R+R := by simp [Nat.add_mul]
  have e4 : (G.length+1)*(G.length+1) = G.length*(G.length+1)+G.length+1 := by
    rw [Nat.add_mul,Nat.one_mul]
    omega
  have prod := product_quarter (G.length+1) (R-(G.length+1))
  have e5 : G.length+1+(R-(G.length+1)) = R := by omega
  rw [e5,e2,e3,e4] at prod
  omega

-- Each edge in the parity construction preserves the parity of the lifted
-- state, and decreasing temporal phases keep all descendants in [phase,R].
structure DownEdge (R phase x y : Nat) : Prop where
  low : phase ≤ x
  high : x ≤ R
  target : phase ≤ y
  descend : y+2 ≤ x
  parity : x % 2 = y % 2

-- An inductive version directly models all finite temporal paths.
inductive ParityPath (R : Nat) : Nat → Nat → Nat → Prop where
  | refl (p x : Nat) : ParityPath R p x x
  | step {p q x z y : Nat} : q ≤ p → DownEdge R q x z →
      ParityPath R q z y → ParityPath R p x y

theorem parity_path {R p x y : Nat} (h : ParityPath R p x y) : x%2=y%2 := by
  induction h with
  | refl => rfl
  | step _ e _ ih => exact e.parity.trans ih

theorem no_common_seed {R : Nat} (hR : 1 ≤ R) :
    ¬ ∃ y, ParityPath R (R-1) (R-1) y ∧ ParityPath R (R-1) R y := by
  intro ⟨y,h1,h2⟩
  have p := parity_path h1
  have q := parity_path h2
  omega

-- The competing singleton-incomparable-core construction is no better.
theorem quarter_ge_rminus1 (R : Nat) (hR : 2 ≤ R) : R-1 ≤ R*R/4 := by
  have e := product_quarter 1 (R-1)
  have h : 1+(R-1)=R := by omega
  simpa [h] using e

#print axioms weight_bound
#print axioms top_budget
#print axioms edge_bound
#print axioms parity_path
#print axioms no_common_seed
#print axioms quarter_ge_rminus1
end DenseCyclic8
