import Std

namespace Arms108

set_option maxHeartbeats 2000000
set_option linter.unusedVariables false

def Good (k r s t : Int) : Prop :=
  Int.gcd (k+r) (3*k+3) = 1 ∧ Int.gcd (k+s) (3*k+3) = 1 ∧
  Int.gcd (k+t) (3*k+3) = 1 ∧
  Int.gcd (2*(k+r)+1) (2*(k+s)+1) = 1 ∧
  Int.gcd (2*(k+r)+1) (2*(k+t)+1) = 1 ∧
  Int.gcd (2*(k+s)+1) (2*(k+t)+1) = 1

def Reduced (k r s t : Int) : Prop :=
  Int.gcd (k+r) (3-3*r) = 1 ∧ Int.gcd (k+s) (3-3*s) = 1 ∧
  Int.gcd (k+t) (3-3*t) = 1 ∧
  Int.gcd (2*(k+r)+1) (2*(s-r)) = 1 ∧
  Int.gcd (2*(k+r)+1) (2*(t-r)) = 1 ∧
  Int.gcd (2*(k+s)+1) (2*(t-s)) = 1

private theorem first (k r : Int) : Int.gcd (k+r) (3*k+3) = Int.gcd (k+r) (3-3*r) := by
  have h : 3*k+3 = (3-3*r) + 3*(k+r) := by omega
  rw [h, Int.gcd_add_mul_right_right]

private theorem second (k r s : Int) :
  Int.gcd (2*(k+r)+1) (2*(k+s)+1) = Int.gcd (2*(k+r)+1) (2*(s-r)) := by
  have h : 2*(k+s)+1 = 2*(s-r)+1*(2*(k+r)+1) := by omega
  rw [h, Int.gcd_add_mul_right_right]

theorem reduced_iff (k r s t : Int) : Good k r s t ↔ Reduced k r s t := by
  simp only [Good, Reduced, first, second]

private theorem gcdPeriod (k a b c M : Int) (h : c ∣ a*M) :
  Int.gcd (a*k+b) c = Int.gcd (a*(k%M)+b) c := by
  obtain ⟨q,hq⟩ := h
  have he : a*k+b = (a*(k%M)+b) + (q*(k/M))*c := by
    calc
      a*k+b = a*(k%M+M*(k/M))+b := by rw [Int.emod_add_mul_ediv]
      _ = (a*(k%M)+b)+(a*M)*(k/M) := by rw [Int.mul_add, Int.mul_assoc]; ac_rfl
      _ = _ := by rw [hq]; ac_rfl
  rw [he, Int.gcd_add_mul_right_left]

private theorem period (k r s t M : Int)
  (h1 : (3-3*r) ∣ M) (h2 : (3-3*s) ∣ M) (h3 : (3-3*t) ∣ M)
  (h4 : (2*(s-r)) ∣ 2*M) (h5 : (2*(t-r)) ∣ 2*M) (h6 : (2*(t-s)) ∣ 2*M) :
  Good k r s t ↔ Good (k%M) r s t := by
  rw [reduced_iff, reduced_iff]
  unfold Reduced
  have p1 := gcdPeriod k 1 r (3-3*r) M (by simpa using h1)
  have p2 := gcdPeriod k 1 s (3-3*s) M (by simpa using h2)
  have p3 := gcdPeriod k 1 t (3-3*t) M (by simpa using h3)
  have p4 := gcdPeriod k 2 (2*r+1) (2*(s-r)) M h4
  have p5 := gcdPeriod k 2 (2*r+1) (2*(t-r)) M h5
  have p6 := gcdPeriod k 2 (2*s+1) (2*(t-s)) M h6
  simp only [Int.one_mul] at p1 p2 p3
  simp only [Int.mul_add, Int.add_assoc] at *
  rw [p1,p2,p3,p4,p5,p6]


instance (k r s t : Int) : Decidable (Good k r s t) := inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem finiteGood1 : ∀ i : Fin 12,
    let k := Int.ofNat i.val
    k % 2 = 0 → (k % 3 = 2) → Good k (-1) (0) (3) := by decide

private theorem good1 (k : Int) (he : k%2=0) (hc : k % 3 = 2) : Good k (-1) (0) (3) := by
  have hp := period k (-1) (0) (3) 12 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  apply hp.mpr
  have hn := Int.emod_nonneg k (by decide : (12:Int) ≠ 0)
  have hl := Int.emod_lt_of_pos k (by decide : (12:Int)>0)
  let i : Fin 12 := ⟨(k%12).toNat, by omega⟩
  have hcast : Int.ofNat i.val = k%12 := Int.toNat_of_nonneg hn
  have hf := finiteGood1 i
  dsimp only at hf
  rw [hcast] at hf
  exact hf (by omega) (by omega)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem finiteGood2 : ∀ i : Fin 36,
    let k := Int.ofNat i.val
    k % 2 = 0 → (k % 3 = 1) → Good k (-2) (0) (4) := by decide

private theorem good2 (k : Int) (he : k%2=0) (hc : k % 3 = 1) : Good k (-2) (0) (4) := by
  have hp := period k (-2) (0) (4) 36 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  apply hp.mpr
  have hn := Int.emod_nonneg k (by decide : (36:Int) ≠ 0)
  have hl := Int.emod_lt_of_pos k (by decide : (36:Int)>0)
  let i : Fin 36 := ⟨(k%36).toNat, by omega⟩
  have hcast : Int.ofNat i.val = k%36 := Int.toNat_of_nonneg hn
  have hf := finiteGood2 i
  dsimp only at hf
  rw [hcast] at hf
  exact hf (by omega) (by omega)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem finiteGood3 : ∀ i : Fin 252,
    let k := Int.ofNat i.val
    k % 2 = 0 → (k % 3 = 0 ∧ k % 7 ≠ 5) → Good k (-2) (-1) (5) := by decide

private theorem good3 (k : Int) (he : k%2=0) (hc : k % 3 = 0 ∧ k % 7 ≠ 5) : Good k (-2) (-1) (5) := by
  have hp := period k (-2) (-1) (5) 252 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  apply hp.mpr
  have hn := Int.emod_nonneg k (by decide : (252:Int) ≠ 0)
  have hl := Int.emod_lt_of_pos k (by decide : (252:Int)>0)
  let i : Fin 252 := ⟨(k%252).toNat, by omega⟩
  have hcast : Int.ofNat i.val = k%252 := Int.toNat_of_nonneg hn
  have hf := finiteGood3 i
  dsimp only at hf
  rw [hcast] at hf
  exact hf (by omega) (by omega)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem finiteGood4 : ∀ i : Fin 360,
    let k := Int.ofNat i.val
    k % 2 = 0 → (k % 3 = 0 ∧ k % 5 ≠ 4) → Good k (-4) (2) (4) := by decide

private theorem good4 (k : Int) (he : k%2=0) (hc : k % 3 = 0 ∧ k % 5 ≠ 4) : Good k (-4) (2) (4) := by
  have hp := period k (-4) (2) (4) 360 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  apply hp.mpr
  have hn := Int.emod_nonneg k (by decide : (360:Int) ≠ 0)
  have hl := Int.emod_lt_of_pos k (by decide : (360:Int)>0)
  let i : Fin 360 := ⟨(k%360).toNat, by omega⟩
  have hcast : Int.ofNat i.val = k%360 := Int.toNat_of_nonneg hn
  have hf := finiteGood4 i
  dsimp only at hf
  rw [hcast] at hf
  exact hf (by omega) (by omega)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem finiteGood5 : ∀ i : Fin 1260,
    let k := Int.ofNat i.val
    k % 2 = 0 → (k % 3 = 0 ∧ k % 7 = 5 ∧ k % 5 = 4) → Good k (-5) (2) (5) := by decide

private theorem good5 (k : Int) (he : k%2=0) (hc : k % 3 = 0 ∧ k % 7 = 5 ∧ k % 5 = 4) : Good k (-5) (2) (5) := by
  have hp := period k (-5) (2) (5) 1260 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  apply hp.mpr
  have hn := Int.emod_nonneg k (by decide : (1260:Int) ≠ 0)
  have hl := Int.emod_lt_of_pos k (by decide : (1260:Int)>0)
  let i : Fin 1260 := ⟨(k%1260).toNat, by omega⟩
  have hcast : Int.ofNat i.val = k%1260 := Int.toNat_of_nonneg hn
  have hf := finiteGood5 i
  dsimp only at hf
  rw [hcast] at hf
  exact hf (by omega) (by omega)

-- Every valid offset triple has r < s < t and sum 2. First maximize r, then s.
def Valid (k r s t : Int) : Prop := r < s ∧ s < t ∧ r+s+t=2 ∧ 0 < k+r ∧ Good k r s t

def Greater (r s r0 s0 : Int) : Prop := r0 < r ∨ (r0 = r ∧ s0 < s)

private theorem gcdBad (a b p : Int) (hp : ¬ p ∣ 1) (ha : p ∣ a) (hb : p ∣ b) : Int.gcd a b ≠ 1 :=
  fun h => hp ((Int.gcd_eq_one_iff.mp h) p ha hb)

private theorem offsetOneBad (k : Int) (hk : k ≥ 2) : Int.gcd (k+1) (3*k+3) ≠ 1 := by
  rw [first k 1]
  have h0 : (3-3*(1:Int))=0 := by decide
  rw [h0,Int.gcd_zero_right]
  intro h
  have hn := Int.natAbs_of_nonneg (show k+1 ≥ 0 by omega)
  omega

private theorem optimal1 (k r s t : Int) (hk : k≥2) (hc : k % 3 = 2)
    (hv : Valid k r s t) : ¬ Greater r s (-1) (0) := by
  intro hg
  obtain ⟨h1,h2,h3,h4,g⟩ := hv
  unfold Greater at hg
  have hr : r=(-1) := by omega
  subst r
  have hs : s=(1) := by omega
  subst s
  have ht : t=(2) := by omega
  subst t
  exact offsetOneBad k hk g.2.1

private theorem optimal2 (k r s t : Int) (hk : k≥2) (hc : k % 3 = 1)
    (hv : Valid k r s t) : ¬ Greater r s (-2) (0) := by
  intro hg
  obtain ⟨h1,h2,h3,h4,g⟩ := hv
  unfold Greater at hg
  have hr : r=(-1) ∨ r=(-2) := by omega
  rcases hr with rfl | rfl
  · have hs : s=(1) ∨ s=(0) := by omega
    rcases hs with rfl | rfl
    · have ht : t=(2) := by omega
      subst t
      exact offsetOneBad k hk g.2.1
    · have ht : t=(3) := by omega
      subst t
      exact gcdBad _ _ (3:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.1
  · have hs : s=(1) := by omega
    subst s
    have ht : t=(3) := by omega
    subst t
    exact offsetOneBad k hk g.2.1

private theorem optimal3 (k r s t : Int) (hk : k≥2) (hc : k % 3 = 0 ∧ k % 7 ≠ 5)
    (hv : Valid k r s t) : ¬ Greater r s (-2) (-1) := by
  intro hg
  obtain ⟨h1,h2,h3,h4,g⟩ := hv
  unfold Greater at hg
  have hr : r=(-1) ∨ r=(-2) := by omega
  rcases hr with rfl | rfl
  · have hs : s=(1) ∨ s=(0) := by omega
    rcases hs with rfl | rfl
    · have ht : t=(2) := by omega
      subst t
      exact offsetOneBad k hk g.2.1
    · have ht : t=(3) := by omega
      subst t
      exact gcdBad _ _ (3:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.2.1
  · have hs : s=(1) ∨ s=(0) := by omega
    rcases hs with rfl | rfl
    · have ht : t=(3) := by omega
      subst t
      exact offsetOneBad k hk g.2.1
    · have ht : t=(4) := by omega
      subst t
      exact gcdBad _ _ (3:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.2.1

private theorem optimal4 (k r s t : Int) (hk : k≥2) (hc : k % 3 = 0 ∧ k % 7 = 5 ∧ k % 5 ≠ 4)
    (hv : Valid k r s t) : ¬ Greater r s (-4) (2) := by
  intro hg
  obtain ⟨h1,h2,h3,h4,g⟩ := hv
  unfold Greater at hg
  have hr : r=(-1) ∨ r=(-2) ∨ r=(-3) := by omega
  rcases hr with rfl | rfl | rfl
  · have hs : s=(1) ∨ s=(0) := by omega
    rcases hs with rfl | rfl
    · have ht : t=(2) := by omega
      subst t
      exact offsetOneBad k hk g.2.1
    · have ht : t=(3) := by omega
      subst t
      exact gcdBad _ _ (3:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.2.1
  · have hs : s=(1) ∨ s=(0) ∨ s=(-1) := by omega
    rcases hs with rfl | rfl | rfl
    · have ht : t=(3) := by omega
      subst t
      exact offsetOneBad k hk g.2.1
    · have ht : t=(4) := by omega
      subst t
      exact gcdBad _ _ (3:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.2.1
    · have ht : t=(5) := by omega
      subst t
      exact gcdBad _ _ (7:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.2.2.2.2.1
  · have hs : s=(2) ∨ s=(1) ∨ s=(0) ∨ s=(-1) ∨ s=(-2) := by omega
    rcases hs with rfl | rfl | rfl | rfl | rfl
    · have ht : t=(3) := by omega
      subst t
      exact gcdBad _ _ (3:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.1
    · have ht : t=(4) := by omega
      subst t
      exact offsetOneBad k hk g.2.1
    · have ht : t=(5) := by omega
      subst t
      exact gcdBad _ _ (3:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.1
    · have ht : t=(6) := by omega
      subst t
      exact gcdBad _ _ (3:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.1
    · have ht : t=(7) := by omega
      subst t
      exact gcdBad _ _ (3:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.1

private theorem optimal5 (k r s t : Int) (hk : k≥2) (hc : k % 3 = 0 ∧ k % 7 = 5 ∧ k % 5 = 4)
    (hv : Valid k r s t) : ¬ Greater r s (-5) (2) := by
  intro hg
  obtain ⟨h1,h2,h3,h4,g⟩ := hv
  unfold Greater at hg
  have hr : r=(-1) ∨ r=(-2) ∨ r=(-3) ∨ r=(-4) ∨ r=(-5) := by omega
  rcases hr with rfl | rfl | rfl | rfl | rfl
  · have hs : s=(1) ∨ s=(0) := by omega
    rcases hs with rfl | rfl
    · have ht : t=(2) := by omega
      subst t
      exact offsetOneBad k hk g.2.1
    · have ht : t=(3) := by omega
      subst t
      exact gcdBad _ _ (3:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.2.1
  · have hs : s=(1) ∨ s=(0) ∨ s=(-1) := by omega
    rcases hs with rfl | rfl | rfl
    · have ht : t=(3) := by omega
      subst t
      exact offsetOneBad k hk g.2.1
    · have ht : t=(4) := by omega
      subst t
      exact gcdBad _ _ (3:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.2.1
    · have ht : t=(5) := by omega
      subst t
      exact gcdBad _ _ (7:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.2.2.2.2.1
  · have hs : s=(2) ∨ s=(1) ∨ s=(0) ∨ s=(-1) ∨ s=(-2) := by omega
    rcases hs with rfl | rfl | rfl | rfl | rfl
    · have ht : t=(3) := by omega
      subst t
      exact gcdBad _ _ (3:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.1
    · have ht : t=(4) := by omega
      subst t
      exact offsetOneBad k hk g.2.1
    · have ht : t=(5) := by omega
      subst t
      exact gcdBad _ _ (3:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.1
    · have ht : t=(6) := by omega
      subst t
      exact gcdBad _ _ (3:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.1
    · have ht : t=(7) := by omega
      subst t
      exact gcdBad _ _ (3:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.1
  · have hs : s=(2) ∨ s=(1) ∨ s=(0) ∨ s=(-1) ∨ s=(-2) ∨ s=(-3) := by omega
    rcases hs with rfl | rfl | rfl | rfl | rfl | rfl
    · have ht : t=(4) := by omega
      subst t
      exact gcdBad _ _ (5:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.1
    · have ht : t=(5) := by omega
      subst t
      exact offsetOneBad k hk g.2.1
    · have ht : t=(6) := by omega
      subst t
      exact gcdBad _ _ (5:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.1
    · have ht : t=(7) := by omega
      subst t
      exact gcdBad _ _ (5:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.1
    · have ht : t=(8) := by omega
      subst t
      exact gcdBad _ _ (5:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.1
    · have ht : t=(9) := by omega
      subst t
      exact gcdBad _ _ (5:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.1
  · have hs : s=(3) := by omega
    subst s
    have ht : t=(4) := by omega
    subst t
    exact gcdBad _ _ (3:Int) (by decide) (by rw [Int.dvd_iff_emod_eq_zero]; omega) (by rw [Int.dvd_iff_emod_eq_zero]; omega) g.2.1

def Select (k : Int) : Int × Int × Int :=
  if k%3=2 then (-1,0,3) else if k%3=1 then (-2,0,4) else
  if k%7≠5 then (-2,-1,5) else if k%5≠4 then (-4,2,4) else (-5,2,5)

-- All actual orders n divisible by 3 have k=(2n-6)/3 even; the finite n=6,9
-- positivity checks are covered by the same theorem.
theorem exactSelector (k : Int) (hk : k≥2) (he : k%2=0) :
  Valid k (Select k).1 (Select k).2.1 (Select k).2.2 ∧
  ∀ r' s' t', Valid k r' s' t' → ¬ Greater r' s' (Select k).1 (Select k).2.1 := by
  unfold Select
  by_cases h : k%3=2
  · simp only [ite_eq_left h]
    constructor
    · exact ⟨by decide,by decide,by decide,by omega,good1 k he h⟩
    · intro r' s' t' hv; exact optimal1 k r' s' t' hk h hv
  · simp only [ite_eq_right h]
    by_cases h1 : k%3=1
    · simp only [ite_eq_left h1]
      constructor
      · exact ⟨by decide,by decide,by decide,by omega,good2 k he h1⟩
      · intro r' s' t' hv; exact optimal2 k r' s' t' hk h1 hv
    · simp only [ite_eq_right h1]
      have hz : k%3=0 := by omega
      by_cases h7 : k%7≠5
      · simp only [ite_eq_left h7]
        constructor
        · exact ⟨by decide,by decide,by decide,by omega,good3 k he ⟨hz,h7⟩⟩
        · intro r' s' t' hv; exact optimal3 k r' s' t' hk ⟨hz,h7⟩ hv
      · simp only [ite_eq_right h7]
        have h7' : k%7=5 := by omega
        by_cases h5 : k%5≠4
        · simp only [ite_eq_left h5]
          constructor
          · exact ⟨by decide,by decide,by decide,by omega,good4 k he ⟨hz,h5⟩⟩
          · intro r' s' t' hv; exact optimal4 k r' s' t' hk ⟨hz,h7',h5⟩ hv
        · simp only [ite_eq_right h5]
          have h5' : k%5=4 := by omega
          constructor
          · exact ⟨by decide,by decide,by decide,by omega,good5 k he ⟨hz,h7',h5'⟩⟩
          · intro r' s' t' hv; exact optimal5 k r' s' t' hk ⟨hz,h7',h5'⟩ hv

-- Alignment with the primitive-triple criterion in the denominator manuscript.
def Primitive (n a b c : Int) : Prop :=
  0<a ∧ a<b ∧ b<c ∧ a+b+c=2*n-4 ∧
  Int.gcd a (2*n-3)=1 ∧ Int.gcd b (2*n-3)=1 ∧ Int.gcd c (2*n-3)=1 ∧
  Int.gcd (2*a+1) (2*b+1)=1 ∧ Int.gcd (2*a+1) (2*c+1)=1 ∧
  Int.gcd (2*b+1) (2*c+1)=1 ∧ ¬(n%2=1 ∧ a%3=2 ∧ b%3=2 ∧ c%3=2)

theorem valid_iff_original (n k r s t : Int) (h : 2*n-4=3*k+2) :
  Valid k r s t ↔ Primitive n (k+r) (k+s) (k+t) := by
  have h' : 2*n-3=3*k+3 := by omega
  unfold Valid Primitive Good
  rw [h']
  constructor
  · rintro ⟨hr,hs,ht,hp,g1,g2,g3,g4,g5,g6⟩
    refine ⟨hp,by omega,by omega,by omega,g1,g2,g3,g4,g5,g6,?_⟩
    intro hb; omega
  · rintro ⟨hp,hr,hs,ht,g1,g2,g3,g4,g5,g6,_⟩
    exact ⟨by omega,by omega,by omega,hp,g1,g2,g3,g4,g5,g6⟩

theorem originalSelector (n : Int) (hn : n≥6) (h3 : n%3=0) :
  let k := (2*n-6)/3
  let sel := Select k
  Primitive n (k+sel.1) (k+sel.2.1) (k+sel.2.2) ∧
    ∀ a b c, Primitive n a b c → ¬ Greater a b (k+sel.1) (k+sel.2.1) := by
  let k := (2*n-6)/3
  have h : 2*n-4=3*k+2 := by dsimp [k]; omega
  have hk : k≥2 := by omega
  have he : k%2=0 := by omega
  obtain ⟨hv,hop⟩ := exactSelector k hk he
  constructor
  · exact (valid_iff_original n k _ _ _ h).mp hv
  · intro a b c ha hg
    change Greater a b (k+(Select k).1) (k+(Select k).2.1) at hg
    have ha' : Primitive n (k+(a-k)) (k+(b-k)) (k+(c-k)) := by
      have ea : k+(a-k)=a := by omega
      have eb : k+(b-k)=b := by omega
      have ec : k+(c-k)=c := by omega
      rwa [ea,eb,ec]
    have hv' := (valid_iff_original n k (a-k) (b-k) (c-k) h).mpr ha'
    apply hop _ _ _ hv'
    unfold Greater at *; omega

#print axioms reduced_iff
#print axioms exactSelector
#print axioms valid_iff_original
#print axioms originalSelector
end Arms108
