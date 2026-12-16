import Std

namespace DoubleArms99

-- The purely combinatorial L-shape used in the Apéry divisor count.
def L (b1 b2 c1 c2 y z : Nat) : Prop :=
  y < b1 + b2 ∧ z < c1 + c2 ∧ (y < b1 ∨ z < c1)

def Covered (b1 b2 c1 c2 rb rc y z : Nat) : Prop :=
  (y < b1 + b2 - rb ∧ z < c1 + c2 - rc) ∨
  z < c1 - rc ∨ y < b1 - rb

-- Equality at the small coefficients is allowed, so this is slightly stronger
-- than the strict-depth version in the initial manuscript.
theorem uncovered_corners (b1 b2 c1 c2 rb rc y z : Nat)
    (hrb : rb ≤ b2) (hrc : rc ≤ c2)
    (hL : L b1 b2 c1 c2 y z)
    (hn : ¬ Covered b1 b2 c1 c2 rb rc y z) :
    (b1 + b2 - rb ≤ y ∧ c1 - rc ≤ z ∧ z < c1) ∨
    (c1 + c2 - rc ≤ z ∧ b1 - rb ≤ y ∧ y < b1) := by
  unfold L at hL
  unfold Covered at hn
  omega

theorem corners_disjoint (b1 b2 c1 c2 rb rc y z : Nat)
    (hrb : rb ≤ b2) (_hrc : rc ≤ c2) :
    ¬ ((b1 + b2 - rb ≤ y ∧ c1 - rc ≤ z ∧ z < c1) ∧
       (c1 + c2 - rc ≤ z ∧ b1 - rb ≤ y ∧ y < b1)) := by
  omega

theorem core_in_central (b1 b2 c1 c2 rb rc y z : Nat)
    (hrb : rb ≤ b2) (hrc : rc ≤ c2)
    (hy : y < b1) (hz : z < c1) :
    y < b1 + b2 - rb ∧ z < c1 + c2 - rc := by omega

theorem two_shifts_available (a1 a2 r : Nat)
    (hr : 1 ≤ r) (ha1 : r < a1) (ha2 : r < a2) :
    2 ≤ a1 + a2 - r - 1 := by omega

theorem positive_core_excess (b1 c1 rb rc : Nat)
    (hb : rb < b1) (hc : rc < c1) : rb * rc < b1 * c1 := by
  have hbpos : 0 < b1 := by omega
  have h₁ : rb * rc ≤ b1 * rc := Nat.mul_le_mul_right rc (by omega)
  have h₂ : b1 * rc < b1 * c1 := Nat.mul_lt_mul_of_pos_left hc hbpos
  exact Nat.lt_of_le_of_lt h₁ h₂

theorem capacity_arithmetic (a m rb rc b1 c1 d : Nat)
    (hm : m < a) (hb : rb < b1) (hc : rc < c1)
    (hcount : a + 2 * (b1 * c1) ≤ d + 2 * (rb * rc)) : m < d := by
  have h := positive_core_excess b1 c1 rb rc hb hc
  omega

-- An exact algebraic form of the double-arm conductor condition.
theorem double_gap_conductor (H : Int → Prop) (f1 f2 ra m : Int)
    (cover : ∀ x, ¬ H x → H (f1 - x) ∨ H (f2 - x))
    (both : ∀ k : Nat, ¬ H (f1 - ra - (k : Int) * m) ∧
                           ¬ H (f2 - ra - (k : Int) * m)) :
    ∀ k : Nat, H (ra + (k : Int) * m) := by
  intro k
  classical
  by_cases hn : H (ra + (k : Int) * m)
  · exact hn
  · exfalso
    rcases cover _ hn with h | h
    · have eq : f1 - (ra + (k : Int) * m) = f1 - ra - (k : Int) * m := by omega
      exact (both k).1 (eq ▸ h)
    · have eq : f2 - (ra + (k : Int) * m) = f2 - ra - (k : Int) * m := by omega
      exact (both k).2 (eq ▸ h)

-- If the two arms are active and the reflected values after adding m are in H,
-- the first negative step from the pure conductor ray is not in H.
theorem conductor_first_negative (H : Int → Prop) (f ra m : Int)
    (closed : ∀ x y, H x → H y → H (x+y))
    (gap : ¬ H f) (addm : H (f-ra+m)) : ¬ H (ra-m) := by
  intro h
  have h' := closed _ _ h addm
  have eq : (ra-m)+(f-ra+m) = f := by omega
  exact gap (eq ▸ h')

-- The numerical upper bound once all mixed directions and pure supports are counted.
theorem type_bound (mixed pure t : Nat)
    (hm : mixed ≤ 4) (hp : pure ≤ 1) (ht : t = 1 + mixed + pure) : t ≤ 6 := by omega

-- The exact final contradiction for the double direction with a pure defect.
-- The analytic proof supplies the two L-shape points and the Apéry injectivity.
theorem no_double_with_pure (H : Int → Prop)
    (b c m ra top b1 c1 beta gamma y1 z1 y2 z2 k1 k2 : Int)
    (hTop : top = b1*b + c1*c)
    (hComb : ∀ i j : Int, 0 ≤ i → 0 ≤ j → H (i*b+j*c))
    (hPure : ∀ k : Int, 0 < k → ¬ H (top-ra-k*m))
    (hk1 : 0 < k1) (hk2 : 0 < k2)
    (hy1 : 0 ≤ y1 ∧ y1 < beta) (hz1 : 0 ≤ z1 ∧ z1 < c1)
    (hy2 : 0 ≤ y2 ∧ y2 < b1) (hz2 : 0 ≤ z2 ∧ z2 < gamma)
    (heq1 : ra+k1*m = y1*b+z1*c)
    (heq2 : ra+k2*m = y2*b+z2*c)
    (hdistinct : y1*b+z1*c ≠ y2*b+z2*c)
    (hInject : ∀ i j k : Int, 0 ≤ i → i ≤ beta → 0 ≤ j → j ≤ gamma →
       i*b-j*c = k*m → i*b = j*c) : False := by
  have hy : b1 < y1 := by
    by_cases h : b1 < y1
    · exact h
    · exfalso
      have hh := hComb (b1-y1) (c1-z1) (by omega) (by omega)
      have eq : (b1-y1)*b+(c1-z1)*c = top-ra-k1*m := by
        simp [Int.sub_mul]; omega
      exact hPure k1 hk1 (eq ▸ hh)
  have hz : c1 < z2 := by
    by_cases h : c1 < z2
    · exact h
    · exfalso
      have hh := hComb (b1-y2) (c1-z2) (by omega) (by omega)
      have eq : (b1-y2)*b+(c1-z2)*c = top-ra-k2*m := by
        simp [Int.sub_mul]; omega
      exact hPure k2 hk2 (eq ▸ hh)
  have hdiff : (y1-y2)*b-(z2-z1)*c = (k1-k2)*m := by
    simp [Int.sub_mul]; omega
  have hh := hInject (y1-y2) (z2-z1) (k1-k2)
    (by omega) (by omega) (by omega) (by omega) hdiff
  simp [Int.sub_mul] at hh
  exact hdistinct (by omega)

-- Four mixed defects with a depth-zero f2 force all three critical powers.
-- Explicit exponent vectors for the three representations of the same W.
theorem depth_zero_factorizations (a b c a1 a2 b1 b2 c1 c2 r y z : Int)
    (hBeta : (b1+b2)*b = a1*a+c2*c)
    (hGamma : (c1+c2)*c = a2*a+b2*b) :
    let W := -(r+1)*a+(b1+b2+y-1)*b+(c1+z-1)*c
    W = (a1-r-1)*a+(y-1)*b+(c1+c2+z-1)*c ∧
    W = (a1+a2-r-1)*a+(y+b2-1)*b+(z-1)*c ∧
    W = (a1+a2+a1-r-1)*a+(y-b1-1)*b+(z+c2-1)*c := by
  dsimp
  simp [Int.add_mul, Int.sub_mul, Int.neg_mul] at *
  omega

theorem depth_zero_nonnegative (a1 a2 b1 b2 c1 c2 r y z : Nat)
    (hr : 1 ≤ r) (ha : r < a1) (hy : b1 < y) (hz : 1 ≤ z) :
    c1+c2 ≤ c1+c2+z-1 ∧ b1+b2 ≤ y+b2-1 ∧
    a1+a2 ≤ a1+a2+a1-r-1 := by omega

end DoubleArms99

#print axioms DoubleArms99.uncovered_corners
#print axioms DoubleArms99.corners_disjoint
#print axioms DoubleArms99.core_in_central
#print axioms DoubleArms99.two_shifts_available
#print axioms DoubleArms99.positive_core_excess
#print axioms DoubleArms99.capacity_arithmetic
#print axioms DoubleArms99.double_gap_conductor
#print axioms DoubleArms99.conductor_first_negative
#print axioms DoubleArms99.type_bound

#print axioms DoubleArms99.no_double_with_pure
#print axioms DoubleArms99.depth_zero_factorizations
#print axioms DoubleArms99.depth_zero_nonnegative
