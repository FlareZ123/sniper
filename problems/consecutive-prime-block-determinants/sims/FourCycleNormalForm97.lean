import Std.Tactic

namespace FourCycleNormalForm97

inductive Band
| A
| B
  deriving DecidableEq

def inBand (L K e : Int) : Band → Prop
| .A => 2*L-K-2 < e ∧ e ≤ 2*L+6*K
| .B => 3*L-6*K ≤ e ∧ e ≤ 3*L+6*K

def aCount : Band → Nat
| .A => 1
| .B => 0

/-- Equal alternating sums force equal A-band counts. -/
theorem parity_a_count
    (L K e0 e1 e2 e3 : Int) (b0 b1 b2 b3 : Band)
    (hL : 24*K < L)
    (h0 : inBand L K e0 b0) (h1 : inBand L K e1 b1)
    (h2 : inBand L K e2 b2) (h3 : inBand L K e3 b3)
    (hbal : e0+e2=e1+e3) :
    aCount b0 + aCount b2 = aCount b1 + aCount b3 := by
  cases b0 <;> cases b1 <;> cases b2 <;> cases b3 <;>
    simp [inBand, aCount] at * <;> omega

theorem mixed_parity_one_each
    (L K e0 e1 e2 e3 : Int) (b0 b1 b2 b3 : Band)
    (hL : 24*K < L)
    (h0 : inBand L K e0 b0) (h1 : inBand L K e1 b1)
    (h2 : inBand L K e2 b2) (h3 : inBand L K e3 b3)
    (hbal : e0+e2=e1+e3)
    (hmixed : aCount b0 + aCount b1 + aCount b2 + aCount b3 = 2) :
    aCount b0 + aCount b2 = 1 ∧ aCount b1 + aCount b3 = 1 := by
  have heq := parity_a_count L K e0 e1 e2 e3 b0 b1 b2 b3 hL h0 h1 h2 h3 hbal
  omega

/-- Coordinate identities for the mixed A,B,B,A orientation of a four-cycle. -/
theorem mixed_four_cycle_coordinates
    (a0 a1 b0 b1 p0 p1 p2 p3 : Int)
    (h01 : p1 - p0 = 2*b0)
    (h12 : p2 - p1 = -2*b1)
    (h23 : p3 - p2 = 2*a1)
    (h30 : p0 - p3 = -2*a0) :
    a1 - a0 = b1 - b0 ∧
    p0 - p2 = 2*(a1-a0) ∧
    p1 - p3 = 2*(b0-a0) := by
  constructor <;> omega

theorem mixed_four_cycle_close_gap
    (a0 a1 b0 b1 p0 p1 p2 p3 L K : Int)
    (h01 : p1 - p0 = 2*b0)
    (h12 : p2 - p1 = -2*b1)
    (h23 : p3 - p2 = 2*a1)
    (h30 : p0 - p3 = -2*a0)
    (ha0lo : 2*L-K-2 < a0) (ha0hi : a0 ≤ 2*L+6*K)
    (ha1lo : 2*L-K-2 < a1) (ha1hi : a1 ≤ 2*L+6*K)
    (hb0lo : 3*L-6*K ≤ b0) (hb0hi : b0 ≤ 3*L+6*K)
    (hb1lo : 3*L-6*K ≤ b1) (hb1hi : b1 ≤ 3*L+6*K) :
    |p0-p2| ≤ 2*(7*K+2) ∧
    2*(L-12*K) ≤ p1-p3 ∧ p1-p3 ≤ 2*(L+7*K+2) := by
  have hbal := mixed_four_cycle_coordinates a0 a1 b0 b1 p0 p1 p2 p3 h01 h12 h23 h30
  rcases hbal with ⟨hab,hclose,hfar⟩
  constructor
  · rw [hclose, hab]
    omega
  · constructor
    · rw [hfar]
      omega
    · rw [hfar]
      omega

/-- If two vertices are 1 modulo a common doubled modulus, that modulus
without its factor 2 divides half of their even gap. -/
theorem common_modulus_divides_half_gap
    (g p q delta : Int)
    (hp : 2*g ∣ p-1) (hq : 2*g ∣ q-1)
    (hgap : p-q = 2*delta) : g ∣ delta := by
  have hd : 2*g ∣ p-q := Int.dvd_sub hp hq
  rw [hgap] at hd
  obtain ⟨k,hk⟩ := hd
  refine ⟨k, ?_⟩
  have heq : 2*delta = 2*(g*k) := by nlinarith [hk]
  exact Int.eq_of_mul_eq_mul_left (by decide : (2:Int) ≠ 0) heq

#print axioms parity_a_count
#print axioms mixed_parity_one_each
#print axioms mixed_four_cycle_coordinates
#print axioms common_modulus_divides_half_gap

end FourCycleNormalForm97
