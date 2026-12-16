import Std

/- Agent95, exact graph semantics and local kernels for the eight-point theorem.
   No imported additive-combinatorics theorem or computational oracle. -/
namespace GohEight95

section Abstract
variable {G : Type} (add : G → G → G)
variable (assoc : ∀ a b c, add (add a b) c = add a (add b c))
variable (comm : ∀ a b, add a b = add b a)
variable (cancel : ∀ a b c, add a b = add a c → b = c)

def IsSumset (A B S : List G) : Prop :=
  ∀ z, z ∈ S ↔ ∃ a ∈ A, ∃ b ∈ B, z = add a b

def Neighbors (C S : List G) (c : G) (N : List G) : Prop :=
  N.Nodup ∧ ∀ y, y ∈ N ↔ y ∈ C ∧ y ≠ c ∧ add c y ∉ S

include cancel in
theorem mapped_nodup (X : List G) (hX : X.Nodup) (a : G) :
    (X.map (add a)).Nodup := by
  apply List.pairwise_map.mpr
  exact hX.imp (fun h eq => h (cancel _ _ _ eq))

-- If an overlap produces c=b1+w and b2=b3+w, translates of A and
-- of all actual neighbors of c are disjoint subsets of the literal S.
include assoc comm cancel in
theorem overlap_bound (B C S N : List G) (b1 b2 b3 c w : G)
    (hA : (B ++ C).Nodup) (hS : IsSumset add (B ++ C) B S)
    (hN : Neighbors add C S c N)
    (hb1 : b1 ∈ B) (hb2 : b2 ∈ B) (hb3 : b3 ∈ B)
    (hc : c = add b1 w) (hb : b2 = add b3 w) :
    B.length + C.length + N.length ≤ S.length := by
  let X := (B ++ C).map (add b3)
  let Y := N.map (add b2)
  have nx : X.Nodup := mapped_nodup add cancel _ hA _
  have ny : Y.Nodup := mapped_nodup add cancel _ hN.1 _
  have disj : ∀ u ∈ X, ∀ v ∈ Y, u ≠ v := by
    intro u hu v hv e
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hu
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hv
    have ex : x = add w y := by
      apply cancel b3
      simpa only [hb, assoc] using e
    have hn := (hN.2 y).mp hy
    apply hn.2.2
    apply (hS _).mpr
    exact ⟨x, hx, b1, hb1, by rw [hc, assoc, ← ex, comm b1 x]⟩
  have sub : X ++ Y ⊆ S := by
    intro z hz
    rcases List.mem_append.mp hz with hx0 | hy0
    · obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hx0
      exact (hS _).mpr ⟨x, hx, b3, hb3, comm b3 x⟩
    · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hy0
      exact (hS _).mpr ⟨y, List.mem_append.mpr (Or.inr ((hN.2 y).mp hy).1), b2, hb2, comm b2 y⟩
  have h := (List.nodup_append.mpr ⟨nx, ny, disj⟩).length_le_of_subset sub
  simpa [X, Y, Nat.add_assoc] using h

-- Disjoint B+B and B+C contribute two full translates of B.
include cancel in
theorem disjoint_components_bound (B C S : List G) (b c : G)
    (hB : B.Nodup) (hb : b ∈ B) (hc : c ∈ C)
    (hS : IsSumset add (B ++ C) B S)
    (hd : ∀ x ∈ B, ∀ y ∈ B, add b x ≠ add c y) :
    2 * B.length ≤ S.length := by
  let X := B.map (add b)
  let Y := B.map (add c)
  have nx : X.Nodup := mapped_nodup add cancel _ hB _
  have ny : Y.Nodup := mapped_nodup add cancel _ hB _
  have disj : ∀ u ∈ X, ∀ v ∈ Y, u ≠ v := by
    intro u hu v hv
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hu
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hv
    exact hd x hx y hy
  have sub : X ++ Y ⊆ S := by
    intro z hz
    rcases List.mem_append.mp hz with hx0 | hy0
    · obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hx0
      exact (hS _).mpr ⟨b, List.mem_append.mpr (Or.inl hb), x, hx, rfl⟩
    · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hy0
      exact (hS _).mpr ⟨c, List.mem_append.mpr (Or.inr hc), y, hy, rfl⟩
  have h := (List.nodup_append.mpr ⟨nx, ny, disj⟩).length_le_of_subset sub
  simp [X, Y] at h
  omega

end Abstract

-- Exact scalar profile, with no bound assumed on the ambient group.
theorem scalar_profiles (m n s d : Nat) (hm : 0 < m) (hn : 0 < n)
    (h : m+n=8) (hs : 8 ≤ s) (hd : d+1 ≤ n) (hv : s < m*d) :
    (m=2 ∧ n=6 ∧ d=5 ∧ s≤9) ∨
    (m=3 ∧ n=5 ∧ ((d=3 ∧ s=8) ∨ (d=4 ∧ s≤11))) ∨
    (m=4 ∧ n=4 ∧ d=3 ∧ s≤11) ∨
    (m=5 ∧ n=3 ∧ d=2 ∧ s≤9) := by
  have hm' : m=1 ∨ m=2 ∨ m=3 ∨ m=4 ∨ m=5 ∨ m=6 ∨ m=7 := by omega
  rcases hm' with h|h|h|h|h|h|h <;> subst m <;> omega

-- The elementary equal-size invariant s=m+n implies m divides 8;
-- the overlap inequality forces disjoint components when d>s-8.
theorem reduced_profiles (m n s d : Nat) (hm : 0 < m) (hn : 0 < n)
    (h : m+n=8) (hs : 8 ≤ s) (hd : d+1 ≤ n) (hv : s < m*d)
    (eqdiv : s=8 → m ∣ 8) (disj : s < 8+d → 2*m ≤ s) :
    (m=2 ∧ n=6 ∧ d=5 ∧ (s=8 ∨ s=9)) ∨
    (m=3 ∧ n=5 ∧ d=4 ∧ 9≤s ∧ s≤11) ∨
    (m=4 ∧ n=4 ∧ d=3 ∧ 8≤s ∧ s≤11) := by
  rcases scalar_profiles m n s d hm hn h hs hd hv with h2|h3|h4|h5
  · omega
  · obtain ⟨rfl,rfl, h3⟩ := h3
    rcases h3 with ⟨_,rfl⟩ | ⟨_,_⟩
    · exact False.elim ((by decide : ¬ 3 ∣ 8) (eqdiv rfl))
    · have hnot : s≠8 := fun e => (by decide : ¬ 3 ∣ 8) (eqdiv e)
      omega
  · omega
  · obtain ⟨rfl,rfl,rfl,hh⟩ := h5
    have z := disj (by omega)
    omega

-- Quotient collapse of the h=3 Kemperman residual.  If the five
-- displayed classes occupy just four slots and the exceptional 2t
-- is unique, then t+u=0, so a cross C-pair lands in the full 0 fibre.
theorem five_classes (G : Type) [DecidableEq G] (zero t u tt tu : G)
    (hzt : zero ≠ t) (hzu : zero ≠ u) (htu : t ≠ u)
    (he : tt ≠ zero ∧ tt ≠ t ∧ tt ≠ u ∧ tt ≠ tu)
    (htuT : tu ≠ t) (htuU : tu ≠ u)
    (hs : ¬ ([zero,t,u,tt,tu] : List G).Nodup) : tu = zero := by
  by_cases hn : tu = zero
  · exact hn
  · exfalso
    apply hs
    simp [List.nodup_cons, hzt,hzu,htu,he,Ne.symm he.1,Ne.symm he.2.1,
      Ne.symm he.2.2.1,Ne.symm htuT,Ne.symm htuU,Ne.symm hn]

-- Local cyclic group models; sums/edges are literal, not a surrogate.
def sumset (N : Nat) (A B : List Nat) : List Nat :=
  (List.range N).filter (fun z => A.any (fun a => B.any (fun b => (a+b)%N == z)))

def nbrs (N : Nat) (C S : List Nat) (x : Nat) : List Nat :=
  C.filter (fun y => x != y && !(S.contains ((x+y)%N)))

theorem sumset_spec (N z : Nat) (A B : List Nat) :
    z ∈ sumset N A B ↔ z < N ∧ ∃ a ∈ A, ∃ b ∈ B, (a+b)%N = z := by
  simp [sumset, List.mem_filter, List.any_eq_true]

theorem nbrs_spec (N x y : Nat) (C S : List Nat) :
    y ∈ nbrs N C S x ↔ y ∈ C ∧ y ≠ x ∧ (x+y)%N ∉ S := by
  simp [nbrs, List.mem_filter]
  intro _ _
  exact ⟨Ne.symm, Ne.symm⟩
  
theorem literal_neighbor_model (N x : Nat) (C S : List Nat) (hC : C.Nodup) :
    Neighbors (fun a b => (a+b)%N) C S x (nbrs N C S x) := by
  refine ⟨List.Nodup.sublist (List.filter_sublist ..) hC, ?_⟩
  intro y
  exact nbrs_spec N x y C S

def Witness (N : Nat) (B C : List Nat) (s : Nat) : Prop :=
  0 < N ∧ B.Nodup ∧ C.Nodup ∧ B.length > 0 ∧ C.length > 0 ∧
  (∀ x ∈ B ++ C, x < N) ∧ (∀ x ∈ B, x ∉ C) ∧ B.length+C.length=8 ∧
  (sumset N (B++C) B).length=s ∧
  (∀ x ∈ C, (nbrs N C (sumset N (B++C) B) x).length = C.length-1) ∧
  s < B.length*(C.length-1)

-- Replace unbounded Nat membership quantifiers by equivalent finite
-- list.all tests, so decidability is kernel reduction on lists.
def witnessCheck (N : Nat) (B C : List Nat) (s : Nat) : Bool :=
  decide (0 < N) && decide B.Nodup && decide C.Nodup &&
  decide (B.length > 0) && decide (C.length > 0) &&
  (B++C).all (fun x => decide (x<N)) && B.all (fun x => !(C.contains x)) &&
  decide (B.length+C.length=8) && decide ((sumset N (B++C) B).length=s) &&
  C.all (fun x => decide ((nbrs N C (sumset N (B++C) B) x).length = C.length-1)) &&
  decide (s < B.length*(C.length-1))

theorem check_sound (N : Nat) (B C : List Nat) (s : Nat) :
    witnessCheck N B C s = true → Witness N B C s := by
  simp [witnessCheck, Witness, List.all_eq_true, Bool.and_eq_true]
  intro hN hB hC hb hc hbr hcr hd h8 hs hn hv
  exact ⟨hN,hB,hC,hb,hc,fun x h => h.elim (hbr x) (hcr x),hd,h8,hs,hn,hv⟩

theorem m2h2 : Witness 22 [0,11] [1,12,3,14,5,16] 8 := check_sound _ _ _ _ (by decide)
theorem m2h3 : Witness 18 [0,6] [1,7,13,4,10,16] 9 := check_sound _ _ _ _ (by decide)
theorem m2h6 : Witness 18 [0,3] [1,4,7,10,13,16] 9 := check_sound _ _ _ _ (by decide)
theorem m3h3 : Witness 18 [0,6,12] [1,7,13,4,10] 9 := check_sound _ _ _ _ (by decide)
theorem m3h4 : Witness 20 [0,5,10] [1,6,11,16,3] 11 := check_sound _ _ _ _ (by decide)
theorem m3h5 : Witness 15 [0,3,6] [1,4,7,10,13] 10 := check_sound _ _ _ _ (by decide)
theorem m3h6 : Witness 18 [0,3,6] [1,4,7,10,13] 11 := check_sound _ _ _ _ (by decide)
theorem m4h4 : Witness 12 [0,3,6,9] [1,4,7,10] 8 := check_sound _ _ _ _ (by decide)
theorem m4h5 : Witness 15 [0,3,6,9] [1,4,7,10] 10 := check_sound _ _ _ _ (by decide)

-- In the order-six subgroup, every triple that is not an order-three
-- coset has sumset size five.  This finite fact is not needed to
-- state the classification (one can keep the |B+B|=5 condition).
def triples6 : List (List Nat) := (List.range 6).flatMap (fun x =>
  (List.range 6).flatMap (fun y => (List.range 6).filterMap (fun z =>
    if x<y && y<z then some [x,y,z] else none)))
theorem triples6_sizes : triples6.all (fun B =>
    decide ((sumset 6 B B).length=3 ∨ (sumset 6 B B).length=5)) = true := by decide

#print axioms sumset_spec
#print axioms nbrs_spec
#print axioms literal_neighbor_model
#print axioms overlap_bound
#print axioms disjoint_components_bound
#print axioms scalar_profiles
#print axioms reduced_profiles
#print axioms five_classes
#print axioms check_sound
#print axioms m2h2
#print axioms m2h3
#print axioms m2h6
#print axioms m3h3
#print axioms m3h4
#print axioms m3h5
#print axioms m3h6
#print axioms m4h4
#print axioms m4h5
#print axioms triples6_sizes
end GohEight95
