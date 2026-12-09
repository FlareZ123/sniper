import Std

namespace CyclicEvenPlateau97

-- A letter is (source, backward weight). For forward displacement d,
-- the backward weight is n-d. Cut-admissibility is w <= source.
abbrev Letter := Int × Int

def admissible (n : Int) (a : Letter) : Prop :=
  0 < a.2 ∧ a.2 ≤ a.1 ∧ a.1 < n

def cost (n : Int) (a b : Letter) : Int := (b.2 + a.1 - b.1) % n

def weights : List Letter → Int
  | [] => 0
  | b :: bs => b.2 + weights bs

def endSource (a : Letter) : List Letter → Int
  | [] => a.1
  | b :: bs => endSource b bs

def pathCost (n : Int) (a : Letter) : List Letter → Int
  | [] => 0
  | b :: bs => cost n a b + pathCost n b bs

theorem residue_ge (n z : Int) (hn : 0 < n) (hz : z < n) : z ≤ z % n := by
  by_cases h : 0 ≤ z
  · rw [Int.emod_eq_of_lt h hz]
    omega
  · have := Int.emod_nonneg z (by omega : n ≠ 0)
    omega

theorem end_lt (n : Int) (a : Letter) (bs : List Letter)
    (ha : admissible n a) (hs : ∀ b ∈ bs, admissible n b) : endSource a bs < n := by
  induction bs generalizing a with
  | nil => exact ha.2.2
  | cons b bs ih =>
    exact ih b (hs b (by simp)) (by intro x hx; exact hs x (by simp [hx]))

theorem path_lower (n : Int) (a : Letter) (bs : List Letter)
    (hn : 0 < n) (ha : admissible n a) (hs : ∀ b ∈ bs, admissible n b) :
    weights bs + a.1 - endSource a bs ≤ pathCost n a bs := by
  induction bs generalizing a with
  | nil => simp [weights, endSource, pathCost]
  | cons b bs ih =>
    have hb := hs b (by simp)
    have ht : ∀ x ∈ bs, admissible n x := by
      intro x hx; exact hs x (by simp [hx])
    have h₁ := ih b hb ht
    have h₂ : b.2 + a.1 - b.1 ≤ cost n a b := by
      apply residue_ge n _ hn
      unfold admissible at ha hb
      omega
    simp only [weights, endSource, pathCost]
    omega

-- No common unit step, no bound on path length: this is a general
-- cut-admissible additive-distance barrier.
theorem weighted_cut_barrier (n : Int) (a : Letter) (bs : List Letter)
    (hn : 0 < n) (ha : admissible n a) (hs : ∀ b ∈ bs, admissible n b) :
    weights (a :: bs) ≤ n - 1 + pathCost n a bs := by
  have h₁ := path_lower n a bs hn ha hs
  have h₂ := end_lt n a bs ha hs
  unfold admissible at ha
  simp only [weights]
  omega

-- A hard residue for displacement set {1,k} requires total backward
-- weight at least (k-1)(2k-1)+k, even with arbitrarily many steps.
theorem halfturn_hard_weight (k r t : Int) (hk : 4 ≤ k)
    (hr : 0 ≤ r) (ht : 0 ≤ t) (hmod : (r+k*t) % (2*k) = 2*k-1) :
    (k-1)*(2*k-1)+k ≤ r*(2*k-1)+k*t := by
  have hdvd : k ∣ 2*k := ⟨2, by omega⟩
  have h₁ := Int.emod_emod_of_dvd (r+k*t) hdvd
  rw [hmod, Int.add_mul_emod_self_left] at h₁
  have h₂ : (2*k-1) % k = k-1 := by
    calc
      (2*k-1) % k = ((k-1)+k*1)%k := by congr 1; omega
      _ = (k-1)%k := Int.add_mul_emod_self_left _ _ _
      _ = k-1 := Int.emod_eq_of_lt (by omega) (by omega)
  rw [h₂] at h₁
  have h₃ : k-1 ≤ r := by
    by_cases h : k-1 ≤ r
    · exact h
    · rw [Int.emod_eq_of_lt hr (by omega : r < k)] at h₁
      omega
  have hm := Int.mul_le_mul_of_nonneg_right h₃ (by omega : 0 ≤ 2*k-1)
  by_cases hzero : t = 0
  · have hbig : 2*k-1 ≤ r := by
      rw [hzero, Int.mul_zero, Int.add_zero] at hmod
      by_cases h : 2*k-1 ≤ r
      · exact h
      · rw [Int.emod_eq_of_lt hr (by omega : r < 2*k)] at hmod
        omega
    have hbigmul := Int.mul_le_mul_of_nonneg_right hbig (by omega : 0 ≤ 2*k-1)
    have hkprod := Int.mul_le_mul_of_nonneg_left (show 1 ≤ 2*k-1 by omega) (by omega : 0 ≤ k)
    rw [Int.mul_one] at hkprod
    have heq : (2*k-1)*(2*k-1) = (k-1)*(2*k-1)+k*(2*k-1) := by
      rw [← Int.add_mul]
      congr 1
      omega
    rw [heq] at hbigmul
    rw [hzero, Int.mul_zero, Int.add_zero]
    omega
  · have hpos : 1 ≤ t := by omega
    have hkmul := Int.mul_le_mul_of_nonneg_left hpos (by omega : 0 ≤ k)
    rw [Int.mul_one] at hkmul
    omega

theorem negative_residue (n z : Int) (_hn : 0 < n) (hl : -n ≤ z) (hu : z < 0) :
    z % n = z+n := by
  calc
    z % n = (z+n*1)%n := (Int.add_mul_emod_self_left _ _ _).symm
    _ = z+n := by rw [Int.mul_one, Int.emod_eq_of_lt (by omega) (by omega)]

-- The exact cost of inserting a half-turn between two equal-source
-- letters of displacement e<k. At most one of the two differences wraps.
theorem halfturn_insert (k e r : Int) (hk : 4 ≤ k)
    (he : 1 ≤ e ∧ e < k) (hr : 0 ≤ r ∧ r < 2*k) :
    (k-r)%(2*k)+(r-e)%(2*k) ≤ 3*k-e := by
  by_cases h₁ : r ≤ k
  · rw [Int.emod_eq_of_lt (by omega : 0 ≤ k-r) (by omega : k-r < 2*k)]
    by_cases h₂ : e ≤ r
    · rw [Int.emod_eq_of_lt (by omega : 0 ≤ r-e) (by omega : r-e < 2*k)]
      omega
    · rw [negative_residue (2*k) (r-e) (by omega) (by omega) (by omega)]
      omega
  · rw [negative_residue (2*k) (k-r) (by omega) (by omega) (by omega)]
    rw [Int.emod_eq_of_lt (by omega : 0 ≤ r-e) (by omega : r-e < 2*k)]
    omega

theorem halfturn_good_insert (k r : Int) (hk : 4 ≤ k) (hr : 1 ≤ r ∧ r ≤ k) :
    (k-r)%(2*k)+(r-1)%(2*k) = k-1 := by
  rw [Int.emod_eq_of_lt (by omega : 0 ≤ k-r) (by omega : k-r < 2*k)]
  rw [Int.emod_eq_of_lt (by omega : 0 ≤ r-1) (by omega : r-1 < 2*k)]
  omega

theorem halfturn_bad_insert (k r : Int) (hk : 4 ≤ k)
    (hr : 0 ≤ r ∧ r < 2*k) (hb : r = 0 ∨ k < r) :
    (k-r)%(2*k)+(r-1)%(2*k) = 3*k-1 := by
  rcases hb with h | h
  · rw [h]
    rw [Int.emod_eq_of_lt (by omega : 0 ≤ k-0) (by omega : k-0 < 2*k)]
    rw [negative_residue (2*k) (0-1) (by omega) (by omega) (by omega)]
    omega
  · rw [negative_residue (2*k) (k-r) (by omega) (by omega) (by omega)]
    rw [Int.emod_eq_of_lt (by omega : 0 ≤ r-1) (by omega : r-1 < 2*k)]
    omega

-- Small eight-state exception in the sumset argument. For every
-- generating triple, all residues have a <=2-step path, or a <=3-step
-- path starting with one common chosen displacement.
def steps (a b c : Nat) : List Nat := [a,b,c]
def twoSums (a b c : Nat) : List Nat :=
  let D := 0 :: steps a b c
  D.flatMap (fun x => D.map (fun y => (x+y)%8))
def tripleGood (a b c : Nat) : Bool :=
  let S := twoSums a b c
  (steps a b c).any (fun d =>
    (List.range 8).all (fun x => S.contains x || S.contains ((x+8-d)%8)))
def checkTriples : Bool :=
  (List.range 8).all (fun a => (List.range 8).all (fun b => (List.range 8).all (fun c =>
    if 0 < a && a < b && b < c && (a%2==1 || b%2==1 || c%2==1)
    then tripleGood a b c else true)))
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem eight_triples : checkTriples = true := by decide

#print axioms weighted_cut_barrier
#print axioms halfturn_hard_weight
#print axioms halfturn_insert
#print axioms halfturn_good_insert
#print axioms halfturn_bad_insert
#print axioms eight_triples

end CyclicEvenPlateau97
