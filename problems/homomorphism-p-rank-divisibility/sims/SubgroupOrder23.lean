import Lean

/-! Agent 23: arithmetic cores for prescribed subgroup residues at exact target orders.
    No group-theoretic library is imported; see the companion manuscript for the
    finite-group correspondence and the use of A39's exact spectrum theorem. -/
namespace SubgroupOrder23

-- A weighted lower triangular matrix, with diagonal equal to one before
-- multiplication by the automorphism-group orders.
def prefixSum (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => prefixSum f n + f n

theorem prefix_dvd (m : Int) (f : Nat → Int) (n : Nat)
    (h : ∀ j < n, m ∣ f j) : m ∣ prefixSum f n := by
  induction n with
  | zero => simp [prefixSum]
  | succ n ih =>
    exact Int.dvd_add (ih (fun j hj => h j (by omega))) (h n (by omega))

def weightedRow (K : Nat → Nat → Int) (a delta : Nat → Int) (i : Nat) : Int :=
  prefixSum (fun j => K i j * (a j * delta j)) (i+1)

theorem triangular_weighted (m : Int) (K : Nat → Nat → Int)
    (a delta : Nat → Int) (n : Nat)
    (diag : ∀ i < n, K i i = 1)
    (rows : ∀ i < n, m ∣ weightedRow K a delta i) :
    ∀ i < n, m ∣ a i * delta i := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hi
    have hp : m ∣ prefixSum (fun j => K i j * (a j * delta j)) i :=
      prefix_dvd _ _ _ (fun j hj => Int.dvd_mul_of_dvd_right (ih j hj (by omega)))
    have hr := Int.dvd_sub (rows i hi) hp
    have he : weightedRow K a delta i - prefixSum (fun j => K i j * (a j * delta j)) i = a i * delta i := by
      simp only [weightedRow, prefixSum, diag i hi, Int.one_mul]
      omega
    rw [he] at hr
    exact hr

-- Exact nonunit cancellation: M'=M*b*c, a=b*u, with u a unit modulo M.
-- Bezout witnesses are explicit to avoid treating division by a nonunit as legal.
theorem inflated_cancel (m b c u z : Int) (hb : b ≠ 0)
    (hu : ∃ v w : Int, u*v + m*w = 1)
    (h : m*b*c ∣ b*u*z) : m ∣ z := by
  have hmb : b*m ∣ m*b*c := by
    refine ⟨c, ?_⟩
    rw [Int.mul_comm b m]
  have hd : b*m ∣ b*(u*z) := by
    simpa [Int.mul_assoc] using Int.dvd_trans hmb h
  have h0 := Int.dvd_of_mul_dvd_mul_left hb hd
  obtain ⟨v,w,hvw⟩ := hu
  have h1 : m ∣ (u*z)*v + (m*w)*z :=
    Int.dvd_add (Int.dvd_mul_of_dvd_left h0)
      (Int.dvd_mul_of_dvd_left (Int.dvd_mul_right m w))
  have he : (u*z)*v + (m*w)*z = z := by
    calc
      (u*z)*v + (m*w)*z = (u*v + m*w)*z := by
        grind
      _ = z := by simp [hvw]
  rwa [he] at h1

-- Combined kernel-count inversion and cancellation, not division in Z/MZ.
theorem subgroup_residues (m A : Int) (K : Nat → Nat → Int)
    (a delta : Nat → Int) (n : Nat)
    (diag : ∀ i < n, K i i = 1)
    (rows : ∀ i < n, m*A ∣ weightedRow K a delta i)
    (factor : ∀ i < n, ∃ b c u : Int, b ≠ 0 ∧ A = b*c ∧ a i = b*u ∧
       (∃ v w : Int, u*v + m*w = 1)) :
    ∀ i < n, m ∣ delta i := by
  intro i hi
  have h := triangular_weighted (m*A) K a delta n diag rows i hi
  obtain ⟨b,c,u,hb,hA,ha,hu⟩ := factor i hi
  rw [hA, ha, ← Int.mul_assoc] at h
  exact inflated_cancel m b c u (delta i) hb hu h

-- Modular powers with literal least-positive-period hypotheses.
theorem pow_congr (q M t : Nat) (h : q^t % M = 1 % M) (k : Nat) :
    (q^t)^k % M = 1 % M := by
  rw [Nat.pow_mod, h, ← Nat.pow_mod]
  simp

theorem period_iff (q M t k : Nat) (ht : 0 < t)
    (h : q^t % M = 1 % M)
    (minimal : ∀ r, 0 < r → r < t → q^r % M ≠ 1 % M) :
    q^k % M = 1 % M ↔ t ∣ k := by
  have hsplit : q^k % M = q^(k%t) % M := by
    conv => lhs; rw [← Nat.div_add_mod k t, Nat.pow_add, Nat.pow_mul, Nat.mul_mod, pow_congr q M t h]
    rw [← Nat.mul_mod]
    simp
  rw [hsplit]
  constructor
  · intro hk
    have hz : k % t = 0 := by
      by_cases hn : k % t = 0
      · exact hn
      · exact False.elim (minimal (k%t) (by omega) (Nat.mod_lt k ht) hk)
    exact Nat.dvd_of_mod_eq_zero hz
  · intro hk
    simp [Nat.mod_eq_zero_of_dvd hk]

-- A finite abelian q-group is encoded by its cyclic primary exponents.
def height (l : Nat) : List Nat → Nat
  | [] => 0
  | a::xs => min l a + height l xs

def rankAt (s : Nat) : List Nat → Nat
  | [] => 0
  | a::xs => (if s ≤ a then 1 else 0) + rankAt s xs

def oversized (s : Nat) : List Nat → Prop
  | [] => False
  | a::xs => s < a ∨ oversized s xs

theorem height_append (l : Nat) (xs ys : List Nat) :
    height l (xs++ys) = height l xs + height l ys := by
  induction xs with
  | nil => simp [height]
  | cons a xs ih => simp [height, ih, Nat.add_assoc]

theorem height_replicate (l n a : Nat) :
    height l (List.replicate n a) = n * min l a := by
  induction n with
  | zero => simp [height]
  | succ n ih => simp [List.replicate_succ, height, ih, Nat.succ_mul, Nat.add_comm]

theorem sum_replicate (n a : Nat) : (List.replicate n a).sum = n*a := by
  induction n with
  | zero => simp
  | succ n ih => simp [List.replicate_succ, ih, Nat.succ_mul, Nat.add_comm]

theorem height_step (s : Nat) (hs : 0 < s) (xs : List Nat) :
    height s xs = height (s-1) xs + rankAt s xs := by
  induction xs with
  | nil => simp [height, rankAt]
  | cons a xs ih =>
    by_cases h : s ≤ a
    · simp [height, rankAt, h, Nat.min_eq_left h, Nat.min_eq_left (show s-1≤a by omega), ih]
      omega
    · have ha : a ≤ s-1 := by omega
      simp [height, rankAt, h, Nat.min_eq_right (show a≤s by omega), Nat.min_eq_right ha, ih]
      omega

theorem height_eq_sum_of_not_oversized (s : Nat) (xs : List Nat)
    (h : ¬ oversized s xs) : height s xs = xs.sum := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have ha : a ≤ s := by
      by_cases hn : a ≤ s
      · exact hn
      · exact False.elim (h (Or.inl (by omega)))
    have hx : ¬ oversized s xs := fun hx => h (Or.inr hx)
    simp [height, Nat.min_eq_right ha, ih hx]

theorem rank_pos_of_oversized (s : Nat) (xs : List Nat) (h : oversized s xs) :
    0 < rankAt s xs := by
  induction xs with
  | nil => contradiction
  | cons a xs ih =>
    rcases h with ha|hx
    · simp [rankAt, show s≤a by omega]
      omega
    · have hh := ih hx
      simp [rankAt]
      omega

theorem sum_ge_rank (s : Nat) (xs : List Nat) : s * rankAt s xs ≤ xs.sum := by
  induction xs with
  | nil => simp [rankAt]
  | cons a xs ih =>
    by_cases h : s≤a
    · simp [rankAt, h, Nat.mul_add]
      omega
    · simp [rankAt, h]
      omega

theorem sum_gt_rank_of_oversized (s : Nat) (xs : List Nat) (h : oversized s xs) :
    s * rankAt s xs < xs.sum := by
  induction xs with
  | nil => contradiction
  | cons a xs ih =>
    rcases h with ha|hx
    · have hh := sum_ge_rank s xs
      simp [rankAt, show s≤a by omega, Nat.mul_add]
      omega
    · have hh := ih hx
      by_cases h' : s≤a
      · simp [rankAt, h', Nat.mul_add]
        omega
      · simp [rankAt, h']
        omega

-- Sharp obstruction: a neutral list with nonmultiple order must contain
-- at least t saturated cyclic factors and at least one factor above the cap.
theorem neutral_necessary (s t : Nat) (hs : 0<s) (ht : 0<t) (xs : List Nat)
    (neutral : ∀ l ≤ s, t ∣ height l xs) :
    t ∣ xs.sum ∨ s*t ≤ xs.sum := by
  by_cases h : t ∣ xs.sum
  · exact Or.inl h
  · right
    have ho : oversized s xs := by
      classical
      by_cases hn : oversized s xs
      · exact hn
      · exfalso
        apply h
        rw [← height_eq_sum_of_not_oversized s xs hn]
        exact neutral s (by omega)
    have hd : t ∣ rankAt s xs := by
      have h1 := neutral s (by omega)
      have h2 := neutral (s-1) (by omega)
      obtain ⟨x,hx⟩ := h1
      obtain ⟨y,hy⟩ := h2
      have he := height_step s hs xs
      have hyx : y ≤ x := by
        by_cases hn : y ≤ x
        · exact hn
        · have hh := Nat.mul_lt_mul_of_pos_left (show x<y by omega) ht
          omega
      refine ⟨x-y, ?_⟩
      rw [Nat.mul_sub_left_distrib]
      omega
    obtain ⟨k,hk⟩ := hd
    have hp := rank_pos_of_oversized s xs ho
    have hkpos : 1 ≤ k := by
      by_cases hn : 1 ≤ k
      · exact hn
      · have hz : k=0 := by omega
        simp [hz] at hk
        omega
    have hrt : t ≤ rankAt s xs := by
      rw [hk]
      simpa using Nat.mul_le_mul_left t hkpos
    have hsum := sum_gt_rank_of_oversized s xs ho
    exact Nat.le_trans (Nat.mul_le_mul_left s hrt) (Nat.le_of_lt hsum)

-- Sufficiency uses only cyclic factors of order q, q^s and q^(s+1).
theorem neutral_sufficient (s t v : Nat) (hs : 0<s) (ht : 0<t)
    (hv : t ∣ v ∨ s*t ≤ v) :
    ∃ xs : List Nat, xs.sum=v ∧ (∀ a∈xs, 1≤a ∧ a≤s+1) ∧
      (∀ l≤s, t ∣ height l xs) := by
  rcases hv with hd|hv
  · refine ⟨List.replicate v 1, ?_, ?_, ?_⟩
    · simp
    · intro a ha
      have he := (List.mem_replicate.mp ha).2
      omega
    · intro l hl
      rw [height_replicate]
      obtain ⟨u,hu⟩ := hd
      refine ⟨u*min l 1, ?_⟩
      rw [hu, Nat.mul_assoc]
  · let r := v%t
    let k := v/t-s
    have hr : r<t := Nat.mod_lt v ht
    have hk : s≤v/t := (Nat.le_div_iff_mul_le ht).2 hv
    have heq : s+k = v/t := by dsimp [k]; omega
    have hval : t*(s+k)+r=v := by rw [heq]; exact Nat.div_add_mod v t
    have hrt : t-r+r=t := Nat.sub_add_cancel (by omega)
    let xs := List.replicate (k*t) 1 ++ List.replicate (t-r) s ++ List.replicate r (s+1)
    refine ⟨xs, ?_, ?_, ?_⟩
    · dsimp [xs]
      simp [List.sum_append, Nat.mul_add]
      have hmain : (t-r+r)*s=t*s := by rw [hrt]
      calc
        k*t + ((t-r)*s + (r*s+r)) = k*t + ((t-r+r)*s+r) := by rw [Nat.add_mul]; omega
        _ = v := by rw [hmain]; rw [Nat.mul_add] at hval; rw [Nat.mul_comm k t]; omega
    · intro a ha
      dsimp [xs] at ha
      simp only [List.mem_append, List.mem_replicate] at ha
      rcases ha with (⟨_,h⟩|⟨_,h⟩)|⟨_,h⟩ <;> omega
    · intro l hl
      dsimp [xs]
      simp only [height_append, height_replicate, Nat.min_eq_left hl, Nat.min_eq_left (show l≤s+1 by omega)]
      refine ⟨k * min l 1 + l, ?_⟩
      have hp : (t-r)*l+r*l=t*l := by rw [← Nat.add_mul, hrt]
      rw [Nat.mul_add, Nat.mul_left_comm t k, ← Nat.mul_assoc]
      omega

-- Exact list theorem with both necessity and a minimal sufficient exponent cap.
theorem neutral_order_iff (s t v : Nat) (hs : 0<s) (ht : 0<t) :
    (∃ xs : List Nat, xs.sum=v ∧ (∀ l≤s, t ∣ height l xs)) ↔
    (t ∣ v ∨ s*t ≤ v) := by
  constructor
  · rintro ⟨xs,rfl,h⟩
    exact neutral_necessary s t hs ht xs h
  · intro h
    obtain ⟨xs,hv,_,hn⟩ := neutral_sufficient s t v hs ht h
    exact ⟨xs,hv,hn⟩

-- Direct statement of neutral cyclic-hom counts modulo M, not a surrogate.
theorem neutral_modular_order_iff (q M s t v : Nat) (hs : 0<s) (ht : 0<t)
    (h : q^t % M = 1 % M)
    (minimal : ∀ r, 0<r → r<t → q^r % M ≠ 1 % M) :
    (∃ xs : List Nat, xs.sum=v ∧
      (∀ l≤s, q^(height l xs) % M = 1 % M)) ↔ (t ∣ v ∨ s*t ≤ v) := by
  constructor
  · rintro ⟨xs,hv,hn⟩
    apply (neutral_order_iff s t v hs ht).1
    exact ⟨xs,hv,fun l hl => (period_iff q M t (height l xs) ht h minimal).1 (hn l hl)⟩
  · intro hv
    obtain ⟨xs,he,_,hn⟩ := neutral_sufficient s t v hs ht hv
    exact ⟨xs,he,fun l hl => (period_iff q M t (height l xs) ht h minimal).2 (hn l hl)⟩

#print axioms triangular_weighted
#print axioms inflated_cancel
#print axioms subgroup_residues
#print axioms period_iff
#print axioms height_step
#print axioms neutral_necessary
#print axioms neutral_sufficient
#print axioms neutral_order_iff
#print axioms neutral_modular_order_iff
end SubgroupOrder23
