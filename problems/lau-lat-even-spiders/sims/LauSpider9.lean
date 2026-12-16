import Std

set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

namespace LauSpider9

-- All positions are zero-based k-block indices. The positive labels are
-- the integers in the half-open intervals translated by one.
def single (k b i : Int) := b*k + k+1-i
def pe (k b i : Int) := b*k + 2*i
def po (k b i : Int) := b*k + 2*i-1

theorem single_bijection (k b x : Int) :
    (∃ i : Int, 1 ≤ i ∧ i ≤ k ∧ single k b i = x) ↔
    b*k+1 ≤ x ∧ x ≤ b*k+k := by
  unfold single
  constructor
  · rintro ⟨i, hi, hj, he⟩; omega
  · intro hx; exact ⟨b*k+k+1-x, by omega, by omega, by omega⟩

theorem single_inj (k b i j : Int) (h : single k b i = single k b j) : i=j := by
  unfold single at h; omega

theorem pair_cover (k b x : Int) :
    (∃ i : Int, 1 ≤ i ∧ i ≤ k ∧ (pe k b i = x ∨ po k b i = x)) ↔
    b*k+1 ≤ x ∧ x ≤ b*k+2*k := by
  unfold pe po
  constructor
  · rintro ⟨i, hi, hj, he⟩; omega
  · intro hx
    refine ⟨(x-b*k+1)/2, by omega, by omega, ?_⟩
    omega

theorem pair_inj (k b i j : Int) :
    (pe k b i = pe k b j → i=j) ∧
    (po k b i = po k b j → i=j) ∧ pe k b i ≠ po k b j := by
  unfold pe po; omega

theorem disjoint_intervals (k b c l : Int) (hk : 0 < k) (h : b+l ≤ c) :
    b*k+l*k < c*k+1 := by
  have h' := Int.mul_le_mul_of_nonneg_right h (by omega : 0 ≤ k)
  rw [Int.add_mul] at h'
  omega

-- Common mixed-block construction; the two colors are O and W.
def O (k m d : Int) := (2*m+2-d)*k+2
def W (k m : Int) := (2*m+2)*k+1

theorem internal_weights (k m d e f v i : Int) (h : e+f+v=2*m-d) :
    single k e i + single k f i + pe k v i = O k m d ∧
    single k f i + single k (e+d) i + po k v i = W k m := by
  have h' := congrArg (fun z : Int => z*k) h
  simp only [Int.add_mul, Int.sub_mul, Int.mul_comm 2] at h'
  unfold single pe po O W
  simp only [Int.add_mul, Int.sub_mul, Int.mul_comm 2]
  omega

theorem final_weights (k m d e s i : Int) (h : s+e=m-d) :
    single k e i + single k s i + pe k m i = O k m d ∧
    pe k m i + po k m (k+1-i) = W k m := by
  have h' := congrArg (fun z : Int => z*k) h
  simp only [Int.add_mul, Int.sub_mul] at h'
  unfold single pe po O W
  simp only [Int.add_mul, Int.sub_mul, Int.mul_assoc]
  omega

-- n=4t+3: seven consecutive intervals, with the two paired families
-- and the two single F families explicitly recovered from their indices.
def fm (t r : Int) := if r < 3*t+2 then 3*t+1-r else 8*t+5-(r-(3*t+2))
def vm (t r : Int) := if r < 3*t+2 then 10*t+8+2*r else 8*t+6+2*(r-(3*t+2))

theorem minus_relation (t r : Int) :
    (7*t+4-r)+fm t r+vm t r=2*(10*t+6)+1 := by
  unfold fm vm; split <;> omega

theorem minus_last (t : Int) :
    (7*t+4-(4*t+2))+(7*t+5)=10*t+6+1 := by omega

theorem minus_F_ranges (t x : Int) (ht : 0 ≤ t) :
    (∃ r : Int, 0 ≤ r ∧ r < 4*t+2 ∧ fm t r=x) ↔
    (0 ≤ x ∧ x < 3*t+2) ∨ (7*t+6 ≤ x ∧ x < 8*t+6) := by
  constructor
  · rintro ⟨r, hr, hR, h⟩; unfold fm at h; split at h <;> omega
  · intro h; rcases h with h | h
    · refine ⟨3*t+1-x, by omega, by omega, ?_⟩; unfold fm; split <;> omega
    · refine ⟨3*t+2+(8*t+5-x), by omega, by omega, ?_⟩; unfold fm; split <;> omega

theorem minus_V_ranges (t x : Int) (ht : 0 ≤ t) :
    (∃ r : Int, 0 ≤ r ∧ r < 4*t+2 ∧ (vm t r=x ∨ vm t r+1=x)) ↔
    (8*t+6 ≤ x ∧ x < 10*t+6) ∨ (10*t+8 ≤ x ∧ x < 16*t+12) := by
  constructor
  · rintro ⟨r, hr, hR, h⟩; unfold vm at h; split at h <;> omega
  · intro h; rcases h with h | h
    · refine ⟨3*t+2+(x-(8*t+6))/2, by omega, by omega, ?_⟩
      unfold vm; split <;> omega
    · refine ⟨(x-(10*t+8))/2, by omega, by omega, ?_⟩
      unfold vm; split <;> omega

theorem minus_F_inj (t r s : Int) (ht : 0 ≤ t) (hr : 0 ≤ r ∧ r < 4*t+2)
    (hs : 0 ≤ s ∧ s < 4*t+2) (h : fm t r = fm t s) : r=s := by
  unfold fm at h; split at h <;> split at h <;> omega

theorem minus_V_disjoint (t r s u v : Int) (ht : 0 ≤ t)
    (hr : 0 ≤ r ∧ r < 4*t+2) (hs : 0 ≤ s ∧ s < 4*t+2)
    (hu : 0 ≤ u ∧ u ≤ 1) (hv : 0 ≤ v ∧ v ≤ 1)
    (h : vm t r+u=vm t s+v) : r=s ∧ u=v := by
  unfold vm at h; split at h <;> split at h <;> omega

theorem minus_E_range (t x : Int) :
    (∃ r : Int, 0 ≤ r ∧ r < 4*t+3 ∧ 7*t+4-r=x) ↔
    3*t+2 ≤ x ∧ x < 7*t+5 := by
  constructor
  · rintro ⟨r, hr, hR, h⟩; omega
  · intro h; exact ⟨7*t+4-x, by omega, by omega, by omega⟩

theorem minus_cover (t x : Int) (ht : 0 ≤ t) :
    (0 ≤ x ∧ x < 16*t+12) ↔
    (0 ≤ x ∧ x < 3*t+2) ∨ (3*t+2 ≤ x ∧ x < 7*t+5) ∨ x=7*t+5 ∨
    (7*t+6 ≤ x ∧ x < 8*t+6) ∨ (8*t+6 ≤ x ∧ x < 10*t+6) ∨
    (10*t+6 ≤ x ∧ x < 10*t+8) ∨ (10*t+8 ≤ x ∧ x < 16*t+12) := by omega

-- n=4t+1, t>=1.
def fp (t r : Int) := if r < t then 7*t+2+r else r-t
def vp (t r : Int) := if r < t then 10*t-2*r else 16*t+2-2*(r-t)

theorem plus_relation (t r : Int) :
    (3*t+1+r)+fp t r+vp t r=2*(10*t+2)-1 := by
  unfold fp vp; split <;> omega

theorem plus_last (t : Int) :
    (3*t+1+4*t)+3*t=10*t+2-1 := by omega

theorem plus_F_ranges (t x : Int) (ht : 1 ≤ t) :
    (∃ r : Int, 0 ≤ r ∧ r < 4*t ∧ fp t r=x) ↔
    (0 ≤ x ∧ x < 3*t) ∨ (7*t+2 ≤ x ∧ x < 8*t+2) := by
  constructor
  · rintro ⟨r, hr, hR, h⟩; unfold fp at h; split at h <;> omega
  · intro h; rcases h with h | h
    · refine ⟨x+t, by omega, by omega, ?_⟩; unfold fp; split <;> omega
    · refine ⟨x-(7*t+2), by omega, by omega, ?_⟩; unfold fp; split <;> omega

theorem plus_V_ranges (t x : Int) (ht : 1 ≤ t) :
    (∃ r : Int, 0 ≤ r ∧ r < 4*t ∧ (vp t r=x ∨ vp t r+1=x)) ↔
    (8*t+2 ≤ x ∧ x < 10*t+2) ∨ (10*t+4 ≤ x ∧ x < 16*t+4) := by
  constructor
  · rintro ⟨r, hr, hR, h⟩; unfold vp at h; split at h <;> omega
  · intro h; rcases h with h | h
    · refine ⟨(10*t+1-x)/2, by omega, by omega, ?_⟩; unfold vp; split <;> omega
    · refine ⟨t+(16*t+3-x)/2, by omega, by omega, ?_⟩; unfold vp; split <;> omega

theorem plus_F_inj (t r s : Int) (ht : 1 ≤ t) (hr : 0 ≤ r ∧ r < 4*t)
    (hs : 0 ≤ s ∧ s < 4*t) (h : fp t r = fp t s) : r=s := by
  unfold fp at h; split at h <;> split at h <;> omega

theorem plus_V_disjoint (t r s u v : Int) (ht : 1 ≤ t)
    (hr : 0 ≤ r ∧ r < 4*t) (hs : 0 ≤ s ∧ s < 4*t)
    (hu : 0 ≤ u ∧ u ≤ 1) (hv : 0 ≤ v ∧ v ≤ 1)
    (h : vp t r+u=vp t s+v) : r=s ∧ u=v := by
  unfold vp at h; split at h <;> split at h <;> omega

theorem plus_E_range (t x : Int) :
    (∃ r : Int, 0 ≤ r ∧ r < 4*t+1 ∧ 3*t+1+r=x) ↔
    3*t+1 ≤ x ∧ x < 7*t+2 := by
  constructor
  · rintro ⟨r, hr, hR, h⟩; omega
  · intro h; exact ⟨x-(3*t+1), by omega, by omega, by omega⟩

theorem plus_cover (t x : Int) (ht : 1 ≤ t) :
    (0 ≤ x ∧ x < 16*t+4) ↔
    (0 ≤ x ∧ x < 3*t) ∨ x=3*t ∨ (3*t+1 ≤ x ∧ x < 7*t+2) ∨
    (7*t+2 ≤ x ∧ x < 8*t+2) ∨ (8*t+2 ≤ x ∧ x < 10*t+2) ∨
    (10*t+2 ≤ x ∧ x < 10*t+4) ∨ (10*t+4 ≤ x ∧ x < 16*t+4) := by omega

-- Length four explicit labeling, zero-based leg i.
def fourLabels (k i : Int) : List Int :=
  [1+2*i, 2*k+1+2*i, 2*k+2+2*i, 8*k-3-4*i,
   8*k-1-4*i, 8*k-2-4*i, 2+2*i, 4*k+4+4*i]

theorem four_weights (k i : Int) :
    (8*k-1-4*i)+(1+2*i)+(2*k+1+2*i)=10*k+1 ∧
    (8*k-2-4*i)+(2*k+1+2*i)+(2*k+2+2*i)=12*k+1 ∧
    (2+2*i)+(2*k+2+2*i)+(8*k-3-4*i)=10*k+1 ∧
    (4*k+4+4*i)+(8*k-3-4*i)=12*k+1 := by omega

theorem four_cover (k x : Int) (hk : 0 < k) :
    (∃ i : Int, 0 ≤ i ∧ i < k ∧ x ∈ fourLabels k i) ↔ 1 ≤ x ∧ x ≤ 8*k := by
  constructor
  · rintro ⟨i, hi, hI, h⟩; simp [fourLabels] at h; omega
  · intro hx
    by_cases h : x ≤ 2*k
    · refine ⟨(x-1)/2, by omega, by omega, ?_⟩; simp [fourLabels]; omega
    · by_cases h' : x ≤ 4*k
      · refine ⟨(x-(2*k+1))/2, by omega, by omega, ?_⟩; simp [fourLabels]; omega
      · by_cases h'' : x%4=0
        · refine ⟨(x-4*k-4)/4, by omega, by omega, ?_⟩; simp [fourLabels]; omega
        · refine ⟨(8*k-1-x)/4, by omega, by omega, ?_⟩; simp [fourLabels]; omega

-- Sharp enough lower bound for two colors when the leaf is on the hub side.
-- We avoid integer division by doubling both sides.
theorem even_lower_threshold (a k : Int) (ha : 2 ≤ a) (hk : 8*a-6 ≤ k) :
    2*((4*a-2)*k+3) < (k+1)*(k+2) := by
  have kp : 0 ≤ k := by omega
  have hm := Int.mul_le_mul_of_nonneg_right hk kp
  simp only [Int.add_mul, Int.sub_mul, Int.mul_add, Int.mul_sub, Int.mul_assoc, Int.one_mul, Int.mul_one] at hm ⊢
  omega

#print axioms single_bijection
#print axioms pair_cover
#print axioms pair_inj
#print axioms disjoint_intervals
#print axioms internal_weights
#print axioms final_weights
#print axioms minus_relation
#print axioms minus_F_ranges
#print axioms minus_V_ranges
#print axioms minus_F_inj
#print axioms minus_V_disjoint
#print axioms minus_cover
#print axioms plus_relation
#print axioms plus_F_ranges
#print axioms plus_V_ranges
#print axioms plus_F_inj
#print axioms plus_V_disjoint
#print axioms plus_cover
#print axioms four_weights
#print axioms four_cover
#print axioms even_lower_threshold
end LauSpider9
