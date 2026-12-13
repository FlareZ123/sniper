import Std

/-! Supporting algebra and index lemmas for Liu--Xiao Q4.1.
    Integer-valued coefficient abstractions, not a full formalization of the
    binomial identity, the real-parameter extension, or the double PLC theorem. -/
namespace LiuXiao45

theorem pascalUniqueness (B C : Nat → Nat → Int) (alpha : Nat)
    (base : ∀ k, B 0 k = C 0 k) (zero : ∀ c, B c 0 = C c 0)
    (br : ∀ c k, B (c+1) (k+1) = B c (k+1) + B (c+alpha) k)
    (cr : ∀ c k, C (c+1) (k+1) = C c (k+1) + C (c+alpha) k) :
    ∀ k c, B c k = C c k := by
  intro k
  induction k with
  | zero => exact zero
  | succ k ih =>
    intro c
    induction c with
    | zero => exact base _
    | succ c ic => rw [br, cr, ic, ih]

theorem affineRatioStep (a b d i k : Int)
    (ha : 0 ≤ a) (hb : 1 ≤ b) (hi : i ≤ d) :
    (k+i)*(a+(b-1)*d+b*(k+1)+i) ≤
    (k+1+i)*(a+(b-1)*d+b*k+i) := by
  have h : 0 ≤ (b-1)*(d-i) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem sumMapNonneg (xs : List Int) (f : Int → Int)
    (hf : ∀ i, i ∈ xs → 0 ≤ f i) : 0 ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons]
    have ha := hf a (by simp)
    have ht := ih (fun i hi => hf i (by simp [hi]))
    omega

theorem tailNonneg (xs : List (Int × Int)) (P H K : Int → Int) (S L : Int)
    (hinds : ∀ p, p ∈ xs → p.2 < L ∧ L ≤ p.1)
    (hr : ∀ i j, j ≤ i → H i * P j ≤ P i * H j)
    (hk : ∀ i, 0 ≤ K i) :
    0 ≤ (xs.map (fun p => (P p.1 * H p.2 - H p.1 * P p.2) * K (S-p.1-p.2))).sum := by
  induction xs with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons,List.sum_cons]
    have hh := hinds a (by simp)
    have ha := Int.mul_nonneg (Int.sub_nonneg.mpr (hr a.1 a.2 (by omega))) (hk (S-a.1-a.2))
    have ht := ih (fun p hp => hinds p (by simp [hp]))
    omega

theorem reflectionBounds (L U t i S delta : Int)
    (ht : 0 ≤ t) (hL : 0 ≤ L) (hd : 0 ≤ delta) (hS : S = L+U+delta)
    (hi0 : 0 ≤ i) (_hi1 : i ≤ S-t)
    (hi2 : L-t ≤ i) (hi3 : i ≤ U-t)
    (hnot : ¬ (L ≤ i ∧ i ≤ U)) :
    let j := L+U-t-i
    0 ≤ j ∧ j ≤ S-t ∧ L ≤ j ∧ j ≤ U ∧
      ¬ (L-t ≤ j ∧ j ≤ U-t) ∧ i < j ∧ S-t-i = j+delta ∧ S-t-j = i+delta := by
  dsimp
  omega

theorem reflectionInjective (L U t i j : Int)
    (h : L+U-t-i = L+U-t-j) : i = j := by omega

theorem reflectionWeight (P H : Int → Int) (S t i j delta : Int)
    (hr : ∀ u v, u ≤ v → P u * H (v+delta) ≤ P v * H (u+delta))
    (hij : i ≤ j) (hi : S-t-i = j+delta) (hj : S-t-j = i+delta) :
    P i * H (S-t-i) ≤ P j * H (S-t-j) := by
  rw [hi, hj]
  exact hr i j hij

theorem boundaryExchange (F H : Int → Int) (A B L S : Int)
    (h : L = S-B) (hle : L-1 ≤ A)
    (hr : ∀ u v, u ≤ v → F u * H (v+(B-A+1)) ≤ F v * H (u+(B-A+1))) :
    F (L-1) * H (B+1) ≤ F A * H (S-A) := by
  have hh := hr (L-1) A hle
  have h1 : A+(B-A+1) = B+1 := by omega
  have h2 : L-1+(B-A+1) = S-A := by omega
  rw [h1,h2] at hh
  exact hh

end LiuXiao45
