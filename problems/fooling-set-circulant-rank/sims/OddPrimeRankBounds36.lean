import SmallOddPrimeRepeated36

namespace OddPrimeRankBounds36

def D (p M t u : Int) : Int :=
  max 0 (max (u*p-t*(p-1)+t-u) ((u*p-t*(p-1))*M+t-u))

theorem endpoint_deficit (p M t u L : Int) (hL : 1≤L) (hM : L≤M) :
    u*(p*L-1)-((p-1)*L-1)*t ≤ D p M t u := by
  let a := u*p-t*(p-1)
  have he : u*(p*L-1)-((p-1)*L-1)*t = a*L+t-u := by dsimp [a]; grind
  rw [he]
  unfold D
  change a*L+t-u ≤ max 0 (max (a+t-u) (a*M+t-u))
  by_cases h : 0≤a
  · have hh := Int.mul_le_mul_of_nonneg_left hM h
    exact Int.le_trans (show a*L+t-u ≤ a*M+t-u by omega) (Int.le_trans (Int.le_max_right _ _) (Int.le_max_right _ _))
  · have hh := Int.mul_le_mul_of_nonpos_left (show a≤0 by omega) hL
    have he' : a*1=a := by simp
    exact Int.le_trans (show a*L+t-u ≤ a+t-u by omega) (Int.le_trans (Int.le_max_left _ _) (Int.le_max_right _ _))

theorem no_deficit_one (p M t : Int) (hp : 3≤p) (ht : 2≤t) (hM : 1≤M) : D p M t 1=0 := by
  have h1 := Int.mul_le_mul_of_nonneg_left ht (show 0≤p-1 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left ht (show 0≤p-2 by omega)
  have he : p-t*(p-1)+t-1=p-1-(p-2)*t := by grind
  have ha : p-t*(p-1)≤0 := by omega
  have hb : p-t*(p-1)+t-1≤0 := by
    have hc : (p-2)*2=2*p-4 := by grind
    have hd : (p-2)*t=t*(p-2) := Int.mul_comm _ _
    omega
  have hc := Int.mul_le_mul_of_nonpos_left ha hM
  unfold D
  simp only [Int.one_mul]
  have hm : (p-t*(p-1))*M+t-1≤0 := by omega
  omega

def low (r E F p M t : Int) : Int :=
  min (E+r*F-1) (min (r*E+F-1-D p M t r) ((r-1)*(E+F-2)+1-D p M t (r-1)))

def bound (r E F p M t phi : Int) : Int := min (phi*t) (low r E F p M t)

def target (r E F : Int) : Int := min (E*F+r-1) (min (r*E+F-1) (E+r*F-1))

-- A new case outside the earlier dominant lower bound, with two repeated
-- primes, the simple prime 7 strictly between the underlying primes 3,11.
theorem example_exact : bound 7 2187 1331 3 243 10 1458 = target 7 2187 1331 := by decide

theorem example_value : target 7 2187 1331 = 11503 := by decide

#print axioms endpoint_deficit
#print axioms no_deficit_one
#print axioms example_exact
#print axioms example_value
end OddPrimeRankBounds36
