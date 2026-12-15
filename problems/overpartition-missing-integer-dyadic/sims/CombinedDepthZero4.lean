import Std

/-! Algebra and discrete spacing lemmas for the aggregate depth-zero chart.
No Diophantine approximation theorem or original overpartition identity is
formalized in this file. -/
namespace CombinedDepthZero4

-- The exact depth-zero activation polynomial factors as claimed.
theorem activationFactor (H X b k : Int) :
    k * ((X-b)*(X+b)) - (H*(X+b)-(X-b)*(X+b)) =
      (X+b)*((k+1)*(X-b)-H) := by
  grind

-- r1 and r2 are in the same band j = floor(r/(m-2r)).
-- This is the upper-end inequality defining the band. It proves that the
-- opposite-bit stretch forced by the first correction covers the second.
theorem bandSpacing (m j r1 r2 : Int)
    (hj : 0 ≤ j) (hr : r1 ≤ r2)
    (hu : (2*j+3)*r2 < (j+1)*m) :
    r2 ≤ (j+1)*m-(2*j+2)*r1 := by
  have hp : 0 ≤ 2*j+2 := by omega
  have hm := Int.mul_le_mul_of_nonneg_left hr hp
  grind

-- If a correction forces opposite bits up to the far end of its band,
-- any later trigger in that band is impossible.
theorem noLaterTrigger (m j r1 r2 : Int) (bits : Int → Bool) (trigger : Bool)
    (hj : 0 ≤ j) (hr : r1 < r2)
    (hu : (2*j+3)*r2 < (j+1)*m)
    (hop : ∀ k, r1 < k → k ≤ (j+1)*m-(2*j+2)*r1 → bits k ≠ trigger) :
    bits r2 ≠ trigger := by
  exact hop r2 hr (bandSpacing m j r1 r2 hj (Int.le_of_lt hr) hu)

-- The v=0 and v=1 boundaries are exactly the stated divisor equations.
theorem residueBoundary (m j r h v : Int) (hh : m = 2*r+h)
    (hr : r = j*h+v) :
    m-2*v = (2*j+1)*h := by
  grind

-- Nested lattice uniqueness: two integer indices between the same consecutive
-- lattice points must coincide. Together with odd numerators this singles
-- out the unique (r,b) candidate of a fixed (t,c) strip.
theorem sameCell (B a b : Int) (ha : B ≤ a) (ha' : a < B+1)
    (hb : B ≤ b) (hb' : b < B+1) : a = b := by omega

theorem oddScale (a b k : Nat) (hk : k > 0) (ha : a % 2 = 1)
    (he : a = b * 2^k) : False := by
  cases k with
  | zero => omega
  | succ k =>
    rw [Nat.pow_succ, ← Nat.mul_assoc] at he
    omega

-- Stable set has one pointwise digit after the unit and reciprocal
-- depth-zero pairings; the eight-term half-index sum telescopes only on
-- even exponents. This checks the combinatorial parity part abstractly.
theorem halfIndexEven (d : Nat → Nat) (k : Nat) (hk : 0 < k) :
    (d ((2*k-1)/2)+d ((2*k)/2)+d ((2*k+1)/2)+d ((2*k+2)/2)+
     d ((2*k+3)/2)+d ((2*k+4)/2)+d ((2*k+5)/2)+d ((2*k+6)/2)) % 2 =
      (d (k-1)+d (k+3)) % 2 := by
  have h0 : (2*k-1)/2=k-1 := by omega
  have h1 : (2*k)/2=k := by omega
  have h2 : (2*k+1)/2=k := by omega
  have h3 : (2*k+2)/2=k+1 := by omega
  have h4 : (2*k+3)/2=k+1 := by omega
  have h5 : (2*k+4)/2=k+2 := by omega
  have h6 : (2*k+5)/2=k+2 := by omega
  have h7 : (2*k+6)/2=k+3 := by omega
  rw [h0,h1,h2,h3,h4,h5,h6,h7]
  omega

theorem halfIndexOdd (d : Nat → Nat) (k : Nat) :
    (d ((2*k)/2)+d ((2*k+1)/2)+d ((2*k+2)/2)+d ((2*k+3)/2)+
     d ((2*k+4)/2)+d ((2*k+5)/2)+d ((2*k+6)/2)+d ((2*k+7)/2)) % 2 = 0 := by
  have h0 : (2*k)/2=k := by omega
  have h1 : (2*k+1)/2=k := by omega
  have h2 : (2*k+2)/2=k+1 := by omega
  have h3 : (2*k+3)/2=k+1 := by omega
  have h4 : (2*k+4)/2=k+2 := by omega
  have h5 : (2*k+5)/2=k+2 := by omega
  have h6 : (2*k+6)/2=k+3 := by omega
  have h7 : (2*k+7)/2=k+3 := by omega
  rw [h0,h1,h2,h3,h4,h5,h6,h7]
  omega


theorem oddFactorOne (a b k : Nat) (ha : a % 2 = 1) (he : a*b = 2^k) : a = 1 := by
  induction k generalizing b with
  | zero =>
    exact Nat.eq_one_of_dvd_one ⟨b, by simpa using he.symm⟩
  | succ k ih =>
    rw [Nat.pow_succ] at he
    have hb : b%2=0 := by
      have hm := congrArg (fun x : Nat => x % 2) he
      rw [Nat.mul_mod a b 2,ha] at hm
      omega
    have hbe : b = b/2*2 := by omega
    have he' : (a*(b/2))*2 = 2^k*2 := by
      rw [Nat.mul_assoc, ← hbe]
      exact he
    exact ih (b/2) (Nat.mul_right_cancel (by decide : 0 < 2) he')

theorem consecutivePow (u e : Nat) (hu : 0 < u) (he : u*(u+1)=2^e) : u=1 := by
  have p := Nat.mod_two_eq_zero_or_one u
  cases p with
  | inl h =>
    have h' : (u+1)%2=1 := by omega
    have h'' : (u+1)*u=2^e := by simpa [Nat.mul_comm] using he
    have h1 := oddFactorOne (u+1) u e h' h''
    omega
  | inr h => exact oddFactorOne u (u+1) e h he

theorem noDyadicPell (x k : Nat) (hx : x%2=1) (hk : k≥2)
    (he : x*x=2*(2^k)*(2^k)+1) : False := by
  have hp : (2^k : Nat) ≥ 4 := Nat.pow_le_pow_right (by decide : 2 > 0) hk
  have hpos : x≥3 := by
    by_cases hn : x≥3
    · exact hn
    · have h1 : x=1 := by omega
      rw [h1] at he
      have hm : 0 < 2*(2^k)*(2^k) := by
        exact Nat.mul_pos (Nat.mul_pos (by decide : 0 < 2) (Nat.two_pow_pos k)) (Nat.two_pow_pos k)
      omega
  let u := x/2
  have hu : 0 < u := by dsimp [u]; omega
  have hxu : x=2*u+1 := by dsimp [u]; omega
  have hfactor : 4*(u*(u+1)) = 2*(2^k)*(2^k) := by
    grind
  have he2 : 2*(2^k)*(2^k) = 4*2^(2*k-1) := by
    have h1 : k+k+1=2+(2*k-1) := by omega
    have hh : 2*(2^k)*(2^k) = 2^(k+k+1) := by
      rw [Nat.pow_succ, Nat.pow_add]; grind
    rw [hh,h1,Nat.pow_add]
  have he3 : u*(u+1)=2^(2*k-1) := by
    exact Nat.mul_left_cancel (by decide : 0<4) (hfactor.trans he2)
  have h1 := consecutivePow u (2*k-1) hu he3
  have hx3 : x=3 := by omega
  rw [hx3] at he
  have hm : 4 ≤ (2^k : Nat) := hp
  have hm2 := Nat.mul_le_mul hp hp
  have h8 : 2^k * 2^k = 4 := by
    rw [Nat.mul_assoc] at he
    omega
  omega

end CombinedDepthZero4

#print axioms CombinedDepthZero4.activationFactor
#print axioms CombinedDepthZero4.bandSpacing
#print axioms CombinedDepthZero4.noLaterTrigger
#print axioms CombinedDepthZero4.residueBoundary
#print axioms CombinedDepthZero4.sameCell
#print axioms CombinedDepthZero4.oddScale
#print axioms CombinedDepthZero4.halfIndexEven
#print axioms CombinedDepthZero4.halfIndexOdd

#print axioms CombinedDepthZero4.oddFactorOne
#print axioms CombinedDepthZero4.consecutivePow
#print axioms CombinedDepthZero4.noDyadicPell
