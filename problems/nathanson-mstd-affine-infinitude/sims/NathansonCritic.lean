import Std

namespace NathansonCritic

def countDistinct [DecidableEq α] : List α → Nat
  | [] => 0
  | a :: as => countDistinct as + if a ∈ as then 0 else 1

theorem countDistinct_map [DecidableEq α] [DecidableEq β] (f : α → β) (xs : List α)
    (inj : ∀ a ∈ xs, ∀ b ∈ xs, f a = f b → a = b) :
    countDistinct (xs.map f) = countDistinct xs := by
  induction xs with
  | nil => rfl
  | cons a as ih =>
    have ht : ∀ a ∈ as, ∀ b ∈ as, f a = f b → a = b := by
      intro x hx y hy he
      exact inj x (List.mem_cons_of_mem _ hx) y (List.mem_cons_of_mem _ hy) he
    have hm : f a ∈ as.map f ↔ a ∈ as := by
      constructor
      · intro h
        obtain ⟨b, hb, he⟩ := List.mem_map.mp h
        have e := inj b (List.mem_cons_of_mem _ hb) a (by simp) he
        simpa [e] using hb
      · intro h
        exact List.mem_map.mpr ⟨a,h,rfl⟩
    simp only [List.map_cons, countDistinct, ih ht, hm]

abbrev Point := Int × Int

def seed : List Point := [(0,0),(2,0),(4,0),(0,1),(1,1),(2,1),(6,1),(7,1),(3,2),(5,2),(7,2)]
def pairSums (xs : List Point) : List Point :=
  xs.flatMap fun a => xs.map fun b => (a.1+b.1,a.2+b.2)
def pairDiffs (xs : List Point) : List Point :=
  xs.flatMap fun a => xs.map fun b => (a.1-b.1,a.2-b.2)
def image (M : Int) (a : Point) : Int := a.1 + M*a.2
def sumList (xs : List Int) : List Int := xs.flatMap fun a => xs.map fun b => a+b
def diffList (xs : List Int) : List Int := xs.flatMap fun a => xs.map fun b => a-b

theorem image_sums (M : Int) (xs : List Point) : sumList (xs.map (image M)) = (pairSums xs).map (image M) := by
  simp [sumList, pairSums, List.flatMap_map, List.map_flatMap, List.map_map, Function.comp_def, image, Int.mul_add, Int.add_assoc, Int.add_left_comm]

theorem image_diffs (M : Int) (xs : List Point) : diffList (xs.map (image M)) = (pairDiffs xs).map (image M) := by
  simp [diffList, pairDiffs, List.flatMap_map, List.map_flatMap, List.map_map, Function.comp_def, image, Int.sub_eq_add_neg, Int.neg_add, Int.mul_add, Int.mul_neg, Int.add_assoc, Int.add_left_comm]

theorem bounded_injective (M lo hi : Int) (hM : 14 < M) (hw : hi-lo ≤ 14)
    (a b : Point) (ha : lo ≤ a.1 ∧ a.1 ≤ hi) (hb : lo ≤ b.1 ∧ b.1 ≤ hi)
    (he : image M a = image M b) : a = b := by
  have hpos : 0 ≤ M := by omega
  have hy : a.2 = b.2 := by
    rcases Int.lt_trichotomy a.2 b.2 with h | h | h
    · have h1 : 1 ≤ b.2-a.2 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h1 hpos
      simp only [Int.mul_one, Int.mul_sub] at hm
      unfold image at he
      omega
    · exact h
    · have h1 : 1 ≤ a.2-b.2 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h1 hpos
      simp only [Int.mul_one, Int.mul_sub] at hm
      unfold image at he
      omega
  have hx : a.1 = b.1 := by
    unfold image at he
    rw [hy] at he
    omega
  exact Prod.ext hx hy

set_option maxRecDepth 10000 in
set_option maxHeartbeats 3000000 in
theorem seed_counts : countDistinct seed = 11 ∧ countDistinct (pairSums seed) = 48 ∧ countDistinct (pairDiffs seed) = 47 := by decide

theorem seed_bound : ∀ a ∈ seed, 0 ≤ a.1 ∧ a.1 ≤ 7 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 3000000 in
theorem sum_bound : ∀ a ∈ pairSums seed, 0 ≤ a.1 ∧ a.1 ≤ 14 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 3000000 in
theorem diff_bound : ∀ a ∈ pairDiffs seed, -7 ≤ a.1 ∧ a.1 ≤ 7 := by decide

def family (M : Int) : List Int := seed.map (image M)

theorem family_counts (M : Int) (hM : 14 < M) :
    countDistinct (family M) = 11 ∧ countDistinct (sumList (family M)) = 48 ∧ countDistinct (diffList (family M)) = 47 := by
  unfold family
  rw [image_sums, image_diffs]
  rw [countDistinct_map _ _ (fun a ha b hb he => bounded_injective M 0 7 hM (by decide) a b (seed_bound a ha) (seed_bound b hb) he)]
  rw [countDistinct_map _ _ (fun a ha b hb he => bounded_injective M 0 14 hM (by decide) a b (sum_bound a ha) (sum_bound b hb) he)]
  rw [countDistinct_map _ _ (fun a ha b hb he => bounded_injective M (-7) 7 hM (by decide) a b (diff_bound a ha) (diff_bound b hb) he)]
  exact seed_counts

def representatives [DecidableEq α] : List α → List α
  | [] => []
  | a :: as => if a ∈ as then representatives as else a :: representatives as

theorem representatives_mem [DecidableEq α] (xs : List α) (a : α) :
    a ∈ representatives xs ↔ a ∈ xs := by
  induction xs with
  | nil => simp [representatives]
  | cons b bs ih =>
    simp only [representatives]
    split <;> rename_i h
    · rw [ih]
      simp only [List.mem_cons]
      constructor
      · exact Or.inr
      · intro hh
        rcases hh with e | e
        · simpa [e] using h
        · exact e
    · simp [ih]

theorem representatives_nodup [DecidableEq α] (xs : List α) : (representatives xs).Nodup := by
  induction xs with
  | nil => simp [representatives]
  | cons a as ih =>
    simp only [representatives]
    split <;> rename_i h
    · exact ih
    · rw [List.nodup_cons, representatives_mem]
      exact ⟨h, ih⟩

theorem representatives_length [DecidableEq α] (xs : List α) :
    (representatives xs).length = countDistinct xs := by
  induction xs with
  | nil => rfl
  | cons a as ih =>
    simp only [representatives, countDistinct]
    split <;> simp [ih]

theorem mem_sums (xs : List Int) (z : Int) :
    z ∈ sumList xs ↔ ∃ a ∈ xs, ∃ b ∈ xs, z = a+b := by
  simp [sumList, List.mem_flatMap, List.mem_map, eq_comm]

theorem mem_diffs (xs : List Int) (z : Int) :
    z ∈ diffList xs ↔ ∃ a ∈ xs, ∃ b ∈ xs, z = a-b := by
  simp [diffList, List.mem_flatMap, List.mem_map, eq_comm]

theorem family_members (M a : Int) : a ∈ family M ↔
    a = 0 ∨ a = 2 ∨ a = 4 ∨ a = M ∨ a = M+1 ∨ a = M+2 ∨
    a = M+6 ∨ a = M+7 ∨ a = 2*M+3 ∨ a = 2*M+5 ∨ a = 2*M+7 := by
  simp [family, seed, image, Int.mul_comm, Int.add_comm]

theorem family_bounds (M a : Int) (hM : 14 < M) (h : a ∈ family M) :
    0 ≤ a ∧ a ≤ 2*M+7 := by
  rw [family_members] at h
  rcases h with h | h | h | h | h | h | h | h | h | h | h <;> omega

theorem unit_and_endpoints (M : Int) :
    0 ∈ family M ∧ (2*M+7) ∈ family M ∧ M ∈ family M ∧ (M+1) ∈ family M := by
  simp [family_members]

/-- Cross-multiplied rational affine bijection, using list membership as a set. -/
def AffineEquivalent (A B : List Int) : Prop :=
    ∃ p q c : Int, p ≠ 0 ∧ q ≠ 0 ∧
      (∀ a ∈ A, ∃ b ∈ B, q*b = p*a+c) ∧
      (∀ b ∈ B, ∃ a ∈ A, q*b = p*a+c)

theorem family_affine_inequivalent (M N : Int) (hM : 14 < M) (hN : 14 < N)
    (h : AffineEquivalent (family M) (family N)) : M = N := by
  obtain ⟨p,q,c,hp,hq,hf,hb⟩ := h
  obtain ⟨zM,dM,uM,vM⟩ := unit_and_endpoints M
  obtain ⟨zN,dN,uN,vN⟩ := unit_and_endpoints N
  obtain ⟨b0,hb0,e0⟩ := hf M uM
  obtain ⟨b1,hb1,e1⟩ := hf (M+1) vM
  obtain ⟨a0,ha0,f0⟩ := hb N uN
  obtain ⟨a1,ha1,f1⟩ := hb (N+1) vN
  have hqp : q ∣ p := by
    refine ⟨b1-b0, ?_⟩
    rw [Int.mul_sub]
    rw [Int.mul_add, Int.mul_one] at e1
    omega
  have hpq : p ∣ q := by
    refine ⟨a1-a0, ?_⟩
    rw [Int.mul_sub]
    rw [Int.mul_add, Int.mul_one] at f1
    omega
  have hs : p = q ∨ p = -q := Int.natAbs_eq_natAbs_iff.mp (Int.natAbs_eq_of_dvd_dvd hpq hqp)
  obtain ⟨bL,hbL,eL⟩ := hf 0 zM
  obtain ⟨bR,hbR,eR⟩ := hf (2*M+7) dM
  obtain ⟨aL,haL,fL⟩ := hb 0 zN
  obtain ⟨aR,haR,fR⟩ := hb (2*N+7) dN
  have B1 := family_bounds N bL hN hbL
  have B2 := family_bounds N bR hN hbR
  have A1 := family_bounds M aL hM haL
  have A2 := family_bounds M aR hM haR
  rcases hs with hs | hs
  · subst p
    have E : q*(bR-bL) = q*(2*M+7) := by
      rw [Int.mul_sub, eR, eL, Int.mul_zero]
      omega
    have F : q*(aR-aL) = q*(2*N+7) := by
      rw [Int.mul_sub, Int.mul_zero] at *
      omega
    have E' := congrArg (fun z : Int => z / q) E
    have F' := congrArg (fun z : Int => z / q) F
    simp only [Int.mul_ediv_cancel_left _ hq] at E' F'
    omega
  · rw [hs, Int.neg_mul] at eR eL fR fL
    have E : q*(bL-bR) = q*(2*M+7) := by
      rw [Int.mul_sub, eL, eR, Int.mul_zero]
      omega
    have F : q*(aL-aR) = q*(2*N+7) := by
      rw [Int.mul_sub]
      simp only [Int.mul_zero] at fL
      omega
    have E' := congrArg (fun z : Int => z / q) E
    have F' := congrArg (fun z : Int => z / q) F
    simp only [Int.mul_ediv_cancel_left _ hq] at E' F'
    omega

#print axioms family_counts
#print axioms family_affine_inequivalent
end NathansonCritic
