import Std

/-! Independent ratio-bound proof for the normalized Mittag-Leffler
polynomials in Dencil (arXiv:2612.04540v1), Proposition 12.5.
No mathlib, no sorry, no native_decide. -/
namespace Dencil31

set_option maxHeartbeats 1000000
set_option linter.unusedSimpArgs false
abbrev Coeff := Nat → Rat

def NN (f : Coeff) : Prop := ∀ j, 0 ≤ f j

def Ratio (f : Coeff) (b : Rat) : Prop := ∀ j, f (j+1) ≤ b * f j

def Shift (f : Coeff) : Coeff
  | 0 => 0
  | j+1 => f j

def lin (a b : Rat) (f : Coeff) : Coeff := fun j => a*f j + b*Shift f j

def mix (a b : Rat) (f g : Coeff) : Coeff := fun j => a*f j+b*g j

def unit : Coeff := fun j => if j=0 then 1 else 0

-- A factor 1+c*t preserves ratio inequalities in all degrees except
-- the first, where the ratio increases by c for a positive constant.
theorem lin_tail (f : Coeff) (b c : Rat) (h : Ratio f b) (hc : 0 ≤ c)
    (j : Nat) : lin 1 c f (j+2) ≤ b * lin 1 c f (j+1) := by
  have h1 := h j
  have h2 := h (j+1)
  have h3 := Rat.mul_le_mul_of_nonneg_left h1 hc
  simp [lin,Shift]
  grind

theorem nn_lin (f : Coeff) (c : Rat) (h : NN f) (hc : 0 ≤ c) : NN (lin 1 c f) := by
  intro j
  cases j with
  | zero => simpa [lin,Shift,Rat.add_zero] using h 0
  | succ j => simp [lin,Shift]; exact Rat.add_nonneg (h (j+1)) (Rat.mul_nonneg hc (h j))

theorem nn_mix (a b : Rat) (f g : Coeff) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hf : NN f) (hg : NN g) : NN (mix a b f g) := by
  intro j
  exact Rat.add_nonneg (Rat.mul_nonneg ha (hf j)) (Rat.mul_nonneg hb (hg j))

theorem weaken (f : Coeff) (b B : Rat) (h : Ratio f b) (hf : NN f) (hle : b ≤ B) : Ratio f B := by
  intro j
  exact Rat.le_trans (h j) (Rat.mul_le_mul_of_nonneg_right hle (hf j))

theorem ratio_mix_tail (a b B : Rat) (f g : Coeff) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hf : Ratio f B) (hg : Ratio g B) (j : Nat) :
    mix a b (lin 1 2 f) g (j+2) ≤ B * mix a b (lin 1 2 f) g (j+1) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left (lin_tail f B 2 hf (by decide) j) ha
  have h2 := Rat.mul_le_mul_of_nonneg_left (hg (j+1)) hb
  simp [mix]
  grind

-- For a convex combination with the same unit constant, first ratio
-- control is exactly a weighted average. Separate this from the tail.
theorem ratio_mix_first (a b r s B : Rat) (f g : Coeff)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hsum : a+b=1)
    (hf0 : f 0=1) (hg0 : g 0=1) (hf1 : f 1 ≤ r) (hg1 : g 1 ≤ s)
    (hmargin : a*(r+2)+b*s ≤ B) :
    mix a b (lin 1 2 f) g 1 ≤ B * mix a b (lin 1 2 f) g 0 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hf1 ha
  have h2 := Rat.mul_le_mul_of_nonneg_left hg1 hb
  simp [mix,lin,Shift,hf0,hg0,Rat.add_zero,hsum]
  have he : a*(f 1+2)+b*g 1 ≤ a*(r+2)+b*s := by grind
  exact Rat.le_trans he hmargin

-- Pair indexed by k: E_k=(2k+1)J_(2k)/2 and O_k=(2k+1)J_(2k+1)/2.
-- At k=0 E_0 is a harmless dummy; its coefficient is zero in E_1.
def eo : Nat → Coeff × Coeff
  | 0 => (unit,unit)
  | k+1 =>
    let x := eo k
    let m : Rat := 2*(k:Rat)+1
    let e := mix (1/m) ((m-1)/m) (lin 1 2 x.2) x.1
    let o := mix (1/(m+3)) ((m+2)/(m+3)) (lin 1 2 e) x.2
    (e,o)

def E (k : Nat) : Coeff := (eo k).1

def O (k : Nat) : Coeff := (eo k).2

theorem E_step (k : Nat) : E (k+1) =
    mix (1/(2*(k:Rat)+1)) (2*(k:Rat)/(2*(k:Rat)+1)) (lin 1 2 (O k)) (E k) := by
  unfold E O
  simp [eo]
  congr 1
  grind

theorem O_step (k : Nat) : O (k+1) =
    mix (1/(2*(k:Rat)+4)) ((2*(k:Rat)+3)/(2*(k:Rat)+4)) (lin 1 2 (E (k+1))) (O k) := by
  unfold E O
  simp [eo]
  congr 1 <;> grind

theorem eo_nn_one (k : Nat) : NN (E k) ∧ NN (O k) ∧ E k 0=1 ∧ O k 0=1 := by
  induction k with
  | zero =>
    have h : NN unit := by intro j; by_cases hj : j=0 <;> simp [unit,hj] <;> decide
    exact ⟨h,h,by decide +kernel,by decide +kernel⟩
  | succ k ih =>
    obtain ⟨he,ho,he0,ho0⟩ := ih
    have hk : (0:Rat) ≤ (k:Rat) := by exact Rat.natCast_nonneg
    let m : Rat := 2*(k:Rat)+1
    have hm : 0 < m := by dsimp [m]; grind
    have hm' : 0 ≤ m-1 := by dsimp [m]; grind
    have hm3 : 0 < m+3 := by grind
    have hm2 : 0 ≤ m+2 := by grind
    have ha : 0 ≤ 1/m := Rat.mul_nonneg (by decide) (Rat.le_of_lt (Rat.inv_pos.mpr hm))
    have hb : 0 ≤ (m-1)/m := Rat.mul_nonneg hm' (Rat.le_of_lt (Rat.inv_pos.mpr hm))
    have hc : 0 ≤ 1/(m+3) := Rat.mul_nonneg (by decide) (Rat.le_of_lt (Rat.inv_pos.mpr hm3))
    have hd : 0 ≤ (m+2)/(m+3) := Rat.mul_nonneg hm2 (Rat.le_of_lt (Rat.inv_pos.mpr hm3))
    have hs : 1/m+(m-1)/m=1 := by grind
    have ht : 1/(m+3)+(m+2)/(m+3)=1 := by grind
    have hEnn : NN (E (k+1)) := by
      change NN (mix (1/m) ((m-1)/m) (lin 1 2 (O k)) (E k))
      exact nn_mix _ _ _ _ ha hb (nn_lin _ _ ho (by decide)) he
    have hE0 : E (k+1) 0=1 := by
      change mix (1/m) ((m-1)/m) (lin 1 2 (O k)) (E k) 0=1
      simp [mix,lin,Shift,he0,ho0,Rat.add_zero,hs]
    have hOnn : NN (O (k+1)) := by
      change NN (mix (1/(m+3)) ((m+2)/(m+3)) (lin 1 2 (E (k+1))) (O k))
      exact nn_mix _ _ _ _ hc hd (nn_lin _ _ hEnn (by decide)) ho
    have hO0 : O (k+1) 0=1 := by
      change mix (1/(m+3)) ((m+2)/(m+3)) (lin 1 2 (E (k+1))) (O k) 0=1
      simp [mix,lin,Shift,hE0,ho0,Rat.add_zero,ht]
    exact ⟨hEnn,hOnn,hE0,hO0⟩

-- Support cutoff: only needed for exact base checks, not induction of
-- ratio. E_k has degree <=2k-1, O_k <=2k, for k>=1.
def Cutoff (f : Coeff) (d : Nat) : Prop := ∀ j, d<j → f j=0

theorem cutoff_lin (f : Coeff) (c : Rat) (d : Nat) (h : Cutoff f d) : Cutoff (lin 1 c f) (d+1) := by
  intro j hj
  cases j with
  | zero => omega
  | succ j => simp [lin,Shift,h (j+1) (by omega),h j (by omega),Rat.add_zero]

theorem cutoff_mix (a b : Rat) (f g : Coeff) (d : Nat) (h : Cutoff f d) (i : Cutoff g d) : Cutoff (mix a b f g) d := by
  intro j hj
  simp [mix,h j hj,i j hj,Rat.add_zero]

theorem cutoff_weaken (f : Coeff) (d e : Nat) (h : Cutoff f d) (hle : d≤e) : Cutoff f e := by
  intro j hj; exact h j (by omega)

theorem eo_cutoff (k : Nat) : Cutoff (E (k+1)) (2*k+1) ∧ Cutoff (O (k+1)) (2*k+2) := by
  induction k with
  | zero =>
    have hu : Cutoff unit 0 := by intro j h; simp [unit,show j≠0 by omega]
    have he : Cutoff (E 1) 1 := by
      change Cutoff (mix _ _ (lin 1 2 unit) unit) 1
      exact cutoff_mix _ _ _ _ _ (cutoff_lin _ _ _ hu) (cutoff_weaken _ _ _ hu (by omega))
    have ho : Cutoff (O 1) 2 := by
      change Cutoff (mix _ _ (lin 1 2 (E 1)) unit) 2
      exact cutoff_mix _ _ _ _ _ (cutoff_lin _ _ _ he) (cutoff_weaken _ _ _ hu (by omega))
    exact ⟨he,ho⟩
  | succ k ih =>
    obtain ⟨he,ho⟩ := ih
    have he' : Cutoff (E (k+2)) (2*(k+1)+1) := by
      rw [E_step (k+1)]
      have h := cutoff_lin _ 2 _ ho
      exact cutoff_mix _ _ _ _ _ (cutoff_weaken _ _ _ h (by omega)) (cutoff_weaken _ _ _ he (by omega))
    have ho' : Cutoff (O (k+2)) (2*(k+1)+2) := by
      rw [O_step (k+1)]
      have h := cutoff_lin _ 2 _ he'
      exact cutoff_mix _ _ _ _ _ (cutoff_weaken _ _ _ h (by omega)) (cutoff_weaken _ _ _ ho (by omega))
    exact ⟨he',ho'⟩

-- We use the exact base k=2, with E_2=1+7t/3+t^2+2t^3/3,
-- O_2=1+14t/9+16t^2/9+4t^3/9+2t^4/9.
theorem eo_base : Ratio (E 2) (7/3) ∧ Ratio (O 2) (7/3) := by
  constructor
  · intro j
    by_cases hj : j<3
    · have h : ∀ i : Fin 3, E 2 (i.val+1) ≤ (7/3:Rat)*E 2 i.val := by decide +kernel
      exact h ⟨j,hj⟩
    · have hc := (eo_cutoff 1).1 (j+1) (by omega)
      rw [hc]
      exact Rat.mul_nonneg (by decide +kernel) ((eo_nn_one 2).1 j)
  · intro j
    by_cases hj : j<4
    · have h : ∀ i : Fin 4, O 2 (i.val+1) ≤ (7/3:Rat)*O 2 i.val := by decide +kernel
      exact h ⟨j,hj⟩
    · have hc := (eo_cutoff 1).2 (j+1) (by omega)
      rw [hc]
      exact Rat.mul_nonneg (by decide +kernel) ((eo_nn_one 2).2.1 j)

def cap (k : Nat) : Rat := 7/3+2*(k:Rat)/5-4/5

-- Key new all-degree bound, replacing all harmonic-sum calculations.
theorem eo_ratio (k : Nat) : 2≤k → Ratio (E k) (cap k) ∧ Ratio (O k) (cap k) := by
  induction k with
  | zero => omega
  | succ k ih =>
    intro hk
    by_cases hk2 : k=1
    · subst k
      have hc : cap 2 = 7/3 := by decide +kernel
      simpa [hc] using eo_base
    have h2 : 2≤k := by omega
    obtain ⟨he,ho⟩ := ih h2
    obtain ⟨hen, hon,he0,ho0⟩ := eo_nn_one k
    let m : Rat := 2*(k:Rat)+1
    let b := cap k
    let B := cap (k+1)
    have hkr : (2:Rat) ≤ (k:Rat) := by exact_mod_cast h2
    have hm : 5 ≤ m := by dsimp [m]; grind
    have hmp : 0<m := by grind
    have hm3 : 0<m+3 := by grind
    have hinc : B=b+2/5 := by dsimp [B,b,cap]; push_cast; grind
    have hbB : b≤B := by grind
    have ha : 0≤1/m := Rat.mul_nonneg (by decide) (Rat.le_of_lt (Rat.inv_pos.mpr hmp))
    have hb : 0≤(m-1)/m := Rat.mul_nonneg (by grind) (Rat.le_of_lt (Rat.inv_pos.mpr hmp))
    have hc : 0≤1/(m+3) := Rat.mul_nonneg (by decide) (Rat.le_of_lt (Rat.inv_pos.mpr hm3))
    have hd : 0≤(m+2)/(m+3) := Rat.mul_nonneg (by grind) (Rat.le_of_lt (Rat.inv_pos.mpr hm3))
    have hs : 1/m+(m-1)/m=1 := by grind
    have ht : 1/(m+3)+(m+2)/(m+3)=1 := by grind
    have marginE : (1/m)*(b+2)+((m-1)/m)*b≤B := by
      apply Rat.le_of_mul_le_mul_right (c:=m) _ hmp
      have h : ((1/m)*(b+2)+((m-1)/m)*b)*m = b*m+2 := by grind
      rw [h,hinc]
      have h' := Rat.mul_le_mul_of_nonneg_right hm (by decide +kernel : (0:Rat) ≤ 2/5)
      grind
    have marginO : (1/(m+3))*(B+2)+((m+2)/(m+3))*b≤B := by
      apply Rat.le_of_mul_le_mul_right (c:=m+3) _ hm3
      have h : ((1/(m+3))*(B+2)+((m+2)/(m+3))*b)*(m+3) = B+2+(m+2)*b := by grind
      rw [h,hinc]
      have h' := Rat.mul_le_mul_of_nonneg_right hm (by decide +kernel : (0:Rat) ≤ 2/5)
      grind
    have hE : Ratio (E (k+1)) B := by
      change Ratio (mix (1/m) ((m-1)/m) (lin 1 2 (O k)) (E k)) B
      intro j
      cases j with
      | zero => exact ratio_mix_first _ _ _ _ _ _ _ ha hb hs ho0 he0 (by simpa [ho0] using ho 0) (by simpa [he0] using he 0) marginE
      | succ j => exact ratio_mix_tail _ _ _ _ _ ha hb (weaken _ _ _ ho hon hbB) (weaken _ _ _ he hen hbB) j
    have hE0 := (eo_nn_one (k+1)).2.2.1
    have hO : Ratio (O (k+1)) B := by
      change Ratio (mix (1/(m+3)) ((m+2)/(m+3)) (lin 1 2 (E (k+1))) (O k)) B
      intro j
      cases j with
      | zero => exact ratio_mix_first _ _ _ _ _ _ _ hc hd ht hE0 ho0 (by simpa [hE0] using hE 0) (by simpa [ho0] using ho 0) marginO
      | succ j => exact ratio_mix_tail _ _ _ _ _ hc hd hE (weaken _ _ _ ho hon hbB) j
    exact ⟨hE,hO⟩

#print axioms eo_ratio
end Dencil31
