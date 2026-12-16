import Std

/-! Agent 92: four-generator joint stability. The signed relation lower bound
and witness are formalized independently of the elementary gap argument. -/
namespace FourGenerator92

def threshold (r k : Int) : Int := k-1 + max (r-2) 0 * ((k-1)/2)

def admissible (k j i l : Int) : Prop := 0 ≤ i ∧ 0 ≤ l ∧ l ≤ j ∧ j+i ≤ k

def value (r n j i l : Int) : Int := (2*n+1+2*r)*j+2*i+(2*n+1)*l

-- A difference of one in either direction is possible only when the
-- required odd parameter is below the exact threshold.
theorem unit_upper {r n k j i l j' i' l' : Int}
    (hr : 1 ≤ r) (hn : 1 ≤ n) (hk : 1 ≤ k)
    (ha : admissible k j i l) (hb : admissible k j' i' l')
    (hd : j' ≤ j)
    (hunit : value r n j i l - value r n j' i' l' = 1 ∨
             value r n j i l - value r n j' i' l' = -1) :
    n ≤ threshold r k := by
  obtain ⟨hi,hl,hlj,hjk⟩ := ha
  obtain ⟨hi',hl',hlj',hjk'⟩ := hb
  let d := j-j'
  let e := i-i'
  let m := d+l-l'
  let delta := value r n j i l-value r n j' i' l'
  have hd0 : 0 ≤ d := by omega
  have hdelta : delta = 2*(e+r*d)+(2*n+1)*m := by
    dsimp [delta,value,d,e,m]
    grind
  have hdu : -1 ≤ delta ∧ delta ≤ 1 ∧ delta ≠ 0 := by omega
  have hm0 : m ≠ 0 := by
    intro h
    rw [h] at hdelta
    simp at hdelta
    omega
  have hN : k-1 ≤ threshold r k := by
    unfold threshold
    have hp : 0 ≤ max (r-2) 0 * ((k-1)/2) := Int.mul_nonneg (by omega) (by omega)
    omega
  by_cases hm : 0 < m
  · have hm1 : 1 ≤ m := by omega
    have hc : 0 ≤ 2*n+1 := by omega
    have hh := Int.mul_le_mul_of_nonneg_left hm1 hc
    simp at hh
    have he : n ≤ -(e+r*d) := by omega
    have hrd0 : 0 ≤ r*d := Int.mul_nonneg (by omega) hd0
    have hbnd : n ≤ k-1 := by
      by_cases hdz : d=0
      · have hj : 1 ≤ j' := by omega
        omega
      · have hrd : 1 ≤ r*d := by
          have hp := Int.mul_le_mul_of_nonneg_right hr hd0
          simp at hp
          omega
        omega
    omega
  · have hpos : 1 ≤ -m := by omega
    have hj : 1+2*d ≤ j := by omega
    have he : e ≤ k-1-2*d := by omega
    have hp := Int.mul_le_mul_of_nonneg_left hpos (show 0≤2*n+1 by omega)
    simp at hp
    have hprod : (2*n+1)*(-m) = -((2*n+1)*m) := by grind
    rw [hprod] at hp
    have hn' : n ≤ e+r*d := by omega
    have hd' : d ≤ (k-1)/2 := by omega
    have hmax : r-2 ≤ max (r-2) 0 := by omega
    have hmax0 : 0 ≤ max (r-2) 0 := by omega
    have h1 := Int.mul_le_mul_of_nonneg_right hmax hd0
    have h2 := Int.mul_le_mul_of_nonneg_left hd' hmax0
    have h3 : (r-2)*d = r*d-2*d := by rw [Int.sub_mul]
    unfold threshold
    omega

theorem threshold_strict {r k v : Int} (hk : 1 ≤ k) (hkv : k < v) :
    threshold r k < threshold r v := by
  unfold threshold
  have h := Int.mul_le_mul_of_nonneg_left (show (k-1)/2 ≤ (v-1)/2 by omega) (show 0 ≤ max (r-2) 0 by omega)
  omega

theorem witness {r v : Int} (hr : 1 ≤ r) (hv : 2 ≤ v) :
    ∃ j i l j' i' l', admissible v j i l ∧ admissible v j' i' l' ∧
      value r (threshold r v) j i l - value r (threshold r v) j' i' l' = -1 := by
  let d := if 2 ≤ r then (v-1)/2 else 0
  let e := v-1-2*d
  have hd : 0 ≤ d := by dsimp [d]; split <;> omega
  have hde : 0 ≤ e := by dsimp [e,d]; split <;> omega
  have hn : threshold r v = r*d+e := by
    unfold threshold
    by_cases h : 2 ≤ r
    · have hmax : max (r-2) 0 = r-2 := by omega
      simp only [hmax,d,ite_eq_left h,e]
      rw [Int.sub_mul]
      omega
    · have hmax : max (r-2) 0 = 0 := by omega
      simp [hmax,d,h,e]
  refine ⟨1+2*d,e,0,1+d,0,1+d,?_,?_,?_⟩
  · unfold admissible
    dsimp [e]
    omega
  · unfold admissible
    omega
  · unfold value
    rw [hn]
    grind

#print axioms unit_upper
#print axioms threshold_strict
#print axioms witness
end FourGenerator92
