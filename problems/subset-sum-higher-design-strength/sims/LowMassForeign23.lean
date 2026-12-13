import Std

namespace LowMassForeign23

-- Integer-only form of H < 100 sqrt(P). No floating-point computations.
theorem lowMassBounds (p h q k : Nat) (hp : 100000000 <= p)
    (hh : h*h < 10000*p) (hq : q <= h) (hk : 7*p < k) :
    80*h <= p /\ h < p /\ 4*h+1 <= p /\
    1000000*q*q <= p*p*p /\ 14*h <= k := by
  have hpos : 0 < p := by omega
  have hp64 : 64000000 <= p := by omega
  have hsquare : (80*h)*(80*h) < p*p := by
    have h1 := Nat.mul_lt_mul_of_pos_left hh (show 0 < 6400 by decide)
    have h2 := Nat.mul_le_mul_right p hp64
    have h1' : 6400*(h*h) < 64000000*p := by
      calc
        _ < 6400*(10000*p) := h1
        _ = _ := by rw [← Nat.mul_assoc]
    have heq : (80*h)*(80*h) = 80*80*(h*h) := by ac_rfl
    rw [heq]
    exact Nat.lt_of_lt_of_le h1' h2
  have h80 : 80*h <= p := by
    by_cases hn : 80*h <= p
    · exact hn
    · have hge : p <= 80*h := by omega
      have := Nat.mul_le_mul hge hge
      omega
  have hq2 := Nat.mul_le_mul hq hq
  have h3 := Nat.mul_lt_mul_of_pos_left (Nat.lt_of_le_of_lt hq2 hh) (show 0 < 1000000 by decide)
  have hp2 := Nat.mul_le_mul hp hp
  have h4 : 10000000000 <= p*p := by omega
  have h5 := Nat.mul_le_mul_right p h4
  have h3' : 1000000*(q*q) < 10000000000*p := by
    calc
      _ < 1000000*(10000*p) := h3
      _ = _ := by rw [← Nat.mul_assoc]
  have h6 : 1000000*q*q < p*p*p := by
    rw [Nat.mul_assoc]
    exact Nat.lt_of_lt_of_le h3' h5
  omega

-- Slope equality in every shifted interval forces an intermediate count.
theorem slopeIntermediate (A B phi c : Nat) (hA : 0 < A) (hB : 0 < B)
    (hphi : 0 < phi) (hc : (A+B)*c = B*phi) : 0 < c /\ c < phi := by
  constructor
  · by_cases hz : 0 < c
    · exact hz
    · have hc0 : c = 0 := by omega
      subst c
      simp at hc
      have := Nat.mul_pos hB hphi
      omega
  · by_cases hz : c < phi
    · exact hz
    · have hge : phi <= c := by omega
      have hlt : B*phi < (A+B)*phi := by
        exact Nat.mul_lt_mul_of_pos_right (by omega) hphi
      have hle := Nat.mul_le_mul_left (A+B) hge
      omega

-- A long side has two full residue periods.
theorem longSide (p e r : Nat) (hp : 4*e+1 <= p)
    (hr : 1 <= r) (hrp : r <= p) :
    2*e <= r-1 \/ 2*e <= p-r := by omega

end LowMassForeign23
#print axioms LowMassForeign23.lowMassBounds
#print axioms LowMassForeign23.slopeIntermediate
#print axioms LowMassForeign23.longSide
