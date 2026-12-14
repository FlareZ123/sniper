import Std
set_option warningAsError true

namespace FourHitCritic

def weight (w : Nat → Int) (xs : List Nat) : Int := (xs.map w).sum

theorem weight_perm (w : Nat → Int) {xs ys : List Nat}
    (h : xs.Perm ys) : weight w xs = weight w ys := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [weight, List.sum_cons] at ih ⊢; omega
  | swap x y l => simp [weight, List.sum_cons]; omega
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem weight_nonneg (w : Nat → Int) (hw : ∀ x, 0 ≤ w x) (xs : List Nat) :
    0 ≤ weight w xs := by
  induction xs with
  | nil => exact Int.le_refl 0
  | cons x l ih =>
      have hx := hw x
      simp only [weight, List.map_cons, List.sum_cons] at ih ⊢
      omega

theorem weight_erase_bound (w : Nat → Int) (hw : ∀ x, 0 ≤ w x)
    (xs ys : List Nat) (hn : xs.Nodup)
    (hm : ∀ x ∈ xs, x ∈ ys) : weight w xs ≤ weight w ys := by
  induction xs generalizing ys with
  | nil => exact weight_nonneg w hw ys
  | cons x l ih =>
      have hx : x ∈ ys := hm x (by simp)
      have hd := List.nodup_cons.mp hn
      have hsub : ∀ y ∈ l, y ∈ ys.erase x := by
        intro y hy
        have hne : y ≠ x := by
          intro h
          subst y
          exact hd.1 hy
        exact (List.mem_erase_of_ne hne).2 (hm y (by simp [hy]))
      have hle := ih (ys.erase x) hd.2 hsub
      have he := weight_perm w (List.perm_cons_erase hx)
      simp only [weight, List.map_cons, List.sum_cons] at he hle ⊢
      omega

def Row := Nat × List Nat

theorem row_sums (w f : Nat → Int) (rs : List Row)
    (h : ∀ r ∈ rs, weight w r.2 ≤ f r.1) :
    weight w (rs.flatMap Prod.snd) ≤ weight f (rs.map Prod.fst) := by
  induction rs with
  | nil => exact Int.le_refl 0
  | cons r rs ih =>
      have hr := h r (by simp)
      have ht := ih (fun s hs => h s (by simp [hs]))
      change weight w (r.2 ++ rs.flatMap Prod.snd) ≤ weight f (r.1 :: rs.map Prod.fst)
      simp [weight, List.sum_append, List.sum_cons] at hr ht ⊢
      omega

-- Literal partition, injective moduli, and row bounds suffice for a dual obstruction.
theorem cover_dual (w f : Nat → Int) (rs : List Row) (points moduli : List Nat)
    (hp : (rs.flatMap Prod.snd).Perm points)
    (hn : (rs.map Prod.fst).Nodup)
    (hm : ∀ d ∈ rs.map Prod.fst, d ∈ moduli)
    (hf : ∀ d, 0 ≤ f d)
    (hr : ∀ r ∈ rs, weight w r.2 ≤ f r.1) :
    weight w points ≤ weight f moduli := by
  rw [← weight_perm w hp]
  have h1 := row_sums w f rs hr
  have h2 := weight_erase_bound f hf _ _ hn hm
  omega

theorem no_cover_of_gap (w f : Nat → Int) (rs : List Row)
    (points moduli : List Nat)
    (hp : (rs.flatMap Prod.snd).Perm points)
    (hn : (rs.map Prod.fst).Nodup)
    (hm : ∀ d ∈ rs.map Prod.fst, d ∈ moduli)
    (hf : ∀ d, 0 ≤ f d)
    (hr : ∀ r ∈ rs, weight w r.2 ≤ f r.1)
    (hg : weight f moduli < weight w points) : False := by
  have hh := cover_dual w f rs points moduli hp hn hm hf hr
  omega

theorem full_row_bounds (n a d k : Nat) (ha : 0 < a) (had : a ≤ d)
    (hk : 4 ≤ k ∧ k ≤ 8)
    (hlast : a + (k-1)*d ≤ n) (hnext : n < a+k*d) :
    3*d < n ∧ n < 9*d := by
  have h1 := Nat.mul_le_mul_right d (show 3 ≤ k-1 by omega)
  have h2 := Nat.mul_le_mul_right d hk.2
  omega

theorem full_row_iff (n a d k x : Nat) (ha : 0 < a) (had : a ≤ d)
    (hlast : a + (k-1)*d ≤ n) (hnext : n < a+k*d) :
    (∃ j : Nat, j < k ∧ x = a+j*d) ↔
      0 < x ∧ x ≤ n ∧ x % d = a % d := by
  constructor
  · rintro ⟨j,hj,rfl⟩
    have hh := Nat.mul_le_mul_right d (show j ≤ k-1 by omega)
    exact ⟨by omega, by omega, Nat.add_mul_mod_self_right a j d⟩
  · rintro ⟨hx,hxn,hm⟩
    have hd : 0 < d := by omega
    have hdiv := Nat.mod_add_div x d
    by_cases hlt : a < d
    · have hmod := Nat.mod_eq_of_lt hlt
      rw [hm,hmod, Nat.mul_comm d (x/d)] at hdiv
      refine ⟨x/d, ?_, hdiv.symm⟩
      by_cases h : x/d < k
      · exact h
      · have hh := Nat.mul_le_mul_right d (show k ≤ x/d by omega)
        omega
    · have he : a = d := by omega
      have hz : a % d = 0 := by simp [he]
      rw [hm,hz,Nat.zero_add,Nat.mul_comm d (x/d)] at hdiv
      have hq : 0 < x/d := by
        apply Nat.pos_of_ne_zero
        intro hh
        rw [hh,Nat.zero_mul] at hdiv
        omega
      have hpred : (x/d - 1 + 1) * d = (x/d)*d := by
        congr 1
        omega
      rw [Nat.add_mul, Nat.one_mul] at hpred
      refine ⟨x/d-1, ?_, ?_⟩
      · by_cases h : x/d-1 < k
        · exact h
        · have hh := Nat.mul_le_mul_right d (show k ≤ x/d-1 by omega)
          omega
      · omega

-- Exact integral and the analytic tail's denominator-cleared arithmetic.
theorem exact_integral_gap : (121063 : Nat)*144 > 144011*120 := by decide

theorem tail_450 (n : Nat) (h : 450 ≤ n) :
    6323*n*n > 9347*280*n + 90*1002720 := by
  have hh := Nat.mul_le_mul_right n (show 6323*450 ≤ 6323*n by omega)
  omega

#print axioms weight_perm
#print axioms weight_nonneg
#print axioms weight_erase_bound
#print axioms row_sums
#print axioms cover_dual
#print axioms no_cover_of_gap
#print axioms full_row_bounds
#print axioms full_row_iff
#print axioms exact_integral_gap
#print axioms tail_450

end FourHitCritic
