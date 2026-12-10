import Std
namespace ThreePrimeZero70
set_option maxHeartbeats 10000000

def delta (p q a b : Int) := (q-1)*(p*p-a*a)-(p-1)*(q*q-b*b)

-- Cancel 2 modulo an odd cofactor without any primality assumptions.
theorem scalar_mod_cofactor (s m z a j : Int)
  (hm : m = 2*j+1)
  (hs : 2*(s-1)*z*(z-a*m) = (s*s-a*a)*(m-1)*(s*m-2)) :
  m ∣ (s-1)*z*z-(s*s-a*a) := by
  let Y := (s-1)*z*z-(s*s-a*a)
  let W := 2*(s-1)*z*a+(s*s-a*a)*(s*m-s-2)
  have he : 2*Y=m*W := by dsimp [Y,W]; grind
  refine ⟨Y-j*W, ?_⟩
  change Y=m*(Y-j*W)
  have hj : (m-1)*Y=m*(j*W) := by grind
  grind

-- The congruence at the OTHER prime supplies the missing prime factor.
theorem cross_prime (p q a b z : Int)
  (ha : p ∣ a-z)
  (hb : p ∣ (q-1)*z*z-(q*q-b*b)) : p ∣ delta p q a b := by
  obtain ⟨A,hA⟩ := ha
  obtain ⟨B,hB⟩ := hb
  refine ⟨(q-1)*(p-2*z*A-p*A*A-z*z)+(p-1)*B,?_⟩
  unfold delta
  grind

theorem other_cross_prime (p q a b z : Int)
  (hb : q ∣ b-z)
  (ha : q ∣ (p-1)*z*z-(p*p-a*a)) : q ∣ delta p q a b := by
  obtain ⟨C,hC⟩ := cross_prime q p b a z hb ha
  refine ⟨-C,?_⟩
  unfold delta at *
  grind

theorem common_cofactor (p q a b z r : Int)
  (hp : r ∣ (p-1)*z*z-(p*p-a*a))
  (hq : r ∣ (q-1)*z*z-(q*q-b*b)) : r ∣ delta p q a b := by
  obtain ⟨A,hA⟩ := hp
  obtain ⟨B,hB⟩ := hq
  refine ⟨(p-1)*B-(q-1)*A,?_⟩
  unfold delta
  grind

-- Divisibility product with an explicit Bezout certificate.
theorem bezout_product (p q D u v : Int)
  (hc : p*u+q*v=1) (hp : p ∣ D) (hq : q ∣ D) : p*q ∣ D := by
  obtain ⟨A,hA⟩ := hp
  obtain ⟨B,hB⟩ := hq
  refine ⟨u*B+v*A,?_⟩
  grind

-- Uniform elementary size gap; no search or numerical approximations.
theorem delta_gap (p q r a b : Int)
  (hp : 1<p) (hq : p<q) (hr : q<r)
  (ha : 0<p*p-a*a) (hb : 0<q*q-b*b)
  (hM : p*q*r ∣ delta p q a b) : delta p q a b=0 := by
  have hpos : 0<p*q*r := Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)
  have h1 : (q-1)*(p*p-a*a)<p*q*r := by
    have h11 : (q-1)*(p*p-a*a) ≤ (q-1)*(p*p) := by
      apply Int.mul_le_mul_of_nonneg_left
      · have : 0≤a*a := by simpa [Int.pow_succ] using Int.sq_nonneg a
        omega
      · omega
    have h12 : (q-1)*(p*p)<p*q*r := by
      have hh : (q-1)*p<q*r := by
        have hpp : 0<p := by omega
        have hqq : 0<q := by omega
        have : q*p<q*r := Int.mul_lt_mul_of_pos_left (by omega) hqq
        grind
      have := Int.mul_lt_mul_of_pos_left hh (show 0<p by omega)
      grind
    omega
  have h2 : (p-1)*(q*q-b*b)<p*q*r := by
    have h21 : (p-1)*(q*q-b*b)≤(p-1)*(q*q) := by
      apply Int.mul_le_mul_of_nonneg_left
      · have : 0≤b*b := by simpa [Int.pow_succ] using Int.sq_nonneg b
        omega
      · omega
    have h22 : (p-1)*(q*q)<p*q*r := by
      have hh : (p-1)*q<p*r := by
        have : p*q<p*r := Int.mul_lt_mul_of_pos_left hr (show 0<p by omega)
        grind
      have := Int.mul_lt_mul_of_pos_left hh (show 0<q by omega)
      grind
    omega
  have h3 : 0≤(q-1)*(p*p-a*a) := Int.mul_nonneg (by omega) (by omega)
  have h4 : 0≤(p-1)*(q*q-b*b) := Int.mul_nonneg (by omega) (by omega)
  have hlo : -(p*q*r)<delta p q a b := by unfold delta; omega
  have hhi : delta p q a b<p*q*r := by unfold delta; omega
  obtain ⟨j,hj⟩ := hM
  by_cases h : j=0
  · simp [hj,h]
  · have hjcases : j≤-1 ∨ 1≤j := by omega
    rcases hjcases with hn|hn
    · have hmul := Int.mul_le_mul_of_nonneg_left hn (show 0≤p*q*r by omega)
      grind
    · have hmul := Int.mul_le_mul_of_nonneg_left hn (show 0≤p*q*r by omega)
      grind

#print axioms scalar_mod_cofactor
#print axioms cross_prime
#print axioms other_cross_prime
#print axioms common_cofactor
#print axioms bezout_product
#print axioms delta_gap
end ThreePrimeZero70
