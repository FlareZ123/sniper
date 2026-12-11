import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace TangentSix50

/-- Six explicit ordinary generators, indexed by increasing original offset. -/
def weights : List Nat := [11161854, 10654497, 10280655, 10191258, 10128349, 9993753]
def target : Nat := 742263291
def threshold : Nat := 72

theorem pairwise_coprime :
  ([7,11,19,23,27,43] : List Nat).Pairwise (fun a b => Nat.gcd a b = 1) := by decide

theorem gcd_one : weights.foldl Nat.gcd 0 = 1 := by decide

theorem distinct : weights.Nodup := by decide

theorem all_between : ∀ g ∈ weights, 9993753 ≤ g ∧ g < 2*9993753 := by decide

theorem dvd_const_mul (m c x : Nat) (h : m ∣ c) : m ∣ c*x := Nat.dvd_trans h (Nat.dvd_mul_right c x)

/-- Each count is a multiple of the corresponding coprime scaling factor. -/
theorem divisible_counts (a b c d e f : Nat)
    (h : 11161854*a + 10654497*b + 10280655*c + 10191258*d + 10128349*e + 9993753*f = 742263291) :
    a%7=0 ∧ b%11=0 ∧ c%19=0 ∧ d%23=0 ∧ e%27=0 ∧ f%43=0 := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · have hR : 7 ∣ (10654497*b + 10280655*c + 10191258*d + 10128349*e + 9993753*f) := (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (dvd_const_mul 7 10654497 b ⟨1522071,rfl⟩) (dvd_const_mul 7 10280655 c ⟨1468665,rfl⟩)) (dvd_const_mul 7 10191258 d ⟨1455894,rfl⟩)) (dvd_const_mul 7 10128349 e ⟨1446907,rfl⟩)) (dvd_const_mul 7 9993753 f ⟨1427679,rfl⟩))
    have hT : 7 ∣ 11161854*a + (10654497*b + 10280655*c + 10191258*d + 10128349*e + 9993753*f) := by
      rw [show 11161854*a + (10654497*b + 10280655*c + 10191258*d + 10128349*e + 9993753*f) = 11161854*a + 10654497*b + 10280655*c + 10191258*d + 10128349*e + 9993753*f by ac_rfl, h]
      exact ⟨106037613,rfl⟩
    exact Nat.mod_eq_zero_of_dvd ((by decide : Nat.Coprime 7 11161854).dvd_of_dvd_mul_left ((Nat.dvd_add_iff_left hR).mpr hT))
  · have hR : 11 ∣ (11161854*a + 10280655*c + 10191258*d + 10128349*e + 9993753*f) := (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (dvd_const_mul 11 11161854 a ⟨1014714,rfl⟩) (dvd_const_mul 11 10280655 c ⟨934605,rfl⟩)) (dvd_const_mul 11 10191258 d ⟨926478,rfl⟩)) (dvd_const_mul 11 10128349 e ⟨920759,rfl⟩)) (dvd_const_mul 11 9993753 f ⟨908523,rfl⟩))
    have hT : 11 ∣ 10654497*b + (11161854*a + 10280655*c + 10191258*d + 10128349*e + 9993753*f) := by
      rw [show 10654497*b + (11161854*a + 10280655*c + 10191258*d + 10128349*e + 9993753*f) = 11161854*a + 10654497*b + 10280655*c + 10191258*d + 10128349*e + 9993753*f by ac_rfl, h]
      exact ⟨67478481,rfl⟩
    exact Nat.mod_eq_zero_of_dvd ((by decide : Nat.Coprime 11 10654497).dvd_of_dvd_mul_left ((Nat.dvd_add_iff_left hR).mpr hT))
  · have hR : 19 ∣ (11161854*a + 10654497*b + 10191258*d + 10128349*e + 9993753*f) := (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (dvd_const_mul 19 11161854 a ⟨587466,rfl⟩) (dvd_const_mul 19 10654497 b ⟨560763,rfl⟩)) (dvd_const_mul 19 10191258 d ⟨536382,rfl⟩)) (dvd_const_mul 19 10128349 e ⟨533071,rfl⟩)) (dvd_const_mul 19 9993753 f ⟨525987,rfl⟩))
    have hT : 19 ∣ 10280655*c + (11161854*a + 10654497*b + 10191258*d + 10128349*e + 9993753*f) := by
      rw [show 10280655*c + (11161854*a + 10654497*b + 10191258*d + 10128349*e + 9993753*f) = 11161854*a + 10654497*b + 10280655*c + 10191258*d + 10128349*e + 9993753*f by ac_rfl, h]
      exact ⟨39066489,rfl⟩
    exact Nat.mod_eq_zero_of_dvd ((by decide : Nat.Coprime 19 10280655).dvd_of_dvd_mul_left ((Nat.dvd_add_iff_left hR).mpr hT))
  · have hR : 23 ∣ (11161854*a + 10654497*b + 10280655*c + 10128349*e + 9993753*f) := (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (dvd_const_mul 23 11161854 a ⟨485298,rfl⟩) (dvd_const_mul 23 10654497 b ⟨463239,rfl⟩)) (dvd_const_mul 23 10280655 c ⟨446985,rfl⟩)) (dvd_const_mul 23 10128349 e ⟨440363,rfl⟩)) (dvd_const_mul 23 9993753 f ⟨434511,rfl⟩))
    have hT : 23 ∣ 10191258*d + (11161854*a + 10654497*b + 10280655*c + 10128349*e + 9993753*f) := by
      rw [show 10191258*d + (11161854*a + 10654497*b + 10280655*c + 10128349*e + 9993753*f) = 11161854*a + 10654497*b + 10280655*c + 10191258*d + 10128349*e + 9993753*f by ac_rfl, h]
      exact ⟨32272317,rfl⟩
    exact Nat.mod_eq_zero_of_dvd ((by decide : Nat.Coprime 23 10191258).dvd_of_dvd_mul_left ((Nat.dvd_add_iff_left hR).mpr hT))
  · have hR : 27 ∣ (11161854*a + 10654497*b + 10280655*c + 10191258*d + 9993753*f) := (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (dvd_const_mul 27 11161854 a ⟨413402,rfl⟩) (dvd_const_mul 27 10654497 b ⟨394611,rfl⟩)) (dvd_const_mul 27 10280655 c ⟨380765,rfl⟩)) (dvd_const_mul 27 10191258 d ⟨377454,rfl⟩)) (dvd_const_mul 27 9993753 f ⟨370139,rfl⟩))
    have hT : 27 ∣ 10128349*e + (11161854*a + 10654497*b + 10280655*c + 10191258*d + 9993753*f) := by
      rw [show 10128349*e + (11161854*a + 10654497*b + 10280655*c + 10191258*d + 9993753*f) = 11161854*a + 10654497*b + 10280655*c + 10191258*d + 10128349*e + 9993753*f by ac_rfl, h]
      exact ⟨27491233,rfl⟩
    exact Nat.mod_eq_zero_of_dvd ((by decide : Nat.Coprime 27 10128349).dvd_of_dvd_mul_left ((Nat.dvd_add_iff_left hR).mpr hT))
  · have hR : 43 ∣ (11161854*a + 10654497*b + 10280655*c + 10191258*d + 10128349*e) := (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (dvd_const_mul 43 11161854 a ⟨259578,rfl⟩) (dvd_const_mul 43 10654497 b ⟨247779,rfl⟩)) (dvd_const_mul 43 10280655 c ⟨239085,rfl⟩)) (dvd_const_mul 43 10191258 d ⟨237006,rfl⟩)) (dvd_const_mul 43 10128349 e ⟨235543,rfl⟩))
    have hT : 43 ∣ 9993753*f + (11161854*a + 10654497*b + 10280655*c + 10191258*d + 10128349*e) := by
      rw [show 9993753*f + (11161854*a + 10654497*b + 10280655*c + 10191258*d + 10128349*e) = 11161854*a + 10654497*b + 10280655*c + 10191258*d + 10128349*e + 9993753*f by ac_rfl, h]
      exact ⟨17261937,rfl⟩
    exact Nat.mod_eq_zero_of_dvd ((by decide : Nat.Coprime 43 9993753).dvd_of_dvd_mul_left ((Nat.dvd_add_iff_left hR).mpr hT))

theorem scale_sum (a b c d e f : Nat) :
    11161854*(7*a) + 10654497*(11*b) + 10280655*(19*c) + 10191258*(23*d) + 10128349*(27*e) + 9993753*(43*f) = 39066489*(2*a + 3*b + 5*c + 6*d + 7*e + 11*f) := by
  simp only [Nat.mul_add, ← Nat.mul_assoc]

/-- The factorization bijection: all six counts are scaled old counts. -/
theorem factorization_bijection (a b c d e f : Nat) :
    (11161854*a + 10654497*b + 10280655*c + 10191258*d + 10128349*e + 9993753*f = 742263291) ↔
    ∃ a' b' c' d' e' f' : Nat, a=7*a' ∧ b=11*b' ∧ c=19*c' ∧ d=23*d' ∧ e=27*e' ∧ f=43*f' ∧ 2*a' + 3*b' + 5*c' + 6*d' + 7*e' + 11*f'=19 := by
  constructor
  · intro h
    obtain ⟨ha,hb,hc,hd,he,hf⟩ := divisible_counts a b c d e f h
    obtain ⟨a',rfl⟩ := Nat.dvd_of_mod_eq_zero ha
    obtain ⟨b',rfl⟩ := Nat.dvd_of_mod_eq_zero hb
    obtain ⟨c',rfl⟩ := Nat.dvd_of_mod_eq_zero hc
    obtain ⟨d',rfl⟩ := Nat.dvd_of_mod_eq_zero hd
    obtain ⟨e',rfl⟩ := Nat.dvd_of_mod_eq_zero he
    obtain ⟨f',rfl⟩ := Nat.dvd_of_mod_eq_zero hf
    refine ⟨a',b',c',d',e',f',rfl,rfl,rfl,rfl,rfl,rfl,?_⟩
    rw [scale_sum] at h
    exact Nat.eq_of_mul_eq_mul_left (by decide : 0<39066489) h
  · rintro ⟨a',b',c',d',e',f',rfl,rfl,rfl,rfl,rfl,rfl,h⟩
    rw [scale_sum,h]

/-- The length of the scaled factorization is 76 minus the old count. -/
theorem scale_length (a b c d e f : Nat)
    (h : 2*a + 3*b + 5*c + 6*d + 7*e + 11*f = 19) :
    (7*a + 11*b + 19*c + 23*d + 27*e + 43*f) + (a+b+c+d+e+f) = 76 := by omega

theorem threshold_equivalence (a b c d e f : Nat)
    (h : 2*a + 3*b + 5*c + 6*d + 7*e + 11*f = 19) :
    (72 ≤ 7*a + 11*b + 19*c + 23*d + 27*e + 43*f ↔ a+b+c+d+e+f ≤ 4) ∧
    (73 ≤ 7*a + 11*b + 19*c + 23*d + 27*e + 43*f ↔ a+b+c+d+e+f ≤ 3) := by
  have hl := scale_length a b c d e f h
  omega

def oldCounts : List (List Nat) := [
  [1,0,0,1,0,1], [0,1,1,0,0,1], [0,0,1,0,2,0], [0,0,0,2,1,0],
  [1,2,0,0,0,1], [1,1,0,0,2,0], [1,0,2,0,1,0], [1,0,1,2,0,0],
  [0,2,0,1,1,0], [0,1,2,1,0,0]]

/-- The exact old count list, with no numerical semigroup search. -/
theorem exact_old_counts (a b c d e f : Nat) :
    (2*a+3*b+5*c+6*d+7*e+11*f=19 ∧ a+b+c+d+e+f≤4) ↔ [a,b,c,d,e,f] ∈ oldCounts := by
  constructor
  · intro ⟨hw,hl⟩
    have hf : f=0 ∨ f=1 := by omega
    have he : e=0 ∨ e=1 ∨ e=2 := by omega
    have hd : d=0 ∨ d=1 ∨ d=2 ∨ d=3 := by omega
    rcases hf with hf|hf <;> rcases he with he|he|he <;>
      rcases hd with hd|hd|hd|hd <;> subst f <;> subst e <;> subst d <;>
      simp [oldCounts] <;> omega
  · simp [oldCounts]
    omega

def scaledCounts : List (List Nat) := [
  [7,0,0,23,0,43], [0,11,19,0,0,43], [0,0,19,0,54,0], [0,0,0,46,27,0],
  [7,22,0,0,0,43], [7,11,0,0,54,0], [7,0,38,0,27,0], [7,0,19,46,0,0],
  [0,22,0,23,27,0], [0,11,38,23,0,0]]

/-- The actual, unbounded quantified list of all factorizations of s
whose length is at least 72. -/
theorem exact_scaled_counts (a b c d e f : Nat) :
    ((11161854*a+10654497*b+10280655*c+10191258*d+10128349*e+9993753*f=742263291) ∧
      72≤a+b+c+d+e+f) ↔ [a,b,c,d,e,f] ∈ scaledCounts := by
  constructor
  · intro ⟨hw,hl⟩
    obtain ⟨a',b',c',d',e',f',rfl,rfl,rfl,rfl,rfl,rfl,h⟩ := (factorization_bijection a b c d e f).mp hw
    have hb := (threshold_equivalence a' b' c' d' e' f' h).1.mp hl
    have hm := (exact_old_counts a' b' c' d' e' f').mp ⟨h,hb⟩
    simp [oldCounts] at hm
    rcases hm with hm|hm|hm|hm|hm|hm|hm|hm|hm|hm <;>
      rcases hm with ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩ <;> decide
  · intro hm
    simp [scaledCounts] at hm
    rcases hm with hm|hm|hm|hm|hm|hm|hm|hm|hm|hm <;>
      rcases hm with ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩ <;> decide

/-- The maximum factorization length at the target is exactly 73. -/
theorem maximum_length :
    (∃ a b c d e f : Nat, 11161854*a+10654497*b+10280655*c+10191258*d+10128349*e+9993753*f=742263291 ∧
      a+b+c+d+e+f=73) ∧
    (∀ a b c d e f : Nat, 11161854*a+10654497*b+10280655*c+10191258*d+10128349*e+9993753*f=742263291 → a+b+c+d+e+f≤73) := by
  constructor
  · exact ⟨7,0,0,23,0,43,by rfl,by decide⟩
  · intro a b c d e f hw
    by_cases h : a+b+c+d+e+f≤73
    · exact h
    · have hge : 72≤a+b+c+d+e+f := Nat.le_trans (by decide : 72≤73) (Nat.le_of_lt (Nat.lt_of_not_ge h))
      have hm := (exact_scaled_counts a b c d e f).mp ⟨hw,hge⟩
      simp [scaledCounts] at hm
      rcases hm with hm|hm|hm|hm|hm|hm|hm|hm|hm|hm <;>
        rcases hm with ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩ <;> decide

/-- Vertex zero is the auxiliary cone vertex, present exactly for length >72. -/
def supportMask (xs : List Nat) : Nat :=
  (if 73≤xs.sum then 1 else 0) +
  (if 0<xs[0]! then 2 else 0) + (if 0<xs[1]! then 4 else 0) +
  (if 0<xs[2]! then 8 else 0) + (if 0<xs[3]! then 16 else 0) +
  (if 0<xs[4]! then 32 else 0) + (if 0<xs[5]! then 64 else 0)

def facetMasks := scaledCounts.map supportMask

theorem exact_support_masks : facetMasks = [83,77,41,49,70,38,42,26,52,28] := by decide

def faces (facets : List Nat) : List Nat :=
  (List.range 128).filter (fun a => facets.any (fun b => a &&& b == a))

def freePair (fs : List Nat) (a b : Nat) : Bool :=
  fs.contains a && fs.contains b && (a &&& b == b) &&
  (List.range 7).any (fun i => (b &&& (2^i) == 0) && a == b + 2^i) &&
  fs.all (fun x => (x &&& b != b) || x == a || x == b)

def removePair (fs : List Nat) (a b : Nat) : List Nat :=
  fs.filter (fun x => x != a && x != b)

def fs0 := faces facetMasks
def fs1 := removePair fs0 83 82
def fs2 := removePair fs1 81 80
def fs3 := removePair fs2 77 76
def fs4 := removePair fs3 73 72

theorem four_free_pairs : freePair fs0 83 82 = true ∧
    freePair fs1 81 80 = true ∧ freePair fs2 77 76 = true ∧
    freePair fs3 73 72 = true := by decide

theorem exact_final_faces : fs4 = faces [67,69,70,19,13,41,49,38,42,26,52,28] := by decide

#print axioms pairwise_coprime
#print axioms gcd_one
#print axioms distinct
#print axioms all_between
#print axioms divisible_counts
#print axioms factorization_bijection
#print axioms scale_length
#print axioms threshold_equivalence
#print axioms exact_old_counts
#print axioms exact_scaled_counts
#print axioms maximum_length
#print axioms exact_support_masks
#print axioms four_free_pairs
#print axioms exact_final_faces
end TangentSix50
