import Std
namespace CupPell32

/-- The state is (S_j,c_(j+1)), with Pell c_0=1,c_1=2. -/
def pell : Nat → Nat × Nat
  | 0 => (1,2)
  | n+1 => let (s,c) := pell n; (s+c,c+2*s+1)
def threshold (j : Nat) : Nat := (pell j).1
def gap (j : Nat) : Nat := (pell j).2

theorem threshold_next (j : Nat) : threshold (j+1) = threshold j + gap j := by
  simp [threshold,gap,pell]
theorem gap_next (j : Nat) : gap (j+1) = gap j + 2*threshold j + 1 := by
  simp [threshold,gap,pell]
theorem gap_ge (j : Nat) : j+2 ≤ gap j := by
  induction j with
  | zero => decide
  | succ j ih => rw [gap_next]; omega
theorem threshold_ge (j : Nat) : j+1 ≤ threshold j := by
  induction j with
  | zero => decide
  | succ j ih => rw [threshold_next]; have h := gap_ge j; omega
theorem threshold_mono {i j : Nat} (h : i ≤ j) : threshold i ≤ threshold j := by
  induction j with
  | zero =>
    have he : i=0 := by omega
    subst i
    exact Nat.le_refl _
  | succ j ih =>
    by_cases hj : i ≤ j
    · have hp := ih hj
      rw [threshold_next]
      omega
    · have he : i=j+1 := by omega
      subst i
      exact Nat.le_refl _

def hit (k s : Nat) (x : Int) : Bool :=
  decide ((x-(k:Int)).natAbs ≤ s ∧ s < x.natAbs)
def negHit (k s : Nat) (x : Int) : Bool :=
  decide (x.natAbs ≤ s ∧ s < (x-(k:Int)).natAbs)

theorem abs_cases (x : Int) : (x.natAbs : Int) = x ∨ (x.natAbs : Int) = -x := by
  by_cases h : 0 ≤ x
  · exact Or.inl (Int.natAbs_of_nonneg h)
  · right
    have h' : 0 ≤ -x := by omega
    have h'' := Int.natAbs_of_nonneg h'
    rwa [Int.natAbs_neg] at h''

theorem hit_iff (k s : Nat) (x : Int) : hit k s x = true ↔
    (k:Int)-(s:Int) ≤ x ∧ (s:Int)+1 ≤ x ∧ x ≤ (k:Int)+(s:Int) := by
  unfold hit
  rw [decide_eq_true_eq]
  have hxa : (x.natAbs : Int) = x ∨ (x.natAbs : Int) = -x := abs_cases x
  have hya : ((x-(k:Int)).natAbs : Int) = x-(k:Int) ∨ ((x-(k:Int)).natAbs : Int) = -(x-(k:Int)) := abs_cases _
  rcases hxa with hxa | hxa <;> rcases hya with hya | hya <;> omega

theorem hit_pos (k s : Nat) (x : Int) (h : hit k s x = true) : 0 < x := by
  have hh := (hit_iff k s x).mp h
  omega

theorem repeat_interval (k s t : Nat) (hst : s ≤ t) (x : Int) :
    (hit k s x && hit k t x) = true ↔
    max ((k:Int)-(s:Int)) ((t:Int)+1) ≤ x ∧ x ≤ (k:Int)+(s:Int) := by
  rw [Bool.and_eq_true,hit_iff,hit_iff]
  omega

/-- Number of integers in the intersection of two consecutive hit intervals.
    Nat subtraction truncates at zero. -/
def overlap (k s t : Nat) : Nat :=
  ((k:Int)+(s:Int)-max ((k:Int)-(s:Int)) ((t:Int)+1)+1).toNat

theorem overlap_telescopes (k j : Nat) :
    overlap k (threshold j) (threshold (j+1)) = (k-gap j) - (k-gap (j+1)) := by
  unfold overlap
  rw [threshold_next,gap_next]
  omega

def repeatBudget (k : Nat) : Nat → Nat
  | 0 => 0
  | H+1 => repeatBudget k H + overlap k (threshold H) (threshold (H+1))

theorem repeatBudget_exact (k H : Nat) : repeatBudget k H = (k-2) - (k-gap H) := by
  induction H with
  | zero => simp [repeatBudget,gap,pell]
  | succ H ih =>
    rw [repeatBudget,ih,overlap_telescopes]
    have h := gap_ge H
    have hn := gap_next H
    omega

theorem repeatBudget_le (k H : Nat) : repeatBudget k H ≤ k-2 := by
  rw [repeatBudget_exact]
  omega

theorem repeatBudget_saturated (k H : Nat) (h : k ≤ gap H) : repeatBudget k H = k-2 := by
  rw [repeatBudget_exact]
  omega

/-- Cardinality bound on a list of distinct integers in a closed interval. -/
theorem interval_card (A : List Int) (lo hi : Int) (hd : A.Nodup)
    (h : ∀ x ∈ A, lo ≤ x ∧ x ≤ hi) : A.length ≤ (hi-lo+1).toNat := by
  let B := (List.range (hi-lo+1).toNat).map (fun (n : Nat) => lo+(n:Int))
  have hs : A ⊆ B := by
    intro x hx
    obtain ⟨hl,hu⟩ := h x hx
    apply List.mem_map.mpr
    refine ⟨(x-lo).toNat, List.mem_range.mpr (by omega), by omega⟩
  have hl := hd.length_le_of_subset hs
  simpa [B] using hl

theorem repeat_count_le (A : List Int) (hd : A.Nodup) (k s t : Nat) (hst : s ≤ t) :
    (A.filter (fun x => hit k s x && hit k t x)).length ≤ overlap k s t := by
  apply interval_card _ _ _ (hd.sublist List.filter_sublist)
  intro x hx
  exact (repeat_interval k s t hst x).mp (List.mem_filter.mp hx).2

#print axioms overlap_telescopes
#print axioms repeatBudget_exact
#print axioms repeat_count_le

def bit (b : Bool) : Nat := if b then 1 else 0

def positives (k : Nat) (x : Int) : Nat → Nat
  | 0 => 0
  | H+1 => positives k x H + bit (hit k (threshold H) x)

def repeats (k : Nat) (x : Int) : Nat → Nat
  | 0 => 0
  | H+1 => repeats k x H + bit (hit k (threshold H) x && hit k (threshold (H+1)) x)

theorem positives_zero_before (k H : Nat) (x : Int)
    (h : threshold H < (x-(k:Int)).natAbs) : positives k x (H+1) = 0 := by
  induction H with
  | zero =>
    have hz : hit k (threshold 0) x = false := by simp [hit]; omega
    simp [positives,hz,bit]
  | succ H ih =>
    have hmono := threshold_mono (i:=H) (j:=H+1) (by omega)
    have hz : hit k (threshold (H+1)) x = false := by simp [hit]; omega
    change positives k x (H+1) + bit (hit k (threshold (H+1)) x) = 0
    rw [ih (by omega),hz]
    rfl

/-- The positive hits of a label are consecutive in the increasing thresholds.
    Count one initial hit, then one per adjacent repeat. -/
theorem positive_count_le (k H : Nat) (x : Int) :
    positives k x (H+1) ≤ bit (decide (0 < x)) + repeats k x H := by
  induction H with
  | zero =>
    by_cases h : hit k (threshold 0) x = true
    · have hp := hit_pos k (threshold 0) x h
      simp [positives,repeats,h,bit,hp]
    · have hf : hit k (threshold 0) x = false := by cases e : hit k (threshold 0) x <;> simp_all
      simp [positives,repeats,hf,bit]
  | succ H ih =>
    change positives k x (H+1) + bit (hit k (threshold (H+1)) x) ≤
      bit (decide (0<x)) + (repeats k x H + bit (hit k (threshold H) x && hit k (threshold (H+1)) x))
    simp [bit] at ih
    cases hn : hit k (threshold (H+1)) x with
    | false => simp [bit]; omega
    | true =>
      cases hp : hit k (threshold H) x with
      | true => simp [bit]; omega
      | false =>
        have hnew : (x-(k:Int)).natAbs ≤ threshold (H+1) ∧ threshold (H+1) < x.natAbs := by simpa [hit] using hn
        have hold : ¬((x-(k:Int)).natAbs ≤ threshold H ∧ threshold H < x.natAbs) := by simpa [hit] using hp
        have hmono := threshold_mono (i:=H) (j:=H+1) (by omega)
        have hz : positives k x (H+1) = 0 := positives_zero_before k H x (by omega)
        have hsign := hit_pos k (threshold (H+1)) x hn
        simp [hz,bit,hsign]

def sumBy (A : List Int) (f : Int → Nat) : Nat := (A.map f).sum

theorem sumBy_add (A : List Int) (f g : Int → Nat) :
    sumBy A (fun x => f x + g x) = sumBy A f + sumBy A g := by
  induction A with
  | nil => rfl
  | cons a A ih => simp [sumBy] at ih ⊢; omega

theorem sumBy_le (A : List Int) (f g : Int → Nat) (h : ∀ x ∈ A, f x ≤ g x) :
    sumBy A f ≤ sumBy A g := by
  induction A with
  | nil => simp [sumBy]
  | cons a A ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp [sumBy] at ht ⊢
    omega

theorem sumBy_bit (A : List Int) (p : Int → Bool) :
    sumBy A (fun x => bit (p x)) = (A.filter p).length := by
  induction A with
  | nil => rfl
  | cons a A ih =>
    cases h : p a <;> simp [sumBy,bit,h] at ih ⊢ <;> omega

theorem sumBy_zero (A : List Int) : sumBy A (fun _ => 0) = 0 := by
  induction A with
  | nil => rfl
  | cons a A ih => simpa [sumBy] using ih

theorem repeats_sum_le (A : List Int) (hd : A.Nodup) (k H : Nat) :
    sumBy A (fun x => repeats k x H) ≤ repeatBudget k H := by
  induction H with
  | zero =>
    change sumBy A (fun _ => 0) ≤ 0
    simp [sumBy_zero]
  | succ H ih =>
    change sumBy A (fun x => repeats k x H + bit (hit k (threshold H) x && hit k (threshold (H+1)) x)) ≤
      repeatBudget k H + overlap k (threshold H) (threshold (H+1))
    rw [sumBy_add,sumBy_bit]
    have h := repeat_count_le A hd k (threshold H) (threshold (H+1)) (threshold_mono (by omega))
    omega

def negativeCount (A : List Int) : Nat := sumBy A (fun x => bit (decide (x < 0)))
def positiveCount (A : List Int) : Nat := sumBy A (fun x => bit (decide (0 < x)))

theorem sign_count (A : List Int) : positiveCount A + negativeCount A ≤ A.length := by
  induction A with
  | nil => decide
  | cons a A ih =>
    simp [positiveCount,negativeCount,sumBy,bit] at ih ⊢
    split <;> split <;> omega

theorem positives_sum_bound (A : List Int) (hd : A.Nodup) (k H : Nat) :
    sumBy A (fun x => positives k x H) + negativeCount A ≤ A.length + (k-2) := by
  cases H with
  | zero =>
    change sumBy A (fun _ => 0) + negativeCount A ≤ _
    rw [sumBy_zero]
    have h := sign_count A
    omega
  | succ H =>
    have h := sumBy_le A (fun x => positives k x (H+1)) (fun x => bit (decide (0<x)) + repeats k x H)
      (fun x _ => positive_count_le k H x)
    rw [sumBy_add] at h
    change sumBy A (fun x => positives k x (H+1)) ≤ positiveCount A + sumBy A (fun x => repeats k x H) at h
    have h1 := repeats_sum_le A hd k H
    have h2 := repeatBudget_le k H
    have h3 := sign_count A
    omega

#print axioms positive_count_le
#print axioms positives_sum_bound

/-- The nonzero-label base weight and the contribution of the first H
    cumulative Pell thresholds. -/
def base (x : Int) : Nat := if x=0 then 0 else 2

def stair (d : Nat) : Nat → Nat
  | 0 => 0
  | H+1 => stair d H + bit (decide (threshold H < d))

def weight (H : Nat) (x : Int) : Nat := base x + stair x.natAbs H

def negatives (k : Nat) (x : Int) : Nat → Nat
  | 0 => 0
  | H+1 => negatives k x H + bit (negHit k (threshold H) x)

theorem bit_balance (k s : Nat) (x : Int) :
    bit (decide (s < x.natAbs)) + bit (negHit k s x) =
    bit (decide (s < (x-(k:Int)).natAbs)) + bit (hit k s x) := by
  by_cases h : s < x.natAbs <;> by_cases g : s < (x-(k:Int)).natAbs
  · have hh : ¬ x.natAbs ≤ s := by omega
    have gg : ¬ (x-(k:Int)).natAbs ≤ s := by omega
    simp [hit,negHit,bit,h,g,hh,gg]
  · have hh : ¬ x.natAbs ≤ s := by omega
    have gg : (x-(k:Int)).natAbs ≤ s := by omega
    simp [hit,negHit,bit,h,g,hh,gg]
  · have hh : x.natAbs ≤ s := by omega
    have gg : ¬ (x-(k:Int)).natAbs ≤ s := by omega
    simp [hit,negHit,bit,h,g,hh,gg]
  · have hh : x.natAbs ≤ s := by omega
    have gg : (x-(k:Int)).natAbs ≤ s := by omega
    simp [hit,negHit,bit,h,g,hh,gg]

theorem stair_balance (k H : Nat) (x : Int) :
    stair x.natAbs H + negatives k x H = stair (x-(k:Int)).natAbs H + positives k x H := by
  induction H with
  | zero => rfl
  | succ H ih =>
    change (stair x.natAbs H + bit (decide (threshold H < x.natAbs))) +
      (negatives k x H + bit (negHit k (threshold H) x)) =
      (stair (x-(k:Int)).natAbs H + bit (decide (threshold H < (x-(k:Int)).natAbs))) +
      (positives k x H + bit (hit k (threshold H) x))
    have hb := bit_balance k (threshold H) x
    omega

theorem base_bound (k : Nat) (x : Int) :
    base x ≤ base (x-(k:Int)) + 2*bit (decide (x=(k:Int))) := by
  by_cases h : x=(k:Int)
  · simp [base,bit,h]
    split <;> omega
  · have hs : x-(k:Int) ≠ 0 := by omega
    simp [base,bit,h,hs]
    split <;> omega

theorem weight_balance_le (k H : Nat) (x : Int) :
    weight H x + negatives k x H ≤
    weight H (x-(k:Int)) + positives k x H + 2*bit (decide (x=(k:Int))) := by
  have hb := base_bound k x
  have hs := stair_balance k H x
  unfold weight
  omega

theorem sumBy_scale_two (A : List Int) (f : Int → Nat) :
    sumBy A (fun x => 2*f x) = 2*sumBy A f := by
  induction A with
  | nil => rfl
  | cons a A ih => simp [sumBy] at ih ⊢; omega

theorem root_count_le (A : List Int) (hd : A.Nodup) (k : Nat) :
    sumBy A (fun x => bit (decide (x=(k:Int)))) ≤ 1 := by
  rw [sumBy_bit]
  have h := interval_card (A.filter (fun x => decide (x=(k:Int)))) (k:Int) (k:Int)
    (hd.sublist List.filter_sublist) (by
      intro x hx
      have hx' := (List.mem_filter.mp hx).2
      simp at hx'
      omega)
  simpa using h

theorem sum_weight_balance (A : List Int) (hd : A.Nodup) (k H : Nat) :
    sumBy A (weight H) + sumBy A (fun x => negatives k x H) ≤
    sumBy A (fun x => weight H (x-(k:Int))) + sumBy A (fun x => positives k x H) + 2 := by
  have h := sumBy_le A (fun x => weight H x + negatives k x H)
    (fun x => weight H (x-(k:Int)) + positives k x H + 2*bit (decide (x=(k:Int))))
    (fun x _ => weight_balance_le k H x)
  simp only [sumBy_add,sumBy_scale_two] at h
  have hroot := root_count_le A hd k
  omega

theorem positives_zero_nonpositive (k H : Nat) (x : Int) (hx : x ≤ 0) :
    positives k x H = 0 := by
  induction H with
  | zero => rfl
  | succ H ih =>
    have hn : hit k (threshold H) x = false := by
      cases h : hit k (threshold H) x
      · rfl
      · have hp := hit_pos k (threshold H) x h
        omega
    change positives k x H + bit (hit k (threshold H) x) = 0
    rw [ih,hn]
    rfl

/-- Additional charge of a cup whose original label lies beyond the
    destination, opposite the source. -/
def negativeCharge (k H : Nat) (x : Int) : Nat :=
  if x < 0 then weight H (x-(k:Int))-weight H x else 0

theorem charge_le (k H : Nat) (x : Int) : negativeCharge k H x ≤ negatives k x H := by
  unfold negativeCharge
  split
  · rename_i hx
    have hp := positives_zero_nonpositive k H x (by omega)
    have hs := stair_balance k H x
    have hb : base x = base (x-(k:Int)) := by
      have hn : x ≠ 0 := by omega
      have hn' : x-(k:Int) ≠ 0 := by omega
      simp [base,hn,hn']
    unfold weight
    omega
  · omega

/-- Strengthened local defect bound for EVERY list of distinct original
    positions, not just interval supports. Source k, destination 0. The
    truncated potential is sufficient; the full one follows by saturation.
    No finite enumeration or bounded k assumption. -/
theorem local_defect_truncated (A : List Int) (hd : A.Nodup) (k H : Nat)
    (hk : 2 ≤ k) (hsize : A.length = k) :
    sumBy A (weight H) + negativeCount A + sumBy A (negativeCharge k H) ≤
      2*k + sumBy A (fun x => weight H (x-(k:Int))) := by
  have hp := positives_sum_bound A hd k H
  have hb := sum_weight_balance A hd k H
  have hn := sumBy_le A (negativeCharge k H) (fun x => negatives k x H) (fun x _ => charge_le k H x)
  omega

#print axioms stair_balance
#print axioms local_defect_truncated

/-- The state recurrence above agrees with the original Pell recurrence. -/
def pellC : Nat → Nat
  | 0 => 1
  | j+1 => gap j

def cumulative : Nat → Nat
  | 0 => pellC 0
  | j+1 => cumulative j + pellC (j+1)

theorem pellC_rec (j : Nat) : pellC (j+2) = 2*pellC (j+1) + pellC j := by
  cases j with
  | zero => decide
  | succ j =>
    change gap (j+1+1) = 2*gap (j+1) + gap j
    have g1 := gap_next j
    have g2 := gap_next (j+1)
    have s := threshold_next j
    omega

theorem cumulative_eq (j : Nat) : cumulative j = threshold j := by
  induction j with
  | zero => decide
  | succ j ih =>
    change cumulative j + gap j = threshold (j+1)
    rw [ih,threshold_next]

/-- Once a threshold reaches d, all higher terms vanish. -/
theorem stair_stable_threshold (d H J : Nat) (hd : d ≤ threshold H) (hJ : H ≤ J) :
    stair d J = stair d H := by
  induction J with
  | zero =>
    have h : H=0 := by omega
    subst H
    rfl
  | succ J ih =>
    by_cases h : H ≤ J
    · have hmono := threshold_mono h
      have he : ¬threshold J < d := by omega
      change stair d J + bit (decide (threshold J < d)) = stair d H
      rw [ih h]
      simp [bit,he]
    · have h' : H=J+1 := by omega
      subst H
      rfl

theorem stair_stable (d H J : Nat) (hd : d ≤ H) (hJ : H ≤ J) : stair d J = stair d H := by
  have h := threshold_ge H
  exact stair_stable_threshold d H J (by omega) hJ

theorem stair_full_level (d h : Nat) (hl : ∀ j < h, threshold j < d) : stair d h = h := by
  induction h with
  | zero => rfl
  | succ h ih =>
    have hh := hl h (by omega)
    have ht := ih (fun j hj => hl j (by omega))
    change stair d h + bit (decide (threshold h < d)) = h+1
    simp [ht,hh,bit]

/-- The full infinite staircase is defined with finite cutoff |x|, because
    all omitted summands vanish (threshold j ≥ j+1). -/
def fullWeight (x : Int) : Nat := weight x.natAbs x

theorem fullWeight_eq (x : Int) (H : Nat) (h : x.natAbs ≤ H) : fullWeight x = weight H x := by
  unfold fullWeight weight
  rw [stair_stable x.natAbs x.natAbs H (by omega) h]

theorem fullWeight_level (x : Int) (h : Nat) (hx : x ≠ 0)
    (hu : x.natAbs ≤ threshold h)
    (hl : h=0 ∨ threshold (h-1) < x.natAbs) : fullWeight x = 2+h := by
  have ha : h ≤ x.natAbs := by
    rcases hl with hh | hh
    · omega
    · have hg := threshold_ge (h-1)
      omega
  have hb : ∀ j < h, threshold j < x.natAbs := by
    intro j hj
    rcases hl with hh | hh
    · omega
    · have hm := threshold_mono (i:=j) (j:=h-1) (by omega)
      omega
  unfold fullWeight weight base
  rw [ite_eq_right hx,stair_stable_threshold x.natAbs h x.natAbs hu ha,stair_full_level _ _ hb]

theorem sumBy_congr (A : List Int) (f g : Int → Nat) (h : ∀ x ∈ A, f x = g x) :
    sumBy A f = sumBy A g := by
  have h1 := sumBy_le A f g (fun x hx => Nat.le_of_eq (h x hx))
  have h2 := sumBy_le A g f (fun x hx => Nat.le_of_eq (h x hx).symm)
  omega

theorem member_le_sumBy (A : List Int) (f : Int → Nat) (x : Int) (hx : x ∈ A) : f x ≤ sumBy A f := by
  induction A with
  | nil => simp at hx
  | cons a A ih =>
    rw [List.mem_cons] at hx
    rcases hx with h | h
    · subst x
      simp [sumBy]
    · have hh := ih h
      simp [sumBy] at hh ⊢
      omega

def fullCharge (k : Nat) (x : Int) : Nat :=
  if x < 0 then fullWeight (x-(k:Int))-fullWeight x else 0

/-- Original full staircase, arbitrary k≥2, arbitrary distinct signed
    positions. The conclusion is exactly equation (1) of the manuscript,
    after moving the old potential to the right of the inequality. -/
theorem local_defect_full (A : List Int) (hd : A.Nodup) (k : Nat)
    (hk : 2 ≤ k) (hsize : A.length = k) :
    sumBy A fullWeight + negativeCount A + sumBy A (fullCharge k) ≤
      2*k + sumBy A (fun x => fullWeight (x-(k:Int))) := by
  let H := sumBy A (fun x => x.natAbs + (x-(k:Int)).natAbs)
  have hb : ∀ x ∈ A, x.natAbs ≤ H ∧ (x-(k:Int)).natAbs ≤ H := by
    intro x hx
    have hh := member_le_sumBy A (fun x => x.natAbs + (x-(k:Int)).natAbs) x hx
    change x.natAbs + (x-(k:Int)).natAbs ≤ H at hh
    omega
  have h1 := sumBy_congr A fullWeight (weight H) (fun x hx => fullWeight_eq x H (hb x hx).1)
  have h2 := sumBy_congr A (fun x => fullWeight (x-(k:Int))) (fun x => weight H (x-(k:Int)))
      (fun x hx => fullWeight_eq _ H (hb x hx).2)
  have h3 := sumBy_congr A (fullCharge k) (negativeCharge k H) (by
    intro x hx
    unfold fullCharge negativeCharge
    rw [fullWeight_eq x H (hb x hx).1,fullWeight_eq _ H (hb x hx).2])
  rw [h1,h2,h3]
  exact local_defect_truncated A hd k H hk hsize

/-- Includes the singleton move. The hypothesis on the source's original
    label is satisfied by every legal pile because emptied vertices cannot
    be reoccupied. -/
theorem legal_pile_local_defect (A : List Int) (hd : A.Nodup) (k : Nat)
    (hk : 0 < k) (hsize : A.length = k) (hsource : (k:Int) ∈ A) :
    sumBy A fullWeight + negativeCount A + sumBy A (fullCharge k) ≤
      2*k + sumBy A (fun x => fullWeight (x-(k:Int))) := by
  by_cases h : 2 ≤ k
  · exact local_defect_full A hd k h hsize
  · have hk' : k=1 := by omega
    rw [hk'] at hsize hsource ⊢
    cases A with
    | nil => simp at hsize
    | cons a A =>
      have ht : A=[] := by simpa using hsize
      subst A
      have ha : (1:Int)=a := by simpa using hsource
      subst a
      decide

#print axioms pellC_rec
#print axioms cumulative_eq
#print axioms fullWeight_level
#print axioms local_defect_full
#print axioms legal_pile_local_defect
end CupPell32
