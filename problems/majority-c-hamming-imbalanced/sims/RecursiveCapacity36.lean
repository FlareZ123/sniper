import Std

namespace RecursiveCapacity36

-- A long-axis fibre is represented by a duplicate-free list of symbols.
def overlap (xs ys : List Nat) : Nat := (xs.filter fun x => ys.contains x).length

theorem overlap_le_left (xs ys : List Nat) : overlap xs ys <= xs.length := by
  exact List.length_filter_le _ _

theorem overlap_le_right (xs ys : List Nat) (hx : xs.Nodup) :
    overlap xs ys <= ys.length := by
  have hn : (xs.filter fun x => ys.contains x).Nodup :=
    List.Nodup.sublist List.filter_sublist hx
  apply List.Nodup.length_le_of_subset hn
  intro x h
  exact List.contains_iff_mem.mp ((List.mem_filter.mp h).2)

theorem range_overlap (a b : Nat) : overlap (List.range a) (List.range b) = min a b := by
  unfold overlap
  let l := (List.range a).filter (fun x => (List.range b).contains x)
  let t := List.range (min a b)
  have heq : ∀ x, x ∈ l ↔ x ∈ t := by
    intro x
    simp [l, t, List.mem_filter, List.mem_range, Nat.lt_min]
  have hn : l.Nodup := List.Nodup.sublist List.filter_sublist List.nodup_range
  have ht : t.Nodup := List.nodup_range
  have h1 := List.Nodup.length_le_of_subset hn (l₂ := t) (fun x h => (heq x).mp h)
  have h2 := List.Nodup.length_le_of_subset ht (l₂ := l) (fun x h => (heq x).mpr h)
  have he : l.length=t.length := Nat.le_antisymm h1 h2
  simpa [l,t] using he

-- Compression does not decrease cross-fibre edges.
theorem compress_overlap (xs ys : List Nat) (hx : xs.Nodup) :
    overlap xs ys <= overlap (List.range xs.length) (List.range ys.length) := by
  rw [range_overlap]
  exact Nat.le_min.mpr ⟨overlap_le_left xs ys, overlap_le_right xs ys hx⟩

-- Weighted edge chord / saturated-factor comparisons, with explicit integral
-- numerators. The analytic Jensen interpolation and Lindsey are prose inputs.
theorem transfer_product (q n v : Int) (hv : 0 <= v) (hq : q+v <= n) :
    q*n <= (q+v)*(n-v) := by
  have hh : 0 <= v*(n-q-v) := Int.mul_nonneg hv (by omega)
  grind

theorem chord_product (q H : Int) (hq : 2 <= q) (hH : q <= H-1) :
    2*(H-1) <= q*(H-q+1) := by
  have hh : 0 <= (q-2)*(H-1-q) := Int.mul_nonneg (by omega) (by omega)
  grind

-- If the entire slice family is loss-free at its leaves, there is no
-- reduced-low incidence. This is the exact numerical implication.
theorem no_low (h r d w : Nat) (hw : h <= w+d) (cap : w <= r) :
    h <= r+d := by omega

theorem grouped_budget (M k b s cnt W : Nat)
    (hs : s<k) (hM : M=k*b+s) (hW : k*cnt+W<=M) :
    cnt<=b ∧ W<=s+k*(b-cnt) := by
  have hlocal : cnt<=b := by
    by_cases hn : cnt<=b
    · exact hn
    have hl : b+1<=cnt := by omega
    have hm := Nat.mul_le_mul_left k hl
    rw [Nat.mul_add, Nat.mul_one] at hm
    omega
  refine ⟨hlocal, ?_⟩
  have he : k*b = k*cnt+k*(b-cnt) := by
    rw [← Nat.mul_add]
    congr 1
    omega
  omega

-- Common-denominator rational weights have exactly the same integer deficit
-- bound. Here W is the numerator and Q the denominator.
theorem scaled_grouped_budget (Q M k b s cnt W : Nat)
    (hQ : Q>0) (hs : s<k) (hM : M=k*b+s)
    (hW : Q*k*cnt+W<=Q*M) :
    cnt<=b ∧ W<=Q*s+Q*k*(b-cnt) := by
  have hlt : Q*s<Q*k := Nat.mul_lt_mul_of_pos_left hs hQ
  have hh : Q*M=(Q*k)*b+Q*s := by rw [hM,Nat.mul_add,Nat.mul_assoc]
  exact grouped_budget (Q*M) (Q*k) b (Q*s) cnt W hlt hh hW

-- The paid-slice comparison used in the extended weighted model; the
-- denominator is positive in the manuscript. This covers all integer sizes.
theorem paid_compare (h r k d : Int)
    (hk : k>=3) (hh : h>=2*k-1) (hr : r<=h-k+1)
    (hd : d>=1) (hd' : d<=k-2) :
    2*(k-1)*(h-d)>=(k-d)*(h+r) := by
  have h1 : 0<=(k-d)*(h-k+1-r) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0<=2*(d-1)*(h-2*k+1) := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have h3 : 0<=(k+1)*(d-1) := Int.mul_nonneg (by omega) (by omega)
  have h4 : 0<=(k-1)*(k-3) := Int.mul_nonneg (by omega) (by omega)
  grind

-- The zero-loss first step forces every nonempty reduced fibre to be high;
-- this is valid even when normalized sizes are rational with denominator Q.
theorem no_low_scaled (Q h r d w : Nat) (hQ : Q>0)
    (hw : Q*h<=w+Q*d) (cap : w<=Q*r) : h<=r+d := by
  have hh : Q*h<=Q*(r+d) := by rw [Nat.mul_add]; omega
  by_cases hn : h<=r+d
  · exact hn
  · have hc : Q*(r+d)<Q*h := Nat.mul_lt_mul_of_pos_left (by omega) hQ
    omega

-- Three stages are enough to leave residual at most five when h<=23.
theorem cutoff23 (h k j : Nat) (hh : h<=23) (hk : 2*k<=h)
    (hj : 2*j<=k) : k<=11 ∧ j<=5 := by omega

-- Greedy selection: return true precisely when the final partial clique,
-- if any, has size at most two. Exhaustion without reaching target is false.
def feasibleSmall : Nat → List Nat → Bool
  | 0, _ => true
  | _, [] => false
  | d, a::as => if d=0 then true else if d<a-1 then d<=1 else feasibleSmall (d-(a-1)) as

-- Every remaining axis is binary.
theorem binary_finish (d : Nat) (as : List Nat)
    (hb : ∀ a ∈ as, a=2) (hd : d<=as.length) : feasibleSmall d as=true := by
  induction as generalizing d with
  | nil => simp at hd; subst d; rfl
  | cons a as ih =>
    have ha := hb a (by simp)
    subst a
    have ht : ∀ a ∈ as, a=2 := fun a hm => hb a (by simp [hm])
    cases d with
    | zero => rfl
    | succ d =>
      have hd' : d<=as.length := by simp at hd; omega
      simpa [feasibleSmall] using ih d ht hd'

-- If remaining degree is zero or one, the final partial is an edge.
theorem at_most_one (d : Nat) (as : List Nat) (hd : d<=1)
    (ha : ∀ a ∈ as, 2<=a) (hf : d <= (as.map (fun a => a-1)).sum) :
    feasibleSmall d as=true := by
  cases d with
  | zero => cases as <;> rfl
  | succ d =>
    have hzero : d=0 := by omega
    subst d
    cases as with
    | nil => simp at hf
    | cons a as =>
      have h := ha a (by simp)
      by_cases hh : 1<a-1
      · simp [feasibleSmall, hh]
      · have he : 1-(a-1)=0 := by omega
        simp [feasibleSmall, hh, he]

theorem binary_sum (as : List Nat) (h : ∀ a ∈ as, a=2) :
    (as.map (fun a => a-1)).sum=as.length := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    have ha := h a (by simp)
    subst a
    have ht : ∀ b ∈ as, b=2 := fun b hb => h b (by simp [hb])
    simp [ih ht, Nat.add_comm]

-- A residual threshold h<=5 uses only full factors and at most an edge.
-- The order hypothesis is stated as descending-tail maxima, not inferred
-- from examples. Target D=h-1 and every axis order <=D.
theorem small_finish (d : Nat) (as : List Nat) (hd : d<=4)
    (hord : ∀ a ∈ as, 2<=a ∧ a<=d)
    (hs : as.Pairwise (· >= ·))
    (hf : d <= (as.map (fun a => a-1)).sum) : feasibleSmall d as=true := by
  cases as with
  | nil => simp at hf; subst d; rfl
  | cons a as =>
    have ha := hord a (by simp)
    have ht : ∀ b ∈ as, 2<=b ∧ b<=a := by
      intro b hb
      exact ⟨(hord b (by simp [hb])).1, (List.pairwise_cons.mp hs).1 b hb⟩
    have hc : ¬ d<a-1 := by omega
    have hp : d≠0 := by omega
    simp only [feasibleSmall, hp, ite_false, hc]
    have hf' : d-(a-1) <= (as.map (fun a => a-1)).sum := by
      simp at hf
      omega
    by_cases htwo : a=2
    · apply binary_finish
      · intro b hb; have hh := ht b hb; omega
      · have hb : ∀ b ∈ as, b=2 := by
          intro b hb
          have hh := ht b hb
          omega
        rw [binary_sum as hb] at hf'
        exact hf'
    · by_cases hr : d-(a-1)<=1
      · exact at_most_one _ _ hr (fun b hb => (ht b hb).1) hf'
      · have ha3 : a=3 := by omega
        have hd4 : d=4 := by omega
        subst a; subst d
        cases as with
        | nil => simp at hf'
        | cons b bs =>
          have hb := ht b (by simp)
          have hbt : ∀ c ∈ bs, 2<=c := fun c hm => (ht c (by simp [hm])).1
          have hbf : 2-(b-1) <= (bs.map (fun a => a-1)).sum := by
            simp at hf'
            omega
          have hnc : ¬ 2 < b-1 := by omega
          simp only [feasibleSmall, Nat.reduceSub, Nat.reduceEqDiff, ite_false, hnc]
          exact at_most_one _ _ (by omega) hbt hbf

#print axioms overlap_le_left
#print axioms overlap_le_right
#print axioms range_overlap
#print axioms compress_overlap
#print axioms transfer_product
#print axioms chord_product
#print axioms no_low
#print axioms grouped_budget
#print axioms scaled_grouped_budget
#print axioms paid_compare
#print axioms no_low_scaled
#print axioms cutoff23
#print axioms small_finish
end RecursiveCapacity36
