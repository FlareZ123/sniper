import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 1500000

namespace ExteriorCount10

private def dot (w g : Nat) : Nat :=
  ((List.range 4).filter (fun i => w.testBit i && g.testBit i)).length % 2
private def interior (e : List Nat) : List Nat :=
  (List.range 16).filter (fun g => g >= 4 && !(e.contains g))
private def gap (e q : List Nat) (w : Nat) : Int :=
  Int.ofNat (((interior e).filter (fun g => dot w g == 1)).length) -
  2*Int.ofNat ((q.filter (fun g => dot w g == 1)).length)
private def restrictMask (e : List Nat) (w : Nat) : Nat :=
  ((e.zipIdx).map (fun (g,i) => dot w g * 2^i)).sum
private def profile (e q : List Nat) (bounds : List Int) : Bool :=
  q.length == 2 && q.all (fun g => (interior e).contains g) &&
  (List.range 16).all (fun w =>
    decide (0 <= gap e q w) &&
    decide (2 - gap e q w <= bounds[restrictMask e w]!))

private def genericBounds : List Int := [2,1,1,0,-1,0,0,1]
private def rowBounds : List Int := [2,1,1,2,-1,0,0,-1]

theorem twoPlusOneA : profile [4,5,8] [9,11] genericBounds = true := by decide
theorem twoPlusOneB : profile [4,8,5] [6,7] genericBounds = true := by decide
theorem twoPlusOneC : profile [8,4,5] [6,7] genericBounds = true := by decide
theorem badCross : profile [4,8,13] [12,15] genericBounds = true := by decide
theorem sameRow : profile [4,5,6] [11,13] rowBounds = true := by decide

private def fullGap (i w : Nat) : Int :=
  (((List.range 16).filter (fun g => 4 <= g && dot w g == 1)).map
    (fun g => if g == i then (3 : Int) else if 12 <= g then -1 else 1)).sum

theorem sameRowDeficitProfiles : [4,5,6].all (fun i =>
    (List.range 16).all (fun w =>
      decide (fullGap i w >= 0) &&
      ((fullGap i w == 0) == ([0,8].contains w)))) = true := by decide

-- The contrast is additive in the two count coordinates, with arbitrary
-- parity signs. These identities are polynomial identities over Z, hence
-- also over every prime field after reduction.
structure Contrast where
  a : Int
  b : Int
  c : Int
  u : Int
  v : Int

def Contrast.eval (d : Contrast) (x y sx sy : Int) : Int :=
  d.a + d.b*x + d.c*y + d.u*sx + d.v*sy

theorem rectangle (d : Contrast) (x y sx sy : Int) :
    d.eval 0 0 1 1 + d.eval x y sx sy -
      d.eval x 0 sx 1 - d.eval 0 y 1 sy = 0 := by
  simp [Contrast.eval]; omega

theorem threeConsecutive (d : Contrast) (n : Int) :
    2*d.eval 0 0 1 1 = 2*d.eval (n-1) 0 1 1 -
      (n-1)*(d.eval n 0 (-1) 1 - d.eval (n-2) 0 (-1) 1) := by
  simp [Contrast.eval]; grind

theorem cutMiddle (d : Contrast) :
    2*(d.eval 0 0 1 1 - d.eval (-1) 0 1 1) =
      d.eval 2 1 1 (-1) - d.eval 0 1 1 (-1) := by
  simp [Contrast.eval]; omega

private theorem notDvdSmall (p n : Int) (hn : 0 < n) (hp : n < p) : ¬ p ∣ n := by
  intro h
  have hz := Int.emod_eq_zero_of_dvd h
  rw [Int.emod_eq_of_lt (by omega) hp] at hz
  omega

-- Actual contradiction lemmas modulo an arbitrary p>=5. In application
-- use D' = sign_i sign_j (f_even-f_odd), without the factor 1/2,
-- and normalize f_empty to 1.
theorem rectangleContradiction (p : Int) (hp : 5 <= p) (d : Contrast)
    (x y sx sy : Int) (h0 : p ∣ d.eval 0 0 1 1 - 1)
    (hxy : p ∣ d.eval x y sx sy) (hx : p ∣ d.eval x 0 sx 1)
    (hy : p ∣ d.eval 0 y 1 sy) : False := by
  have hz := Int.dvd_sub (Int.dvd_sub (Int.dvd_add h0 hxy) hx) hy
  have hid := rectangle d x y sx sy
  have he : (d.eval 0 0 1 1 - 1 + d.eval x y sx sy - d.eval x 0 sx 1 - d.eval 0 y 1 sy) = -1 := by omega
  rw [he] at hz
  exact notDvdSmall p 1 (by omega) (by omega) (Int.dvd_neg.mp hz)

theorem consecutiveContradiction (p : Int) (hp : 5 <= p) (d : Contrast)
    (n : Int) (h0 : p ∣ d.eval 0 0 1 1 - 1)
    (h1 : p ∣ d.eval (n-2) 0 (-1) 1) (h2 : p ∣ d.eval (n-1) 0 1 1)
    (h3 : p ∣ d.eval n 0 (-1) 1) : False := by
  have hz := Int.dvd_sub (Int.dvd_mul_of_dvd_right (b := 2) h2)
    (Int.dvd_mul_of_dvd_right (b := n-1) (Int.dvd_sub h3 h1))
  rw [← threeConsecutive d n] at hz
  have hh := Int.dvd_sub hz (Int.dvd_mul_of_dvd_right (b := 2) h0)
  have he : 2*d.eval 0 0 1 1 - 2*(d.eval 0 0 1 1 - 1) = 2 := by omega
  rw [he] at hh
  exact notDvdSmall p 2 (by omega) (by omega) hh

theorem middleContradiction (p : Int) (hp : 5 <= p) (d : Contrast)
    (h0 : p ∣ d.eval 0 0 1 1 - 1)
    (h1 : p ∣ d.eval (-1) 0 1 1) (h2 : p ∣ d.eval 2 1 1 (-1))
    (h3 : p ∣ d.eval 0 1 1 (-1)) : False := by
  have hz := Int.dvd_sub h2 h3
  rw [← cutMiddle d] at hz
  have hh := Int.dvd_sub (Int.dvd_add hz (Int.dvd_mul_of_dvd_right (b := 2) h1))
    (Int.dvd_mul_of_dvd_right (b := 2) h0)
  have he : 2*(d.eval 0 0 1 1 - d.eval (-1) 0 1 1) + 2*d.eval (-1) 0 1 1 -
      2*(d.eval 0 0 1 1 - 1) = 2 := by omega
  rw [he] at hh
  exact notDvdSmall p 2 (by omega) (by omega) hh

-- Full degree-two count polynomial, exact generic profile relaxation.
structure CountCoeffs where
  p00 : Int
  p10 : Int
  p01 : Int
  p20 : Int
  p11 : Int
  p02 : Int
  a0 : Int
  a1 : Int
  a2 : Int
  b0 : Int
  b1 : Int
  b2 : Int
  c3 : Int
  c5 : Int
  c6 : Int
  d0 : Int
  d1 : Int
  d2 : Int

private def sign (n : Nat) : Int := if n % 2 == 0 then 1 else -1

def CountCoeffs.eval (c : CountCoeffs) (i j b : Nat) : Int :=
  let x := Int.ofNat i
  let y := Int.ofNat j
  let si := sign i
  let sj := sign j
  let sb := sign b
  c.p00 + c.p10*x + c.p01*y + c.p20*x*x + c.p11*x*y + c.p02*y*y +
  si*(c.a0+c.a1*x+c.a2*y) + sj*(c.b0+c.b1*x+c.b2*y) + si*sj*c.c3 +
  si*sb*c.c5 + sj*sb*c.c6 + si*sj*sb*(c.d0+c.d1*x+c.d2*y)

structure Row where
  i : Nat
  j : Nat
  b : Nat
  w : Int
  deriving DecidableEq

private def target (r : Row) : Int :=
  if r.i == 0 && r.j == 0 && r.b == 0 then 1 else 0
private def residual (c : CountCoeffs) (r : Row) : Int :=
  r.w * (c.eval r.i r.j r.b - target r)
private def totalResidual (c : CountCoeffs) (rs : List Row) : Int :=
  (rs.map (residual c)).sum
private def equalRows : List Row := [
  ⟨0,0,0,2⟩, ⟨0,0,1,-1⟩, ⟨0,1,0,1⟩, ⟨0,1,1,-2⟩, ⟨0,2,0,-1⟩,
  ⟨0,3,1,1⟩, ⟨1,0,1,-1⟩, ⟨1,1,0,1⟩, ⟨1,2,0,1⟩, ⟨1,3,1,-1⟩]
private def ratioRows : List Row := [
  ⟨0,0,0,2⟩, ⟨0,0,1,-1⟩, ⟨0,1,0,1⟩, ⟨0,1,1,-2⟩,
  ⟨2,0,0,-2⟩, ⟨2,1,1,2⟩, ⟨4,0,1,1⟩, ⟨4,1,0,-1⟩]

theorem equalResidual (c : CountCoeffs) : totalResidual c equalRows = -2 := by
  simp [totalResidual, equalRows, residual, CountCoeffs.eval, sign, target]
  omega

theorem ratioResidual (c : CountCoeffs) : totalResidual c ratioRows = -2 := by
  simp [totalResidual, ratioRows, residual, CountCoeffs.eval, sign, target]
  omega

private theorem residualDvd (p : Int) (c : CountCoeffs) (rs : List Row)
    (h : ∀ r ∈ rs, p ∣ c.eval r.i r.j r.b - target r) :
    p ∣ totalResidual c rs := by
  induction rs with
  | nil => simp [totalResidual, Int.dvd_zero]
  | cons r rs ih =>
    have hr := h r (List.mem_cons.mpr (Or.inl rfl))
    have ht := ih (fun s hs => h s (List.mem_cons.mpr (Or.inr hs)))
    change p ∣ residual c r + totalResidual c rs
    exact Int.dvd_add (Int.dvd_mul_of_dvd_right hr) ht

theorem equalRatioInconsistent (p : Int) (hp : 5 <= p) (c : CountCoeffs)
    (h : ∀ r ∈ equalRows, p ∣ c.eval r.i r.j r.b - target r) : False := by
  have hd := residualDvd p c equalRows h
  rw [equalResidual] at hd
  exact notDvdSmall p 2 (by omega) (by omega) (Int.dvd_neg.mp hd)

theorem twoActiveRatioInconsistent (p : Int) (hp : 5 <= p) (c : CountCoeffs)
    (h : ∀ r ∈ ratioRows, p ∣ c.eval r.i r.j r.b - target r) : False := by
  have hd := residualDvd p c ratioRows h
  rw [ratioResidual] at hd
  exact notDvdSmall p 2 (by omega) (by omega) (Int.dvd_neg.mp hd)

-- Residue/parity availability for the quotient count fiber of length 2p-3.
theorem bothParityBudget (p k : Nat) (hp : 5 <= p) (_hk : k < p)
    (h : k <= p-3) : k+p <= 2*p-3 := by omega

theorem oddSumBudget (p s : Nat) (hp : 5 <= p) (hodd : p % 2 = 1)
    (hs : s = 1 ∨ s = 3 ∨ s = 5) :
    (p-s)/2 + p <= 2*p-3 ∧ s + 2*((p-s)/2) = p := by omega

theorem consecutiveBudget (p n i : Nat) (hp : 5 <= p) (hn : 3 <= n)
    (hnp : n < p) (hi : n-2 <= i) (_hin : i <= n) :
    p-i+p <= 2*p+2-n := by omega

theorem centerCutBudget (p : Nat) (_hp : 5 <= p) :
    2+p <= p+2 ∧ 1+p <= p+2 ∧ 0+p <= p+2 := by omega

#print axioms twoPlusOneA
#print axioms twoPlusOneB
#print axioms twoPlusOneC
#print axioms badCross
#print axioms sameRow
#print axioms sameRowDeficitProfiles
#print axioms rectangleContradiction
#print axioms consecutiveContradiction
#print axioms middleContradiction
#print axioms equalRatioInconsistent
#print axioms twoActiveRatioInconsistent
#print axioms bothParityBudget
#print axioms oddSumBudget
#print axioms consecutiveBudget
#print axioms centerCutBudget

end ExteriorCount10
