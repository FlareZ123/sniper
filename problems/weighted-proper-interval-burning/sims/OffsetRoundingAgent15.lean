import Std

namespace OffsetRoundingAgent15

-- Integer-scaled form of the improved cap argument.  A positive
-- high-count mass h contradicts a cap K with (K-1) >= original mean.
 theorem cap_low_exists (W K F H meanNow meanOld : Nat)
    (hH : H > 0) (_hK : K >= 1)
    (hMean : meanNow >= (K-1)*W + F + H)
    (hCost : meanNow <= meanOld + F)
    (hCap : meanOld <= (K-1)*W) : False := by
  omega

-- If the lower partition has p <= K-2 and the higher one q > K,
-- at most one split keeps the complementary count strictly internal.
 theorem splice_strict (p q K d h : Nat)
    (hp : p+2 <= K) (hq : K < q) (hd : d <= 1)
    (he : h+K = p+q+d) : p < h ∧ h < q := by
  omega

-- Each positive-support block has one normalization row. The excess
-- number of support columns is at most the number of global constraints.
 theorem support_union_bound (k m P S F : Nat)
    (hP : P <= m) (hS : S <= P+m)
    (hF : F <= P+k*S) : F <= (2*k+1)*m := by
  have hSm : S <= 2*m := by omega
  have hmul := Nat.mul_le_mul_left k hSm
  calc
    F <= P+k*S := hF
    _ <= m+k*(2*m) := Nat.add_le_add hP hmul
    _ = (2*k+1)*m := by grind

-- The endpoint numerators of the 9/2 potential inequality,
-- with k=n+6, are negative by explicit coefficient identities.
 theorem left_endpoint (n : Int) (hn : 0 <= n) :
    -(n+6)^3 + 9*(n+6)^2 - 24*(n+6) + 11 <= 0 := by
  have h2 : 0 <= n*n := Int.mul_nonneg hn hn
  have h3 : 0 <= n*n*n := Int.mul_nonneg h2 hn
  have hid : -(n+6)^3 + 9*(n+6)^2 - 24*(n+6) + 11 =
      -(n*n*n)-9*(n*n)-24*n-25 := by grind
  rw [hid]
  omega

 theorem right_endpoint (n : Int) (hn : 0 <= n) :
    -(n+6)^3 + 7*(n+6)^2 - 8*(n+6) - 7 <= 0 := by
  have h2 : 0 <= n*n := Int.mul_nonneg hn hn
  have h3 : 0 <= n*n*n := Int.mul_nonneg h2 hn
  have hid : -(n+6)^3 + 7*(n+6)^2 - 8*(n+6) - 7 =
      -(n*n*n)-11*(n*n)-32*n-19 := by grind
  rw [hid]
  omega

-- Integer-scaled exact check for A + (9/2) sqrt(H) <= (37/4) sqrt(B).
def good (B k m : Nat) : Bool :=
  let D := (B-1)/(k-1)
  let a := m*(1+2*D)+B+1+2*D
  let H := (2*k+1)*m
  let lhs := 1369*B*m*m
  let rhs := 16*a*a+324*H*m*m
  let R := lhs-rhs
  decide (rhs <= lhs ∧ (144*a*m)^2*H <= R^2)

def band (B : Nat) : Nat × Nat :=
  if B <= 88 then (12,5)
  else if B <= 91 then (14,4)
  else if B <= 96 then (13,5)
  else if B <= 100 then (11,5)
  else if B <= 108 then (13,5)
  else if B <= 117 then (14,5)
  else if B <= 196 then (15,5)
  else (22,7)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
 theorem finite_mass_certificate :
    ((List.range 398).all (fun i =>
      let B := i+86
      let (k,m) := band B
      good B k m)) = true := by decide

#print axioms cap_low_exists
#print axioms splice_strict
#print axioms support_union_bound
#print axioms left_endpoint
#print axioms right_endpoint
#print axioms finite_mass_certificate
end OffsetRoundingAgent15
