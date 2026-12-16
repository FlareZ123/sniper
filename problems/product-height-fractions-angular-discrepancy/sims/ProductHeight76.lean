import Std.Tactic

namespace ProductHeight76

/-- Cross multiplication gives a gap of at least 1/(s*Q) to the right of r/s
    for every distinct p/q with q <= Q. -/
theorem right_gap (p q r s Q : Nat) (hq : q <= Q) (hgt : r*q < s*p) :
    q <= Q * (s*p - r*q) := by
  have hpos : 1 <= s*p - r*q := by omega
  calc
    q <= Q := hq
    _ = Q * 1 := by simp
    _ <= Q * (s*p - r*q) := Nat.mul_le_mul_left Q hpos

/-- The matching left-hand gap. -/
theorem left_gap (p q r s Q : Nat) (hq : q <= Q) (hlt : s*p < r*q) :
    q <= Q * (r*q - s*p) := by
  have hpos : 1 <= r*q - s*p := by omega
  calc
    q <= Q := hq
    _ = Q * 1 := by simp
    _ <= Q * (r*q - s*p) := Nat.mul_le_mul_left Q hpos

/-- A nonzero cross-product difference cannot fit into the half-sized gap. -/
theorem no_right_half_gap (p q r s Q : Nat) (hq : q <= Q)
    (hgt : r*q < s*p) (hgap : 2*Q*(s*p-r*q) < q) : False := by
  have h := right_gap p q r s Q hq hgt
  have heq : 2*Q*(s*p-r*q) = 2*(Q*(s*p-r*q)) := by
    rw [Nat.mul_assoc]
  omega

theorem no_left_half_gap (p q r s Q : Nat) (hq : q <= Q)
    (hlt : s*p < r*q) (hgap : 2*Q*(r*q-s*p) < q) : False := by
  have h := left_gap p q r s Q hq hlt
  have heq : 2*Q*(r*q-s*p) = 2*(Q*(r*q-s*p)) := by
    rw [Nat.mul_assoc]
  omega

/-- From u/v < p/q and pq <= N, deduce u*q^2 < v*N.
    Positivity of q is the only cancellation/strictness input. -/
theorem product_height_bound (u v p q N : Nat) (hq : 0 < q)
    (hslope : u*q < v*p) (hheight : p*q <= N) : u*q*q < v*N := by
  have h1 := Nat.mul_lt_mul_of_pos_right hslope hq
  have h2 := Nat.mul_le_mul_left v hheight
  have h3 : v*p*q = v*(p*q) := Nat.mul_assoc v p q
  omega

/-- Any integer Q with v*N <= u*Q^2 bounds all possible denominators. -/
theorem denominator_bound (u v p q N Q : Nat) (hq : 0 < q)
    (hslope : u*q < v*p) (hheight : p*q <= N)
    (hQ : v*N <= u*Q*Q) : q < Q := by
  have h := product_height_bound u v p q N hq hslope hheight
  apply Nat.lt_of_not_ge
  intro hle
  have h1 : u*Q <= u*q := Nat.mul_le_mul_left u hle
  have h2 : u*Q*Q <= u*q*Q := Nat.mul_le_mul_right Q h1
  have h3 : u*q*Q <= u*q*q := Nat.mul_le_mul_left (u*q) hle
  omega

/-- On a plateau the two errors cannot both be less than the half change
    in the main term.  Integer-scaled algebraic form of the separation. -/
theorem plateau_error_separation (count main1 main2 L : Int)
    (hdiff : 2*L <= main2-main1) :
    L <= count-main1 \/ count-main2 <= -L := by omega

#print axioms right_gap
#print axioms left_gap
#print axioms no_right_half_gap
#print axioms no_left_half_gap
#print axioms product_height_bound
#print axioms denominator_bound
#print axioms plateau_error_separation

end ProductHeight76
