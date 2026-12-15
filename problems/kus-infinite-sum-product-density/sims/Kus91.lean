import Std

namespace Kus91

/-- Infinite subsets of the positive naturals, expressed as unbounded predicates. -/
def Unbounded (S : Nat → Prop) : Prop := ∀ M : Nat, ∃ n : Nat, M ≤ n ∧ S n

def ProductRectangle (A : Nat → Prop) : Prop :=
  ∃ B C : Nat → Prop, Unbounded B ∧ Unbounded C ∧
    ∀ b c, B b → C c → A (b*c)

def SumProductRectangle (A : Nat → Prop) : Prop :=
  ∃ B C : Nat → Prop, Unbounded B ∧ Unbounded C ∧
    ∀ b c, B b → C c → A (b+c) ∧ A (b*c)

def Increasing (x : Nat → Nat) : Prop := ∀ i, x i < x (i+1)

/-- The literal Q1.4 pattern uses all cross-products and only j<i sums.
    Indexing by zero instead of one does not change it. -/
def Q14Pattern (A : Nat → Prop) : Prop :=
  ∃ x y : Nat → Nat, Increasing x ∧ Increasing y ∧
    (∀ i, 0 < x i ∧ 0 < y i) ∧
    (∀ i j, j < i → A (x i + y j - 1)) ∧
    (∀ i j, A (x i * y j))

theorem increasing_ge (x : Nat → Nat) (hx : Increasing x) (n : Nat) : n ≤ x n := by
  induction n with
  | zero => omega
  | succ n ih =>
    have h := hx n
    omega

theorem increasing_range_unbounded (x : Nat → Nat) (hx : Increasing x) :
    Unbounded (fun n => ∃ i, x i = n) := by
  intro M
  exact ⟨x M, increasing_ge x hx M, M, rfl⟩

theorem q14_requires_product (A : Nat → Prop) (h : Q14Pattern A) : ProductRectangle A := by
  obtain ⟨x,y,hx,hy,_,_,hp⟩ := h
  refine ⟨(fun b => ∃ i, x i = b), (fun c => ∃ j, y j = c),
    increasing_range_unbounded x hx, increasing_range_unbounded y hy, ?_⟩
  intro b c hb hc
  obtain ⟨i,rfl⟩ := hb
  obtain ⟨j,rfl⟩ := hc
  exact hp i j

/-- Independent formulation of the prime-block obstruction. It assumes the
    analytic construction supplies a common anchor-free block and a late window. -/
theorem no_product_of_windows (A : Nat → Prop) (v : Nat → Nat → Nat)
    (add : ∀ j b c, 0 < b → 0 < c → v j (b*c) = v j b + v j c)
    (window : ∀ b0 c0 : Nat, 0 < b0 → 0 < c0 →
      ∃ j N lo hi : Nat, v j b0 = 0 ∧ v j c0 = 0 ∧ hi < 2*lo ∧
      (∀ n, N ≤ n → A n → lo ≤ v j n ∧ v j n ≤ hi)) :
    ¬ ProductRectangle A := by
  rintro ⟨B,C,hB,hC,hp⟩
  obtain ⟨b0,hb0,hb⟩ := hB 1
  obtain ⟨c0,hc0,hc⟩ := hC 1
  obtain ⟨j,N,lo,hi,hbzero,hczero,hgap,hw⟩ := window b0 c0 (by omega) (by omega)
  obtain ⟨b,hbN,hBb⟩ := hB (max N 1)
  obtain ⟨c,hcN,hCc⟩ := hC (max N 1)
  have hbpos : 1 ≤ b := by omega
  have hcpos : 1 ≤ c := by omega
  have h1 : N ≤ b*c0 := Nat.le_trans (show N ≤ b by omega) (by simpa using Nat.mul_le_mul_left b hc0)
  have h2 : N ≤ b0*c := Nat.le_trans (show N ≤ c by omega) (by simpa using Nat.mul_le_mul_right c hb0)
  have h3 : N ≤ b*c := Nat.le_trans (show N ≤ b by omega) (by simpa using Nat.mul_le_mul_left b hcpos)
  have hwb := (hw (b*c0) h1 (hp b c0 hBb hc)).1
  have hwc := (hw (b0*c) h2 (hp b0 c hb hCc)).1
  have hwp := (hw (b*c) h3 (hp b c hBb hCc)).2
  rw [add j b c0 (by omega) (by omega), hczero, Nat.add_zero] at hwb
  rw [add j b0 c (by omega) (by omega), hbzero, Nat.zero_add] at hwc
  rw [add j b c (by omega) (by omega)] at hwp
  omega

theorem no_q14_of_windows (A : Nat → Prop) (v : Nat → Nat → Nat)
    (add : ∀ j b c, 0 < b → 0 < c → v j (b*c) = v j b + v j c)
    (window : ∀ b0 c0 : Nat, 0 < b0 → 0 < c0 →
      ∃ j N lo hi : Nat, v j b0 = 0 ∧ v j c0 = 0 ∧ hi < 2*lo ∧
      (∀ n, N ≤ n → A n → lo ≤ v j n ∧ v j n ≤ hi)) :
    ¬ Q14Pattern A := by
  intro h
  exact no_product_of_windows A v add window (q14_requires_product A h)

/-- The exact eventual separation needed from the real-phase argument. Boolean
    true means the multiplicative sign is negative. -/
def EventualSeparation (A : Nat → Prop) (h : Nat → Bool) : Prop :=
  ∀ c a : Nat, 0 < c → 0 < a → h c = true →
    ∃ M : Nat, ∀ n : Nat, M ≤ n → A (n+a) → A (n*c) → False

theorem no_sumproduct_of_separation (A : Nat → Prop) (h : Nat → Bool)
    (hmul : ∀ b c, 0 < b → 0 < c → h (b*c) = (h b ^^ h c))
    (hneg : ∀ n, A n → h n = true)
    (hsep : EventualSeparation A h) : ¬ SumProductRectangle A := by
  rintro ⟨B,C,hB,hC,hp⟩
  obtain ⟨b0,hb0,hBb0⟩ := hB 1
  obtain ⟨c0,hc0,hCc0⟩ := hC 1
  have hb : ∀ b, 0 < b → B b → h b = false := by
    intro b hb hBb
    cases e : h b with
    | false => rfl
    | true =>
      obtain ⟨M,hM⟩ := hsep b b0 hb (by omega) e
      obtain ⟨c,hc,hCc⟩ := hC M
      have hs := (hp b0 c hBb0 hCc).1
      have ht := (hp b c hBb hCc).2
      rw [Nat.add_comm] at hs
      rw [Nat.mul_comm] at ht
      exact False.elim (hM c hc hs ht)
  have hc : ∀ c, 0 < c → C c → h c = false := by
    intro c hc hCc
    cases e : h c with
    | false => rfl
    | true =>
      obtain ⟨M,hM⟩ := hsep c c0 hc (by omega) e
      obtain ⟨b,hbN,hBb⟩ := hB M
      exact False.elim (hM b hbN (hp b c0 hBb hCc0).1 (hp b c hBb hCc).2)
  have hprod := hneg (b0*c0) (hp b0 c0 hBb0 hCc0).2
  rw [hmul b0 c0 (by omega) (by omega), hb b0 (by omega) hBb0, hc c0 (by omega) hCc0] at hprod
  contradiction

/-- On a scale where a half-turn is H, both phases lie in a window of width
    H-m. A near-half-turn displacement (either sign) is impossible. -/
theorem short_arc_separation (H m e u v : Int)
    (_he : 0 ≤ e) (hm : e < m)
    (hu : 0 ≤ u ∧ u ≤ H-m) (hv : 0 ≤ v ∧ v ≤ H-m)
    (hshift : H-e ≤ v-u ∨ v-u ≤ -H+e) : False := by
  omega

/-- Exact interpolation-error transfer: the two component cosines are almost
    opposite, and changing the mixing weights costs at most 2 times their
    change. Integer-scaled linear conclusion with all analytic bounds explicit. -/
theorem interpolated_separation (fU fV err margin : Int)
    (hU : margin < fU) (hV : margin < fV)
    (herr : err < 2*margin) (hs : fU+fV ≤ err) : False := by
  omega

/-- Fixed shifted products are handled by shifting the entire target set.
    This is exactly the transfer from the unshifted all-additive-shifts theorem. -/
def ShiftSumProductRectangle (A : Int → Prop) (z w : Int) : Prop :=
  ∃ B C : Nat → Prop, Unbounded B ∧ Unbounded C ∧
    ∀ b c, B b → C c → A ((b : Int)+(c : Int)+z) ∧ A ((b : Int)*(c : Int)+w)

def Translate (A : Int → Prop) (w : Int) : Int → Prop := fun n => A (n-w)

theorem translated_rectangle_iff (A : Int → Prop) (z w : Int) :
    ShiftSumProductRectangle (Translate A w) z w ↔
    ShiftSumProductRectangle A (z-w) 0 := by
  constructor <;> rintro ⟨B,C,hB,hC,hp⟩ <;> refine ⟨B,C,hB,hC,?_⟩
  · intro b c hb hc
    have h := hp b c hb hc
    simp only [Translate] at h
    constructor
    · have he : (↑b : Int)+↑c+z-w = ↑b+↑c+(z-w) := by omega
      exact he ▸ h.1
    · have he : (↑b : Int)*↑c+w-w = ↑b*↑c+0 := by omega
      exact he ▸ h.2
  · intro b c hb hc
    have h := hp b c hb hc
    simp only [Translate]
    constructor
    · have he : (↑b : Int)+↑c+(z-w) = ↑b+↑c+z-w := by omega
      exact he ▸ h.1
    · have he : (↑b : Int)*↑c+0 = ↑b*↑c+w-w := by omega
      exact he ▸ h.2

#print axioms increasing_ge
#print axioms q14_requires_product
#print axioms no_product_of_windows
#print axioms no_q14_of_windows
#print axioms no_sumproduct_of_separation
#print axioms short_arc_separation
#print axioms interpolated_separation
#print axioms translated_rectangle_iff

end Kus91
