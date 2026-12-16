import Std

namespace BellHalfGap47

-- Pascal convention from Agent26's independent KK support proof.
-- B(j,g) = binomial(j+g,j).
def B : Nat -> Nat -> Int
  | 0, _ => 1
  | _+1, 0 => 1
  | j+1, g+1 => B j (g+1) + B (j+1) g

theorem B_pos (j g : Nat) : 0 < B j g := by
  match j, g with
  | 0, _ => simp [B]
  | _+1, 0 => simp [B]
  | j+1, g+1 =>
    rw [B]
    have h1 := B_pos j (g+1)
    have h2 := B_pos (j+1) g
    omega
termination_by j + g

theorem B_one (g : Nat) : B 1 g = (g : Int) + 1 := by
  induction g with
  | zero => simp [B]
  | succ g ih => simp only [B, ih, Int.natCast_succ]; omega

theorem B_right_one (j : Nat) : B j 1 = (j : Int) + 1 := by
  induction j with
  | zero => simp [B]
  | succ j ih => simp only [B, ih, Int.natCast_succ]

theorem slope_cross (j g : Nat) :
    ((j : Int)+1) * B (j+1) g = ((g : Int)+1) * B j (g+1) := by
  match j, g with
  | 0, g => simp [B_one, B]
  | j+1, 0 => simp [B_right_one, B]
  | j+1, g+1 =>
    have h1 := slope_cross (j+1) g
    have h2 := slope_cross j (g+1)
    simp only [Int.natCast_succ] at h1 h2 ⊢
    rw [B.eq_3 (j+1) g, B.eq_3 j (g+1)]
    grind
termination_by j + g

def A (j g : Nat) : Int := B (j+1) g
def K (j : Nat) : Nat -> Int
  | 0 => 0
  | g+1 => B (j+2) g

theorem A_pos (j g : Nat) : 0 < A j g := B_pos (j+1) g

theorem K_nonneg (j g : Nat) : 0 <= K j g := by
  cases g with
  | zero => exact Int.le_refl _
  | succ g => exact Int.le_of_lt (B_pos (j+2) g)

theorem A_step (j g : Nat) : A j (g+1) = A j g + B j (g+1) := by
  unfold A
  rw [B.eq_3 j g]
  omega

theorem K_step (j g : Nat) : K j (g+1) = K j g + A j g := by
  cases g with
  | zero => simp [K, A, B]
  | succ g => simp only [K, A]; rw [B.eq_3 (j+1) g]; exact Int.add_comm ..

theorem K_cross (j g : Nat) :
    ((j : Int)+2) * K j g = (g : Int) * A j g := by
  cases g with
  | zero => simp [K]
  | succ g =>
    have hs := slope_cross (j+1) g
    simp only [A, K, Int.natCast_succ] at hs ⊢
    grind

theorem base_cross (j g : Nat) :
    ((j : Int)+(g : Int)+1) * B j g = ((j : Int)+1)*A j g := by
  cases g with
  | zero =>
    have hb : B j 0 = 1 := by cases j <;> simp [B]
    simp [B, A, hb]
  | succ g =>
    have hs := slope_cross j g
    rw [A_step]
    simp only [A, Int.natCast_succ] at hs ⊢
    grind

theorem B_step_le (j g : Nat) : B j g <= B j (g+1) := by
  cases j with
  | zero => simp [B]
  | succ j =>
    rw [B.eq_3]
    have hp := B_pos j (g+1)
    omega

theorem B_mono_add (j g t : Nat) : B j g <= B j (g+t) := by
  induction t with
  | zero => simp
  | succ t ih => exact Int.le_trans ih (B_step_le j (g+t))

theorem A_growth (j g t : Nat) :
    A j g + (t : Int)*B j g <= A j (g+t) := by
  induction t with
  | zero => simp
  | succ t ih =>
    have hm := B_mono_add j g (t+1)
    have hs := A_step j (g+t)
    simp only [Int.natCast_succ, Nat.add_succ] at hm ⊢
    rw [hs]
    grind

def tri : Nat -> Int
  | 0 => 0
  | t+1 => tri t + (t : Int)

theorem tri_formula (t : Nat) : 2*tri t = (t : Int)*((t : Int)-1) := by
  induction t with
  | zero => simp [tri]
  | succ t ih => simp only [tri, Int.natCast_succ]; grind

theorem K_growth (j g t : Nat) :
    K j g + (t : Int)*A j g + tri t * B j g <= K j (g+t) := by
  induction t with
  | zero => simp [tri]
  | succ t ih =>
    have ha := A_growth j g t
    simp only [Nat.add_succ, Int.natCast_succ, tri]
    rw [K_step]
    grind

-- The only nonlinear scalar estimate. r is a positive actual rank;
-- x=t-1 where t is the number of increments included in the tail.
theorem scalar (r g x : Int) (hr : 1 <= r) (hg : 0 <= g) (hx : 0 <= x) :
    2*(r+g)*(r+1)*x <= 4*g*(r+g)+r*(r+1)*x*(x+1) := by
  by_cases h0 : x = 0
  · subst x
    have hp := Int.mul_nonneg hg (show 0 <= r+g by omega)
    grind
  by_cases h1 : x = 1
  · subst x
    have hp := Int.mul_nonneg hg (show 0 <= r+2*g-1 by omega)
    grind
  have h2 : 2 <= x := by omega
  have ha := Int.mul_nonneg (show 0 <= r by omega) (show 0 <= x-2 by omega)
  have hb := Int.mul_nonneg (show 0 <= r-1 by omega) hx
  have hc : 0 <= 4*r*(x-1)-(r+1)*x := by grind
  have hd := Int.mul_nonneg (Int.mul_nonneg (show 0 <= r+1 by omega) hx) hc
  have he := Int.sq_nonneg (4*g-(r+1)*x)
  have hf := Int.mul_nonneg (show 0 <= r by omega) hg
  grind

-- Tail growth absorbs the possible one-half-binomial gap.
theorem absorb (j g x : Nat) :
    (x : Int)*A j g <= 2*K j g+tri (x+1)*B j g := by
  let r : Int := (j : Int)+1
  let z : Int := (g : Int)
  let w : Int := (x : Int)
  let a := A j g
  let k := K j g
  let b := B j g
  let tr := tri (x+1)
  have hr : 1 <= r := by dsimp [r]; omega
  have hz : 0 <= z := by dsimp [z]; omega
  have hw : 0 <= w := by dsimp [w]; omega
  have ha : 0 < a := A_pos j g
  have hbc : (r+z)*b=r*a := by dsimp [r,z,b,a]; have hh := base_cross j g; grind
  have hkc : (r+1)*k=z*a := by dsimp [r,z,k,a]; have hh := K_cross j g; grind
  have ht : 2*tr=w*(w+1) := by dsimp [tr,w]; have hh := tri_formula (x+1); simp only [Int.natCast_succ] at hh; grind
  have hh := scalar r z w hr hz hw
  have hmul := Int.mul_le_mul_of_nonneg_right hh (Int.le_of_lt ha)
  have hfac : 0 < 2*(r+z)*(r+1) := by
    apply Int.mul_pos
    · exact Int.mul_pos (by decide) (by omega)
    · omega
  have hid : (4*z*(r+z)+r*(r+1)*w*(w+1))*a = (2*(r+z)*(r+1))*(2*k+tr*b) := by
    have hc1 := congrArg (fun y : Int => 4*(r+z)*y) hkc
    have hc2 := congrArg (fun y : Int => (r+1)*(w*(w+1))*y) hbc
    have hc3 := congrArg (fun y : Int => (r+z)*(r+1)*b*y) ht
    grind
  rw [hid] at hmul
  have hid2 : 2*(r+z)*(r+1)*w*a = (2*(r+z)*(r+1))*(w*a) := by grind
  rw [hid2] at hmul
  exact Int.le_of_mul_le_mul_left hmul hfac

-- j is zero-indexed lower rank, so its actual rank is j+1.
theorem local_half (j g h : Nat) (hg : g <= h) :
    (2*(h : Int)-1)*A j g - 2*((j : Int)+3)*K j g <= K j h := by
  obtain ⟨t, ht⟩ := Nat.exists_eq_add_of_le hg
  subst h
  have hc := K_cross j g
  have hk := K_nonneg j g
  cases t with
  | zero => simp only [Nat.add_zero]; have ha := A_pos j g; grind
  | succ x =>
    have h1 := absorb j g x
    have h2 := K_growth j g (x+1)
    simp only [Int.natCast_add, Int.natCast_succ] at h2 ⊢
    grind

def sumN : Nat -> (Nat -> Int) -> Int
  | 0, _ => 0
  | n+1, f => sumN n f + f n

theorem sumN_le (n : Nat) (f g : Nat -> Int) (h : ∀ j, j < n -> f j <= g j) :
    sumN n f <= sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    simp only [sumN]
    exact Int.add_le_add (ih (fun j hj => h j (by omega))) (h n (by omega))

theorem sumN_linear (n : Nat) (p q : Int) (f g : Nat -> Int) :
    sumN n (fun j => p * f j - q * g j) = p * sumN n f - q * sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih]; grind

theorem rank_step (n h : Nat) : A (n+1) h = A n h + K n h := by
  cases h with
  | zero => simp [A,B,K]
  | succ h => simp only [A,K]; rw [B.eq_3]

theorem hockey (n h : Nat) : sumN n (fun j => K j h) = A n h - ((h : Int)+1) := by
  induction n with
  | zero => simp only [sumN, A, Nat.zero_add]; rw [B_one]; omega
  | succ n ih => simp only [sumN, ih]; rw [rank_step]; grind

def optA (j : Nat) (g : Option Nat) : Int := match g with
  | none => 0
  | some g => A j g

def optK (j : Nat) (g : Option Nat) : Int := match g with
  | none => 0
  | some g => K j g

def totalA (n h : Nat) (f : Nat -> Option Nat) : Int := A n h + sumN n (fun j => optA j (f j))
def totalK (n h : Nat) (f : Nat -> Option Nat) : Int := K n h + sumN n (fun j => optK j (f j))

-- Stronger than admissible digits: only upper gap bounds are required.
-- n+1=i, h=m-i, totalA=a, totalK=K_i(a).
theorem uniform_half_gap (n h : Nat) (f : Nat -> Option Nat)
    (hf : ∀ j, j < n -> ∀ g, f j = some g -> g <= h) :
    ((2*(h : Int)-1)*totalA n h f)+((h : Int)+1) <= 2*((n : Int)+2)*totalK n h f := by
  have hl := sumN_le n
      (fun j => (2*(h : Int)-1)*optA j (f j) - 2*((n : Int)+2)*optK j (f j))
      (fun j => K j h) (by
    intro j hj
    cases he : f j with
    | none => simpa [optA,optK] using K_nonneg j h
    | some g =>
      simp only [optA,optK]
      have hp := K_nonneg j g
      have hm := Int.mul_nonneg (show 0 <= (n : Int)-(j : Int)-1 by omega) hp
      have ha := local_half j g h (hf j hj g he)
      grind)
  rw [sumN_linear,hockey] at hl
  have hc := K_cross n h
  unfold totalA totalK
  grind

#print axioms BellHalfGap47.scalar
#print axioms BellHalfGap47.absorb
#print axioms BellHalfGap47.local_half
#print axioms BellHalfGap47.uniform_half_gap

end BellHalfGap47
