import Std

/-! Independent finite core for the Gordon--Brylawski density improvement.
The manuscript supplies prime counting, the prefix-to-near-integer bridge,
and the correspondence with this integer/rational statement. -/
namespace GBSpacing40

theorem crossNe (m n q r : Nat) (hc : Nat.Coprime q r)
    (hn : ¬ q ∣ m) : m*r ≠ n*q := by
  intro h
  apply hn
  have hd : q ∣ m*r := by rw [h]; exact Nat.dvd_mul_left q n
  exact hc.dvd_of_dvd_mul_right hd

-- The positive determinant is at least one, and the denominator product
-- is at most 4 X^2. The gap conclusion is in normalized coordinates.
theorem scaledGap (m n q r X : Rat)
    (hq : 0 < q) (hr : 0 < r) (hX : 0 < X)
    (hqX : q ≤ 2*X) (hrX : r ≤ 2*X)
    (hdet : 1 ≤ n*q-m*r) :
    1 ≤ (n/r-m/q)*(4*X*X) := by
  have hqr : 0 < q*r := Rat.mul_pos hq hr
  have hx2 : 0 ≤ 2*X := Rat.mul_nonneg (by decide) (Rat.le_of_lt hX)
  have hmul1 := Rat.mul_le_mul_of_nonneg_right hqX (Rat.le_of_lt hr)
  have hmul2 := Rat.mul_le_mul_of_nonneg_left hrX hx2
  have hmul : q*r ≤ 4*X*X := by grind
  have hidentity : (n/r-m/q)*(q*r) = n*q-m*r := by grind
  have hpositive : 0 < (n/r-m/q)*(q*r) := by grind
  have hg := (Rat.mul_pos_iff_of_pos_right hqr).1 hpositive
  have hh := Rat.mul_le_mul_of_nonneg_left hmul (Rat.le_of_lt hg)
  grind

-- Pack any ordered list of rationals into an interval given a minimum gap.
theorem listSpan (l : List Rat) (lo hi gap : Rat)
    (hlo : ∀ x ∈ l, lo ≤ x) (hhi : ∀ x ∈ l, x ≤ hi)
    (hg : 0 ≤ gap) (hpair : l.Pairwise (fun a b => a+gap ≤ b))
    (hne : l ≠ []) : lo + ((l.length-1 : Nat) : Rat)*gap ≤ hi := by
  induction l generalizing lo with
  | nil => contradiction
  | cons a t ih =>
    have ha : lo ≤ a := hlo a (by simp)
    have hb : a ≤ hi := hhi a (by simp)
    cases t with
    | nil => simp at *; grind
    | cons b t =>
      have hp := List.pairwise_cons.mp hpair
      have ht : ∀ x ∈ b::t, a+gap ≤ x := hp.1
      have hh : ∀ x ∈ b::t, x ≤ hi := fun x hx => hhi x (by simp [hx])
      have h := ih (a+gap) ht hh hp.2 (by simp)
      simp only [List.length_cons] at h ⊢
      have he : (((t.length+1+1-1 : Nat) : Rat)) = ((t.length : Nat) : Rat)+1 := by
        simp [Nat.add_sub_cancel]
      rw [he]
      grind

-- Normalization maps the interval of width 6/X^2 to one of width 24.
theorem packing25 (l : List Rat) (lo hi : Rat)
    (hwidth : hi ≤ lo+24)
    (hlo : ∀ x ∈ l, lo ≤ x) (hhi : ∀ x ∈ l, x ≤ hi)
    (hpair : l.Pairwise (fun x y => x+1 ≤ y)) :
    l.length ≤ 25 := by
  by_cases hn : l = []
  · simp [hn]
  have h := listSpan l lo hi 1 hlo hhi (by decide) hpair hn
  have h24 : ((l.length-1 : Nat) : Rat) ≤ 24 := by grind
  have hnat : l.length-1 ≤ 24 := by
    exact_mod_cast h24
  omega

-- A nonzero remainder is forced by odd D and even A.
theorem oddRemainder (A D u v b d : Int)
    (hA : A = 2*b) (hD : D = 2*d+1) (hDu : D = u*A+v)
    (hv : 0 ≤ v) : 1 ≤ v := by
  have he : v = 2*(d-u*b)+1 := by grind
  omega

-- The dyadic determinant is odd, so it cannot vanish.
theorem oddDet (A T D a t d : Int)
    (hT : T = 2*t) (hD : D = 2*d+1) :
    D*(T-1)-a*(A*T) ≠ 0 := by
  have he : D*(T-1)-a*(A*T) = 2*((2*d+1)*t-d-a*A*t)-1 := by grind
  omega

-- If the ratio T=B/A exceeds 2D, the dyadic determinant must be
-- large in magnitude, using the nonzero remainder v of D modulo A.
theorem farDyadic (A T D u v a : Int)
    (hA : 2 ≤ A) (hD : 0 < D) (hv : 1 ≤ v ∧ v < A)
    (hDu : D = u*A+v) (hT : 2*D < T) :
    T < 2*(D*(T-1)-a*(A*T)) ∨
    T < -2*(D*(T-1)-a*(A*T)) := by
  have he : D*(T-1)-a*(A*T) = (u-a)*(A*T)+v*T-D := by grind
  have ht : 0 ≤ T := by omega
  have hb : 0 ≤ A*T := Int.mul_nonneg (by omega) ht
  by_cases h : a ≤ u
  · left
    have hnon := Int.mul_nonneg (show 0 ≤ u-a by omega) hb
    have hvT := Int.mul_le_mul_of_nonneg_right hv.1 ht
    simp at hvT
    omega
  · right
    have hneg := Int.mul_le_mul_of_nonneg_right (show u-a ≤ -1 by omega) hb
    have hvT := Int.mul_le_mul_of_nonneg_right (show v ≤ A-1 by omega) ht
    simp at hneg
    rw [Int.sub_mul, Int.one_mul] at hvT
    omega

-- Cubic denominator obstruction, using a factored dyadic modulus B=A*T.
-- All the arithmetic inequalities are over Int; no floating-point work.
theorem denominatorCubic (A T D M a u v : Int)
    (hA : 2 ≤ A) (hT : 2 ≤ T) (hD : 1 ≤ D) (hM : 6*D ≤ M)
    (ha : 1 ≤ a) (hv : 1 ≤ v ∧ v < A) (hDu : D=u*A+v)
    (hodd : D*(T-1)-a*(A*T) ≠ 0)
    (hnear1 : M*(D*(T-1)-a*(A*T)) < 3*A*T*D)
    (hnear2 : -M*(D*(T-1)-a*(A*T)) < 3*A*T*D) :
    M < 12*D*D*D := by
  let B := A*T
  let w := D*(T-1)-a*B
  change M*w < 3*A*T*D at hnear1
  change -M*w < 3*A*T*D at hnear2
  have hBpos : 0 < B := Int.mul_pos (by omega) (by omega)
  have hMpos : 0 < M := by omega
  have hnear1' : M*w < 3*B*D := by simpa [B, Int.mul_assoc] using hnear1
  have hnear2' : M*(-w) < 3*B*D := by
    have he : M*(-w) = -M*w := by grind
    rw [he]
    simpa [B, Int.mul_assoc] using hnear2
  have hAbound : A < 2*D := by
    by_cases h : A < 2*D
    · exact h
    have hAT := Int.mul_le_mul_of_nonneg_right (show 2*D ≤ A by omega) (show 0 ≤ T by omega)
    have haB := Int.mul_le_mul_of_nonneg_right ha (Int.le_of_lt hBpos)
    simp at haB
    have he : w = D*T-D-a*B := by dsimp [w]; grind
    have hdet : B < 2*(-w) := by
      change 2*D*T ≤ B at hAT
      rw [Int.mul_assoc] at hAT
      have hf : 2*(D*T) ≤ B := hAT
      omega
    have hprod := Int.mul_lt_mul_of_pos_left hdet hMpos
    have hlow := Int.mul_le_mul_of_nonneg_right hM (Int.le_of_lt hBpos)
    have he1 : M*(2*(-w)) = 2*(M*(-w)) := by grind
    have he2 : 6*D*B = 2*(3*B*D) := by grind
    rw [he1] at hprod
    rw [he2] at hlow
    omega
  have hMsmall : M < 3*B*D := by
    have hw : w ≠ 0 := hodd
    rcases (show 1 ≤ w ∨ 1 ≤ -w by omega) with hp | hn
    · have h := Int.mul_le_mul_of_nonneg_left hp (Int.le_of_lt hMpos)
      simp at h
      omega
    · have h := Int.mul_le_mul_of_nonneg_left hn (Int.le_of_lt hMpos)
      simp at h
      omega
  by_cases hM2 : M < 12*D*D
  · have hh : 0 ≤ 12*D*D := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
    have h := Int.mul_le_mul_of_nonneg_left hD hh
    simp at h
    omega
  have hMAD : 6*A*D ≤ M := by
    have h := Int.mul_le_mul_of_nonneg_right (show A ≤ 2*D by omega) (show 0 ≤ 6*D by omega)
    have he1 : A*(6*D) = 6*A*D := by grind
    have he2 : 2*D*(6*D) = 12*D*D := by grind
    rw [he1, he2] at h
    omega
  have hTbound : T ≤ 2*D := by
    by_cases h : T ≤ 2*D
    · exact h
    have hf := farDyadic A T D u v a hA (by omega) hv hDu (by omega)
    have hprod := Int.mul_le_mul_of_nonneg_right hMAD (show 0 ≤ T by omega)
    have he1 : 6*A*D*T = 2*(3*B*D) := by dsimp [B]; grind
    rw [he1] at hprod
    change T < 2*w ∨ T < -2*w at hf
    rcases hf with hp | hn
    · have hh := Int.mul_lt_mul_of_pos_left hp hMpos
      have he2 : M*(2*w) = 2*(M*w) := by grind
      rw [he2] at hh
      omega
    · have hh := Int.mul_lt_mul_of_pos_left hn hMpos
      have he2 : M*(-2*w) = 2*(M*(-w)) := by grind
      rw [he2] at hh
      omega
  have hAT := Int.mul_le_mul (show A ≤ 2*D by omega) hTbound (show 0 ≤ T by omega) (show 0 ≤ 2*D by omega)
  change B ≤ 2*D*(2*D) at hAT
  have he1 : 2*D*(2*D) = 4*D*D := by grind
  rw [he1] at hAT
  have hATD := Int.mul_le_mul_of_nonneg_right hAT (show 0 ≤ 3*D by omega)
  have he2 : B*(3*D) = 3*B*D := by grind
  have he3 : 4*D*D*(3*D) = 12*D*D*D := by grind
  rw [he2,he3] at hATD
  omega

#print axioms crossNe
#print axioms scaledGap
#print axioms listSpan
#print axioms packing25
#print axioms oddRemainder
#print axioms oddDet
#print axioms farDyadic
#print axioms denominatorCubic
end GBSpacing40
