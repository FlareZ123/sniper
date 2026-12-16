import Std

namespace ThreefoldPrimeAgent2

-- The truncated binomial on integers is zero below the natural support.
def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => choose n k + choose n (k+1)

theorem choose_pos_iff (n k : Nat) : 0 < choose n k ↔ k ≤ n := by
  induction n generalizing k with
  | zero => cases k <;> simp [choose]
  | succ n ih =>
    cases k with
    | zero => simp [choose]
    | succ k =>
      have h1 := ih k
      have h2 := ih (k+1)
      simp only [choose]
      omega

def bc (x : Int) (m : Nat) : Int := if 0 ≤ x then (choose x.toNat m : Int) else 0

theorem bc_nonneg (x : Int) (m : Nat) : 0 ≤ bc x m := by
  unfold bc
  split <;> omega

theorem bc_pos_iff (x : Int) (m : Nat) : 0 < bc x m ↔ (m : Int) ≤ x := by
  unfold bc
  split
  next hx =>
    have h := choose_pos_iff x.toNat m
    have ht := Int.toNat_of_nonneg hx
    omega
  next hx => omega

theorem bc_pascal (x : Int) (m : Nat) : bc (x+1) (m+1) = bc x (m+1) + bc x m := by
  by_cases hx : 0 ≤ x
  · have hx1 : 0 ≤ x+1 := by omega
    have hn : (x+1).toNat = x.toNat+1 := by omega
    simp [bc, hx, hx1, hn, choose, Int.add_comm]
  · by_cases hx1 : 0 ≤ x+1
    · have h : x+1 = 0 := by omega
      simp [bc, hx, h, choose]
    · simp [bc, hx, hx1]

def a (d : Nat) (x : Int) : Int := bc x d + 2 * bc x (d+1)

def g (d : Nat) (x : Int) : Int := a d x + 2 * a d ((d : Int)-1-x)

def slope (f : Int → Int) (x : Int) : Int := f (x+1) - f x

def curv (f : Int → Int) (x : Int) : Int := f (x+1) - 2*f x + f (x-1)

theorem a_diff (d : Nat) (x : Int) : a (d+1) (x+1) - a (d+1) x = a d x := by
  have h1 := bc_pascal x d
  have h2 := bc_pascal x (d+1)
  unfold a
  omega

theorem a_curv (d : Nat) (x : Int) : curv (a (d+2)) x = a d (x-1) := by
  have h1 := a_diff (d+1) x
  have h2 := a_diff (d+1) (x-1)
  have h3 := a_diff d (x-1)
  have hx : x-1+1 = x := by omega
  simp only [hx] at h2 h3
  change a (d+2) (x+1) - a (d+2) x = a (d+1) x at h1
  change a (d+2) x - a (d+2) (x-1) = a (d+1) (x-1) at h2
  unfold curv
  omega

theorem a_nonneg (d : Nat) (x : Int) : 0 ≤ a d x := by
  have h1 := bc_nonneg x d
  have h2 := bc_nonneg x (d+1)
  unfold a
  omega

theorem a_pos_iff (d : Nat) (x : Int) : 0 < a d x ↔ (d : Int) ≤ x := by
  have h1 := bc_pos_iff x d
  have h2 := bc_pos_iff x (d+1)
  have h3 := bc_nonneg x d
  have h4 := bc_nonneg x (d+1)
  unfold a
  omega

theorem g_curv (d : Nat) (x : Int) : curv (g (d+2)) x = a d (x-1) + 2*a d ((d : Int)-x) := by
  have h1 := a_curv d x
  have h2 := a_curv d ((d+2 : Nat) - 1 - x)
  unfold curv at h1 h2 ⊢
  unfold g
  -- Align reflection arguments before using the two curvature identities.
  have h3 : ((d+2 : Nat) : Int)-1-(x+1) = (d : Int)-x := by omega
  have h4 : ((d+2 : Nat) : Int)-1-x = (d : Int)+1-x := by omega
  have h5 : ((d+2 : Nat) : Int)-1-(x-1) = (d : Int)+2-x := by omega
  have h6 : ((d+2 : Nat) : Int)-1-x+1 = (d : Int)+2-x := by omega
  have h7 : ((d+2 : Nat) : Int)-1-x-1 = (d : Int)-x := by omega
  rw [h3,h4,h5]
  rw [h6,h7,h4] at h2
  omega

theorem g_curv_nonneg (d : Nat) (x : Int) : 0 ≤ curv (g (d+2)) x := by
  rw [g_curv]
  have h1 := a_nonneg d (x-1)
  have h2 := a_nonneg d ((d : Int)-x)
  omega

theorem g_curv_pos_iff (d : Nat) (x : Int) : 0 < curv (g (d+2)) x ↔ x ≤ 0 ∨ (d : Int)+1 ≤ x := by
  rw [g_curv]
  have h1 := a_pos_iff d (x-1)
  have h2 := a_pos_iff d ((d : Int)-x)
  have h3 := a_nonneg d (x-1)
  have h4 := a_nonneg d ((d : Int)-x)
  omega

theorem slope_step (f : Int → Int) (x : Int) : slope f (x+1) - slope f x = curv f (x+1) := by
  unfold slope curv
  have hx : x+1-1=x := by omega
  rw [hx]
  omega

theorem slope_mono_shift (f : Int → Int) (hc : ∀ x, 0 ≤ curv f x) (x : Int) (n : Nat) :
    slope f x ≤ slope f (x+(n:Int)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h1 := slope_step f (x+(n:Int))
    have h2 := hc (x+(n:Int)+1)
    have he : x+((n+1:Nat):Int) = x+(n:Int)+1 := by omega
    rw [he]
    omega

theorem slope_mono (f : Int → Int) (hc : ∀ x, 0 ≤ curv f x) {x y : Int} (h : x≤y) :
    slope f x ≤ slope f y := by
  have h' := slope_mono_shift f hc x (y-x).toNat
  have he : x+((y-x).toNat:Int) = y := by omega
  rwa [he] at h'

theorem slope_strict_of_curv (f : Int → Int) (hc : ∀ x, 0 ≤ curv f x)
    {x y k : Int} (h1 : x < k) (h2 : k ≤ y) (hk : 0 < curv f k) : slope f x < slope f y := by
  have h3 := slope_mono f hc (show x≤k-1 by omega)
  have h4 := slope_mono f hc h2
  have h5 := slope_step f (k-1)
  have he : k-1+1=k := by omega
  rw [he] at h5
  omega

-- The exact five-term gate: e is at least 2 and at least d=2j.
theorem gate_positive (d : Nat) (e x : Int) (he : 2≤e) (hd : (d:Int)≤e) :
    0 < g (d+2) x + g (d+2) (x+1) + g (d+2) (x+e+3) -
         2*g (d+2) (x+2) - g (d+2) (x+e) := by
  let f := g (d+2)
  have hc : ∀ z, 0 ≤ curv f z := g_curv_nonneg d
  have h1 := slope_mono f hc (show x≤x+e by omega)
  have h2 := slope_mono f hc (show x+1≤x+e+1 by omega)
  have h3 := slope_mono f hc (show x+1≤x+e+2 by omega)
  have hstrict : slope f x < slope f (x+e) ∨ slope f (x+1) < slope f (x+e+2) := by
    by_cases h : x+1≤0
    · left
      exact slope_strict_of_curv f hc (show x<x+1 by omega) (show x+1≤x+e by omega)
        ((g_curv_pos_iff d (x+1)).mpr (Or.inl h))
    · right
      exact slope_strict_of_curv f hc (show x+1<x+e+2 by omega) (show x+e+2≤x+e+2 by omega)
        ((g_curv_pos_iff d (x+e+2)).mpr (Or.inr (by omega)))
  have hh : 0 < slope f (x+e) + slope f (x+e+1) + slope f (x+e+2) - slope f x - 2*slope f (x+1) := by
    rcases hstrict with h|h <;> omega
  unfold slope at hh
  have hx : x+1+1=x+2 := by omega
  have he1 : x+e+1+1=x+e+2 := by omega
  have he2 : x+e+2+1=x+e+3 := by omega
  rw [hx,he1,he2] at hh
  change 0 < f x + f (x+1) + f (x+e+3) - 2*f (x+2) - f (x+e)
  omega

theorem choose_zero (n : Nat) : choose n 0 = 1 := by
  cases n <;> rfl

theorem choose_one (n : Nat) : choose n 1 = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [choose, choose_zero, ih, Nat.add_comm]

theorem a_zero (x : Int) : a 0 x = if 0 ≤ x then 1+2*x else 0 := by
  unfold a bc
  by_cases hx : 0 ≤ x
  · have ht := Int.toNat_of_nonneg hx
    simp [hx, choose_zero, choose_one, ht]
  · simp [hx]

theorem g_zero (x : Int) : g 0 x = if 0≤x then 1+2*x else -2-4*x := by
  unfold g
  rw [a_zero, a_zero]
  by_cases hx : 0≤x
  · have h : ¬(x≤-1) := by omega
    simp [hx, h]
  · have h : x≤-1 := by omega
    simp [hx, h]
    omega

theorem g_zero_curv (x : Int) : curv (g 0) x = if x = -1 ∨ x=0 then 3 else 0 := by
  unfold curv
  rw [g_zero,g_zero,g_zero]
  split <;> split <;> split <;> split <;> omega

theorem zero_gate_nonneg (e x : Int) (he : 2≤e) :
    0 ≤ g 0 x + g 0 (x+1) + g 0 (x+e+3) - 2*g 0 (x+2) - g 0 (x+e) := by
  have hc : ∀ z, 0 ≤ curv (g 0) z := by
    intro z; rw [g_zero_curv]; split <;> omega
  have h1 := slope_mono (g 0) hc (show x≤x+e by omega)
  have h2 := slope_mono (g 0) hc (show x+1≤x+e+1 by omega)
  have h3 := slope_mono (g 0) hc (show x+1≤x+e+2 by omega)
  unfold slope at h1 h2 h3
  have hx : x+1+1=x+2 := by omega
  have he1 : x+e+1+1=x+e+2 := by omega
  have he2 : x+e+2+1=x+e+3 := by omega
  rw [hx,he1] at h2
  rw [hx,he2] at h3
  omega

theorem zero_gate_positive (e x : Int) (he : 2≤e) (hx : -e-3 ≤ x) (hx' : x≤-1) :
    0 < g 0 x + g 0 (x+1) + g 0 (x+e+3) - 2*g 0 (x+2) - g 0 (x+e) := by
  have hc : ∀ z, 0 ≤ curv (g 0) z := by
    intro z; rw [g_zero_curv]; split <;> omega
  have h1 := slope_mono (g 0) hc (show x≤x+e by omega)
  have h2 := slope_mono (g 0) hc (show x+1≤x+e+1 by omega)
  have h3 := slope_mono (g 0) hc (show x+1≤x+e+2 by omega)
  have hm : 0 < curv (g 0) (-1) := by rw [g_zero_curv]; simp
  have hz : 0 < curv (g 0) 0 := by rw [g_zero_curv]; simp
  have hstrict : slope (g 0) x < slope (g 0) (x+e) ∨ slope (g 0) (x+1) < slope (g 0) (x+e+2) := by
    by_cases h : -1 ≤ x+e
    · left
      by_cases h' : x=-1
      · exact slope_strict_of_curv (g 0) hc (k:=0) (by omega) (by omega) hz
      · exact slope_strict_of_curv (g 0) hc (k:=-1) (by omega) h hm
    · right
      exact slope_strict_of_curv (g 0) hc (k:=-1) (by omega) (by omega) hm
  have hh : 0 < slope (g 0) (x+e) + slope (g 0) (x+e+1) + slope (g 0) (x+e+2) - slope (g 0) x - 2*slope (g 0) (x+1) := by
    rcases hstrict with h|h <;> omega
  unfold slope at hh
  have hx2 : x+1+1=x+2 := by omega
  have he1 : x+e+1+1=x+e+2 := by omega
  have he2 : x+e+2+1=x+e+3 := by omega
  rw [hx2,he1,he2] at hh
  omega

theorem zero_window (e H a : Int) (he : 2≤e) (hH : 0≤H) (ha : 1≤a) (ha' : a≤H+e+3) :
    ∃ u : Int, 0≤u ∧ u≤H ∧ -e-3 ≤ u-a ∧ u-a≤-1 := by
  refine ⟨max 0 (a-e-3), ?_⟩
  omega

#print axioms choose_pos_iff
#print axioms bc_pascal
#print axioms bc_pos_iff
#print axioms a_curv
#print axioms g_curv
#print axioms g_curv_pos_iff
#print axioms slope_mono
#print axioms slope_strict_of_curv
#print axioms gate_positive
#print axioms g_zero_curv
#print axioms zero_gate_nonneg
#print axioms zero_gate_positive
#print axioms zero_window

end ThreefoldPrimeAgent2
