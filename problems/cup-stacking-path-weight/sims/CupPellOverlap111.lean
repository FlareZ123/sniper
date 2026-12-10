import Std

namespace CupPellOverlap111

-- Pell counts and cumulative thresholds. The recursive threshold c and S
-- uses (c_0,c_1)=(1,2), S_0=1.
def c : Nat → Nat
  | 0 => 1
  | 1 => 2
  | n+2 => 2*c (n+1) + c n

def S : Nat → Nat
  | 0 => 1
  | n+1 => S n + c (n+1)

theorem c_pos (n : Nat) : 0 < c n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    match n with
    | 0 => decide
    | 1 => decide
    | k+2 =>
      rw [c]
      have h := ih (k+1) (by omega)
      omega

theorem c_succ_gt (n : Nat) : c n < c (n+1) := by
  cases n with
  | zero => decide
  | succ n =>
    change c (n+1) < c (n+2)
    have he : c (n+2) = 2*c (n+1)+c n := rfl
    have h := c_pos (n+1)
    omega

theorem S_succ_gt (n : Nat) : S n < S (n+1) := by
  rw [S]
  have h := c_pos (n+1)
  omega

theorem c_gap (n : Nat) : c (n+2) - c (n+1) = 2*S n + 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    change c (n+3) - c (n+2) = 2*S (n+1)+1
    have hc : c (n+3) = 2*c (n+2) + c (n+1) := rfl
    have hc' : c (n+2) = 2*c (n+1) + c n := by rw [c]
    have hs : S (n+1) = S n + c (n+1) := rfl
    omega

theorem c_le_threshold (n : Nat) : c (n+1) ≤ 2*S n + 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    change c (n+2) ≤ 2*S (n+1)+1
    have hc : c (n+2) = 2*c (n+1) + c n := rfl
    have hs : S (n+1) = S n + c (n+1) := rfl
    have hcn : c n ≤ 2*S n+1 := by
      cases n with
      | zero => decide
      | succ n => rw [S]; omega
    omega

theorem c_late (n : Nat) : 2*S n+1 < c (n+2) := by
  have h := c_gap n
  have hp := c_pos (n+1)
  omega

-- Positive contribution interval at a threshold s for a move from k to 0.
-- For k>=2 the endpoints are nonnegative and integer; length is inclusive.
def lo (k s : Nat) : Nat := max (k-s) (s+1)
def hi (k s : Nat) : Nat := k+s

def overlap (k s t : Nat) : Nat :=
  min (hi k s) (hi k t) + 1 - max (lo k s) (lo k t)

theorem overlap_small (k s t : Nat) (hst : s≤t) (ht : 2*t+1 < k) :
    overlap k s t = 2*s+1 := by
  unfold overlap lo hi
  omega

theorem overlap_transition (k s t : Nat) (hst : s≤t)
    (hs : 2*s+1 < k) (ht : k≤2*t+1) :
    overlap k s t = min (2*s+1) (k-(t-s)) := by
  unfold overlap lo hi
  omega

theorem overlap_large (k s t : Nat) (hst : s≤t) (hs : k≤2*s+1) :
    overlap k s t = k-(t-s) := by
  unfold overlap lo hi
  omega

theorem overlap_pair_transition (k r : Nat)
    (hs : 2*S r+1 < k) (ht : k≤2*S (r+1)+1) :
    overlap k (S r) (S (r+1)) + overlap k (S (r+1)) (S (r+2))
      = k-c (r+1) := by
  have hs1 := S_succ_gt r
  have hs2 : S (r+1) < S (r+2) := S_succ_gt (r+1)
  rw [overlap_transition k (S r) (S (r+1)) (by omega) hs ht,
      overlap_large k (S (r+1)) (S (r+2)) (by omega) ht]
  have h1 : S (r+1) = S r + c (r+1) := rfl
  have h2 : S (r+2) = S (r+1) + c (r+2) := rfl
  have h3 := c_gap r
  have h4 := c_le_threshold r
  omega

theorem late_overlap_zero (k r : Nat) (hk : k≤2*S r+1) :
    overlap k (S (r+1)) (S (r+2)) = 0 := by
  have h1 := S_succ_gt r
  have h2 : S (r+1) < S (r+2) := S_succ_gt (r+1)
  rw [overlap_large k (S (r+1)) (S (r+2)) (by omega) (by omega)]
  have hs : S (r+2) = S (r+1) + c (r+2) := rfl
  have hc := c_late r
  omega

-- Nested-nestedSum overlap sum.
def nestedSum (n : Nat) : Nat := ((List.range n).map (fun j => 2*S j+1)).sum

theorem nestedSum_eq (n : Nat) : nestedSum n = c (n+1)-2 := by
  induction n with
  | zero => decide
  | succ n ih =>
    unfold nestedSum at ih ⊢
    rw [List.range_succ, List.map_append, List.sum_append]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero]
    change ((List.range n).map (fun j => 2*S j+1)).sum + (2*S n+1) = c (n+2)-2
    have h := c_gap n
    have hp : 2≤c (n+1) := by
      cases n with
      | zero => decide
      | succ n =>
        have hc : c (n+1) < c (n+2) := c_succ_gt (n+1)
        have hp := c_pos (n+1)
        change 2 ≤ c (n+2)
        omega
    omega

theorem overlap_total_transition (k r : Nat)
    (hs : 2*S r+1 < k) (ht : k≤2*S (r+1)+1) :
    nestedSum r + overlap k (S r) (S (r+1)) + overlap k (S (r+1)) (S (r+2)) = k-2 := by
  have h := overlap_pair_transition k r hs ht
  have hc := c_le_threshold r
  have hp : 2≤c (r+1) := by
    cases r with
    | zero => decide
    | succ r =>
      have hc : c (r+1) < c (r+2) := c_succ_gt (r+1)
      have hp := c_pos (r+1)
      change 2 ≤ c (r+2)
      omega
  rw [nestedSum_eq]
  omega

theorem overlap_total_first (k : Nat) (hk : 2≤k) (hk' : k≤3) :
    overlap k (S 0) (S 1) = k-2 := by
  have : S 0 = 1 := rfl
  have : S 1 = 3 := rfl
  unfold overlap lo hi
  omega

#print axioms c_pos
#print axioms c_gap
#print axioms c_le_threshold
#print axioms overlap_small
#print axioms overlap_transition
#print axioms overlap_large
#print axioms overlap_total_transition
#print axioms late_overlap_zero
#print axioms overlap_total_first

-- Monotonicity and coverage of the thresholds.
theorem S_mono {a b : Nat} (h : a ≤ b) : S a ≤ S b := by
  induction b with
  | zero =>
    have he : a=0 := by omega
    rw [he]
    exact Nat.le_refl _
  | succ b ih =>
    by_cases hab : a≤b
    · have h1 := ih hab
      have h2 := S_succ_gt b
      omega
    · have : a=b+1 := by omega
      subst a
      exact Nat.le_refl _

theorem S_ge (n : Nat) : n+1 ≤ S n := by
  induction n with
  | zero => decide
  | succ n ih =>
    have h := S_succ_gt n
    omega

-- A threshold contributes positively to a source k, destination zero move
-- precisely on the indicated interval. Membership is consecutive in s.
def inI (k s x : Nat) : Prop := lo k s ≤ x ∧ x ≤ hi k s
instance (k s x : Nat) : Decidable (inI k s x) := inferInstanceAs (Decidable (_ ∧ _))

theorem inI_middle (k a b d x : Nat) (hab : a≤b) (hbd : b≤d)
    (ha : inI k a x) (hd : inI k d x) : inI k b x := by
  unfold inI lo hi at *
  omega

def ind (p : Prop) [Decidable p] : Nat := if p then 1 else 0

def mult (k : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, x => mult k n x + ind (inI k (S n) x)

theorem mult_pos (k n x : Nat) : 0 < mult k n x ↔ ∃ j, j<n ∧ inI k (S j) x := by
  induction n with
  | zero => simp [mult]
  | succ n ih =>
    change 0 < mult k n x + ind (inI k (S n) x) ↔ ∃ j, j<n+1 ∧ inI k (S j) x
    by_cases h : inI k (S n) x
    · simp [ind, h]
      exact ⟨n, by omega, h⟩
    · simp only [ind, if_neg h, Nat.add_zero, ih]
      constructor
      · rintro ⟨j,hj,hx⟩
        exact ⟨j,by omega,hx⟩
      · rintro ⟨j,hj,hx⟩
        by_cases hjn : j=n
        · subst j; contradiction
        · exact ⟨j,by omega,hx⟩

theorem mult_next_excess (k n x : Nat) :
    mult k (n+2) x - 1 = mult k (n+1) x - 1 +
      ind (inI k (S n) x ∧ inI k (S (n+1)) x) := by
  change mult k (n+1) x + ind (inI k (S (n+1)) x) - 1 = _
  by_cases hn : inI k (S (n+1)) x
  · by_cases hp : inI k (S n) x
    · have hm := (mult_pos k (n+1) x).mpr ⟨n,by omega,hp⟩
      simp only [ind, hn, hp, and_self, if_true]
      omega
    · have hm : mult k (n+1) x=0 := by
        by_cases he : mult k (n+1) x=0
        · exact he
        · exfalso
          have hpos : 0<mult k (n+1) x := by omega
          obtain ⟨j,hj,hjmem⟩ := (mult_pos k (n+1) x).mp hpos
          have hs1 := S_mono (show j≤n by omega)
          have hs2 := S_mono (show n≤n+1 by omega)
          exact hp (inI_middle k (S j) (S n) (S (n+1)) x hs1 hs2 hjmem hn)
      simp [ind, hn, hp, hm]
  · simp [ind, hn]

-- Elementary finite sums, including the exact integer interval count.
def rsum : Nat → (Nat → Nat) → Nat
  | 0, _ => 0
  | n+1, f => rsum n f + f n

theorem rsum_add (n : Nat) (f g : Nat → Nat) :
    rsum n (fun x => f x + g x) = rsum n f + rsum n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [rsum, ih]; omega

theorem rsum_congr (n : Nat) (f g : Nat → Nat) (h : ∀ x, x<n → f x=g x) :
    rsum n f = rsum n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change rsum n f + f n = rsum n g + g n
    rw [ih (fun x hx => h x (by omega)), h n (by omega)]

theorem rsum_zero (n : Nat) : rsum n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [rsum, ih]

theorem interval_count (M l h : Nat) :
    rsum M (fun x => ind (l≤x ∧ x≤h)) = min M (h+1) - min M l := by
  induction M with
  | zero => simp [rsum]
  | succ M ih =>
    change rsum M (fun x => ind (l≤x ∧ x≤h)) + ind (l≤M ∧ M≤h) =
      min (M+1) (h+1) - min (M+1) l
    rw [ih]
    unfold ind
    split <;> omega

theorem rsum_overlap (M k s t : Nat) (hM : k+s+1≤M) (hst : s≤t) :
    rsum M (fun x => ind (inI k s x ∧ inI k t x)) = overlap k s t := by
  have he : rsum M (fun x => ind (inI k s x ∧ inI k t x)) =
      rsum M (fun x => ind (max (lo k s) (lo k t) ≤ x ∧ x ≤ min (hi k s) (hi k t))) := by
    apply rsum_congr
    intro x _
    unfold ind inI
    split <;> split <;> omega
  rw [he, interval_count]
  unfold overlap hi
  omega

def excess (k n M : Nat) : Nat := rsum M (fun x => mult k n x - 1)
def overlapSum (k n : Nat) : Nat := rsum n (fun j => overlap k (S j) (S (j+1)))

theorem excess_eq_overlapSum (k n M : Nat) (hM : k+S n+1≤M) :
    excess k (n+1) M = overlapSum k n := by
  induction n with
  | zero =>
    unfold excess overlapSum
    change rsum M (fun x => mult k 1 x-1) = 0
    rw [← rsum_zero M]
    apply rsum_congr
    intro x _
    simp [mult, ind]
    split <;> omega
  | succ n ih =>
    change excess k (n+2) M = overlapSum k (n+1)
    have hs : S n < S (n+1) := S_succ_gt n
    have he : excess k (n+2) M = excess k (n+1) M +
        rsum M (fun x => ind (inI k (S n) x ∧ inI k (S (n+1)) x)) := by
      unfold excess
      rw [← rsum_add]
      apply rsum_congr
      intro x _
      exact mult_next_excess k n x
    rw [he, ih (by omega), rsum_overlap M k (S n) (S (n+1)) (by omega) (by omega)]
    rfl

theorem overlapSum_small (k r : Nat) (hs : 2*S r+1<k) : overlapSum k r = nestedSum r := by
  induction r with
  | zero => rfl
  | succ r ih =>
    have hsr := S_succ_gt r
    change overlapSum k r + overlap k (S r) (S (r+1)) = nestedSum (r+1)
    rw [ih (by omega), overlap_small k (S r) (S (r+1)) (by omega) hs]
    unfold nestedSum
    rw [List.range_succ, List.map_append, List.sum_append]
    simp

theorem overlapSum_exact (k n : Nat) (hk : 2≤k) (ht : k≤2*S n+1) :
    overlapSum k (n+1)=k-2 := by
  induction n with
  | zero =>
    simp only [overlapSum, rsum, Nat.zero_add]
    exact overlap_total_first k hk (by change k≤3 at ht; exact ht)
  | succ n ih =>
    change overlapSum k (n+2)=k-2
    by_cases h : k≤2*S n+1
    · change overlapSum k (n+1) + overlap k (S (n+1)) (S (n+2)) = k-2
      rw [ih h, late_overlap_zero k n h, Nat.add_zero]
    · change overlapSum k n + overlap k (S n) (S (n+1)) +
        overlap k (S (n+1)) (S (n+2)) = k-2
      rw [overlapSum_small k n (by omega)]
      exact overlap_total_transition k n (by omega) ht

-- Exact multiplicity excess over all positive label positions. No finite
-- bound on k; n is any sufficiently late threshold and M covers its end.
theorem exact_excess (k n M : Nat) (hk : 2≤k) (ht : k≤2*S n+1)
    (hM : k+S (n+1)+1≤M) : excess k (n+2) M=k-2 := by
  rw [excess_eq_overlapSum k (n+1) M hM, overlapSum_exact k n hk ht]

#print axioms inI_middle
#print axioms mult_next_excess
#print axioms rsum_overlap
#print axioms excess_eq_overlapSum
#print axioms overlapSum_exact
#print axioms exact_excess


-- Signed coordinates and the exact per-label contribution to a legal move.
def posTest (k s : Nat) (x : Int) : Prop :=
  (x-(k:Int)).natAbs ≤ s ∧ s < x.natAbs
instance (k s : Nat) (x : Int) : Decidable (posTest k s x) := inferInstanceAs (Decidable (_ ∧ _))
def negTest (k s : Nat) (x : Int) : Prop :=
  x.natAbs ≤ s ∧ s < (x-(k:Int)).natAbs
instance (k s : Nat) (x : Int) : Decidable (negTest k s x) := inferInstanceAs (Decidable (_ ∧ _))

theorem posTest_interval (k s : Nat) (x : Int) :
    posTest k s x ↔ 0≤x ∧ inI k s x.toNat := by
  unfold posTest inI lo hi
  by_cases hx : 0≤x
  · have h := Int.natAbs_of_nonneg hx
    have ht := Int.toNat_of_nonneg hx
    by_cases hdiff : 0≤x-(k:Int)
    · have h2 := Int.natAbs_of_nonneg hdiff
      omega
    · have h2 := Int.natAbs_of_nonneg (show 0≤ -(x-(k:Int)) by omega)
      rw [Int.natAbs_neg] at h2
      omega
  · have h := Int.natAbs_of_nonneg (show 0≤ -x by omega)
    rw [Int.natAbs_neg] at h
    have h2 := Int.natAbs_of_nonneg (show 0≤ -(x-(k:Int)) by omega)
    rw [Int.natAbs_neg] at h2
    omega

def positives (k : Nat) : Nat → Int → Nat
  | 0, _ => 0
  | n+1, x => positives k n x + ind (posTest k (S n) x)

def negatives (k : Nat) : Nat → Int → Nat
  | 0, _ => 0
  | n+1, x => negatives k n x + ind (negTest k (S n) x)

def above : Nat → Int → Nat
  | 0, _ => 0
  | n+1, x => above n x + ind (S n < x.natAbs)

def W (n : Nat) (x : Int) : Nat := 2*ind (x≠0) + above n x

theorem positives_eq (k n : Nat) (x : Int) :
    positives k n x = if 0≤x then mult k n x.toNat else 0 := by
  induction n with
  | zero => simp [positives,mult]
  | succ n ih =>
    simp only [positives, mult, ih]
    have hp := posTest_interval k (S n) x
    by_cases hx : 0≤x
    · simp [hx]
      have he : posTest k (S n) x ↔ inI k (S n) x.toNat :=
        ⟨fun h => (hp.mp h).2, fun h => hp.mpr ⟨hx,h⟩⟩
      simp only [ind, he]
    · simp [hx]
      have hnot : ¬posTest k (S n) x := fun h => hx (hp.mp h).1
      simp [ind,hnot]

theorem above_delta (k n : Nat) (x : Int) :
    (above n x : Int) - above n (x-(k:Int)) = (positives k n x : Int) - negatives k n x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [above, positives, negatives, Int.natCast_add]
    by_cases h1 : S n < x.natAbs
    · by_cases h2 : S n < (x-(k:Int)).natAbs
      · have hp : ¬ posTest k (S n) x := by unfold posTest; omega
        have hn : ¬ negTest k (S n) x := by unfold negTest; omega
        simp [ind,h1,h2,hp,hn]
        omega
      · have hp : posTest k (S n) x := by unfold posTest; omega
        have hn : ¬ negTest k (S n) x := by unfold negTest; omega
        simp [ind,h1,h2,hp,hn]
        omega
    · by_cases h2 : S n < (x-(k:Int)).natAbs
      · have hp : ¬ posTest k (S n) x := by unfold posTest; omega
        have hn : negTest k (S n) x := by unfold negTest; omega
        simp [ind,h1,h2,hp,hn]
        omega
      · have hp : ¬ posTest k (S n) x := by unfold posTest; omega
        have hn : ¬ negTest k (S n) x := by unfold negTest; omega
        simp [ind,h1,h2,hp,hn]
        omega

theorem single_delta (k n : Nat) (x : Int) (h0 : x≠0) :
    (W n x : Int) - W n (x-(k:Int)) =
      2*(ind (x=(k:Int)):Int) + positives k n x - negatives k n x := by
  unfold W
  have h := above_delta k n x
  by_cases hx : x=(k:Int)
  · subst x
    have hk0 : k≠0 := by omega
    simp [Int.sub_self] at h
    simp [ind,hk0]
    omega
  · have hx' : x-(k:Int)≠0 := by omega
    simp [ind, h0, hx, hx']
    omega

theorem wrong_side_delta (k n : Nat) (x : Int) (hx : x<0) :
    negatives k n x = W n (x-(k:Int))-W n x := by
  have h := single_delta k n x (by omega)
  have he := positives_eq k n x
  have hn : ¬0≤x := by omega
  have hne : x≠(k:Int) := by omega
  simp [hn,ind,hne] at he h
  omega

-- A nodup list permits charging its positive coordinates to a universe of
-- distinct natural positions, with no duplication of overlap excess.
theorem erase_sum (b : List Nat) (f : Nat→Nat) (x : Nat) (hx : x∈b) :
    (b.map f).sum = f x + ((b.erase x).map f).sum := by
  induction b with
  | nil => simp at hx
  | cons y ys ih =>
    by_cases he : x=y
    · subst y
      simp
    · have ht : x∈ys := by
        simp [List.mem_cons, he] at hx
        exact hx
      have hb : (y == x) = false := by simp [Ne.symm he]
      simp only [List.erase_cons, hb, Bool.false_eq_true, if_false, List.map_cons, List.sum_cons]
      rw [ih ht]
      omega

theorem charge_nodup (a : List Int) (b : List Nat) (f : Nat→Nat)
    (hd : a.Nodup) (h : ∀ x∈a, 0≤x → x.toNat∈b) :
    (a.map (fun x => if 0≤x then f x.toNat else 0)).sum ≤ (b.map f).sum := by
  induction a generalizing b with
  | nil => simp
  | cons x xs ih =>
    have hdn := List.nodup_cons.mp hd
    simp only [List.map_cons,List.sum_cons]
    by_cases hx : 0≤x
    · rw [if_pos hx]
      have hxb := h x (by simp) hx
      rw [erase_sum b f x.toNat hxb]
      have ht : ∀ y∈xs, 0≤y → y.toNat∈b.erase x.toNat := by
        intro y hy hyn
        have hne : y.toNat≠x.toNat := by
          intro he
          have hyx := Int.toNat_of_nonneg hyn
          have hxx := Int.toNat_of_nonneg hx
          have : y=x := by omega
          subst y
          exact hdn.1 hy
        exact (List.mem_erase_of_ne hne).mpr (h y (by simp [hy]) hyn)
      have hb := ih (b.erase x.toNat) hdn.2 ht
      omega
    · rw [if_neg hx]
      have hb := ih b hdn.2 (fun y hy hyn => h y (by simp [hy]) hyn)
      omega

theorem rsum_list (M : Nat) (f : Nat→Nat) :
    rsum M f = ((List.range M).map f).sum := by
  induction M with
  | zero => rfl
  | succ M ih =>
    rw [List.range_succ, List.map_append, List.sum_append]
    simp [rsum, ih]

theorem charge_excess (k n M : Nat) (a : List Int)
    (hd : a.Nodup) (hM : ∀ x∈a, 0≤x → x.toNat<M) :
    (a.map (fun x => positives k n x-1)).sum ≤ excess k n M := by
  have he : (a.map (fun x => positives k n x-1)).sum =
      (a.map (fun x => if 0≤x then mult k n x.toNat-1 else 0)).sum := by
    congr 1
    apply List.map_congr_left
    intro x _
    rw [positives_eq]
    split <;> simp_all
  rw [he]
  unfold excess
  rw [rsum_list]
  exact charge_nodup a (List.range M) (fun x => mult k n x-1) hd
    (fun x hx hp => List.mem_range.mpr (hM x hx hp))

def wrongCount (a : List Int) : Nat := (a.map (fun x => ind (x<0))).sum

def wrongCharge (k n : Nat) (a : List Int) : Nat :=
  (a.map (fun x => if x<0 then W n (x-(k:Int))-W n x else 0)).sum

theorem positives_bound (k n : Nat) (a : List Int) :
    (a.map (positives k n)).sum + wrongCount a ≤ a.length +
      (a.map (fun x => positives k n x-1)).sum := by
  induction a with
  | nil => simp [wrongCount]
  | cons x xs ih =>
    unfold wrongCount at *
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    have he := positives_eq k n x
    by_cases hx : x<0
    · have hh : ¬0≤x := by omega
      have hp0 : positives k n x=0 := by simpa [hh] using he
      have hi : ind (x<0)=1 := by simp [ind,hx]
      rw [hp0, hi]
      omega
    · have hi : ind (x<0)=0 := by simp [ind,hx]
      rw [hi]
      omega

theorem wrongCharge_le (k n : Nat) (a : List Int) :
    wrongCharge k n a ≤ (a.map (negatives k n)).sum := by
  induction a with
  | nil => simp [wrongCharge]
  | cons x xs ih =>
    unfold wrongCharge at *
    simp only [List.map_cons,List.sum_cons]
    by_cases hx : x<0
    · rw [if_pos hx, ←wrong_side_delta k n x hx]
      omega
    · rw [if_neg hx]
      omega

def delta (k n : Nat) (a : List Int) : Int :=
  (a.map (fun x => (W n x:Int)-W n (x-(k:Int)))).sum

theorem delta_sum (k n : Nat) (a : List Int) (h0 : 0∉a) :
    delta k n a = 2*((a.map (fun x => ind (x=(k:Int)))).sum :Int) +
      ((a.map (positives k n)).sum :Int) - ((a.map (negatives k n)).sum :Int) := by
  induction a with
  | nil => simp [delta]
  | cons x xs ih =>
    have hx : x≠0 := by
      intro he
      subst x
      exact h0 (by simp)
    have ht : 0∉xs := by
      intro hm
      exact h0 (by simp [hm])
    unfold delta at *
    simp only [List.map_cons,List.sum_cons,Int.natCast_add]
    have h := single_delta k n x hx
    have h' := ih ht
    omega

theorem count_single (a : List Int) (z : Int) (hd : a.Nodup) :
    (a.map (fun x => ind (x=z))).sum = ind (z∈a) := by
  induction a with
  | nil => simp [ind]
  | cons x xs ih =>
    have hn := List.nodup_cons.mp hd
    simp only [List.map_cons,List.sum_cons,ih hn.2]
    by_cases hx : x=z
    · subst z
      simp [ind,hn.1]
    · by_cases hm : z∈xs <;> simp [ind,hx,Ne.symm hx,hm]

-- Full local strengthened Pell potential bound for actual distinct cup
-- labels of a move, with a threshold cutoff sufficiently late to cover
-- the finite move. Negative labels are charged even if their potential
-- decrease is zero. This statement has no bound on move size or labels.
theorem local_defect (k n M : Nat) (a : List Int)
    (hk : 2≤k) (ht : k≤2*S n+1) (hM : k+S (n+1)+1≤M)
    (hd : a.Nodup) (hlen : a.length=k) (h0 : 0∉a) (hroot : (k:Int)∈a)
    (ha : ∀ x∈a, 0≤x → x.toNat<M) :
    2*(k:Int) - delta k (n+2) a ≥ (wrongCount a:Int) + wrongCharge k (n+2) a := by
  have he := exact_excess k n M hk ht hM
  have hb := charge_excess k (n+2) M a hd ha
  have hp := positives_bound k (n+2) a
  have hn := wrongCharge_le k (n+2) a
  have hsum := delta_sum k (n+2) a h0
  rw [count_single a (k:Int) hd] at hsum
  simp [ind,hroot] at hsum
  omega

#print axioms posTest_interval
#print axioms single_delta
#print axioms wrong_side_delta
#print axioms charge_nodup
#print axioms charge_excess
#print axioms local_defect


-- Eliminate the arbitrary truncation. S n >= n+1, so at most |x|
-- thresholds can contribute at x; larger finite cutoffs agree exactly.
theorem above_stable (x : Int) (n m : Nat) (hn : x.natAbs≤n) (hm : n≤m) :
    above m x = above n x := by
  induction m with
  | zero =>
    have he : n=0 := by omega
    rw [he]
  | succ m ih =>
    by_cases h : n≤m
    · have hS := S_ge m
      have hno : ¬S m < x.natAbs := by omega
      simp [above,ind,hno,ih h]
    · have he : n=m+1 := by omega
      rw [he]

def Wfull (x : Int) : Nat := W x.natAbs x

theorem Wfull_eq (x : Int) (n : Nat) (h : x.natAbs≤n) : W n x = Wfull x := by
  unfold Wfull W
  rw [above_stable x x.natAbs n (by omega) h]

theorem Wfull_neg (x : Int) : Wfull (-x)=Wfull x := by
  have he (n : Nat) : above n (-x)=above n x := by
    induction n with
    | zero => rfl
    | succ n ih => simp [above,Int.natAbs_neg,ih]
  unfold Wfull W
  rw [Int.natAbs_neg, he]
  simp [ind]

theorem abs_le_total (a : List Int) (x : Int) (hx : x∈a) :
    x.natAbs≤(a.map Int.natAbs).sum := by
  induction a with
  | nil => simp at hx
  | cons y ys ih =>
    simp only [List.map_cons,List.sum_cons]
    rcases List.mem_cons.mp hx with he|hm
    · subst y; omega
    · have h := ih hm; omega

def deltaFull (k : Nat) (a : List Int) : Int :=
  (a.map (fun x => (Wfull x:Int)-Wfull (x-(k:Int)))).sum

def wrongChargeFull (k : Nat) (a : List Int) : Nat :=
  (a.map (fun x => if x<0 then Wfull (x-(k:Int))-Wfull x else 0)).sum

theorem local_defect_full (k : Nat) (a : List Int)
    (hk : 1≤k) (hd : a.Nodup) (hlen : a.length=k) (h0 : 0∉a) (hroot : (k:Int)∈a) :
    2*(k:Int) - deltaFull k a ≥ (wrongCount a:Int) + wrongChargeFull k a := by
  by_cases hk1 : k=1
  · rw [hk1] at hlen hroot ⊢
    obtain ⟨x,hx⟩ := List.length_eq_one_iff.mp hlen
    subst a
    have hx1 : x=1 := (List.mem_singleton.mp hroot).symm
    subst x
    decide
  · let n := k+(a.map Int.natAbs).sum
    let M := k+S (n+1)+1+n
    have hn : k≤n := by dsimp [n]; omega
    have hS := S_ge n
    have hh := local_defect k n M a (by omega) (by omega) (by dsimp [M]; omega) hd hlen h0 hroot
      (by
        intro x hx hxn
        have hs := abs_le_total a x hx
        have ha := Int.natAbs_of_nonneg hxn
        have ht := Int.toNat_of_nonneg hxn
        dsimp [M,n] at *
        omega)
    have hs (x : Int) (hx : x∈a) : x.natAbs≤n+2 ∧ (x-(k:Int)).natAbs≤n+2 := by
      have ht := abs_le_total a x hx
      have hsub := Int.natAbs_sub_le x (k:Int)
      have hc : (k:Int).natAbs=k := rfl
      dsimp [n]
      omega
    have hdelta : delta k (n+2) a = deltaFull k a := by
      unfold delta deltaFull
      congr 1
      apply List.map_congr_left
      intro x hx
      rw [Wfull_eq x (n+2) (hs x hx).1, Wfull_eq (x-(k:Int)) (n+2) (hs x hx).2]
    have hcharge : wrongCharge k (n+2) a = wrongChargeFull k a := by
      unfold wrongCharge wrongChargeFull
      congr 1
      apply List.map_congr_left
      intro x hx
      rw [Wfull_eq x (n+2) (hs x hx).1, Wfull_eq (x-(k:Int)) (n+2) (hs x hx).2]
    rw [hdelta,hcharge] at hh
    exact hh

#print axioms Wfull_eq
#print axioms Wfull_neg
#print axioms local_defect_full

end CupPellOverlap111
