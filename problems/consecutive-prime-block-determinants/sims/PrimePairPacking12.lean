import Std

namespace PrimePairPacking12

/-- Independent denominator-cleared identity, obtained from the two
cofactor equations and the exact progression step. -/
theorem corrected (e k p q m n r sigma t x : Int)
    (he : e > 0) (hp : p = 1 + 2*e*k) (hq : q = p+2*e)
    (hd : m-n = 2*e*r+2*sigma) (hmn : m*p-n*q = 2*sigma)
    (hx : x = n*q+t) :
    n = r*p+2*sigma*k ∧ e*x = (e*r+sigma)*p*q-sigma*q+e*t := by
  have h : 2*e*(n-r*p-2*sigma*k)=0 := by grind
  have hz : n-r*p-2*sigma*k=0 := by
    rcases Int.mul_eq_zero.mp h with h0 | hz
    · omega
    · exact hz
  constructor <;> grind

/-- Congruence numerator rewritten with the larger half-order as modulus. -/
theorem scaled_numerator (a b d T r u s t : Int) (hb : b=a+d) :
    a*b*(u-T*r)+a*t-b*T*s = b*(a*(u-T*r)-T*s+t)-t*d := by grind

/-- In a modulus window only the distinguished residue survives. -/
theorem central_residue (b d N k s : Int)
    (hb : b>0) (hd : d>0) (hs : s = -1 ∨ s=0 ∨ s=1)
    (hN : N=b*k-s*d) (hsmall : -b+d<N ∧ N<b-d) :
    k=0 ∧ N= -s*d := by
  have hbox : -b < b*k ∧ b*k < b := by
    rcases hs with hs | hs | hs <;> simp [hs] at hN <;> omega
  have hk : k=0 := by
    by_cases hn : k=0
    · exact hn
    · have hor : k≤ -1 ∨ 1≤k := by omega
      rcases hor with hneg | hpos
      · have hle := Int.mul_le_mul_of_nonneg_left hneg (by omega : 0≤b)
        omega
      · have hge := Int.mul_le_mul_of_nonneg_left hpos (by omega : 0≤b)
        omega
  exact ⟨hk, by grind⟩

/-- If the central residue is attained, the smaller half-order divides
T*s-t. This is the exact step used in the three-pair contradiction. -/
theorem residue_descent (a b d T r u s t : Int)
    (hb : b=a+d) (hpos : b>0)
    (hN : a*b*(u-T*r)+a*t-b*T*s = -t*d) :
    a ∣ T*s-t := by
  have h : b*(a*(u-T*r)-T*s+t)=0 := by grind
  have hz : a*(u-T*r)-T*s+t=0 := by
    rcases Int.mul_eq_zero.mp h with h0 | hz
    · omega
    · exact hz
  exact ⟨u-T*r, by omega⟩

/-- A multiple of a positive modulus in its open central interval vanishes. -/
theorem small_multiple (m z : Int) (hm : m>0)
    (hdvd : m ∣ z) (hsmall : -m<z ∧ z<m) : z=0 := by
  obtain ⟨k,hk⟩ := hdvd
  by_cases hk0 : k=0
  · simp [hk0] at hk; exact hk
  · have hor : k≤ -1 ∨ 1≤k := by omega
    rcases hor with hneg | hpos
    · have hle := Int.mul_le_mul_of_nonneg_left hneg (by omega : 0≤m)
      omega
    · have hge := Int.mul_le_mul_of_nonneg_left hpos (by omega : 0≤m)
      omega

/-- An odd integer and an even integer cannot be equal after a small
congruence forces literal equality. -/
theorem small_odd_even (m u v : Int) (hm : m>0)
    (hodd : u%2=1) (heven : v%2=0)
    (hdiv : m ∣ u-v) (hsmall : -m<u-v ∧ u-v<m) : False := by
  have hz := small_multiple m (u-v) hm hdiv hsmall
  omega

/-- The actual complementary-power congruence: multiply the original
congruence by a positive dyadic complement and use the exact base relation. -/
theorem complementary_congruence (m a b c s v : Int)
    (hbase : a*b = m*c+v) (hdiv : m ∣ a-s) : m ∣ v-s*b := by
  obtain ⟨k,hk⟩ := hdiv
  exact ⟨k*b-c, by grind⟩

/-- The last inequality of the dyadic trap: if delta is a unit and
mu,g are positive, the shifted integer is at least g-1. -/
theorem shift_unit (delta mu g z : Int)
    (hd : delta = -1 ∨ delta=1) (hm : 1≤mu) (hg : 0≤g)
    (hz : z=delta+mu*g) : z≥g-1 := by
  have h := Int.mul_le_mul_of_nonneg_right hm hg
  omega

/-- The small branch of the dyadic congruence trap: the only literal
unit product of this shape has no residual power of two. -/
theorem dyadic_unit (r k : Nat) (delta s : Int)
    (hg : 0 < k+r) (hs : s = -1 ∨ s=1)
    (h : (2:Int)^r * (-delta)^k = s) : r=0 ∧ (delta = -1 ∨ delta=1) := by
  have ha := congrArg Int.natAbs h
  have hsabs : s.natAbs=1 := by rcases hs with hs | hs <;> simp [hs]
  rw [Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_pow, hsabs] at ha
  simp at ha
  have hones : (2:Nat)^r=1 ∧ delta.natAbs^k=1 := by
    constructor
    · apply Nat.dvd_one.mp
      rw [← ha]
      exact Nat.dvd_mul_right _ _
    · apply Nat.dvd_one.mp
      rw [← ha]
      exact Nat.dvd_mul_left _ _
  have hr : r=0 := by
    rcases Nat.pow_eq_one.mp hones.1 with h2 | hr
    · omega
    · exact hr
  have hk : k>0 := by omega
  have hd : delta.natAbs=1 := by
    rcases Nat.pow_eq_one.mp hones.2 with hd | h0
    · exact hd
    · omega
  have hd' : delta.natAbs=(1:Int).natAbs := by simpa using hd
  have hdu := Int.natAbs_eq_natAbs_iff.mp hd'
  exact ⟨hr, by omega⟩

/-- An odd base stays odd under any natural exponent. -/
theorem odd_power (u : Int) (k : Nat) (hu : u%2=1) : u^k%2=1 := by
  induction k with
  | zero => simp
  | succ k ih => rw [Int.pow_succ, Int.mul_emod, ih, hu]; decide

/-- A positive exponent of two is even. -/
theorem even_dyadic (k : Nat) (hk : k>0) : (2:Int)^k%2=0 := by
  cases k with
  | zero => omega
  | succ k => rw [Int.pow_succ, Int.mul_emod]; simp

/-- Exact power congruence by induction on the exponent, over integers. -/
theorem power_congruent (m a b : Int) (k : Nat) (h : m ∣ a-b) : m ∣ a^k-b^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h1 := Int.dvd_mul_of_dvd_left ih (c:=a)
    have h2 := Int.dvd_mul_of_dvd_right (b:=b^k) h
    have h3 := Int.dvd_add h1 h2
    have heq : a^(k+1)-b^(k+1) = (a^k-b^k)*a+b^k*(a-b) := by
      rw [Int.pow_succ, Int.pow_succ]
      grind
    rw [heq]
    exact h3

/-- Finite exact version of the dyadic trap. The asymptotic size argument
in the manuscript supplies one of these two open central intervals. -/
theorem dyadic_trap (m delta s : Int) (d k r : Nat)
    (hm : m>0) (hr : r<d) (hg : 0<k+r) (ho : delta%2=1)
    (hs : s = -1 ∨ s=1)
    (hbase : m ∣ (2:Int)^d+delta)
    (hdiv : m ∣ (2:Int)^(k*d+r)-s)
    (hsmall : (-m < (2:Int)^r*(-delta)^k-s ∧ (2:Int)^r*(-delta)^k-s < m) ∨
      (0<r ∧ -m < (-delta)^(k+1)-s*(2:Int)^(d-r) ∧
          (-delta)^(k+1)-s*(2:Int)^(d-r)<m)) :
    r=0 ∧ (delta = -1 ∨ delta=1) := by
  have hb : m ∣ (2:Int)^d-(-delta) := by simpa using hbase
  rcases hsmall with hsmall | hcomp
  · have hpow := power_congruent m ((2:Int)^d) (-delta) k hb
    have hmul := Int.dvd_mul_of_dvd_right (b:=(2:Int)^r) hpow
    have hsub := Int.dvd_sub hdiv hmul
    have heq : (2:Int)^(k*d+r) - s - (2:Int)^r*(((2:Int)^d)^k-(-delta)^k) =
        (2:Int)^r*(-delta)^k-s := by
      rw [Int.pow_add, Nat.mul_comm k d, Int.pow_mul]
      grind
    rw [heq] at hsub
    have hz := small_multiple m ((2:Int)^r*(-delta)^k-s) hm hsub hsmall
    have hu : (2:Int)^r*(-delta)^k=s := by omega
    exact dyadic_unit r k delta s hg hs hu
  · have hpow := power_congruent m ((2:Int)^d) (-delta) (k+1) hb
    have hmul := Int.dvd_mul_of_dvd_left (c:=(2:Int)^(d-r)) hdiv
    have hsub := Int.dvd_sub hmul hpow
    have he : k*d+r+(d-r)=d*(k+1) := by
      rw [Nat.mul_succ, Nat.mul_comm k d]
      omega
    have heq : ((2:Int)^(k*d+r)-s)*(2:Int)^(d-r) - (((2:Int)^d)^(k+1)-(-delta)^(k+1)) =
        (-delta)^(k+1)-s*(2:Int)^(d-r) := by
      have hp : (2:Int)^(k*d+r)*(2:Int)^(d-r)=((2:Int)^d)^(k+1) := by
        rw [← Int.pow_add, he, Int.pow_mul]
      grind
    rw [heq] at hsub
    have hneg : (-delta)%2=1 := by omega
    have hodd := odd_power (-delta) (k+1) hneg
    have h2 := even_dyadic (d-r) (by omega)
    have hev : (s*(2:Int)^(d-r))%2=0 := by rw [Int.mul_emod, h2]; simp
    exact False.elim (small_odd_even m ((-delta)^(k+1)) (s*(2:Int)^(d-r)) hm hodd hev hsub hcomp.2)

#print axioms corrected
#print axioms scaled_numerator
#print axioms central_residue
#print axioms residue_descent
#print axioms small_multiple
#print axioms small_odd_even
#print axioms complementary_congruence
#print axioms shift_unit
#print axioms dyadic_unit
#print axioms odd_power
#print axioms even_dyadic
#print axioms power_congruent
#print axioms dyadic_trap
end PrimePairPacking12
