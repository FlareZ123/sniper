import Std

namespace CyclicInterval97

-- All targets lie at or after 0 and all sources at or before B<n.
abbrev Letter := Int × Int

def admissible (B : Int) (a : Letter) : Prop :=
  0 < a.2 ∧ a.2 ≤ a.1 ∧ a.1 ≤ B

def weights : List Letter → Int
  | [] => 0
  | a :: as => a.2 + weights as

def cost (n : Int) (a b : Letter) : Int := (b.2+a.1-b.1)%n

def endSource (a : Letter) : List Letter → Int
  | [] => a.1
  | b :: bs => endSource b bs

def pathCost (n : Int) (a : Letter) : List Letter → Int
  | [] => 0
  | b :: bs => cost n a b + pathCost n b bs

theorem residue_ge (n z : Int) (hn : 0 < n) (hz : z < n) : z ≤ z%n := by
  by_cases h : 0 ≤ z
  · rw [Int.emod_eq_of_lt h hz]
    omega
  · have := Int.emod_nonneg z (by omega : n ≠ 0)
    omega

theorem end_le (B : Int) (a : Letter) (bs : List Letter)
    (ha : admissible B a) (hs : ∀ b ∈ bs, admissible B b) : endSource a bs ≤ B := by
  induction bs generalizing a with
  | nil => exact ha.2.2
  | cons b bs ih =>
    exact ih b (hs b (by simp)) (by intro x hx; exact hs x (by simp [hx]))

theorem tail_lower (n B : Int) (a : Letter) (bs : List Letter)
    (hn : 0 < n) (hB : B < n) (ha : admissible B a)
    (hs : ∀ b ∈ bs, admissible B b) :
    weights bs + a.1-endSource a bs ≤ pathCost n a bs := by
  induction bs generalizing a with
  | nil => simp [weights,endSource,pathCost]
  | cons b bs ih =>
    have hb := hs b (by simp)
    have ht : ∀ x ∈ bs, admissible B x := by
      intro x hx; exact hs x (by simp [hx])
    have h₁ := ih b hb ht
    have h₂ : b.2+a.1-b.1 ≤ cost n a b := by
      apply residue_ge n _ hn
      unfold admissible at ha hb
      omega
    simp only [weights,endSource,pathCost]
    omega

-- Arbitrary path lengths, not merely simple paths.
theorem interval_barrier (n B : Int) (a : Letter) (bs : List Letter)
    (hn : 0 < n) (hB : B < n) (ha : admissible B a)
    (hs : ∀ b ∈ bs, admissible B b) :
    weights (a :: bs) ≤ B + pathCost n a bs := by
  have h₁ := tail_lower n B a bs hn hB ha hs
  have h₂ := end_le B a bs ha hs
  unfold admissible at ha
  simp only [weights]
  omega

-- Exact temporal schedule for saturated interval alphabet. For a path
-- with integer cumulative weight x and next weight w, time is max(0,x+w-B)
-- and the source is min(B,x+w). The target and source lifted at that time
-- are exactly x and x+w, with no modular ambiguity.
def phase (B x : Int) : Int := max 0 (x-B)
def source (B x : Int) : Int := min B x

theorem schedule_edge (B x w : Int) (hx : 0 ≤ x) (hw : 0 < w ∧ w ≤ B) :
    phase B x ≤ phase B (x+w) ∧
    w ≤ source B (x+w) ∧ source B (x+w) ≤ B ∧
    source B (x+w) + phase B (x+w) = x+w ∧
    source B (x+w)-w+phase B (x+w)=x := by
  unfold phase source
  omega

def scheduleValid (B x : Int) : List Int → Prop
  | [] => True
  | w :: ws =>
      phase B x ≤ phase B (x+w) ∧
      w ≤ source B (x+w) ∧ source B (x+w) ≤ B ∧
      source B (x+w)+phase B (x+w)=x+w ∧
      source B (x+w)-w+phase B (x+w)=x ∧
      scheduleValid B (x+w) ws

theorem schedule_all (B x : Int) (ws : List Int) (hx : 0 ≤ x)
    (hw : ∀ w ∈ ws, 0 < w ∧ w ≤ B) : scheduleValid B x ws := by
  induction ws generalizing x with
  | nil => exact True.intro
  | cons w ws ih =>
    have h := hw w (by simp)
    have htail : ∀ v ∈ ws, 0 < v ∧ v ≤ B := by
      intro v hv; exact hw v (by simp [hv])
    have e := schedule_edge B x w hx h
    have t := ih (x+w) (by omega) htail
    exact ⟨e.1,e.2.1,e.2.2.1,e.2.2.2.1,e.2.2.2.2,t⟩

-- If all path weights sum to <=D, D>=B, the final phase is <=D-B.
theorem schedule_budget (B x D : Int) (hx : x ≤ D) (hD : B ≤ D) :
    phase B x ≤ D-B := by
  unfold phase
  omega

-- The strict arithmetic exclusion in the normalized odd pair diameter.
theorem interior_pair_product (k t : Int) (hk : 8 ≤ k)
    (ht : 3 ≤ t ∧ t ≤ k-2) : k+1 < (k-t)*(t-1) := by
  have h := Int.mul_nonneg (show 0 ≤ t-3 by omega) (show 0 ≤ k-2-t by omega)
  simp only [Int.sub_mul, Int.mul_sub] at h ⊢
  rw [Int.mul_comm t k] at h
  simp only [Int.mul_comm t 2, Int.mul_comm t 1, Int.one_mul, Int.mul_one] at h ⊢
  omega

-- n=2k+1, c=k-1. The two-unitary shortcut after k-1 doubled
-- letters gives R2+2-source, independent of the last doubled source.
theorem final_shortcut (k h s : Int) :
    (k-2)*(2*k-2)-h + ((k-1)+h-s) + (k-1) = (k-2)*(2*k)+2-s := by
  simp only [Int.mul_sub, Int.sub_mul]
  omega

-- Interval [0,n-2] saturated by weights c and 2c has k+3 letters;
-- [0,n-1] has k+5. The corresponding D values differ by exactly 1.
theorem interval_capacity (k : Int) :
    ((2*k-1)-(k-1)+1)+((2*k-1)-(2*k-2)+1)=k+3 ∧
    ((2*k)-(k-1)+1)+((2*k)-(2*k-2)+1)=k+5 := by omega

theorem rare_path_budget (k h : Int) :
    (k-1)*(2*k-2)-h=(k-2)*(2*k)+2-h := by
  simp only [Int.mul_sub,Int.sub_mul,Int.one_mul]
  omega

#print axioms interval_barrier
#print axioms schedule_edge
#print axioms schedule_all
#print axioms schedule_budget
#print axioms interior_pair_product
#print axioms final_shortcut
#print axioms interval_capacity
#print axioms rare_path_budget

end CyclicInterval97
