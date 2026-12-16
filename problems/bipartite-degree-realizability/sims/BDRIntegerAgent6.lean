import Lean

-- The endpoint identities are over integers; no division is used.
theorem endpoint_left (a n p q k : Int) :
  (q-k)*(a*p-p*k)+(k-a)*a*(n-p-k) =
  (k-a)*(a*(n-a)-p*q+(p-a)*(k-a)) := by
  grind

theorem endpoint_right (a n p q k : Int) :
  (q-k)*(a*(n-q)-p*k)+(k-a)*a*(q-k) =
  (q-k)*(a*(n-a)-p*q+(p-a)*(q-k)) := by
  grind

def margin (a n p q k s : Int) : Int :=
  (q-k)*(a*(p+s)-p*k)+(k-a)*a*(n-p-s-k)

theorem affine_margin (a n p q k s T : Int) :
  T * margin a n p q k s =
  (T-s) * margin a n p q k 0 + s * margin a n p q k T := by
  unfold margin
  grind


theorem endpoint_left_margin (a n p q k : Int) :
  margin a n p q k 0 = (k-a)*(a*(n-a)-p*q+(p-a)*(k-a)) := by
  unfold margin
  grind

theorem endpoint_right_margin (a n p q k : Int) :
  margin a n p q k (n-p-q) = (q-k)*(a*(n-a)-p*q+(p-a)*(q-k)) := by
  unfold margin
  grind

-- The strict integer improvement is based on this elementary one-dimensional bound.
theorem rounded_endpoint (a n p q t : Int)
    (hpq : q ≤ p) (haq : a < q) (ht : 1 ≤ t)
    (hgap : p*q ≤ a*(n-a)+(p-a)+(q-a)-1) :
    1-(q-a) ≤ t*(a*(n-a)-p*q+(p-a)*t) := by
  by_cases he : t = 1
  · subst t
    grind
  · have ht2 : 2 ≤ t := by omega
    have hp : 0 ≤ p-a := by omega
    have hm := Int.mul_le_mul_of_nonneg_left ht2 hp
    have hinner : 0 ≤ a*(n-a)-p*q+(p-a)*t := by omega
    have hh := Int.mul_nonneg (show 0 ≤ t by omega) hinner
    omega

theorem affine_lower (a n p q k s L : Int)
    (hs : 0 ≤ s) (hT : s ≤ n-p-q)
    (hl : L ≤ margin a n p q k 0)
    (hr : L ≤ margin a n p q k (n-p-q)) :
    L ≤ margin a n p q k s := by
  let T := n-p-q
  have hT0 : 0 ≤ T := by omega
  by_cases hz : T = 0
  · have hs0 : s = 0 := by omega
    simpa [hs0] using hl
  · have hpos : 0 < T := by omega
    have h1 := Int.mul_le_mul_of_nonneg_left hl (show 0 ≤ T-s by omega)
    have h2 := Int.mul_le_mul_of_nonneg_left hr hs
    have haff := affine_margin a n p q k s T
    change (T-s)*L ≤ (T-s)*margin a n p q k 0 at h1
    change s*L ≤ s*margin a n p q k T at h2
    have hid : (T-s)*L+s*L=T*L := by grind
    have hmul : T*L ≤ T*margin a n p q k s := by omega
    exact Int.le_of_mul_le_mul_left hmul hpos

theorem rounded_margin (a n p q k s : Int)
    (hpq : q ≤ p) (hk1 : a < k) (hk2 : k < q)
    (hs : 0 ≤ s) (hT : s ≤ n-p-q)
    (hgap : p*q ≤ a*(n-a)+(p-a)+(q-a)-1) :
    1-(q-a) ≤ margin a n p q k s := by
  apply affine_lower a n p q k s (1-(q-a)) hs hT
  · rw [endpoint_left_margin]
    exact rounded_endpoint a n p q (k-a) hpq (by omega) (by omega) hgap
  · rw [endpoint_right_margin]
    exact rounded_endpoint a n p q (q-k) hpq (by omega) (by omega) hgap

-- If the scaled Gale–Ryser slack dominates this margin, the actual slack is nonnegative.
theorem integer_slack (q a slack : Int) (hqa : a < q)
    (h : 1-(q-a) ≤ (q-a)*slack) : 0 ≤ slack := by
  by_cases hn : 0 ≤ slack
  · exact hn
  · have hs : slack ≤ -1 := by omega
    have hh := Int.mul_le_mul_of_nonneg_left hs (show 0 ≤ q-a by omega)
    omega

theorem chord_point (a q k d : Int) (ha : a ≤ d) (hd : d ≤ q)
    (hk1 : a ≤ k) (hk2 : k ≤ q) :
    (q-k)*a+(k-a)*d ≤ (q-a)*min k d := by
  by_cases hh : k ≤ d
  · rw [Int.min_eq_left hh]
    have hp := Int.mul_nonneg (show 0 ≤ k-a by omega) (show 0 ≤ q-d by omega)
    grind
  · have hh' : d ≤ k := by omega
    rw [Int.min_eq_right hh']
    have hp := Int.mul_nonneg (show 0 ≤ q-k by omega) (show 0 ≤ d-a by omega)
    grind

theorem chord_sum (B : List Int) (a q k : Int)
    (hB : ∀ d ∈ B, a ≤ d ∧ d ≤ q) (hk1 : a ≤ k) (hk2 : k ≤ q) :
    (q-k)*a*(B.length : Int)+(k-a)*B.sum ≤
      (q-a)*(B.map (min k)).sum := by
  induction B with
  | nil => simp
  | cons d B ih =>
    have hd := hB d (by simp)
    have htail : ∀ x ∈ B, a ≤ x ∧ x ≤ q := by
      intro x hx
      exact hB x (by simp [hx])
    have hp := chord_point a q k d hd.1 hd.2 hk1 hk2
    have hi := ih htail
    simp only [List.length_cons, Int.natCast_succ, List.sum_cons, List.map_cons]
    grind


theorem sum_lower (A : List Int) (a : Int) (hA : ∀ d ∈ A, a ≤ d) :
    a*(A.length : Int) ≤ A.sum := by
  induction A with
  | nil => simp
  | cons d A ih =>
    have hd := hA d (by simp)
    have hi := ih (fun x hx => hA x (by simp [hx]))
    simp only [List.length_cons, Int.natCast_succ, List.sum_cons]
    grind

theorem sum_upper (A : List Int) (p : Int) (hA : ∀ d ∈ A, d ≤ p) :
    A.sum ≤ p*(A.length : Int) := by
  induction A with
  | nil => simp
  | cons d A ih =>
    have hd := hA d (by simp)
    have hi := ih (fun x hx => hA x (by simp [hx]))
    simp only [List.length_cons, Int.natCast_succ, List.sum_cons]
    grind

theorem sum_map_min_const (B : List Int) (k : Int) (hB : ∀ d ∈ B, k ≤ d) :
    (B.map (min k)).sum = k*(B.length : Int) := by
  induction B with
  | nil => simp
  | cons d B ih =>
    have hd := hB d (by simp)
    have hi := ih (fun x hx => hB x (by simp [hx]))
    simp only [List.length_cons, Int.natCast_succ, List.sum_cons, List.map_cons,
      Int.min_eq_left hd, hi]
    grind

theorem sum_map_min_id (B : List Int) (k : Int) (hB : ∀ d ∈ B, d ≤ k) :
    (B.map (min k)).sum = B.sum := by
  induction B with
  | nil => simp
  | cons d B ih =>
    have hd := hB d (by simp)
    have hi := ih (fun x hx => hB x (by simp [hx]))
    simp only [List.sum_cons, List.map_cons, Int.min_eq_right hd, hi]

-- A and B need not be sorted: the result holds for every prefix of A.
-- Sorting A gives exactly the integer Gale–Ryser inequalities.
theorem rounded_gale_ryser (A B : List Int) (a p q : Int)
    (ha : 0 ≤ a) (hpq : q ≤ p)
    (hA : ∀ d ∈ A, a ≤ d ∧ d ≤ p)
    (hB : ∀ d ∈ B, a ≤ d ∧ d ≤ q)
    (hcapA : p ≤ (B.length : Int)) (hcapB : q ≤ (A.length : Int))
    (hsum : A.sum = B.sum)
    (hgap : p*q ≤ a*((A.length : Int)+(B.length : Int)-a)+(p-a)+(q-a)-1)
    (k : Nat) (hk : k ≤ A.length) :
    (A.take k).sum ≤ (B.map (min (k : Int))).sum := by
  let P := (A.take k).sum
  let m : Int := A.length
  let l : Int := B.length
  let n := m+l
  let K : Int := k
  have hP : P ≤ K*p := by
    have H := sum_upper (A.take k) p (fun x hx => (hA x (List.mem_of_mem_take hx)).2)
    rw [List.length_take, Nat.min_eq_left hk] at H
    grind
  have hTail : (m-K)*a ≤ (A.drop k).sum := by
    have H := sum_lower (A.drop k) a (fun x hx => (hA x (List.mem_of_mem_drop hx)).1)
    rw [List.length_drop, Int.natCast_sub hk] at H
    grind
  have hsumSplit : A.sum = P + (A.drop k).sum := by
    have hh := List.sum_append (l₁ := A.take k) (l₂ := A.drop k)
    rw [List.take_append_drop] at hh
    exact hh
  change P ≤ (B.map (min K)).sum
  by_cases hk1 : K ≤ a
  · rw [sum_map_min_const B K (fun x hx => by have h := (hB x hx).1; omega)]
    have hm := Int.mul_le_mul_of_nonneg_left hcapA (show 0 ≤ K by omega)
    exact Int.le_trans hP hm
  · by_cases hk2 : q ≤ K
    · rw [sum_map_min_id B K (fun x hx => by have h := (hB x hx).2; omega)]
      have hh := Int.mul_nonneg (show 0 ≤ m-K by omega) ha
      omega
    · have hchord := chord_sum B a q K hB (by omega) (by omega)
      have hRest : P+(m-K)*a ≤ B.sum := by omega
      have h1 := Int.mul_le_mul_of_nonneg_left hRest (show 0 ≤ K-a by omega)
      have h2 := Int.mul_le_mul_of_nonneg_left hP (show 0 ≤ q-K by omega)
      have hm := rounded_margin a n p q K (l-p) hpq (by omega) (by omega)
        (by omega) (by omega) hgap
      have hscaled : margin a n p q K (l-p) ≤
          (q-a)*((B.map (min K)).sum-P) := by
        unfold margin
        grind
      have hrounded := integer_slack q a ((B.map (min K)).sum-P) (by omega)
        (Int.le_trans hm hscaled)
      omega

#print axioms rounded_gale_ryser
