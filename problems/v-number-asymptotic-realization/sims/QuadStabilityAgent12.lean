import Std
open Int
namespace QuadStabilityAgent12
set_option maxHeartbeats 0
set_option maxRecDepth 10000

/- Integer exponents with nonnegative counts, the literal membership test for
   powers of I_c=(x^(c+1) z^c, u^(2c-1) y z, u^(2c+1)).
   A is the floor of X/(c+1), or k after localizing x. -/
def iMem (c k A Y Z U : Int) : Prop :=
  ∃ a b : Int, 0 ≤ a ∧ 0 ≤ b ∧ a ≤ A ∧ b ≤ Y ∧ c*a+b ≤ Z ∧
    a+b ≤ k ∧ (2*c+1)*(k-a)-2*b ≤ U

def aa (c k A Z : Int) : Int := min k (min A (Z/c))
def bb (c k A Y Z : Int) : Int := min (k-aa c k A Z) (min Y (Z-c*aa c k A Z))
def reqI (c k A Y Z : Int) : Int := (2*c+1)*(k-aa c k A Z)-2*bb c k A Y Z

private theorem capBounds (c k A Y Z : Int)
    (hc : 1 ≤ c) (hk : 0 ≤ k) (hA : 0 ≤ A) (hY : 0 ≤ Y) (hZ : 0 ≤ Z) :
    0 ≤ aa c k A Z ∧ 0 ≤ bb c k A Y Z ∧ aa c k A Z ≤ A ∧
    bb c k A Y Z ≤ Y ∧ c*aa c k A Z+bb c k A Y Z ≤ Z ∧
    aa c k A Z+bb c k A Y Z ≤ k := by
  have hp : 0 < c := by omega
  have hdiv : 0 ≤ Z/c := Int.ediv_nonneg hZ (by omega)
  have hamin : aa c k A Z ≤ k ∧ aa c k A Z ≤ A ∧ aa c k A Z ≤ Z/c := by
    unfold aa
    exact ⟨Int.min_le_left .., Int.le_trans (Int.min_le_right ..) (Int.min_le_left ..), Int.le_trans (Int.min_le_right ..) (Int.min_le_right ..)⟩
  have ha0 : 0 ≤ aa c k A Z := by simp [aa, Int.le_min, hk, hA, hdiv]
  have hca : c*aa c k A Z ≤ Z := by
    rw [Int.mul_comm]
    exact (Int.le_ediv_iff_mul_le hp).mp hamin.2.2
  have hbmin : bb c k A Y Z ≤ k-aa c k A Z ∧ bb c k A Y Z ≤ Y ∧ bb c k A Y Z ≤ Z-c*aa c k A Z := by
    unfold bb
    exact ⟨Int.min_le_left .., Int.le_trans (Int.min_le_right ..) (Int.min_le_left ..), Int.le_trans (Int.min_le_right ..) (Int.min_le_right ..)⟩
  have hb0 : 0 ≤ bb c k A Y Z := by
    simp only [bb, Int.le_min]
    omega
  omega

theorem i_mem_exact (c k A Y Z U : Int)
    (hc : 1 ≤ c) (hk : 0 ≤ k) (hA : 0 ≤ A) (hY : 0 ≤ Y) (hZ : 0 ≤ Z) :
    iMem c k A Y Z U ↔ reqI c k A Y Z ≤ U := by
  constructor
  · rintro ⟨a,b,ha,hb,hac,hby,hbz,hab,hu⟩
    have hp : 0 < c := by omega
    have hadiv : a ≤ Z/c := by
      apply (Int.le_ediv_iff_mul_le hp).mpr
      rw [Int.mul_comm]
      omega
    have haA : a ≤ aa c k A Z := by
      simp only [aa, Int.le_min]
      omega
    let d := aa c k A Z-a
    have hd : 0 ≤ d := by dsimp [d]; omega
    have hcd : d ≤ c*d := by
      have := Int.mul_le_mul_of_nonneg_right hc hd
      simpa using this
    have hdc : 0 ≤ c*d := by omega
    have hrel : c*aa c k A Z = c*a+c*d := by dsimp [d]; grind
    have hdEq : d = aa c k A Z-a := rfl
    have hb1 : b-c*d ≤ k-aa c k A Z := by omega
    have hb2 : b-c*d ≤ Y := by omega
    have hb3 : b-c*d ≤ Z-c*aa c k A Z := by omega
    have hbb : b-c*d ≤ bb c k A Y Z := by simp only [bb, Int.le_min]; omega
    have hdiff : (2*c+1)*(k-a) = (2*c+1)*(k-aa c k A Z)+2*(c*d)+d := by dsimp [d]; grind
    unfold reqI
    omega
  · intro hu
    obtain ⟨h0,h1,h2,h3,h4,h5⟩ := capBounds c k A Y Z hc hk hA hY hZ
    exact ⟨aa c k A Z, bb c k A Y Z, h0,h1,h2,h3,h4,h5,hu⟩

-- Literal 4-variable membership and the three single-coordinate projections.
def I (c k X Y Z U : Int) : Prop := iMem c k (X/(c+1)) Y Z U
def IXZ (c k X Z U : Int) : Prop := iMem c k (X/(c+1)) k Z U

def socle4 (P : Int → Int → Int → Int → Prop) (X Y Z U : Int) : Prop :=
  ¬P X Y Z U ∧ P (X+1) Y Z U ∧ P X (Y+1) Z U ∧ P X Y (Z+1) U ∧ P X Y Z (U+1)
def socle3 (P : Int → Int → Int → Prop) (X Z U : Int) : Prop :=
  ¬P X Z U ∧ P (X+1) Z U ∧ P X (Z+1) U ∧ P X Z (U+1)

-- Basic optimal-a/b changes: a y-increment changes b only when y is strictly binding.
private theorem y_binding (c k A Y Z U : Int) (hc : 1 ≤ c)
    (hk : 0 ≤ k) (hA : 0 ≤ A) (hY : 0 ≤ Y) (hZ : 0 ≤ Z)
    (h0 : ¬ iMem c k A Y Z U) (hy : iMem c k A (Y+1) Z U) :
    Y < k-aa c k A Z ∧ Y < Z-c*aa c k A Z := by
  rw [i_mem_exact c k A Y Z U hc hk hA hY hZ] at h0
  rw [i_mem_exact c k A (Y+1) Z U hc hk hA (by omega) hZ] at hy
  unfold reqI bb at h0 hy
  omega

private theorem a_change (c k A A' Y Z U : Int) (hc : 1 ≤ c)
    (hk : 0 ≤ k) (hA : 0 ≤ A) (hA' : 0 ≤ A') (hY : 0 ≤ Y) (hZ : 0 ≤ Z)
    (h0 : ¬ iMem c k A Y Z U) (hx : iMem c k A' Y Z U) :
    aa c k A Z ≠ aa c k A' Z := by
  intro he
  rw [i_mem_exact c k A Y Z U hc hk hA hY hZ] at h0
  rw [i_mem_exact c k A' Y Z U hc hk hA' hY hZ] at hx
  unfold reqI bb at h0 hx
  rw [he] at h0
  exact h0 hx

-- No maximal associated prime for I_c^k, by contradictory binding constraints.
theorem i_no_full_socle (c k X Y Z U : Int) (hc : 1 ≤ c)
    (hk : 0 ≤ k) (hX : 0 ≤ X) (hY : 0 ≤ Y) (hZ : 0 ≤ Z) :
    ¬ socle4 (I c k) X Y Z U := by
  rintro ⟨h0,hx,hy,hz,hu⟩
  let A := X/(c+1)
  let A' := (X+1)/(c+1)
  have hA : 0 ≤ A := Int.ediv_nonneg hX (by omega)
  have hA' : 0 ≤ A' := Int.ediv_nonneg (by omega) (by omega)
  have hAA : A ≤ A' := Int.ediv_le_ediv (by omega) (by omega)
  change ¬iMem c k A Y Z U at h0
  change iMem c k A' Y Z U at hx
  change iMem c k A (Y+1) Z U at hy
  change iMem c k A Y (Z+1) U at hz
  have hb := y_binding c k A Y Z U hc hk hA hY hZ h0 hy
  have ha := a_change c k A A' Y Z U hc hk hA hA' hY hZ h0 hx
  have hlt : A < k ∧ A < Z/c := by
    unfold aa at ha
    omega
  have hdiv : Z/c ≤ (Z+1)/c := Int.ediv_le_ediv (by omega) (by omega)
  have he : aa c k A Z = A := by unfold aa; omega
  have he' : aa c k A (Z+1) = A := by unfold aa; omega
  rw [i_mem_exact c k A Y Z U hc hk hA hY hZ] at h0
  rw [i_mem_exact c k A Y (Z+1) U hc hk hA hY (by omega)] at hz
  unfold reqI bb at h0 hz
  rw [he] at h0 hb
  rw [he'] at hz
  omega

-- The x,z,u projection has no socle before power c+1.
theorem i_xzu_socle_lower (c k X Z U : Int) (hc : 1 ≤ c)
    (hk : 0 ≤ k) (hX : 0 ≤ X) (hZ : 0 ≤ Z)
    (hs : socle3 (IXZ c k) X Z U) : c+1 ≤ k := by
  obtain ⟨h0,hx,hz,hu⟩ := hs
  let A := X/(c+1)
  let A' := (X+1)/(c+1)
  have hA : 0 ≤ A := Int.ediv_nonneg hX (by omega)
  have hA' : 0 ≤ A' := Int.ediv_nonneg (by omega) (by omega)
  have hAA : A ≤ A' := Int.ediv_le_ediv (by omega) (by omega)
  change ¬iMem c k A k Z U at h0
  change iMem c k A' k Z U at hx
  change iMem c k A k (Z+1) U at hz
  have ha := a_change c k A A' k Z U hc hk hA hA' hk hZ h0 hx
  have hlt : A < k ∧ A < Z/c := by unfold aa at ha; omega
  have hdiv : Z/c ≤ (Z+1)/c := Int.ediv_le_ediv (by omega) (by omega)
  have he : aa c k A Z = A := by unfold aa; omega
  have he' : aa c k A (Z+1) = A := by unfold aa; omega
  have hcA : (A+1)*c ≤ Z := (Int.le_ediv_iff_mul_le (by omega)).mp (by omega)
  have hrem : c ≤ Z-c*A := by
    have : (A+1)*c=c*A+c := by grind
    omega
  rw [i_mem_exact c k A k Z U hc hk hA hk hZ] at h0
  rw [i_mem_exact c k A k (Z+1) U hc hk hA hk (by omega)] at hz
  unfold reqI bb at h0 hz
  rw [he] at h0
  rw [he'] at hz
  omega

-- Projected x,y,u and y,z,u tests. The ignored z or x bounds
-- are chosen large enough to impose no restriction on the counts.
def IXY (c k X Y U : Int) : Prop := iMem c k (X/(c+1)) Y ((c+1)*k) U
def IYZ (c k Y Z U : Int) : Prop := iMem c k k Y Z U

private theorem small_div_zero (a c : Int) (h0 : 0 ≤ a) (hc : 0 < c) (h : a < c) : a/c=0 := by
  have h1 := Int.ediv_nonneg h0 (by omega : 0 ≤ c)
  have h2 : a/c < 1 := (Int.ediv_lt_iff_lt_mul hc).mpr (by omega)
  omega

-- All-k x,y,u associated-prime witness.
theorem i_xyu_witness (c k : Int) (hc : 1 ≤ c) (hk : 1 ≤ k) :
    socle3 (IXY c k) c 0 ((2*c+1)*k-1) := by
  have h0 : c/(c+1)=0 := small_div_zero c (c+1) (by omega) (by omega) (by omega)
  have h1 : (c+1)/(c+1)=1 := Int.ediv_self (by omega)
  have hkz : 0 ≤ (c+1)*k := Int.mul_nonneg (by omega) (by omega)
  have hdiv : ((c+1)*k)/c ≥ k := by
    apply (Int.le_ediv_iff_mul_le (by omega)).mpr
    have he : (c+1)*k=k*c+k := by grind
    omega
  have hcz : c ≤ (c+1)*k := by
    have h := Int.mul_le_mul_of_nonneg_left hk (show 0 ≤ c+1 by omega)
    simpa using (show c ≤ (c+1)*k by omega)
  have ha0 : aa c k 0 ((c+1)*k)=0 := by unfold aa; omega
  have ha1 : aa c k 1 ((c+1)*k)=1 := by unfold aa; omega
  unfold socle3 IXY
  rw [h0,h1]
  rw [i_mem_exact c k 0 0 _ _ hc (by omega) (by omega) (by omega) hkz]
  rw [i_mem_exact c k 1 0 _ _ hc (by omega) (by omega) (by omega) hkz]
  rw [i_mem_exact c k 0 (0+1) _ _ hc (by omega) (by omega) (by omega) hkz]
  rw [i_mem_exact c k 0 0 _ ((2*c+1)*k-1+1) hc (by omega) (by omega) (by omega) hkz]
  unfold reqI bb
  rw [ha0,ha1]
  have hsum : (2*c+1)*(k-1)=(2*c+1)*k-(2*c+1) := by grind
  simp only [Int.sub_zero, Int.mul_zero, Int.mul_one]
  omega

-- All-k y,z,u witness when c>=2, and exclusion at c=1.
theorem i_yzu_witness (c k : Int) (hc : 2 ≤ c) (hk : 1 ≤ k) :
    socle3 (IYZ c k) 0 (c-1) ((2*c+1)*k-1) := by
  have h0 : (c-1)/c=0 := small_div_zero (c-1) c (by omega) (by omega) (by omega)
  have h1 : (c-1+1)/c=1 := by
    have he : c-1+1=c := by omega
    rw [he]
    exact Int.ediv_self (by omega)
  have ha0 : aa c k k (c-1)=0 := by unfold aa; omega
  have ha1 : aa c k k (c-1+1)=1 := by unfold aa; omega
  unfold socle3 IYZ
  rw [i_mem_exact c k k 0 _ _ (by omega) (by omega) (by omega) (by omega) (by omega)]
  rw [i_mem_exact c k k (0+1) _ _ (by omega) (by omega) (by omega) (by omega) (by omega)]
  rw [i_mem_exact c k k 0 (c-1+1) _ (by omega) (by omega) (by omega) (by omega) (by omega)]
  rw [i_mem_exact c k k 0 _ ((2*c+1)*k-1+1) (by omega) (by omega) (by omega) (by omega) (by omega)]
  unfold reqI bb
  rw [ha0,ha1]
  have hsum : (2*c+1)*(k-1)=(2*c+1)*k-(2*c+1) := by grind
  simp only [Int.sub_zero, Int.mul_zero, Int.mul_one]
  omega

theorem i_yzu_c1_no_socle (k Y Z U : Int) (hk : 0 ≤ k) (hY : 0 ≤ Y) (hZ : 0 ≤ Z) :
    ¬socle3 (IYZ 1 k) Y Z U := by
  rintro ⟨h0,hy,hz,hu⟩
  change ¬iMem 1 k k Y Z U at h0
  change iMem 1 k k (Y+1) Z U at hy
  have h := y_binding 1 k k Y Z U (by omega) hk hk hY hZ h0 hy
  unfold aa at h
  simp at h
  omega

-- x,z,u witness for all k>=c+1.
theorem i_xzu_witness (c k : Int) (hc : 1 ≤ c) (hk : c+1 ≤ k) :
    socle3 (IXZ c k) c c ((2*c+1)*k-2*c-1) := by
  have h0 : c/(c+1)=0 := small_div_zero c (c+1) (by omega) (by omega) (by omega)
  have h1 : (c+1)/(c+1)=1 := Int.ediv_self (by omega)
  have h2 : c/c=1 := Int.ediv_self (by omega)
  have h3 : 0 ≤ (c+1)/c := Int.ediv_nonneg (by omega) (by omega)
  have ha0 : aa c k 0 c=0 := by unfold aa; omega
  have ha1 : aa c k 1 c=1 := by unfold aa; omega
  have ha2 : aa c k 0 (c+1)=0 := by unfold aa; omega
  unfold socle3 IXZ
  rw [h0,h1]
  rw [i_mem_exact c k 0 k c _ hc (by omega) (by omega) (by omega) (by omega)]
  rw [i_mem_exact c k 1 k c _ hc (by omega) (by omega) (by omega) (by omega)]
  rw [i_mem_exact c k 0 k (c+1) _ hc (by omega) (by omega) (by omega) (by omega)]
  rw [i_mem_exact c k 0 k c ((2*c+1)*k-2*c-1+1) hc (by omega) (by omega) (by omega) (by omega)]
  unfold reqI bb
  rw [ha0,ha1,ha2]
  have hsum : (2*c+1)*(k-1)=(2*c+1)*k-(2*c+1) := by grind
  simp only [Int.sub_zero, Int.mul_zero, Int.mul_one]
  omega

-- Membership for J_c and its x=y quotient (c>=2).
-- b is encoded by a+b=k-d and all three counts are nonnegative.
def jMem (c k X Y Z U : Int) : Prop :=
  ∃ a d : Int, 0 ≤ a ∧ 0 ≤ d ∧ a+d ≤ k ∧
    (c-1)*(k-d)+a ≤ X ∧ (c-1)*(k-d) ≤ Y ∧
    k+(c-1)*d-a ≤ Z ∧ c*d ≤ U

def kMem (c k X Z U : Int) : Prop :=
  ∃ a d : Int, 0 ≤ a ∧ 0 ≤ d ∧ a+d ≤ k ∧
    (2*c-2)*(k-d)+a ≤ X ∧ k+(c-1)*d-a ≤ Z ∧ c*d ≤ U

def dd (c k Z U : Int) : Int := min k (min (Z/c) (U/c))

private theorem dbounds (c k Z U : Int) (hc : 0 < c) (hk : 0 ≤ k) (hZ : 0 ≤ Z) (hU : 0 ≤ U) :
    0 ≤ dd c k Z U ∧ dd c k Z U ≤ k ∧ c*dd c k Z U ≤ Z ∧ c*dd c k Z U ≤ U := by
  have hz0 := Int.ediv_nonneg hZ (by omega : 0 ≤ c)
  have hu0 := Int.ediv_nonneg hU (by omega : 0 ≤ c)
  have h0 : 0 ≤ dd c k Z U := by simp [dd, Int.le_min, hk, hz0, hu0]
  have h1 : dd c k Z U ≤ k := Int.min_le_left ..
  have hz : dd c k Z U ≤ Z/c := Int.le_trans (Int.min_le_right ..) (Int.min_le_left ..)
  have hu : dd c k Z U ≤ U/c := Int.le_trans (Int.min_le_right ..) (Int.min_le_right ..)
  have h2 := (Int.le_ediv_iff_mul_le hc).mp hz
  have h3 := (Int.le_ediv_iff_mul_le hc).mp hu
  rw [Int.mul_comm] at h2 h3
  exact ⟨h0,h1,h2,h3⟩

private theorem dmax (c k Z U d : Int) (hc : 0 < c)
    (hd : d ≤ k) (hz : c*d ≤ Z) (hu : c*d ≤ U) : d ≤ dd c k Z U := by
  unfold dd
  simp only [Int.le_min]
  rw [Int.mul_comm] at hz hu
  exact ⟨hd,(Int.le_ediv_iff_mul_le hc).mpr hz,(Int.le_ediv_iff_mul_le hc).mpr hu⟩

-- Fixed-d count existence, exactly the two explicit inequalities.
theorem j_mem_exact (c k X Y Z U : Int) (hc : 2 ≤ c) (hk : 0 ≤ k) (hZ : 0 ≤ Z) (hU : 0 ≤ U) :
    jMem c k X Y Z U ↔ X+Z ≥ c*k ∧ X ≥ (c-1)*(k-dd c k Z U) ∧ Y ≥ (c-1)*(k-dd c k Z U) := by
  have hp : 0 < c := by omega
  constructor
  · rintro ⟨a,d,ha,hd,had,hx,hy,hz,hu⟩
    have hzd : c*d ≤ Z := by
      have : c*d=(k+(c-1)*d)-(k-d) := by grind
      omega
    have hmax := dmax c k Z U d hp (by omega) hzd hu
    have hmono := Int.mul_le_mul_of_nonneg_left (show k-dd c k Z U ≤ k-d by omega) (show 0 ≤ c-1 by omega)
    have hsum : (c-1)*(k-d)+k+(c-1)*d=c*k := by grind
    omega
  · rintro ⟨hs,hx,hy⟩
    obtain ⟨h0,h1,h2,h3⟩ := dbounds c k Z U hp hk hZ hU
    let d := dd c k Z U
    let a := max 0 (k+(c-1)*d-Z)
    change c*d ≤ Z at h2
    have hzd : k+(c-1)*d-Z ≤ k-d := by
      have : c*d=(c-1)*d+d := by grind
      omega
    have ha0 : 0 ≤ a := Int.le_max_left ..
    have ha1 : a ≤ k-d := Int.max_le.mpr ⟨by omega,hzd⟩
    have ha2 : a ≤ X-(c-1)*(k-d) := by
      apply Int.max_le.mpr
      have hsum : (c-1)*(k-d)+k+(c-1)*d=c*k := by grind
      exact ⟨by dsimp [d]; omega, by dsimp [d] at hsum; dsimp [d]; omega⟩
    have ha3 : k+(c-1)*d-Z ≤ a := Int.le_max_right ..
    exact ⟨a,d,ha0,h0,by omega,by omega,hy,by omega,h3⟩

theorem k_mem_exact (c k X Z U : Int) (hc : 2 ≤ c) (hk : 0 ≤ k) (hZ : 0 ≤ Z) (hU : 0 ≤ U) :
    kMem c k X Z U ↔ X ≥ (2*c-2)*(k-dd c k Z U) ∧ X+Z ≥ (2*c-1)*k-(c-1)*dd c k Z U := by
  have hp : 0 < c := by omega
  constructor
  · rintro ⟨a,d,ha,hd,had,hx,hz,hu⟩
    have hzd : c*d ≤ Z := by
      have : c*d=(k+(c-1)*d)-(k-d) := by grind
      omega
    have hmax := dmax c k Z U d hp (by omega) hzd hu
    have hmono := Int.mul_le_mul_of_nonneg_left (show k-dd c k Z U ≤ k-d by omega) (show 0 ≤ 2*c-2 by omega)
    have hmono2 := Int.mul_le_mul_of_nonneg_left hmax (show 0 ≤ c-1 by omega)
    have hsum : (2*c-2)*(k-d)+k+(c-1)*d=(2*c-1)*k-(c-1)*d := by grind
    omega
  · rintro ⟨hx,hs⟩
    obtain ⟨h0,h1,h2,h3⟩ := dbounds c k Z U hp hk hZ hU
    let d := dd c k Z U
    let a := max 0 (k+(c-1)*d-Z)
    change c*d ≤ Z at h2
    have hzd : k+(c-1)*d-Z ≤ k-d := by
      have : c*d=(c-1)*d+d := by grind
      omega
    have ha0 : 0 ≤ a := Int.le_max_left ..
    have ha1 : a ≤ k-d := Int.max_le.mpr ⟨by omega,hzd⟩
    have ha2 : a ≤ X-(2*c-2)*(k-d) := by
      apply Int.max_le.mpr
      have hsum : (2*c-2)*(k-d)+k+(c-1)*d=(2*c-1)*k-(c-1)*d := by grind
      exact ⟨by dsimp [d]; omega, by dsimp [d] at hsum; dsimp [d]; omega⟩
    have ha3 : k+(c-1)*d-Z ≤ a := Int.le_max_right ..
    exact ⟨a,d,ha0,h0,by omega,by omega,by omega,h3⟩

-- Neither x/y nor z/u can both be indispensable for a J-membership failure.
theorem j_no_xy_socle (c k X Y Z U : Int) (hc : 2 ≤ c) (hk : 0 ≤ k) (hZ : 0 ≤ Z) (hU : 0 ≤ U)
    (hx : jMem c k (X+1) Y Z U) (hy : jMem c k X (Y+1) Z U) : jMem c k X Y Z U := by
  rw [j_mem_exact c k (X+1) Y Z U hc hk hZ hU] at hx
  rw [j_mem_exact c k X (Y+1) Z U hc hk hZ hU] at hy
  rw [j_mem_exact c k X Y Z U hc hk hZ hU]
  omega

theorem j_no_zu_socle (c k X Y Z U : Int) (hc : 2 ≤ c) (hk : 0 ≤ k) (hZ : 0 ≤ Z) (hU : 0 ≤ U)
    (hz : jMem c k X Y (Z+1) U) (hu : jMem c k X Y Z (U+1)) : jMem c k X Y Z U := by
  by_cases h0 : jMem c k X Y Z U
  · exact h0
  · exfalso
    rw [j_mem_exact c k X Y Z U hc hk hZ hU] at h0
    rw [j_mem_exact c k X Y (Z+1) U hc hk (by omega) hU] at hz
    rw [j_mem_exact c k X Y Z (U+1) hc hk hZ (by omega)] at hu
    have hzu : dd c k Z U ≠ dd c k Z (U+1) := by intro he; rw [he] at h0; exact h0 hu
    have hzz : dd c k Z U = dd c k (Z+1) U := by
      have hm : Z/c ≤ (Z+1)/c := Int.ediv_le_ediv (by omega) (by omega)
      have hn : U/c ≤ (U+1)/c := Int.ediv_le_ediv (by omega) (by omega)
      unfold dd at hzu ⊢
      omega
    rw [← hzz] at hz
    omega
-- The depth-drop threshold for K=(x^(2c-1), x^(2c-2)z, z^c u^c).
theorem k_socle_lower (c k X Z U : Int) (hc : 2 ≤ c) (hk : 0 ≤ k) (hZ : 0 ≤ Z) (hU : 0 ≤ U)
    (hs : socle3 (kMem c k) X Z U) : c+1 ≤ k := by
  obtain ⟨h0,hx,hz,hu⟩ := hs
  rw [k_mem_exact c k X Z U hc hk hZ hU] at h0
  rw [k_mem_exact c k X (Z+1) U hc hk (by omega) hU] at hz
  rw [k_mem_exact c k X Z (U+1) hc hk hZ (by omega)] at hu
  have hdu : dd c k Z U ≠ dd c k Z (U+1) := by intro he; rw [he] at h0; exact h0 hu
  have h1 : U/c < k ∧ U/c < Z/c := by
    have hm : U/c ≤ (U+1)/c := Int.ediv_le_ediv (by omega) (by omega)
    unfold dd at hdu
    omega
  have h2 : dd c k Z U = U/c := by unfold dd; omega
  have h3 : dd c k (Z+1) U = U/c := by
    have hm : Z/c ≤ (Z+1)/c := Int.ediv_le_ediv (by omega) (by omega)
    unfold dd
    omega
  let d := U/c
  have hd : 0 ≤ d := Int.ediv_nonneg hU (by omega)
  have hcz : (d+1)*c ≤ Z := (Int.le_ediv_iff_mul_le (by omega)).mp (by dsimp [d]; omega)
  have hcz' : c*d+c ≤ Z := by
    have : (d+1)*c=c*d+c := by grind
    omega
  rw [h2] at h0
  rw [h3] at hz
  change ¬(X ≥ (2*c-2)*(k-d) ∧ X+Z ≥ (2*c-1)*k-(c-1)*d) at h0
  change X ≥ (2*c-2)*(k-d) ∧ X+(Z+1) ≥ (2*c-1)*k-(c-1)*d at hz
  have he : (2*c-1)*k-(c-1)*d-(2*c-2)*(k-d) = k+(c-1)*d := by grind
  have he' : (c-1)*d = c*d-d := by grind
  omega

-- Explicit all-power witness, k>=c+1.
theorem k_socle_witness (c k : Int) (hc : 2 ≤ c) (hk : c+1 ≤ k) :
    socle3 (kMem c k) ((2*c-2)*k) (k-1) (c-1) := by
  have hp : 0 < c := by omega
  have hU0 : (c-1)/c = 0 := by
    have h0 := Int.ediv_nonneg (show 0 ≤ c-1 by omega) (show 0 ≤ c by omega)
    have h1 : (c-1)/c < 1 := (Int.ediv_lt_iff_lt_mul hp).mpr (by omega)
    omega
  have hZ0 : 0 ≤ (k-1)/c := Int.ediv_nonneg (by omega) (by omega)
  have hZ1 : 0 ≤ k/c := Int.ediv_nonneg (by omega) (by omega)
  have hZpos : 1 ≤ (k-1)/c := (Int.le_ediv_iff_mul_le hp).mpr (by omega)
  have he0 : dd c k (k-1) (c-1) = 0 := by unfold dd; omega
  have he1 : dd c k k (c-1) = 0 := by unfold dd; omega
  have hUc : (c-1+1)/c = 1 := by
    have h : c-1+1=c := by omega
    rw [h]
    exact Int.ediv_self (by omega)
  have he2 : dd c k (k-1) (c-1+1) = 1 := by unfold dd; omega
  unfold socle3
  rw [k_mem_exact c k _ _ _ hc (by omega) (by omega) (by omega)]
  rw [k_mem_exact c k ((2*c-2)*k+1) _ _ hc (by omega) (by omega) (by omega)]
  rw [k_mem_exact c k ((2*c-2)*k) (k-1+1) _ hc (by omega) (by omega) (by omega)]
  rw [k_mem_exact c k ((2*c-2)*k) (k-1) (c-1+1) hc (by omega) (by omega) (by omega)]
  have he1' : dd c k (k-1+1) (c-1)=0 := by
    have h : k-1+1=k := by omega
    rw [h,he1]
  rw [he0,he1',he2]
  have hsum : (2*c-1)*k = (2*c-2)*k+k := by grind
  have hdiff : (2*c-2)*(k-1)=(2*c-2)*k-(2*c-2) := by grind
  simp only [Int.sub_zero, Int.mul_zero, Int.mul_one]
  omega

-- Kernel dependency reports (all statements quantified over every integer parameter).
#print axioms i_mem_exact
#print axioms i_no_full_socle
#print axioms i_xzu_socle_lower
#print axioms i_xyu_witness
#print axioms i_yzu_witness
#print axioms i_yzu_c1_no_socle
#print axioms i_xzu_witness
#print axioms j_mem_exact
#print axioms k_mem_exact
#print axioms j_no_xy_socle
#print axioms j_no_zu_socle
#print axioms k_socle_lower
#print axioms k_socle_witness
end QuadStabilityAgent12
