import Std
/- Integer arithmetic core; Schur identification is in the proof. -/
namespace CompleteEquivariant104
def f (u v : Int) : Int := max 0 (min u v + 1)
def count (u a b : Int) : Int := max 0 (min u b - a + 1)
def F (u v a b : Int) : Int := f (u-a) (v-b) - f (u-b) (v-a)
theorem F_interval (u v a b : Int) (huv : u <= v) (hab : a <= b) :
    F u v a b = count u (max a (b-(v-u))) (b-1) := by
  unfold F f count
  omega
theorem split_interval (u a q b : Int) (ha : a <= q) (hb : q <= b) :
    count u a (b-1) = count u a (q-1) + count u q (b-1) := by
  unfold count
  omega
theorem suffix_difference (u v q b : Int) (huv : u <= v) (hq : 0 <= q) (hb : q <= b) :
    F u v 0 b - F u v q b = count u (max 0 (b-(v-u))) (q-1) := by
  rw [F_interval u v 0 b huv (by omega), F_interval u v q b huv hb]
  unfold count
  omega
theorem suffix_nonneg (u v q b : Int) (huv : u <= v) (hq : 0 <= q) (hb : q <= b) :
    0 <= F u v 0 b - F u v q b := by
  rw [suffix_difference u v q b huv hq hb]
  unfold count
  omega
theorem suffix_le (u v q b : Int) (huv : u <= v) (hq : 0 <= q) (hb : q <= b) :
    F u v 0 b - F u v q b <= F u v 0 q := by
  rw [suffix_difference u v q b huv hq hb, F_interval u v 0 q huv hq]
  unfold count
  omega
theorem suffix_zero (u v q b : Int) (huv : u <= v) (hq : 0 <= q) (hb : q <= b)
    (hv : v < b) : F u v 0 b - F u v q b = 0 := by
  rw [suffix_difference u v q b huv hq hb]
  unfold count
  omega
theorem alternating_nonneg (u v p q r : Int) (huv : u <= v)
    (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) (hv : 2*v < 2*q+p+r) :
    0 <= F u v 0 q - (F u v 0 (q+r) - F u v q (q+r))
      - (F u v 0 (q+p) - F u v q (q+p)) := by
  have h1 := suffix_le u v q (q+r) huv (by omega) (by omega)
  have h2 := suffix_le u v q (q+p) huv (by omega) (by omega)
  by_cases h : v < q+r
  · rw [suffix_zero u v q (q+r) huv (by omega) (by omega) h]
    omega
  · have h' : v < q+p := by omega
    rw [suffix_zero u v q (q+p) huv (by omega) (by omega) h']
    omega
theorem pair_exclusion (a b c d i j : Int)
    (hab : a > b) (hbc : b > c) (hcd : c > d)
    (hij : i <= j) (hj : 2*j+6 < a+b+c+d) :
    i+1 < a+b ∧ i+1 < a+c ∧ j+2 < a+b ∧ j+2 < a+c := by omega
end CompleteEquivariant104
#print axioms CompleteEquivariant104.F_interval
#print axioms CompleteEquivariant104.suffix_difference
#print axioms CompleteEquivariant104.alternating_nonneg
#print axioms CompleteEquivariant104.pair_exclusion
