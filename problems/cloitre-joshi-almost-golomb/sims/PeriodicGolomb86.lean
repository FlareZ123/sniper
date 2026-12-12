import Std

namespace PeriodicGolomb86

def backSum (f : Int → Int) (n : Int) : Nat → Int
  | 0 => 0
  | k+1 => backSum f n k + f (n-(k:Int))

def weighted (f : Int → Int) (n : Int) : Nat → Int
  | 0 => 0
  | k+1 => weighted f n k + ((k:Int)+1) * f (n-((k:Int)+1))

theorem window_step (f : Int → Int) (n : Int) (k : Nat) :
    backSum f (n+1) k - backSum f n k = f (n+1)-f (n+1-(k:Int)) := by
  induction k with
  | zero => simp [backSum]
  | succ k ih =>
    simp only [backSum, Int.natCast_succ]
    have he : n+1-((k:Int)+1) = n-(k:Int) := by omega
    rw [he]
    omega

theorem weighted_step (f : Int → Int) (n : Int) (k : Nat) :
    weighted f (n+1) k-weighted f n k = backSum f n k - (k:Int)*f (n-(k:Int)) := by
  induction k with
  | zero => simp [weighted, backSum]
  | succ k ih =>
    simp only [weighted, backSum, Int.natCast_succ]
    have he : n+1-((k:Int)+1) = n-(k:Int) := by omega
    rw [he]
    simp only [Int.add_mul, Int.one_mul]
    omega

def C (f : Int → Int) (n : Int) (g : Nat) : Int := weighted f n g - g

theorem cyclic_weighted_step (f : Int → Int) (n r : Int) (g : Nat)
    (hs : backSum f n g = r) (hp : f (n-(g:Int)) = f n) :
    C f (n+1) g - C f n g = r-(g:Int)*f n := by
  unfold C
  have hw := weighted_step f n g
  rw [hs,hp] at hw
  omega

theorem linear_window_step (h : Int → Int) (t g : Int) (r : Nat)
    (hp : h (t+1) = h (t+1-(r:Int))+g) :
    backSum h (t+1) r-backSum h t r = g := by
  rw [window_step,hp]
  omega

theorem linear_window (h : Int → Int) (g : Int) (r t : Nat)
    (hp : ∀ j : Nat, j < t → h ((j:Int)+1) = h ((j:Int)+1-(r:Int))+g) :
    backSum h t r = backSum h 0 r + g*(t:Int) := by
  induction t with
  | zero => simp
  | succ t ih =>
    have hi := ih (fun j hj => hp j (by omega))
    have hx := linear_window_step h (t:Int) g r (hp t (by omega))
    simp only [Int.natCast_succ, Int.mul_add, Int.mul_one]
    omega

theorem floor_inverse (g C i t : Int) (hg : 0 < g) :
    -C+g*t ≤ i ↔ t ≤ (i+C)/g := by
  rw [Int.le_ediv_iff_mul_le hg, Int.mul_comm t g]
  omega

theorem compensate_shift (g C C' S S' r h i : Int) (hg : 0 < g)
    (hc : C' = C+h*r-g*(S'-S)) :
    S'+(i+C')/g-(S+(i+C)/g) = (i+C+h*r)/g-(i+C)/g := by
  have he : i+C' = i+C+h*r+g*(S-S') := by
    rw [hc,Int.mul_sub,Int.mul_sub]
    omega
  rw [he, Int.add_mul_ediv_left _ _ (by omega : g ≠ 0)]
  omega

theorem cyclic_congruence (g C C' n r L : Int)
    (hc : C' - C = r-g*L) :
    (C'-r*(n+1))%g = (C-r*n)%g := by
  rw [Int.emod_eq_emod_iff_emod_sub_eq_zero]
  apply Int.emod_eq_zero_of_dvd
  refine ⟨-L, ?_⟩
  rw [Int.mul_add,Int.mul_one,Int.mul_neg]
  omega

/-- A floor difference over h steps differs from h*r/g by < 1 (after clearing g). -/
theorem balanced_difference (g x r h : Int) (hg : 0 < g) :
    -g < g*((x+h*r)/g-x/g)-h*r ∧ g*((x+h*r)/g-x/g)-h*r < g := by
  have h1 := Int.emod_add_mul_ediv x g
  have h2 := Int.emod_add_mul_ediv (x+h*r) g
  have h3 := Int.emod_nonneg x (by omega : g ≠ 0)
  have h4 := Int.emod_nonneg (x+h*r) (by omega : g ≠ 0)
  have h5 := Int.emod_lt_of_pos x hg
  have h6 := Int.emod_lt_of_pos (x+h*r) hg
  rw [Int.mul_sub]
  omega

theorem one_step_balanced (g x m s r : Int) (hg : 0 < g)
    (hr : r = g*m+s) (hs : 0 ≤ s ∧ s < g) :
    (x+r)/g-x/g = m ∨ (x+r)/g-x/g = m+1 := by
  have hb := balanced_difference g x r 1 hg
  simp only [Int.one_mul] at hb
  let k := (x+r)/g-x/g
  change -g < g*k-r ∧ g*k-r < g at hb
  change k=m ∨ k=m+1
  by_cases hkm : k < m
  · have hm := Int.mul_le_mul_of_nonneg_left (show k ≤ m-1 by omega) (by omega : 0 ≤ g)
    change g*k ≤ g*(m-1) at hm
    simp only [Int.mul_sub,Int.mul_one] at hm
    omega
  · by_cases hkM : m+1 < k
    · have hm := Int.mul_le_mul_of_nonneg_left (show m+2 ≤ k by omega) (by omega : 0 ≤ g)
      change g*(m+2) ≤ g*k at hm
      rw [Int.mul_add,show g*2 = 2*g by omega] at hm
      omega
    · omega

theorem correction_vector_separates (g C C' : Int) (hg : 0 < g) (hc : C < C') :
    ∃ i : Int, 0 ≤ i ∧ i < g ∧ (i+C)/g < (i+C')/g := by
  let i := g-1-C%g
  have hi := Int.emod_lt_of_pos C hg
  have hj := Int.emod_nonneg C (by omega : g ≠ 0)
  refine ⟨i, by omega, by omega, ?_⟩
  have he : i+C = g-1+g*(C/g) := by
    dsimp [i]
    have hh := Int.emod_add_mul_ediv C g
    omega
  have hq : (i+C)/g = C/g := by
    rw [he, Int.add_mul_ediv_left _ _ (by omega : g ≠ 0), Int.ediv_eq_zero_of_lt (by omega : 0 ≤ g-1) (by omega : g-1 < g)]
    omega
  have hq' : C/g+1 ≤ (i+C')/g := by
    rw [Int.le_ediv_iff_mul_le hg,Int.add_mul,Int.one_mul,Int.mul_comm (C/g) g]
    omega
  omega

/-- Shifted correction drop over s consecutive high-run phases. -/
theorem alphabet_drop (g x r m s : Int) (hg : 0 < g) (hr : r = g*m+s) :
    g*((x+s*r)/g-x/g-s*(m+1)) < g-s*(g-s) := by
  have hb := (balanced_difference g x r s hg).2
  rw [Int.mul_sub]
  have he : g*(s*(m+1)) = s*r+s*(g-s) := by
    calc
      g*(s*(m+1)) = s*(g*(m+1)) := by rw [← Int.mul_assoc, Int.mul_comm g s, Int.mul_assoc]
      _ = s*(g*m+g) := by rw [Int.mul_add,Int.mul_one]
      _ = s*r+s*(g-s) := by rw [hr]; simp only [Int.mul_add,Int.mul_sub]; omega
  omega

theorem growth_patch (r g P : Int)
    (hg : 96*g ≤ r) (hp : 17*r ≤ 16*P) (hr0 : 68 ≤ r) :
    2*P ≤ r*(P-r-3*g) := by
  have h1 : 32*(P-r-3*g) ≥ P-r-3*g := by
    omega
  have h2 : 32*(P-r-3*g) ≥ r := by omega
  have h3 : 34*(P-r-3*g) ≥ P := by omega
  have hm := Int.mul_le_mul_of_nonneg_right hr0 (show 0 ≤ P-r-3*g by omega)
  omega

#print axioms window_step
#print axioms weighted_step
#print axioms cyclic_weighted_step
#print axioms linear_window_step
#print axioms linear_window
#print axioms floor_inverse
#print axioms compensate_shift
#print axioms cyclic_congruence
#print axioms balanced_difference
#print axioms one_step_balanced
#print axioms correction_vector_separates
#print axioms alphabet_drop
#print axioms growth_patch

end PeriodicGolomb86
