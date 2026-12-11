import Std

/- Arithmetic cores of the safe missing-edge surgery theorem.
   Graph metric and injective path-count arguments are in the manuscript. -/
namespace GeodesicSafeEdge42

def gain (p q a b i : Int) : Int :=
  1 + i*p + q + i*p*q + a+b-p*a-b*q-a*b

theorem armGain (p q a b i L R e : Int)
    (hp : 0 ≤ p) (hq : 0 ≤ q) (hi : 0 ≤ i)
    (hL : 1+i*p ≤ L) (hR : 1+q ≤ R)
    (he : e ≤ (p+b)*(a+q)-p*q) :
    gain p q a b i ≤ L*R+a+b+(p+b)*(a+q)-2*e-p*q := by
  have h0 := Int.mul_nonneg hi hp
  have h1 : 0 ≤ 1+i*p := by omega
  have h2 : 0 ≤ R := by omega
  have h3 := Int.mul_le_mul_of_nonneg_right hL h2
  have h4 := Int.mul_le_mul_of_nonneg_left hR h1
  unfold gain
  grind

theorem gain_at_caps (p q a b i A B : Int)
    (hp : 1 ≤ p) (hq : 0 ≤ q) (hb : 0 ≤ b)
    (hA : 2 ≤ A) (ha : a ≤ A-1) (hB : b ≤ B-1) :
    gain p q (A-1) (B-1) i ≤ gain p q a b i := by
  have h1 : 0 ≤ A-1-a := by omega
  have h2 : 0 ≤ p+b-1 := by omega
  have h3 := Int.mul_nonneg h1 h2
  have h4 : 0 ≤ B-1-b := by omega
  have h5 : 0 ≤ A+q-2 := by omega
  have h6 := Int.mul_nonneg h4 h5
  unfold gain
  grind

theorem depth_gain (p q a b i A B : Int)
    (hp : 1 ≤ p) (hq : 0 ≤ q) (hb : 0 ≤ b)
    (hA : 2 ≤ A) (_hB : 2 ≤ B) (ha : a ≤ A-1) (hb' : b ≤ B-1)
    (hdepth1 : A-1 ≤ i) (hdepth2 : B-2 ≤ i)
    (hdepth3 : (A-2)*(B-1) ≤ i) :
    1 ≤ gain p q a b i := by
  have hcap := gain_at_caps p q a b i A B hp hq hb hA ha hb'
  have h1 : 0 ≤ p-1 := by omega
  have h2 : 0 ≤ i-A+1 := by omega
  have h3 := Int.mul_nonneg h1 h2
  have hi : 0 ≤ i := by omega
  have h4 := Int.mul_le_mul_of_nonneg_left hp hi
  have h5 : 0 ≤ i*p-B+2 := by omega
  have h6 := Int.mul_nonneg hq h5
  unfold gain at hcap ⊢
  grind

theorem narrow_gain (p q a b i : Int)
    (hp : 1 ≤ p) (hq : 0 ≤ q) (hb : 0 ≤ b)
    (ha : a ≤ 2) (hb' : b ≤ 2) (hi : 2 ≤ i) :
    1 ≤ gain p q a b i := by
  apply depth_gain p q a b i 3 3 hp hq hb (by decide) (by decide) ha hb' <;> omega

#print axioms armGain
#print axioms gain_at_caps
#print axioms depth_gain
#print axioms narrow_gain
end GeodesicSafeEdge42
