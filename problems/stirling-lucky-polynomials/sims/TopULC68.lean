import Std

namespace TopULC68

def P (n : Int) : Int :=
  3*n^7-240*n^6-3215*n^5-18264*n^4-51709*n^3-64740*n^2-27933*n-10602

def Q (n : Int) : Int :=
  728*n^9+20876*n^8+205835*n^7+906176*n^6+1910717*n^5+
  1784894*n^4+359235*n^3-373386*n^2-211035*n-68040

def U (n A B : Int) : Int :=
  420*(n-1)*(n+3)^2*(n+1)*(2*n-1)*A^2+
  105*(2*n-1)*(3*n^4-77*n^3-404*n^2-796*n+96)*A*B-
  32*(88*n^6+324*n^5-1659*n^4-8061*n^3-2242*n^2+4200*n-210)*B^2

def D (n : Int) : Int := (n-1)*(n+3)^2*(2*n-1)
def N (n : Int) : Int := 16*n*(n+1)*(n+2)*(n+4)^2*(2*n+1)
def V (n : Int) : Int := 840*(n+1)*(2*n-1)*(2*n+1)*P n
def W (n : Int) : Int := 128*(2*n+1)*Q n

set_option maxHeartbeats 2000000 in
theorem shifted_P (x : Int) : P (x+93) =
  1457838849708+2306270860446*x+142162587942*x^2+3708721238*x^3+
  51807846*x^4+407752*x^5+1713*x^6+3*x^7 := by
  unfold P
  grind

set_option maxHeartbeats 2000000 in
theorem shifted_Q (x : Int) : Q (x+1) =
  4536000+23864520*x+49046764*x^2+53163934*x^3+33688392*x^4+
  12931092*x^5+2992701*x^6+399051*x^7+27428*x^8+728*x^9 := by
  unfold Q
  grind

theorem P_pos (n : Int) (hn : 93 ≤ n) : 0 < P n := by
  have h : 0 ≤ n-93 := by omega
  have h2 := Int.pow_nonneg (m := 2) h
  have h3 := Int.pow_nonneg (m := 3) h
  have h4 := Int.pow_nonneg (m := 4) h
  have h5 := Int.pow_nonneg (m := 5) h
  have h6 := Int.pow_nonneg (m := 6) h
  have h7 := Int.pow_nonneg (m := 7) h
  have he := shifted_P (n-93)
  have heq : n-93+93=n := by omega
  rw [heq] at he
  omega

theorem Q_pos (n : Int) (hn : 1 ≤ n) : 0 < Q n := by
  have h : 0 ≤ n-1 := by omega
  have h2 := Int.pow_nonneg (m := 2) h
  have h3 := Int.pow_nonneg (m := 3) h
  have h4 := Int.pow_nonneg (m := 4) h
  have h5 := Int.pow_nonneg (m := 5) h
  have h6 := Int.pow_nonneg (m := 6) h
  have h7 := Int.pow_nonneg (m := 7) h
  have h8 := Int.pow_nonneg (m := 8) h
  have h9 := Int.pow_nonneg (m := 9) h
  have he := shifted_Q (n-1)
  have heq : n-1+1=n := by omega
  rw [heq] at he
  omega

set_option maxHeartbeats 6000000 in
theorem transport_identity (n A B : Int) :
  D n * U (n+1) (4*(n+1)*A) (2*(2*n+1)*B) - N n * U n A B =
  -(V n*A*B) - W n*B^2 := by
  unfold D U N V W P Q
  grind

theorem positive_factors (n : Int) (hn : 93 ≤ n) :
    0 < D n ∧ 0 < N n ∧ 0 < V n ∧ 0 < W n := by
  have hn0 : 0 < n := by omega
  have hm : 0 < n-1 := by omega
  have h1 : 0 < n+1 := by omega
  have h2 : 0 < n+2 := by omega
  have h3 : 0 < n+3 := by omega
  have h4 : 0 < n+4 := by omega
  have ht1 : 0 < 2*n-1 := by omega
  have ht2 : 0 < 2*n+1 := by omega
  have hp := P_pos n hn
  have hq := Q_pos n (by omega)
  constructor
  · exact Int.mul_pos (Int.mul_pos hm (Int.pow_pos h3)) ht1
  constructor
  · exact Int.mul_pos (Int.mul_pos (Int.mul_pos (Int.mul_pos
      (Int.mul_pos (by decide : (0 : Int) < 16) hn0) h1) h2)
      (Int.pow_pos h4)) ht2
  constructor
  · exact Int.mul_pos (Int.mul_pos (Int.mul_pos (Int.mul_pos
      (by decide : (0 : Int) < 840) h1) ht1) ht2) hp
  · exact Int.mul_pos (Int.mul_pos (by decide : (0 : Int) < 128) ht2) hq

theorem positive_times_negative (a b : Int) (ha : 0 < a) (hb : b < 0) :
    a*b < 0 := by
  have h := Int.mul_pos ha (show 0 < -b by omega)
  have he : a*(-b)=-(a*b) := by grind
  rw [he] at h
  omega

theorem transport_negative (n A B : Int) (hn : 93 ≤ n)
    (hA : 0 < A) (hB : 0 < B) (hU : U n A B < 0) :
    U (n+1) (4*(n+1)*A) (2*(2*n+1)*B) < 0 := by
  obtain ⟨hd, hn', hv, hw⟩ := positive_factors n hn
  have hu := positive_times_negative (N n) (U n A B) hn' hU
  have hab := Int.mul_pos (Int.mul_pos hv hA) hB
  have hbpow : 0 < B^2 := Int.pow_pos hB
  have hb2 := Int.mul_pos hw hbpow
  have he := transport_identity n A B
  have hs : D n * U (n+1) (4*(n+1)*A) (2*(2*n+1)*B) < 0 := by omega
  by_cases hh : 0 ≤ U (n+1) (4*(n+1)*A) (2*(2*n+1)*B)
  · have hh' := Int.mul_nonneg (Int.le_of_lt hd) hh
    omega
  · omega

theorem full_order_61_counterexample :
    (60 : Int) * 30653245928717215372685656540621228640^2 <
    122 * 6182127958584855650487080847216336 *
      74820371400846112959399075444715630860952 := by decide

theorem reduced_order_60_counterexample :
    (58 : Int) * 7520915747175131159698739844305847528^2 <
    118 * 1583850964596120042686772779038896 *
      17558793722486595100613948373097771296576 := by decide

#print axioms shifted_P
#print axioms shifted_Q
#print axioms P_pos
#print axioms Q_pos
#print axioms transport_identity
#print axioms positive_factors
#print axioms positive_times_negative
#print axioms transport_negative
#print axioms full_order_61_counterexample
#print axioms reduced_order_60_counterexample

end TopULC68
