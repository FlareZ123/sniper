import Std

namespace ConnectedRoman50

-- Counts of centers with minimum radii 0,1,2,3. Assign in descending order.
def Budget (k n0 n1 n2 n3 : Nat) : Prop :=
  n0+n1+n2+n3 <= k ∧ n1+n2+n3+1 <= k ∧ n2+n3+2 <= k ∧ n3+3 <= k

-- For k>=3 the budget is a convenient (possibly redundant when a class is
-- empty) sufficient condition. Each group's assigned slots are disjoint.
theorem schedule (k n0 n1 n2 n3 : Nat) (h : Budget k n0 n1 n2 n3) :
    ∃ (s0 : Fin n0 → Fin k) (s1 : Fin n1 → Fin k)
      (s2 : Fin n2 → Fin k) (s3 : Fin n3 → Fin k),
      (∀ i, 1 <= (s1 i).val) ∧ (∀ i, 2 <= (s2 i).val) ∧
      (∀ i, 3 <= (s3 i).val) ∧
      (∀ i j, s0 i = s0 j → i=j) ∧ (∀ i j, s1 i = s1 j → i=j) ∧
      (∀ i j, s2 i = s2 j → i=j) ∧ (∀ i j, s3 i = s3 j → i=j) ∧
      (∀ i j, (s0 i).val < (s1 j).val) ∧
      (∀ i j, (s0 i).val < (s2 j).val) ∧
      (∀ i j, (s0 i).val < (s3 j).val) ∧
      (∀ i j, (s1 i).val < (s2 j).val) ∧
      (∀ i j, (s1 i).val < (s3 j).val) ∧
      (∀ i j, (s2 i).val < (s3 j).val) := by
  rcases h with ⟨h0,h1,h2,h3⟩
  let s0 : Fin n0 → Fin k := fun i => ⟨k-(n0+n1+n2+n3)+i.val, by have := i.isLt; omega⟩
  let s1 : Fin n1 → Fin k := fun i => ⟨k-(n1+n2+n3)+i.val, by have := i.isLt; omega⟩
  let s2 : Fin n2 → Fin k := fun i => ⟨k-(n2+n3)+i.val, by have := i.isLt; omega⟩
  let s3 : Fin n3 → Fin k := fun i => ⟨k-n3+i.val, by have := i.isLt; omega⟩
  refine ⟨s0,s1,s2,s3,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · intro i; simp [s1]; omega
  · intro i; simp [s2]; omega
  · intro i; simp [s3]; omega
  · intro i j he; apply Fin.ext; have he' := congrArg Fin.val he; simp [s0] at he'; omega
  · intro i j he; apply Fin.ext; have he' := congrArg Fin.val he; simp [s1] at he'; omega
  · intro i j he; apply Fin.ext; have he' := congrArg Fin.val he; simp [s2] at he'; omega
  · intro i j he; apply Fin.ext; have he' := congrArg Fin.val he; simp [s3] at he'; omega
  all_goals
    intro i j
    have hi := i.isLt
    have hj := j.isLt
    simp [s0,s1,s2,s3]
    omega

-- Optimal Roman function: a 2-labels and s independent 1-labels, all
-- within distance two of the 2-labels. k=floor(weight/2)>=4.
theorem roman_budgets (a s k : Nat) (ha : 1 <= a) (hk : k = a+s/2) (h4 : 4 <= k) :
    (4 <= s ∧ Budget k 0 0 a 0) ∨
    (2 <= s ∧ s <= 3 ∧ 2 <= a ∧ Budget k 1 1 (a-1) 0) ∨
    (s <= 1 ∧ 4 <= a ∧ Budget k s (a-2) 0 1) := by
  unfold Budget
  omega

-- Double Roman: a 3-labels, p matched pairs of 2-labels, t unmatched.
-- q=(p+2t)/3 is the slack after charging one center per D and pair.
theorem double_slack_large (a p t k : Nat) (hk : k=a+p+(p+2*t)/3)
    (_h4 : 4 <= k) (hq : 3 <= (p+2*t)/3) : Budget k 0 0 0 (a+p) := by
  unfold Budget
  omega

theorem double_slack_two (a p t k : Nat) (hk : k=a+p+(p+2*t)/3)
    (h4 : 4 <= k) (hq : (p+2*t)/3=2) :
  (t<=2 ∧ Budget k 1 1 (a+p) 0) ∨
  (3<=t ∧ t<=4 ∧ 2<=a+p ∧ Budget k 1 1 1 (a+p-1)) := by
  unfold Budget
  omega

theorem double_slack_one (a p t k : Nat) (hk : k=a+p+(p+2*t)/3)
    (h4 : 4 <= k) (hq : (p+2*t)/3=1) :
  (t=0 ∧ 1<=p ∧ Budget k 1 1 (a+p-1) 0) ∨
  (t=1 ∧ 1<=a ∧ Budget k 1 1 (a+p-1) 0) ∨
  (t=1 ∧ a=0 ∧ p=3 ∧ k=4 ∧ Budget k 1 1 1 1) ∨
  (t=2 ∧ 2<=a ∧ Budget k 1 1 (a+p-2) 1) := by
  unfold Budget
  omega

theorem double_slack_zero (a p t k : Nat) (hk : k=a+p+(p+2*t)/3)
    (h4 : 4 <= k) (hq : (p+2*t)/3=0) :
  (t=1 ∧ p=0 ∧ 4<=a ∧ Budget k 1 (a-2) 0 1) ∨
  (t=0 ∧ p<=2 ∧ 2<=a ∧ k=a+p) := by
  unfold Budget
  omega

-- The q=0,t=0 case merges a close D-D pair (or splits one matched pair
-- when k=4,a=p=2), or merges D with one endpoint of a T-pair and uses
-- a singleton for its other endpoint. These are all feasible schedules.
theorem tight_double_budgets (a p k : Nat) (ha : 2<=a) (hp : p<=2)
    (hk : k=a+p) (h4 : 4<=k) :
  ((p+3<=k ∧ Budget k 0 (a-2) p 1) ∨
   (k=4 ∧ a=2 ∧ p=2 ∧ Budget k 1 1 1 1)) ∧
  (1<=p → Budget k 1 (a-1) (p-1) 1) := by
  unfold Budget
  omega

-- If t<=4 unmatched vertices each have some eligible center and m>=2,
-- at most two can be exclusively assigned to every center only if some
-- center has <=2 assignments: abstract the contradiction by summation.
theorem exclusive_pigeonhole (m t : Nat) (hm : 2<=m) (ht : t<=4) : ¬ 3*m<=t := by omega

-- Exact five-hub Eulerian cactus: vertices 0..14 form C15; private pair
-- for hub 3*i is 15+2*i,16+2*i. Distances use the cycle geodesic unless
-- both vertices are in the same private triangle (distance one).
def hub (v : Nat) : Nat := if v<15 then v else 3*((v-15)/2)
def depth (v : Nat) : Nat := if v<15 then 0 else 1
def cycDist (u v : Nat) : Nat := min (max u v-min u v) (15-(max u v-min u v))
def dist (u v : Fin 25) : Nat :=
  if u=v then 0 else
  if 15<=u.val ∧ 15<=v.val ∧ hub u.val=hub v.val then 1 else
  depth u.val+cycDist (hub u.val) (hub v.val)+depth v.val

def privateA (i : Fin 5) : Fin 25 := ⟨15+2*i.val, by have := i.isLt; omega⟩
def privateB (i : Fin 5) : Fin 25 := ⟨16+2*i.val, by have := i.isLt; omega⟩
def misses (c : Fin 25) (r : Nat) (i : Fin 5) : Bool :=
  decide (r<dist c (privateA i) ∧ r<dist c (privateB i))

-- Encode groups met by a ball with five bits. The union of the three
-- positive-radius masks is never the full mask (31).
def mask (c : Fin 25) (r : Nat) : Nat :=
  (if misses c r ⟨0,by decide⟩ then 0 else 1)+
  (if misses c r ⟨1,by decide⟩ then 0 else 2)+
  (if misses c r ⟨2,by decide⟩ then 0 else 4)+
  (if misses c r ⟨3,by decide⟩ then 0 else 8)+
  (if misses c r ⟨4,by decide⟩ then 0 else 16)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem radius_masks :
  (∀ c : Fin 25, mask c 1 = 1 ∨ mask c 1 = 2 ∨ mask c 1 = 4 ∨ mask c 1 = 8 ∨ mask c 1 = 16 ∨ mask c 1 = 0) ∧
  (∀ c : Fin 25, mask c 2 = 1 ∨ mask c 2 = 2 ∨ mask c 2 = 4 ∨ mask c 2 = 8 ∨ mask c 2 = 16 ∨ mask c 2 = 0) ∧
  (∀ c : Fin 25, mask c 3 = 1 ∨ mask c 3 = 2 ∨ mask c 3 = 4 ∨ mask c 3 = 8 ∨ mask c 3 = 16 ∨ mask c 3 = 0 ∨ mask c 3 = 3 ∨ mask c 3 = 6 ∨ mask c 3 = 12 ∨ mask c 3 = 24 ∨ mask c 3 = 17) := by decide

-- Compressed finite proof that some entire private pair is missed.
def smallMask (i : Fin 6) : Nat := #[0,1,2,4,8,16][i.val]'
  (by have := i.isLt; simp)
def largeMask (i : Fin 11) : Nat := #[0,1,2,4,8,16,3,6,12,24,17][i.val]'
  (by have := i.isLt; simp)

set_option maxRecDepth 8192 in
theorem compressed_masks : ∀ c : Fin 25,
  (∃ i : Fin 6, mask c 1 = smallMask i) ∧
  (∃ i : Fin 6, mask c 2 = smallMask i) ∧
  (∃ i : Fin 11, mask c 3 = largeMask i) := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem compressed_missing : ∀ i j : Fin 6, ∀ k : Fin 11,
  ∃ h : Fin 5, (smallMask i ||| smallMask j ||| largeMask k).testBit h.val = false := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem mask_bits : ∀ c : Fin 25, ∀ r : Fin 4, ∀ i : Fin 5,
  (mask c r.val).testBit i.val = !misses c r.val i := by decide

theorem missed_pair (c1 c2 c3 : Fin 25) :
  ∃ h : Fin 5, misses c1 1 h = true ∧ misses c2 2 h = true ∧ misses c3 3 h = true := by
  obtain ⟨i,hi⟩ := (compressed_masks c1).1
  obtain ⟨j,hj⟩ := (compressed_masks c2).2.1
  obtain ⟨k,hk⟩ := (compressed_masks c3).2.2
  obtain ⟨h,hh⟩ := compressed_missing i j k
  rw [← hi, ← hj, ← hk, Nat.testBit_or, Nat.testBit_or] at hh
  have h1 := mask_bits c1 ⟨1,by decide⟩ h
  have h2 := mask_bits c2 ⟨2,by decide⟩ h
  have h3 := mask_bits c3 ⟨3,by decide⟩ h
  rw [h1,h2,h3] at hh
  simp at hh
  exact ⟨h,hh.1.1,hh.1.2,hh.2⟩

-- Radius zero cannot cover both distinct vertices of the missed pair.
theorem private_distinct (i : Fin 5) : privateA i ≠ privateB i := by
  intro he
  have := congrArg Fin.val he
  simp [privateA,privateB] at this

theorem dist_zero (u v : Fin 25) : dist u v = 0 ↔ u=v := by
  -- A finite check of the literal distance formula; not a new graph axiom.
  have all : ∀ x y : Fin 25, dist x y = 0 ↔ x=y := by decide
  exact all u v

theorem no_cover4 (c0 c1 c2 c3 : Fin 25) :
  ¬ (∀ v : Fin 25, dist c0 v <= 0 ∨ dist c1 v <= 1 ∨ dist c2 v <= 2 ∨ dist c3 v <= 3) := by
  intro hc
  obtain ⟨h,h1,h2,h3⟩ := missed_pair c1 c2 c3
  simp [misses] at h1 h2 h3
  have ha := hc (privateA h)
  have hb := hc (privateB h)
  have ha0 : dist c0 (privateA h)=0 := by omega
  have hb0 : dist c0 (privateB h)=0 := by omega
  have ea := (dist_zero c0 (privateA h)).1 ha0
  have eb := (dist_zero c0 (privateB h)).1 hb0
  exact private_distinct h (ea.symm.trans eb)

-- Exact upper cover. Hubs 0 and 3 fit radius 3 at cycle vertex 1;
-- hubs 6,9,12 use radii 2,1,4, respectively. All vertices covered.
set_option maxRecDepth 8192 in
theorem cover5 : ∀ v : Fin 25,
  dist ⟨1,by decide⟩ v <= 3 ∨ dist ⟨6,by decide⟩ v <= 2 ∨
  dist ⟨9,by decide⟩ v <= 1 ∨ dist ⟨12,by decide⟩ v <= 4 ∨ dist ⟨0,by decide⟩ v <= 0 := by decide

#print axioms schedule
#print axioms roman_budgets
#print axioms double_slack_large
#print axioms double_slack_two
#print axioms double_slack_one
#print axioms double_slack_zero
#print axioms tight_double_budgets
#print axioms exclusive_pigeonhole
#print axioms radius_masks
#print axioms compressed_masks
#print axioms compressed_missing
#print axioms mask_bits
#print axioms missed_pair
#print axioms private_distinct
#print axioms dist_zero
#print axioms no_cover4
#print axioms cover5
end ConnectedRoman50
