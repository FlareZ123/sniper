import Std

namespace AdaptiveGolomb86

/-- Integer formulation: a may be extended by zero at nonpositive indices. -/
def bit (a : Int → Int) (n : Int) : Int := a (n+1) - a n

def runLen (a : Int → Int) (r n : Int) : Int := a (n+1) - a (n+1-r)

def corr (a S : Int → Int) (r n i : Int) : Int := a (r*n+i) - S n

theorem run_step (a : Int → Int) (r n : Int) :
    runLen a r (n+1) - runLen a r n = bit a (n+1) - bit a (n+1-r) := by
  unfold runLen bit
  have h : n+1+1-r = n+1-r+1 := by omega
  rw [h]
  omega

theorem run_difference (a : Int → Int) (r x y : Int) :
    runLen a r y - runLen a r x =
      (a (y+1)-a (x+1)) - (a (y+1-r)-a (x+1-r)) := by
  unfold runLen
  omega

theorem variation_from_counts (a : Int → Int) (r x y B : Int)
    (h₁ : 0 ≤ a (y+1)-a (x+1)) (h₂ : a (y+1)-a (x+1) ≤ B)
    (h₃ : 0 ≤ a (y+1-r)-a (x+1-r)) (h₄ : a (y+1-r)-a (x+1-r) ≤ B) :
    -B ≤ runLen a r y - runLen a r x ∧ runLen a r y - runLen a r x ≤ B := by
  rw [run_difference]
  omega

theorem adjacent_lengths (a : Int → Int) (r n : Int)
    (h₁ : 0 ≤ bit a (n+1)) (h₂ : bit a (n+1) ≤ 1)
    (h₃ : 0 ≤ bit a (n+1-r)) (h₄ : bit a (n+1-r) ≤ 1) :
    -1 ≤ runLen a r (n+1) - runLen a r n ∧ runLen a r (n+1) - runLen a r n ≤ 1 := by
  rw [run_step]
  omega

/-- Equal adaptive two-window signatures reconstruct equal local run lengths. -/
theorem reconstruct_forward (a b : Int → Int) (r x y : Int) (K : Nat)
    (h0 : runLen a r x = runLen b r y)
    (h1 : ∀ j : Nat, j ≤ K → bit a (x+(j:Int)) = bit b (y+(j:Int)))
    (h2 : ∀ j : Nat, j ≤ K → bit a (x+(j:Int)-r) = bit b (y+(j:Int)-r)) :
    ∀ j : Nat, j ≤ K → runLen a r (x+(j:Int)) = runLen b r (y+(j:Int)) := by
  intro j
  induction j with
  | zero => intro _; simpa using h0
  | succ j ih =>
    intro hj
    have hprev := ih (by omega)
    have ha := run_step a r (x+(j:Int))
    have hb := run_step b r (y+(j:Int))
    have hd := h1 (j+1) hj
    have he := h2 (j+1) hj
    have ex : x+(↑(j+1):Int) = x+(j:Int)+1 := by omega
    have ey : y+(↑(j+1):Int) = y+(j:Int)+1 := by omega
    rw [ex,ey] at hd he ⊢
    omega

theorem reconstruct_backward (a b : Int → Int) (r x y : Int) (K : Nat)
    (h0 : runLen a r x = runLen b r y)
    (h1 : ∀ j : Nat, j ≤ K → bit a (x-(j:Int)) = bit b (y-(j:Int)))
    (h2 : ∀ j : Nat, j ≤ K → bit a (x-(j:Int)-r) = bit b (y-(j:Int)-r)) :
    ∀ j : Nat, j ≤ K → runLen a r (x-(j:Int)) = runLen b r (y-(j:Int)) := by
  intro j
  induction j with
  | zero => intro _; simpa using h0
  | succ j ih =>
    intro hj
    have hp := ih (by omega)
    have ha := run_step a r (x-(↑(j+1):Int))
    have hb := run_step b r (y-(↑(j+1):Int))
    have hd := h1 j (by omega)
    have he := h2 j (by omega)
    have ex : x-(↑(j+1):Int)+1 = x-(j:Int) := by omega
    have ey : y-(↑(j+1):Int)+1 = y-(j:Int) := by omega
    rw [ex] at ha
    rw [ey] at hb
    omega

/-- Child multiplicity is an exact difference of two parent correction blocks. -/
theorem child_run (a S : Int → Int) (r n i : Int)
    (hs : S n - S (n-1) = runLen a r (n-1)) :
    runLen a r (r*n+i) = runLen a r (n-1) + corr a S r n (i+1) - corr a S r (n-1) (i+1) := by
  unfold runLen corr
  unfold runLen at hs
  have h₁ : r*n+i+1 = r*n+(i+1) := by omega
  have h₂ : r*n+(i+1)-r = r*(n-1)+(i+1) := by
    rw [Int.mul_sub, Int.mul_one]
    omega
  rw [h₁,h₂]
  omega

/-- All child bits are decoded from consecutive correction entries. -/
theorem child_bit (a S : Int → Int) (r n x u v : Int)
    (h : x = r*u+v) :
    bit a (r*n+x) = corr a S r (n+u) (v+1) - corr a S r (n+u) v := by
  unfold bit corr
  rw [Int.mul_add]
  have he : r*n+x = r*n+r*u+v := by omega
  rw [he]
  have he2 : r*n+r*u+v+1 = r*n+r*u+(v+1) := by omega
  rw [he2]
  omega

/-- The window radius < r ensures only the four stated parent blocks. -/
theorem child_blocks (r i x u v : Int) (hr : 0 < r) (hi : 0 ≤ i ∧ i < r)
    (hx : -r < x ∧ x < r) (hv : 0 ≤ v ∧ v < r)
    (hu : i+x = r*u+v) : -1 ≤ u ∧ u ≤ 1 := by
  constructor
  · by_cases hh : u ≤ -2
    ·
      have hm := Int.mul_le_mul_of_nonneg_left hh (by omega : 0 ≤ r)
      rw [show r * (-2) = -(2*r) by omega] at hm
      omega
    · omega
  · by_cases hh : 2 ≤ u
    · have hm := Int.mul_le_mul_of_nonneg_left hh (by omega : 0 ≤ r)
      rw [show r * 2 = 2*r by omega] at hm
      omega
    · omega

/-- Uniform interval sum for bounded neighboring run lengths. -/
def runSum (g : Nat → Int) : Nat → Int
  | 0 => 0
  | j+1 => runSum g j + g j

theorem run_sum_bounds (g : Nat → Int) (m : Nat) (base D : Int)
    (h : ∀ j, j < m → base-D ≤ g j ∧ g j ≤ base+D) :
    (m:Int)*(base-D) ≤ runSum g m ∧ runSum g m ≤ (m:Int)*(base+D) := by
  induction m with
  | zero => simp [runSum]
  | succ m ih =>
    have hprev := ih (fun j hj => h j (by omega))
    have hm := h m (by omega)
    have hc : (↑(m+1):Int) = (m:Int)+1 := by omega
    simp only [runSum, hc, Int.add_mul, Int.one_mul]
    omega

/-- Exact error in the reciprocal density estimate including both partial runs. -/
theorem mean_error (r m g D B α β : Int)
    (hs : r = B + β - α)
    (hB1 : m*g - m*D ≤ B) (hB2 : B ≤ m*g + m*D)
    (ha : 0 ≤ α ∧ α ≤ g+D) (hb : 0 ≤ β ∧ β ≤ g+D) :
    -(m*D+g+D) ≤ r-m*g ∧ r-m*g ≤ m*D+g+D := by
  omega

/-- Two phases cannot vary independently when their centres are r apart. -/
theorem phase_strip (r k g D B α β : Int)
    (hs : r = B + α - β)
    (hB1 : k*g-k*D ≤ B) (hB2 : B ≤ k*g+k*D) :
    α+k*g-r-k*D ≤ β ∧ β ≤ α+k*g-r+k*D := by
  omega

theorem count_difference (a : Int → Int) (r n : Int)
    (h₁ : 0 ≤ bit a n ∧ bit a n ≤ 1)
    (h₂ : 0 ≤ bit a (n-r) ∧ bit a (n-r) ≤ 1) :
    -1 ≤ runLen a r (n-1) - runLen a r n ∧ runLen a r (n-1) - runLen a r n ≤ 1 := by
  have h := run_step a r (n-1)
  have h0 : n-1+1 = n := by omega
  rw [h0] at h
  omega

#print axioms run_step
#print axioms run_difference
#print axioms variation_from_counts
#print axioms adjacent_lengths
#print axioms reconstruct_forward
#print axioms reconstruct_backward
#print axioms child_run
#print axioms child_bit
#print axioms child_blocks
#print axioms run_sum_bounds
#print axioms mean_error
#print axioms phase_strip
#print axioms count_difference

end AdaptiveGolomb86
