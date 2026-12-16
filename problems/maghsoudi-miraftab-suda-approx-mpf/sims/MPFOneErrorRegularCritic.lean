import Std

namespace MPFOneErrorRegularCritic

-- All sums are over explicit finite lists; no external libraries are needed.
def sumI (L : List V) (f : V → Int) : Int := (L.map f).sum

theorem sum_congr (L : List V) (f g : V → Int)
    (h : ∀ x ∈ L, f x = g x) : sumI L f = sumI L g := by
  induction L with
  | nil => rfl
  | cons x L ih =>
    simp only [sumI, List.map_cons, List.sum_cons]
    rw [h x (by simp)]
    exact congrArg (fun z => g x + z) (ih (fun y hy => h y (by simp [hy])))

theorem sum_add (L : List V) (f g : V → Int) :
    sumI L (fun x => f x + g x) = sumI L f + sumI L g := by
  induction L with
  | nil => simp [sumI]
  | cons x L ih =>
    simp only [sumI, List.map_cons, List.sum_cons] at ih ⊢
    omega

theorem sum_mul (L : List V) (a : Int) (f : V → Int) :
    sumI L (fun x => a * f x) = a * sumI L f := by
  induction L with
  | nil => simp [sumI]
  | cons x L ih =>
    simp only [sumI, List.map_cons, List.sum_cons, Int.mul_add] at ih ⊢
    omega

theorem sum_swap (L : List V) (K : List W) (f : V → W → Int) :
    sumI L (fun x => sumI K (fun y => f x y)) =
    sumI K (fun y => sumI L (fun x => f x y)) := by
  induction L with
  | nil =>
    induction K with
    | nil => rfl
    | cons y K ih => simpa [sumI] using ih
  | cons x L ih =>
    change sumI K (fun y => f x y) + sumI L (fun z => sumI K (fun y => f z y)) = _
    rw [ih]
    exact (sum_add K (fun y => f x y) (fun y => sumI L (fun z => f z y))).symm

def prod (L : List V) (B C : V → V → Int) (i j : V) : Int :=
  sumI L (fun w => B i w * C w j)

def degree (L : List V) (B : V → V → Int) (i : V) : Int := sumI L (B i)

-- Literal double-count of alternating squares incident to a first-color edge.
-- In fact this identity does not require the edge or Boolean entries.
theorem red_transport_sum (L : List V) (B C : V → V → Int)
    (hB : ∀ i j, B i j = B j i) (hC : ∀ i j, C i j = C j i) (i j : V) :
    sumI L (fun z => C j z * prod L B C z i) =
    sumI L (fun z => C i z * prod L B C z j) := by
  calc
    _ = sumI L (fun z => sumI L (fun t => C j z * (B z t * C t i))) := by
      apply sum_congr
      intro z _
      exact (sum_mul L (C j z) (fun t => B z t * C t i)).symm
    _ = sumI L (fun t => sumI L (fun z => C j z * (B z t * C t i))) := sum_swap L L _
    _ = sumI L (fun t => sumI L (fun z => C i t * (B t z * C z j))) := by
      apply sum_congr
      intro t _
      apply sum_congr
      intro z _
      rw [hB z t, hC t i, hC j z]
      ac_rfl
    _ = _ := by
      apply sum_congr
      intro t _
      exact sum_mul L (C i t) (fun z => B t z * C z j)

-- The following arithmetic obligations are the complete numerical case split
-- for the regular-target obstruction. The graph-neighbor arguments in the
-- manuscript eliminate the remaining shapes in the missing and spurious cases.

theorem missing_shape (x y b c d : Nat) (hx : 0 < x) (hy : 0 < y)
    (h1 : x*c+1=d) (h2 : b*y+1=d) (h3 : (x+1)*(y+1)=d+1) :
    x=1 ∨ y=1 := by
  by_cases hx1 : x=1
  · exact Or.inl hx1
  by_cases hy1 : y=1
  · exact Or.inr hy1
  have hx2 : 1 < x := by omega
  have hy2 : 1 < y := by omega
  have e1 : x*c = x*(y+1)+(y-1) := by
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul] at h3 ⊢
    omega
  have e2 : b*y = (x+1)*y+(x-1) := by
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul] at h3 ⊢
    omega
  have dx : x ∣ y-1 := by
    apply (Nat.dvd_add_iff_right (Nat.dvd_mul_right x (y+1))).2
    rw [← e1]
    exact Nat.dvd_mul_right x c
  have dy : y ∣ x-1 := by
    apply (Nat.dvd_add_iff_right (Nat.dvd_mul_left y (x+1))).2
    rw [← e2]
    exact Nat.dvd_mul_left y b
  have lx := Nat.le_of_dvd (by omega : 0 < y-1) dx
  have ly := Nat.le_of_dvd (by omega : 0 < x-1) dy
  omega

theorem excess_impossible (r s alpha b c bw cw d : Nat)
    (hr : 0<r) (hs : 0<s) (ha : 0<alpha) (hbw : 0<bw) (hcw : 0<cw)
    (hd : r*s=d) (hu : b*s=d+alpha) (hv : r*c=d+alpha)
    (hbu : b=bw+alpha) (hcv : c=cw+alpha) (hw : bw*cw+alpha=d) : False := by
  have hp : 0 < bw*cw := Nat.mul_pos hbw hcw
  have hdpos : alpha < d := by omega
  have eu : bw*s+alpha*s=d+alpha := by simpa [hbu, Nat.add_mul] using hu
  have ev : r*cw+r*alpha=d+alpha := by simpa [hcv, Nat.mul_add] using hv
  by_cases hr1 : r=1
  · subst r
    simp only [Nat.one_mul] at hd ev
    by_cases hs1 : s=1
    · omega
    have hl : s ≤ bw*s := by
      simpa using Nat.mul_le_mul_right s (show 1 ≤ bw by omega)
    have ht : alpha < alpha*s := by
      simpa using Nat.mul_lt_mul_of_pos_left (show 1 < s by omega) ha
    omega
  by_cases hs1 : s=1
  · subst s
    simp only [Nat.mul_one] at hd eu
    have hl : r ≤ r*cw := by
      simpa using Nat.mul_le_mul_left r (show 1 ≤ cw by omega)
    have ht : alpha < r*alpha := by
      simpa using Nat.mul_lt_mul_of_pos_right (show 1 < r by omega) ha
    omega
  have h2s : 2 ≤ s := by omega
  have hs2 : alpha+alpha ≤ alpha*s := by
    simpa [Nat.mul_succ] using Nat.mul_le_mul_left alpha h2s
  have htr : alpha < r*alpha := by
    simpa using Nat.mul_lt_mul_of_pos_right (show 1 < r by omega) ha
  have hlt : r*cw < r*s := by omega
  have hcwlt : cw < s := by
    by_cases h : cw < s
    · exact h
    · have hge := Nat.mul_le_mul_left r (show s ≤ cw by omega)
      omega
  have hprod := Nat.mul_lt_mul_of_pos_left hcwlt hbw
  omega

theorem spurious_shape (r s b c d : Nat) (hr : 0<r) (hs : 0<s)
    (hd : d=r*s+r+s) (hu : b*s=d) (hv : r*c=d) :
    r=s ∧ b=r+2 ∧ c=r+2 := by
  have e1 : b*s=(r+1)*s+r := by
    rw [hu, hd, Nat.add_mul, Nat.one_mul]
    omega
  have e2 : r*c=r*(s+1)+s := by
    rw [hv, hd, Nat.mul_add, Nat.mul_one]
  have ds : s ∣ r := by
    apply (Nat.dvd_add_iff_right (Nat.dvd_mul_left s (r+1))).2
    rw [← e1]
    exact Nat.dvd_mul_left s b
  have dr : r ∣ s := by
    apply (Nat.dvd_add_iff_right (Nat.dvd_mul_right r (s+1))).2
    rw [← e2]
    exact Nat.dvd_mul_right r c
  have hrs : r=s := Nat.le_antisymm (Nat.le_of_dvd hs dr) (Nat.le_of_dvd hr ds)
  subst s
  have eb : b*r=(r+2)*r := by
    rw [hu, hd, Nat.add_mul, Nat.mul_comm 2 r, Nat.mul_succ, Nat.mul_one]
    omega
  have ec : r*c=r*(r+2) := by
    rw [hv, hd, Nat.mul_add, Nat.mul_succ, Nat.mul_one]
    omega
  exact ⟨rfl, Nat.mul_right_cancel hr eb, Nat.mul_left_cancel hr ec⟩

-- The divisibility obstruction used on an ordinary neighbor of the exceptional
-- center in both remaining cases.
theorem missing_neighbor_impossible (y q : Nat) (hy : 0<y)
    (h : q*(y+1)=2*y+1) : False := by
  by_cases hq : q ≤ 1
  · have hl := Nat.mul_le_mul_right (y+1) hq
    simp only [Nat.one_mul] at hl
    omega
  · have hl := Nat.mul_le_mul_right (y+1) (show 2 ≤ q by omega)
    simp only [Nat.mul_succ] at hl h
    omega

theorem spurious_neighbor_impossible (r q : Nat) (hr : 0<r)
    (h : q*(r+1)=r*(r+2)) : False := by
  by_cases hq : q ≤ r
  · have hl := Nat.mul_le_mul_right (r+1) hq
    simp only [Nat.mul_succ] at hl h
    omega
  · have hl := Nat.mul_le_mul_right (r+1) (show r+1 ≤ q by omega)
    simp only [Nat.add_mul, Nat.one_mul, Nat.mul_succ] at hl h
    omega

#print axioms red_transport_sum
#print axioms missing_shape
#print axioms excess_impossible
#print axioms spurious_shape
#print axioms missing_neighbor_impossible
#print axioms spurious_neighbor_impossible
end MPFOneErrorRegularCritic
