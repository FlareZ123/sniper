import Std
open Int

-- The binary cut-coordinate step, before clamping to a finite path.
def cutStep (d : Int → Int) (a r : Int) : Int :=
  let p := a - d a
  let A := p + 1 + d (p+1) + r
  let B := A - d A
  let C := B - d (B-1) + r
  C + d C

def alt (z : Int) : Int := if z % 2 = 0 then 1 else 0

def bandAdvance (a r : Int) : Int := a + 2*r - (if (a+r)%2 = 0 then 0 else 1)

theorem bandStep_exact (d : Int → Int) (a r : Int)
    (ha : d a = 0) (ha1 : d (a+1) = 0)
    (hband : ∀ z, a+r-1 ≤ z → z ≤ a+r+1 → d z = alt z)
    (hend : d (a+2*r) = 0) (hend' : d (a+2*r-1) = 0) :
    cutStep d a r = bandAdvance a r := by
  have hA := hband (a+1+r) (by omega) (by omega)
  have hB := hband (a+r) (by omega) (by omega)
  have hC := hband (a+r-1) (by omega) (by omega)
  by_cases h : (a+r)%2=0
  · have hA0 : d (a+1+r)=0 := by rw [hA,alt]; split <;> omega
    have hB1 : d (a+r)=1 := by rw [hB,alt]; simp [h]
    unfold cutStep bandAdvance
    rw [ha]
    simp only [Int.sub_zero,ha1,Int.add_zero,hA0]
    have he : a+1+r-1=a+r := by omega
    rw [he,hB1]
    have he' : a+1+r-1+r=a+2*r := by omega
    rw [he',hend]
    simp [h]
  · have hA1 : d (a+1+r)=1 := by rw [hA,alt]; split <;> omega
    have hC1 : d (a+r-1)=1 := by rw [hC,alt]; split <;> omega
    unfold cutStep bandAdvance
    rw [ha]
    simp only [Int.sub_zero,ha1,Int.add_zero,hA1]
    have he : a+1+r-1-1=a+r-1 := by omega
    rw [he,hC1]
    have he' : a+1+r-1-1+r=a+2*r-1 := by omega
    rw [he',hend']
    simp [h]

theorem bandAdvance_parity (a r : Int) : bandAdvance a r % 2 = r % 2 := by
  unfold bandAdvance
  split <;> omega

theorem bandAdvance_le (a r : Int) : bandAdvance a r ≤ a+2*r := by
  unfold bandAdvance; split <;> omega

theorem bandAdvance_ge (a r : Int) : a+2*r-1 ≤ bandAdvance a r := by
  unfold bandAdvance; split <;> omega

def bandWalk (a : Int) : List Int → Int
  | [] => a
  | r::rs => bandWalk (bandAdvance a r) rs

theorem bandWalk_le (a : Int) (rs : List Int) : bandWalk a rs ≤ a+2*rs.sum := by
  induction rs generalizing a with
  | nil => simp [bandWalk]
  | cons r rs ih =>
    simp only [bandWalk,List.sum_cons]
    have h := ih (bandAdvance a r)
    have h' := bandAdvance_le a r
    omega

theorem bandWalk_loss (a : Int) (rs : List Int)
    (h : ∃ r ∈ rs, r%2 ≠ a%2) : bandWalk a rs ≤ a+2*rs.sum-1 := by
  induction rs generalizing a with
  | nil => simp at h
  | cons r rs ih =>
    simp only [bandWalk,List.sum_cons]
    by_cases hr : r%2 = a%2
    · have hpar := bandAdvance_parity a r
      have hh : ∃ x ∈ rs, x%2 ≠ bandAdvance a r%2 := by
        obtain ⟨x,hx,hx'⟩ := h
        simp only [List.mem_cons] at hx
        rcases hx with he|hm
        · subst x; contradiction
        · exact ⟨x,hm,by omega⟩
      have hi := ih (bandAdvance a r) hh
      have hb := bandAdvance_le a r
      omega
    · have hb : bandAdvance a r = a+2*r-1 := by
        unfold bandAdvance; split <;> omega
      have hi := bandWalk_le (bandAdvance a r) rs
      omega

theorem separatedBands (m n l C a b : Int) (hmn : m<n) (_hC : 0≤C)
    (hl : 2*C+2≤l) (ha : -C≤a ∧ a≤C) (hb : -C≤b ∧ b≤C) :
    m*l+a+2 ≤ n*l+b := by
  have hm : (m+1)*l ≤ n*l := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
  rw [Int.add_mul,Int.one_mul] at hm
  omega

theorem bandGeometry (k j l : Int) (hk : 2≤k) (hj : 0≤j ∧ j<k)
    (hl : 2*k*k+2*k+4≤l) :
    2*j*l + 2*j*(k-1)+1 < (2*j+1)*l-j-1 ∧
    (2*j+1)*l+2*j*(k-1)+k < 2*(j+1)*l-(j+1) := by
  have h1 : j*(k-1) ≤ k*k := Int.mul_le_mul (by omega) (by omega) (by omega) (by omega)
  have h2 : 2*j*(k-1) ≤ 2*k*k := by
    rw [Int.mul_assoc,Int.mul_assoc]
    omega
  rw [Int.add_mul,Int.one_mul,Int.mul_add,Int.add_mul]
  simp only [Int.mul_one]
  omega

#print axioms bandStep_exact
#print axioms bandAdvance_parity
#print axioms bandWalk_loss
#print axioms separatedBands
#print axioms bandGeometry
