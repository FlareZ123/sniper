import Std

namespace Bajnok13

def Short (d x y : Int) : Prop :=
  -d < x ∧ x < d ∧ -d < y ∧ y < d

def BoxFree (s j b c : Int) : Prop :=
  ∀ x y : Int, x ≠ 0 ∨ y ≠ 0 →
    ¬ Short (2*s) (2*s*x+b*y) (2*j*x+c*y)

theorem nearCritical (s k j b c : Int)
    (hs : 2 ≤ s) (hk : 0 < k ∧ k < s)
    (hj : 0 ≤ j ∧ j ≤ s) (hb : 0 ≤ b ∧ b < 2*s)
    (hp : b % 2 = c % 2)
    (hd : s*c-j*b = 2*s*s+k)
    (hf : BoxFree s j b c) :
    ∃ h : Int, 0 < j ∧ 0 < h ∧ k = 2*j*h ∧
       b = 2*s-2*h ∧ c = 2*s+2*j := by
  have hbprod : 0 ≤ j*b := Int.mul_nonneg hj.1 hb.1
  have hdiff : s*(c-2*s) = k+j*b := by grind
  have hc : 2*s < c := by
    apply Classical.byContradiction
    intro hn
    have hneg : s*(c-2*s) ≤ 0 :=
      Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)
    omega
  have hbpos : 0 < b := by
    apply Classical.byContradiction
    intro hn
    have hzero : b = 0 := by omega
    subst b
    simp at hdiff
    have hge := Int.mul_le_mul_of_nonneg_left (show 1 ≤ c-2*s by omega) (show 0 ≤ s by omega)
    simp at hge
    omega
  have hgap : 2*s ≤ c-2*j := by
    apply Classical.byContradiction
    intro hn
    have hh := hf (-1) 1 (Or.inl (by decide))
    apply hh
    simp [Short]
    omega
  have heq : s*(c-2*j-2*s) = k-j*(2*s-b) := by grind
  have hprod : 0 ≤ j*(2*s-b) := Int.mul_nonneg hj.1 (by omega)
  have hcform : c = 2*s+2*j := by
    apply Classical.byContradiction
    intro hn
    have hge := Int.mul_le_mul_of_nonneg_left
       (show 1 ≤ c-2*j-2*s by omega) (show 0 ≤ s by omega)
    simp at hge
    omega
  have hkform : k = j*(2*s-b) := by
    have hz : c-2*j-2*s = 0 := by omega
    rw [hz, Int.mul_zero] at heq
    omega
  have hjpos : 0 < j := by
    apply Classical.byContradiction
    intro hn
    have hz : j = 0 := by omega
    simp [hz] at hkform
    omega
  let h := (2*s-b)/2
  have hh : 2*h = 2*s-b := by
    dsimp [h]
    omega
  refine ⟨h, hjpos, by omega, ?_, by omega, hcform⟩
  rw [hkform, ← hh]
  grind

theorem converseBoxFree (d a u : Int)
    (hd : 0 < d) (ha : 0 ≤ a) (hu : 0 ≤ u) :
    ∀ x y : Int, x ≠ 0 ∨ y ≠ 0 →
      ¬ Short d (d*x-u*y) (a*x+d*y) := by
  intro x y hxy hshort
  obtain ⟨hxl,hxu,hyl,hyu⟩ := hshort
  by_cases hx : 0 < x
  · by_cases hy : 0 < y
    · have h1 : d ≤ d*y := by
        simpa using Int.mul_le_mul_of_nonneg_left (show 1 ≤ y by omega) (show 0 ≤ d by omega)
      have h2 := Int.mul_nonneg ha (show 0 ≤ x by omega)
      omega
    · have h1 : d ≤ d*x := by
        simpa using Int.mul_le_mul_of_nonneg_left (show 1 ≤ x by omega) (show 0 ≤ d by omega)
      have h2 := Int.mul_nonpos_of_nonneg_of_nonpos hu (show y ≤ 0 by omega)
      omega
  · by_cases hy : y < 0
    · have h1 : d*y ≤ -d := by
        simpa using Int.mul_le_mul_of_nonneg_left (show y ≤ -1 by omega) (show 0 ≤ d by omega)
      have h2 := Int.mul_nonpos_of_nonneg_of_nonpos ha (show x ≤ 0 by omega)
      omega
    · by_cases hx' : x < 0
      · have h1 : d*x ≤ -d := by
          simpa using Int.mul_le_mul_of_nonneg_left (show x ≤ -1 by omega) (show 0 ≤ d by omega)
        have h2 := Int.mul_nonneg hu (show 0 ≤ y by omega)
        omega
      · have hz : x = 0 := by omega
        have hp : 1 ≤ y := by omega
        have h1 : d ≤ d*y := by
          simpa using Int.mul_le_mul_of_nonneg_left hp (show 0 ≤ d by omega)
        simp [hz] at hyu
        omega

theorem parityObstruction (s j h k : Int)
    (heq : k = 2*j*h)
    (hs : s % 2 = 1) (hk : k % 4 = 2) :
    (s+j)%2 = 0 ∧ (s-j)%2 = 0 ∧ (s-h)%2 = 0 ∧ (-s-h)%2 = 0 := by
  have hjh : (j*h)%2 = 1 := by
    have heq' : k = 2*(j*h) := by grind
    omega
  have hj : j%2 = 1 := by
    apply Classical.byContradiction
    intro hn
    have hz : j%2 = 0 := by omega
    rw [Int.mul_emod, hz] at hjh
    simp at hjh
  have hh : h%2 = 1 := by
    apply Classical.byContradiction
    intro hn
    have hz : h%2 = 0 := by omega
    rw [Int.mul_emod, hz] at hjh
    simp at hjh
  omega

theorem evenK (j h k : Int) (heq : k = 2*j*h) : k % 2 = 0 := by
  have heq' : k = 2*(j*h) := by grind
  omega

theorem upperType (g h ep e d D : Nat)
    (hsmall : d*d ≤ 2*g*ep) (hlarge : h*e ≤ D*D)
    (hg : g ≤ h) (he : ep ≤ e)
    (proper : 2*g ≤ h ∨ 2*ep ≤ e) : d ≤ D := by
  have hp : 2*g*ep ≤ h*e := by
    rcases proper with h1 | h2
    · exact Nat.mul_le_mul h1 he
    · have h3 := Nat.mul_le_mul hg h2
      simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h3
  have hsq : d*d ≤ D*D := Nat.le_trans hsmall (Nat.le_trans hp hlarge)
  apply Classical.byContradiction
  intro hn
  have hlt : D < d := by omega
  have hpos : 0 < d := by omega
  have hh1 := Nat.mul_lt_mul_of_pos_right hlt hpos
  have hh2 := Nat.mul_le_mul_left D (show D ≤ d by omega)
  omega

#print axioms nearCritical
#print axioms converseBoxFree
#print axioms parityObstruction
#print axioms evenK
#print axioms upperType

def Abs (x : Int) : Int := if x < 0 then -x else x

theorem rotatedNorm (x y : Int) :
    max (Abs (x+y)) (Abs (x-y)) = Abs x + Abs y := by
  unfold Abs
  simp only [Int.max_def]
  split <;> split <;> split <;> split <;> split <;> omega

theorem halfInverse (u v : Int) (hp : u % 2 = v % 2) :
    ((u+v)/2)+((u-v)/2) = u ∧
    ((u+v)/2)-((u-v)/2) = v := by omega

theorem detPullback (s j h : Int) :
    (s+j)*(-s-h)-(s-h)*(s-j) = -(2*s*s+2*j*h) := by grind

theorem unitContent (s h g : Int) (hg : 0 < g)
    (hdiv1 : g ∣ s+1) (hdiv2 : g ∣ s-1)
    (hdiv3 : g ∣ s-h) (hgood : s%2=0 ∨ h%2=0) :
    g=1 := by
  obtain ⟨a, ha⟩ := hdiv1
  obtain ⟨b, hb⟩ := hdiv2
  obtain ⟨c, hc⟩ := hdiv3
  have heq : g*(a-b)=2 := by grind
  have hp : 0 < a-b := by
    apply Classical.byContradiction
    intro hn
    have hh := Int.mul_nonpos_of_nonneg_of_nonpos (show 0≤g by omega) (show a-b≤0 by omega)
    omega
  have hle : g ≤ 2 := by
    have hh := Int.mul_le_mul_of_nonneg_left (show 1 ≤ a-b by omega) (show 0≤g by omega)
    simp at hh
    omega
  have hcases : g=1 ∨ g=2 := by omega
  rcases hcases with h1|h2
  · exact h1
  · subst g
    omega

theorem thresholdLower (d N : Int)
    (hd : 4 ≤ d) (hN : (d-1)*(d-1)+1 ≤ N) :
    d*(d+1) ≤ 2*N := by
  have hp : 0≤(d-1)*(d-4) := Int.mul_nonneg (by omega) (by omega)
  have he : 2*((d-1)*(d-1)+1)-d*(d+1)=(d-1)*(d-4) := by grind
  omega

theorem shortPairLargeN (r t n x y : Int)
    (hr : 0 < r) (ht : 0 ≤ t) (hn : (r+1)*t < n)
    (hshort : Abs x+Abs y ≤ t) (hrel : n ∣ r*x+(r+1)*y) :
    r*x+(r+1)*y=0 := by
  have hxp : -Abs x ≤ x ∧ x ≤ Abs x := by unfold Abs; split <;> omega
  have hyp : -Abs y ≤ y ∧ y ≤ Abs y := by unfold Abs; split <;> omega
  have hax : 0 ≤ Abs x := by unfold Abs; split <;> omega
  have hay : 0 ≤ Abs y := by unfold Abs; split <;> omega
  have h1 := Int.mul_le_mul_of_nonneg_left hxp.2 (show 0≤r by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hyp.2 (show 0≤r+1 by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left hxp.1 (show 0≤r by omega)
  have h4 := Int.mul_le_mul_of_nonneg_left hyp.1 (show 0≤r+1 by omega)
  have h5 := Int.mul_le_mul_of_nonneg_left hshort (show 0≤r+1 by omega)
  have h6 : r*Abs x ≤ (r+1)*Abs x := by
    exact Int.mul_le_mul_of_nonneg_right (by omega) hax
  have hb : (r+1)*(Abs x+Abs y)=(r+1)*Abs x+(r+1)*Abs y := by grind
  have hp : -(r*Abs x) ≤ r*x := by simpa [Int.mul_neg] using h3
  have hq : -((r+1)*Abs y) ≤ (r+1)*y := by simpa [Int.mul_neg] using h4
  have hbound : -n < r*x+(r+1)*y ∧ r*x+(r+1)*y < n := by omega
  have hnp : 0<n := by
    have hprod := Int.mul_nonneg (show 0≤r+1 by omega) ht
    omega
  obtain ⟨z,hz⟩ := hrel
  have hzero : z=0 := by
    by_cases hzpos : 0<z
    · have hge := Int.mul_le_mul_of_nonneg_left (show 1≤z by omega) (show 0≤n by omega)
      simp at hge
      omega
    · by_cases hzneg : z<0
      · have hle := Int.mul_le_mul_of_nonneg_left (show z≤ -1 by omega) (show 0≤n by omega)
        simp at hle
        omega
      · omega
  simp [hzero] at hz
  exact hz

theorem shortIntegerRelation (r x y : Int) (hr : 0<r)
    (heq : r*x+(r+1)*y=0) (hshort : Abs x+Abs y<2*r+1) :
    x=0 ∧ y=0 := by
  let z := x+y
  have hy : y = -r*z := by dsimp [z]; grind
  have hx : x = (r+1)*z := by dsimp [z]; grind
  have hy2 : y = -(r*z) := by grind
  have hxy : -Abs x ≤ x ∧ x ≤ Abs x := by unfold Abs; split <;> omega
  have hyy : -Abs y ≤ y ∧ y ≤ Abs y := by unfold Abs; split <;> omega
  by_cases hp : 0<z
  · have h1 := Int.mul_le_mul_of_nonneg_left (show 1≤z by omega) (show 0≤r+1 by omega)
    have h2 := Int.mul_le_mul_of_nonneg_left (show 1≤z by omega) (show 0≤r by omega)
    simp at h1 h2
    omega
  · by_cases hn : z<0
    · have h1 := Int.mul_le_mul_of_nonneg_left (show z≤ -1 by omega) (show 0≤r+1 by omega)
      have h2 := Int.mul_le_mul_of_nonneg_left (show z≤ -1 by omega) (show 0≤r by omega)
      simp at h1 h2
      omega
    · have hz : z=0 := by omega
      simp [hz] at hx hy
      exact ⟨hx,hy⟩

#print axioms rotatedNorm
#print axioms halfInverse
#print axioms detPullback
#print axioms unitContent
#print axioms thresholdLower
#print axioms shortPairLargeN
#print axioms shortIntegerRelation

end Bajnok13
