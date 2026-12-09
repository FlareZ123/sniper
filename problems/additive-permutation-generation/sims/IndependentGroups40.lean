import Std

namespace IndependentGroups40

-- A column of integer digits is represented by its distinct, sorted values.
-- The following interval helper uses no finite-field or analytic assumptions.
def interval (a : Int) (n : Nat) : List Int :=
  (List.range n).map (fun (i : Nat) => a + (i : Int))

@[simp] theorem length_interval (a : Int) (n : Nat) :
    (interval a n).length = n := by simp [interval]

theorem mem_interval {a x : Int} {n : Nat} :
    x ∈ interval a n ↔ a ≤ x ∧ x < a + (n : Int) := by
  simp only [interval, List.mem_map, List.mem_range]
  constructor
  · rintro ⟨i, hi, rfl⟩
    omega
  · intro h
    refine ⟨(x-a).toNat, ?_, ?_⟩ <;> omega

theorem nodup_interval (a : Int) (n : Nat) : (interval a n).Nodup := by
  rw [List.nodup_iff_pairwise_ne, List.pairwise_iff_getElem]
  intro i j hi hj hij
  simp [interval] at hi hj ⊢
  omega

theorem sum_interval (a : Int) (n : Nat) :
    2 * (interval a n).sum = (n : Int) * (2*a + (n : Int)-1) := by
  induction n with
  | zero => simp [interval]
  | succ n ih =>
    rw [show interval a (n+1) = interval a n ++ [a+(n:Int)] by
      simp [interval, List.range_succ]]
    simp only [List.sum_append, List.sum_cons, List.sum_nil, Int.add_zero,
      Int.natCast_succ]
    rw [Int.mul_add, ih]
    simp only [Int.add_mul, Int.mul_add, Int.mul_sub]
    omega

-- Extremal sum of a distinct increasing list with a lower endpoint.
theorem sum_lower (L : List Int) (a : Int) (hs : L.Pairwise (· < ·))
    (hb : ∀ x ∈ L, a ≤ x) :
    (L.length : Int)*(2*a+(L.length:Int)-1) ≤ 2*L.sum := by
  induction L generalizing a with
  | nil => simp
  | cons x xs ih =>
    have hp := List.pairwise_cons.mp hs
    have hx := hb x (by simp)
    have ht : ∀ y ∈ xs, a+1 ≤ y := by
      intro y hy
      have := hp.1 y hy
      omega
    have h := ih (a+1) hp.2 ht
    simp only [List.length_cons, Int.natCast_succ, List.sum_cons]
    grind

theorem sum_neg_map (L : List Int) : (L.map (fun x => -x)).sum = -L.sum := by
  induction L with
  | nil => simp
  | cons x xs ih => simp [ih, Int.neg_add]

theorem sum_upper (L : List Int) (b : Int) (hs : L.Pairwise (· < ·))
    (hb : ∀ x ∈ L, x ≤ b) :
    2*L.sum ≤ (L.length : Int)*(2*b-(L.length:Int)+1) := by
  have hrev : (L.reverse.map (fun x => -x)).Pairwise (· < ·) := by
    rw [List.pairwise_map, List.pairwise_reverse]
    apply hs.imp
    intro a b hab
    omega
  have ht : ∀ y ∈ L.reverse.map (fun x => -x), -b ≤ y := by
    intro y hy
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
    rw [List.mem_reverse] at hx
    have := hb x hx
    omega
  have h := sum_lower _ (-b) hrev ht
  simp [sum_neg_map, List.sum_reverse] at h
  grind

-- Noninterleaved middle columns. The expansion of A lies below B,
-- or conversely. Cardinality and separation give the stated endpoint bounds.
theorem separated_AB (R : Int) (A B : List Int)
    (hR : 2*R=(A.length:Int)+(B.length:Int)+2)
    (ha : 0 < A.length) (hb : 0 < B.length)
    (hsA : A.Pairwise (· < ·)) (hsB : B.Pairwise (· < ·))
    (hA : ∀ x ∈ A, x ≤ R-(B.length:Int)-1)
    (hB : ∀ x ∈ B, -R+(A.length:Int)+1 ≤ x) :
    A.sum ≤ 0 ∧ B.sum ≥ 0 := by
  have u := sum_upper A (R-(B.length:Int)-1) hsA hA
  have l := sum_lower B (-R+(A.length:Int)+1) hsB hB
  have eu : 2*(R-(B.length:Int)-1)-(A.length:Int)+1 = 1-(B.length:Int) := by omega
  have el : 2*(-R+(A.length:Int)+1)+(B.length:Int)-1 = (A.length:Int)-1 := by omega
  rw [eu] at u
  rw [el] at l
  have h1 := Int.mul_nonneg (show 0 ≤ (A.length:Int) by omega) (show 0 ≤ (B.length:Int)-1 by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ (B.length:Int) by omega) (show 0 ≤ (A.length:Int)-1 by omega)
  constructor <;> grind

theorem separated_BA (R : Int) (A B : List Int)
    (hR : 2*R=(A.length:Int)+(B.length:Int)+2)
    (ha : 0 < A.length) (hb : 0 < B.length)
    (hsA : A.Pairwise (· < ·)) (hsB : B.Pairwise (· < ·))
    (hA : ∀ x ∈ A, -R+(B.length:Int)+2 ≤ x)
    (hB : ∀ x ∈ B, x ≤ R-(A.length:Int)-2) :
    A.sum ≥ (A.length:Int) ∧ B.sum < 0 := by
  have l := sum_lower A (-R+(B.length:Int)+2) hsA hA
  have u := sum_upper B (R-(A.length:Int)-2) hsB hB
  have el : 2*(-R+(B.length:Int)+2)+(A.length:Int)-1 = (B.length:Int)+1 := by omega
  have eu : 2*(R-(A.length:Int)-2)-(B.length:Int)+1 = -(A.length:Int)-1 := by omega
  rw [eu] at u
  rw [el] at l
  have h1 := Int.mul_nonneg (show 0 ≤ (A.length:Int) by omega) (show 0 ≤ (B.length:Int)-1 by omega)
  have h2 := Int.mul_pos (show 0 < (B.length:Int) by omega) (show 0 < (A.length:Int)+1 by omega)
  constructor <;> grind

-- Exact cardinal bound for disjoint lists inside a balanced interval.
theorem packed_bound (R : Int) (L : List Int) (hR : 0 ≤ R)
    (hn : L.Nodup) (h : ∀ x ∈ L, -R ≤ x ∧ x ≤ R) :
    (L.length : Int) ≤ 2*R+1 := by
  have hsub : L ⊆ interval (-R) (2*R+1).toNat := by
    intro x hx
    rw [mem_interval]
    have := h x hx
    omega
  have hle := hn.length_le_of_subset hsub
  rw [length_interval] at hle
  omega

-- The arithmetic obstruction, after the exact run decomposition of the columns.
-- sA,sB are the sums in the middle column of the two modular groups.
def OuterCases (m k sA sB : Int) : Prop :=
  (sA = m*(k+2) ∧ sB = -k*(m+2)) ∨
  (sA = m ∧ sB = 0) ∨
  (sA = 0 ∧ sB = -k) ∨
  (sA = -m*(k+1) ∧ sB = k*(m+1))

def MiddleCases (m k sA sB : Int) : Prop :=
  (sA ≤ 0 ∧ sB ≥ 0) ∨
  (sA ≥ m ∧ sB < 0) ∨
  (∃ a : Int, 2*sB = k*(2*a-m-1) ∧
      2*(sA+sB) = 3*m-k-4*a) ∨
  (∃ b : Int, 2*sA = m*(2*b-k+1) ∧
      2*(sA+sB) = m+k-4*b)

theorem zero_factor {x y : Int} (hx : 0 < x) (h : x*y = 0) : y = 0 := by
  rcases Int.mul_eq_zero.mp h with h | h <;> omega

theorem scaled_eq {x y z : Int} (hx : 0 < x) (h : x*y = x*z) : y = z :=
  Int.eq_of_mul_eq_mul_left (by omega) h

theorem no_three_tail_means (m k sA sB : Int) (hm : 0 < m) (hk : 0 < k)
    (hlo : -m*(k+1) ≤ 2*sA) (hhi : 2*sA ≤ m*(k+3))
    (ho : OuterCases m k sA sB) (hc : MiddleCases m k sA sB) : False := by
  rcases ho with h | h | h | h
  · have hp := Int.mul_pos hm (show 0 < k+1 by omega)
    simp only [Int.mul_add, Int.neg_mul] at hhi hp h
    omega
  · rcases h with ⟨ha,hb⟩
    subst sA
    subst sB
    rcases hc with h | h | h | h
    · omega
    · omega
    · rcases h with ⟨a, h1, h2⟩
      have hz : k*(2*a-m-1) = 0 := by omega
      have := zero_factor hk hz
      omega
    · rcases h with ⟨b, h1, h2⟩
      have hs : m*(2*b-k+1) = m*2 := by
        rw [Int.mul_comm m 2]
        omega
      have := scaled_eq hm hs
      omega
  · rcases h with ⟨ha,hb⟩
    subst sA
    subst sB
    rcases hc with h | h | h | h
    · omega
    · omega
    · rcases h with ⟨a, h1, h2⟩
      have hs : k*(2*a-m-1) = k*(-2) := by
        rw [Int.mul_comm k (-2)]
        omega
      have := scaled_eq hk hs
      omega
    · rcases h with ⟨b, h1, h2⟩
      have hz : m*(2*b-k+1) = 0 := by omega
      have := zero_factor hm hz
      omega
  · have hp := Int.mul_pos hm (show 0 < k+1 by omega)
    simp only [Int.mul_add, Int.neg_mul] at hlo hp h
    omega

-- Every expanded column of g groups uses at least m_g+w_g digits.
-- The sum of the three coordinate width counts is >=4 per group.
theorem width_budget (g l w0 w1 w2 : Nat)
    (h : 4*g <= w0+w1+w2) (h0 : w0 <= l) (h1 : w1 <= l)
    (h2 : w2 <= l) (hg : 3 <= g) : 4 <= l := by omega

-- In the (4,5) width-profile case the width-four group has two
-- identical outer block-centre magnitudes and one smaller positive one.
def signed (b : Bool) (x : Int) : Int := if b then x else -x

theorem saturated_width_four (k : Int) (hk : 0 < k) (p q r : Bool) :
    signed p (k+2) + signed q (k+2) + signed r (k+1) ≠ 0 := by
  cases p <;> cases q <;> cases r <;> simp [signed] <;> omega

-- Doubled sums of the two saturated columns, depending on which group
-- is lower. The offsets are exactly the indicated integer intervals.
def outer0A (R : Int) (m k : Nat) (low : Bool) : List Int :=
  interval (if low then -R else -R+(k:Int)+2) m

def outer0B (R : Int) (m k : Nat) (low : Bool) : List Int :=
  interval (if low then -R+(m:Int)+2 else -R+1) k

def outer2A (R : Int) (m k : Nat) (low : Bool) : List Int :=
  interval (if low then -R+1 else -R+(k:Int)+2) m

def outer2B (R : Int) (m k : Nat) (low : Bool) : List Int :=
  interval (if low then -R+(m:Int)+3 else -R+1) k

theorem outer_cases_from_intervals (R : Int) (m k : Nat)
    (hR : 2*R = (m:Int)+(k:Int)+2) (p q : Bool) (sA sB : Int)
    (hA : (outer0A R m k p).sum+sA+(outer2A R m k q).sum=0)
    (hB : (outer0B R m k p).sum+sB+(outer2B R m k q).sum=0) :
    OuterCases (m:Int) (k:Int) sA sB := by
  have h0A := sum_interval (if p then -R else -R+(k:Int)+2) m
  have h0B := sum_interval (if p then -R+(m:Int)+2 else -R+1) k
  have h2A := sum_interval (if q then -R+1 else -R+(k:Int)+2) m
  have h2B := sum_interval (if q then -R+(m:Int)+3 else -R+1) k
  cases p <;> cases q <;>
    simp [outer0A,outer0B,outer2A,outer2B] at hA hB h0A h0B h2A h2B <;>
    unfold OuterCases <;> grind

-- The two interleaved middle-column layouts, with no gaps between
-- expanded blocks. Positive run lengths are not needed for the algebra.
theorem middle_ABA (R : Int) (m k a : Nat) (ha : a <= m)
    (hR : 2*R=(m:Int)+(k:Int)+2) :
    let sA := (interval (-R+1) a).sum +
      (interval (-R+(a:Int)+(k:Int)+3) (m-a)).sum
    let sB := (interval (-R+(a:Int)+1) k).sum
    2*sB = (k:Int)*(2*(a:Int)-(m:Int)-1) ∧
      2*(sA+sB)=3*(m:Int)-(k:Int)-4*(a:Int) := by
  dsimp
  have h1 := sum_interval (-R+1) a
  have h2 := sum_interval (-R+(a:Int)+(k:Int)+3) (m-a)
  have h3 := sum_interval (-R+(a:Int)+1) k
  rw [Int.ofNat_sub ha] at h2
  constructor <;> grind

theorem middle_BAB (R : Int) (m k b : Nat) (hb : b <= k)
    (hR : 2*R=(m:Int)+(k:Int)+2) :
    let sA := (interval (-R+(b:Int)+2) m).sum
    let sB := (interval (-R) b).sum +
      (interval (-R+(b:Int)+(m:Int)+2) (k-b)).sum
    2*sA = (m:Int)*(2*(b:Int)-(k:Int)+1) ∧
      2*(sA+sB)=(m:Int)+(k:Int)-4*(b:Int) := by
  dsimp
  have h1 := sum_interval (-R) b
  have h2 := sum_interval (-R+(b:Int)+(m:Int)+2) (k-b)
  have h3 := sum_interval (-R+(b:Int)+2) m
  rw [Int.ofNat_sub hb] at h2
  constructor <;> grind

#print axioms no_three_tail_means
#print axioms width_budget
#print axioms saturated_width_four
#print axioms outer_cases_from_intervals
#print axioms middle_ABA
#print axioms middle_BAB
#print axioms packed_bound
#print axioms sum_interval
#print axioms sum_lower
#print axioms sum_upper
#print axioms separated_AB
#print axioms separated_BA

end IndependentGroups40
