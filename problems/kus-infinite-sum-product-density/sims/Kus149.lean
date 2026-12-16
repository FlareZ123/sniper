
import Std

namespace Kus149

-- Exact prefix cardinalities for positive integers 1,...,N.
def hits (P : Nat → Bool) : Nat → Nat
  | 0 => 0
  | N+1 => hits P N + if P (N+1) then 1 else 0

theorem hits_mono (P Q : Nat → Bool) (N : Nat)
    (h : ∀ n, 0 < n → n ≤ N → P n = true → Q n = true) :
    hits P N ≤ hits Q N := by
  induction N with
  | zero => simp [hits]
  | succ N ih =>
    have h₀ := ih (fun n hn hN hp => h n hn (by omega) hp)
    have h₁ := h (N+1) (by omega) (by omega)
    rw [hits, hits]
    cases hp : P (N+1) <;> cases hq : Q (N+1) <;> simp_all <;> omega

theorem hits_or_le (P Q : Nat → Bool) (N : Nat) :
    hits (fun n => P n || Q n) N ≤ hits P N + hits Q N := by
  induction N with
  | zero => simp [hits]
  | succ N ih =>
    rw [hits, hits, hits]
    cases hp : P (N+1) <;> cases hq : Q (N+1) <;> simp_all <;> omega

theorem hits_false (N : Nat) : hits (fun _ => false) N = 0 := by
  induction N with
  | zero => rfl
  | succ N ih => simp [hits,ih]

theorem hits_le (P : Nat → Bool) (N : Nat) : hits P N ≤ N := by
  induction N with
  | zero => simp [hits]
  | succ N ih =>
    rw [hits]
    split <;> omega

theorem hits_initial (T N : Nat) :
    hits (fun n => decide (n ≤ T)) N ≤ T := by
  induction N with
  | zero => simp [hits]
  | succ N ih =>
    rw [hits]
    split
    · have h := hits_le (fun n => decide (n ≤ T)) N
      simp_all
      omega
    · omega

-- bad j n = true means n fails block j; block j is active at n ≥ cut j.
def activeBad (bad : Nat → Nat → Bool) (cut : Nat → Nat) (k len n : Nat) : Bool :=
  match len with
  | 0 => false
  | l+1 => activeBad bad cut k l n ||
      (decide (cut (k+l) ≤ n) && bad (k+l) n)

theorem activeBad_iff (bad : Nat → Nat → Bool) (cut : Nat → Nat)
    (k len n : Nat) :
    activeBad bad cut k len n = true ↔
      ∃ j, k ≤ j ∧ j < k+len ∧ cut j ≤ n ∧ bad j n = true := by
  induction len with
  | zero => simp [activeBad]; omega
  | succ l ih =>
    simp only [activeBad, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, ih]
    constructor
    · intro h
      rcases h with ⟨j,h₁,h₂,h₃,h₄⟩ | ⟨h₃,h₄⟩
      · exact ⟨j,h₁,by omega,h₃,h₄⟩
      · exact ⟨k+l,by omega,by omega,h₃,h₄⟩
    · rintro ⟨j,h₁,h₂,h₃,h₄⟩
      by_cases hj : j < k+l
      · exact Or.inl ⟨j,h₁,hj,h₃,h₄⟩
      · have : j = k+l := by omega
        subst j
        exact Or.inr ⟨h₃,h₄⟩

theorem activeSingle_le (P : Nat → Bool) (c N : Nat) :
    hits (fun n => decide (c ≤ n) && P n) N ≤
      if c ≤ N then hits P N else 0 := by
  by_cases hc : c ≤ N
  · simp only [hc, ite_true]
    apply hits_mono
    intro n _ _ h
    cases hp : P n <;> simp_all
  · simp only [hc, ite_false]
    have h : hits (fun n => decide (c ≤ n) && P n) N ≤ hits (fun _ => false) N := by
      apply hits_mono
      intro n _ hn hp
      have hcn : ¬ c ≤ n := by omega
      simp [hcn] at hp
    simpa [hits_false] using h

-- Sum the individual finite-prefix bad-set bounds only for activated blocks.
def tailBudget (bad : Nat → Nat → Bool) (cut : Nat → Nat) (k len N : Nat) : Nat :=
  match len with
  | 0 => 0
  | l+1 => tailBudget bad cut k l N +
      if cut (k+l) ≤ N then hits (bad (k+l)) N else 0

theorem activeBad_budget (bad : Nat → Nat → Bool) (cut : Nat → Nat)
    (k len N : Nat) :
    hits (fun n => activeBad bad cut k len n) N ≤ tailBudget bad cut k len N := by
  induction len with
  | zero => simp [activeBad,tailBudget,hits_false]
  | succ l ih =>
    rw [tailBudget]
    have h := hits_or_le (fun n => activeBad bad cut k l n)
      (fun n => decide (cut (k+l) ≤ n) && bad (k+l) n) N
    have h' := activeSingle_le (bad (k+l)) (cut (k+l)) N
    change hits (fun n => activeBad bad cut k (l+1) n) N ≤ _
    simp only [activeBad] at ⊢
    omega

-- Good set with all constraints applied only after their cutoffs.
-- The cutoff condition cut j ≥ j+1 ensures that only j<n can be active.
def activatedGood (bad : Nat → Nat → Bool) (cut : Nat → Nat) (n : Nat) : Bool :=
  !activeBad bad cut 0 n n

-- Full (unconditionally imposed) intersection of the first k constraints.
def firstGood (bad : Nat → Nat → Bool) (k n : Nat) : Bool :=
  !activeBad bad (fun _ => 0) 0 k n

theorem activatedGood_iff (bad : Nat → Nat → Bool) (cut : Nat → Nat)
    (hc : ∀ j, j+1 ≤ cut j) (n : Nat) :
    activatedGood bad cut n = true ↔
      ∀ j, cut j ≤ n → bad j n = false := by
  constructor
  · intro hg j hj
    by_cases h : bad j n = true
    · have h' := (activeBad_iff bad cut 0 n n).2
        ⟨j,by omega,by have := hc j; omega,hj,h⟩
      simp [activatedGood,h'] at hg
    · cases hval : bad j n <;> simp_all
  · intro hg
    cases hval : activeBad bad cut 0 n n
    · simp [activatedGood,hval]
    · obtain ⟨j,_,_,hj,hb⟩ := (activeBad_iff bad cut 0 n n).1 hval
      have := hg j hj
      simp_all

theorem firstGood_iff (bad : Nat → Nat → Bool) (k n : Nat) :
    firstGood bad k n = true ↔ ∀ j, j < k → bad j n = false := by
  constructor
  · intro hg j hj
    by_cases h : bad j n = true
    · have h' := (activeBad_iff bad (fun _ => 0) 0 k n).2
        ⟨j,by omega,by omega,by omega,h⟩
      simp [firstGood,h'] at hg
    · cases hval : bad j n <;> simp_all
  · intro hg
    cases hval : activeBad bad (fun _ => 0) 0 k n
    · simp [firstGood,hval]
    · obtain ⟨j,_,hj,_,hb⟩ :=
        (activeBad_iff bad (fun _ => 0) 0 k n).1 hval
      have : bad j n = false := hg j (by omega)
      simp_all

-- Exact arbitrary-prefix upper bound: only the initial T integers
-- can avoid a constraint among the first k.
theorem activated_upper (bad : Nat → Nat → Bool) (cut : Nat → Nat)
    (hc : ∀ j, j+1 ≤ cut j) (k T N : Nat)
    (hT : ∀ j, j < k → cut j ≤ T) :
    hits (activatedGood bad cut) N ≤ hits (firstGood bad k) N + T := by
  have hm : hits (activatedGood bad cut) N ≤
      hits (fun n => firstGood bad k n || decide (n ≤ T)) N := by
    apply hits_mono
    intro n _ _ hg
    by_cases hn : n ≤ T
    · simp [hn]
    · have hf : firstGood bad k n = true := (firstGood_iff bad k n).2 (by
        intro j hj
        exact (activatedGood_iff bad cut hc n).1 hg j (by have := hT j hj; omega))
      simp [hf]
  have hu := hits_or_le (firstGood bad k) (fun n => decide (n ≤ T)) N
  have ht := hits_initial T N
  omega

-- Exact arbitrary-prefix lower bound: losses beyond the first k
-- constraints lie in a finite union of activated bad sets.
theorem activated_lower (bad : Nat → Nat → Bool) (cut : Nat → Nat)
    (_hc : ∀ j, j+1 ≤ cut j) (k N : Nat) :
    hits (firstGood bad k) N ≤ hits (activatedGood bad cut) N +
      tailBudget bad cut k N N := by
  have hm : hits (firstGood bad k) N ≤
      hits (fun n => activatedGood bad cut n || activeBad bad cut k N n) N := by
    apply hits_mono
    intro n hn hN hf
    by_cases hg : activatedGood bad cut n = true
    · simp [hg]
    · cases hb : activeBad bad cut 0 n n
      · simp [activatedGood,hb] at hg
      · obtain ⟨j,_,hj,hc',hbad⟩ := (activeBad_iff bad cut 0 n n).1 hb
        have hkj : k ≤ j := by
          by_cases hh : k ≤ j
          · exact hh
          · have := (firstGood_iff bad k n).1 hf j (by omega)
            simp_all
        have ht := (activeBad_iff bad cut k N n).2
          ⟨j,hkj,by omega,hc',hbad⟩
        simp [ht]
  have hu := hits_or_le (activatedGood bad cut)
    (fun n => activeBad bad cut k N n) N
  have ht := activeBad_budget bad cut k N N
  omega

-- Abstract additive valuations are evaluated only on positive inputs.
def Unbounded (S : Nat → Prop) : Prop := ∀ N, ∃ n, S n ∧ N ≤ n

theorem noActivatedProductRectangle
    (A B C : Nat → Prop) (v : Nat → Nat → Nat) (cut lo hi : Nat → Nat)
    (add : ∀ j x y, 0 < x → 0 < y → v j (x*y) = v j x + v j y)
    (avoid : ∀ x y, 0 < x → 0 < y → ∃ j, v j x = 0 ∧ v j y = 0)
    (win : ∀ j, hi j < 2 * lo j)
    (active : ∀ j n, A n → cut j ≤ n → lo j ≤ v j n ∧ v j n ≤ hi j)
    (ub : Unbounded B) (uc : Unbounded C)
    (rect : ∀ x y, B x → C y → A (x*y)) : False := by
  obtain ⟨b0,hb0,hb0p⟩ := ub 1
  obtain ⟨c0,hc0,hc0p⟩ := uc 1
  obtain ⟨j,hbv,hcv⟩ := avoid b0 c0 (by omega) (by omega)
  obtain ⟨b,hb,hbN⟩ := ub (cut j+1)
  obtain ⟨c,hc,hcN⟩ := uc (cut j+1)
  have bp : 0 < b := by omega
  have cp : 0 < c := by omega
  have h1 : cut j ≤ b*c0 := by
    have := Nat.le_mul_of_pos_right b (show 0<c0 by omega)
    omega
  have h2 : cut j ≤ b0*c := by
    have := Nat.le_mul_of_pos_left c (show 0<b0 by omega)
    omega
  have h3 : cut j ≤ b*c := by
    have := Nat.le_mul_of_pos_right b cp
    omega
  have a1 := (active j (b*c0) (rect b c0 hb hc0) h1).1
  have a2 := (active j (b0*c) (rect b0 c hb0 hc) h2).1
  have a3 := (active j (b*c) (rect b c hb hc) h3).2
  rw [add j b c0 bp (by omega), hcv, Nat.add_zero] at a1
  rw [add j b0 c (by omega) cp, hbv, Nat.zero_add] at a2
  rw [add j b c bp cp] at a3
  have := win j
  omega

theorem increasing_unbounded (f : Nat → Nat)
    (hf : ∀ n, f n < f (n+1)) :
    Unbounded (fun x => ∃ n, f n = x) := by
  have hg : ∀ n, n ≤ f n := by
    intro n
    induction n with
    | zero => omega
    | succ n ih =>
      have := hf n
      omega
  intro N
  exact ⟨f N,⟨N,rfl⟩,hg N⟩

-- A direct bridge to the original Q1.4 sequence quantifiers.
theorem noIncreasingFullProducts
    (A : Nat → Prop) (v : Nat → Nat → Nat) (cut lo hi : Nat → Nat)
    (add : ∀ j x y, 0 < x → 0 < y → v j (x*y) = v j x + v j y)
    (avoid : ∀ x y, 0 < x → 0 < y → ∃ j, v j x = 0 ∧ v j y = 0)
    (win : ∀ j, hi j < 2 * lo j)
    (active : ∀ j n, A n → cut j ≤ n → lo j ≤ v j n ∧ v j n ≤ hi j)
    (x y : Nat → Nat)
    (hx : ∀ n, x n < x (n+1))
    (hy : ∀ n, y n < y (n+1))
    (products : ∀ i j, A (x i * y j)) : False := by
  apply noActivatedProductRectangle A (fun b => ∃ i, x i = b)
    (fun c => ∃ j, y j = c) v cut lo hi add avoid win active
    (increasing_unbounded x hx) (increasing_unbounded y hy)
  rintro b c ⟨i,rfl⟩ ⟨j,rfl⟩
  exact products i j

#print axioms activatedGood_iff
#print axioms activeBad_budget
#print axioms activated_upper
#print axioms activated_lower
#print axioms noActivatedProductRectangle
#print axioms noIncreasingFullProducts

end Kus149
