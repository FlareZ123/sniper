import Std.Tactic

-- At the full p-primary, the s=2 signed prefix excess factors exactly.
theorem quadraticPrefix (H : Int) : (H-1)*(H-2)-2 = H*(H-3) := by grind

-- H>=25, 3<=p<=23: the elementary concave comparison for s=2.
theorem smallPrimeGap : ∀ p : Fin 24, 3≤p.val →
    36*p.val^2+625 < 1100*(p.val-1) := by decide

-- Integer polynomial clearing of the actual s=2 inequality:
-- (H-3)(p-1)/2 > 9p^2/H+H/4.
theorem topS2Large (H p : Nat) (hH : 25≤H) (hp : 23≤p) (hpH : p≤H) :
    36*p^2+H^2 < 2*H*(H-3)*(p-1) := by
  have h1 : p^2≤H^2 := Nat.pow_le_pow_left hpH 2
  have h2 : 25*(H-3)≥22*H := by omega
  have h3 := Nat.mul_le_mul_right (2*H*(p-1)) h2
  have h4 : 44*(p-1)≥968 := by omega
  have h5 := Nat.mul_le_mul_right (H^2) h4
  have h6 : 25*(2*H*(H-3)*(p-1)) = (25*(H-3))*(2*H*(p-1)) := by grind
  have h7 : (22*H)*(2*H*(p-1)) = (44*(p-1))*H^2 := by grind
  rw [← h6, h7] at h3
  have h8 : 0 < H^2 := Nat.pow_pos (by omega)
  omega

-- m=pH at the penultimate digit, H>=23. These are the squared
-- versions of the s=2,3 and s=4 dominance margins.
theorem penultimateSmall (H : Nat) (hH : 23≤H) : 72^2 < H^3 := by
  have h := Nat.pow_le_pow_left hH 3
  omega

theorem penultimateMiddle (H p : Nat) (hH : 23≤H) (hp : 3≤p) :
    1440^2 < p^2*H^5 := by
  have h1 := Nat.pow_le_pow_left hp 2
  have h2 := Nat.pow_le_pow_left hH 5
  have h := Nat.mul_le_mul h1 h2
  omega

theorem penultimateLarge (m : Nat) (hm : 69≤m) :
    1152*(m+1)<100*m^2 := by
  have h1 : 69*m≤m^2 := by
    have h := Nat.mul_le_mul_right m hm
    simpa [Nat.pow_succ] using h
  omega

-- H>=1000, s=6..8: H^(3/2)>27*384.
theorem topMeanMiddle (H : Nat) (hH : 1000≤H) :
    (27*384)^2 < H^3 := by
  have h := Nat.pow_le_pow_left hH 3
  omega

-- H>=1000, s>=9: H^6/46080 > (3/2)(H+1)H^(5/2).
-- H+1<=2H, so it suffices to square H^(5/2)>3*46080.
theorem topMeanLarge (H : Nat) (hH : 1000≤H) :
    (3*46080)^2 < H^5 := by
  have h := Nat.pow_le_pow_left hH 5
  omega

#print axioms quadraticPrefix
#print axioms smallPrimeGap
#print axioms topS2Large
#print axioms penultimateSmall
#print axioms penultimateMiddle
#print axioms penultimateLarge
#print axioms topMeanMiddle
#print axioms topMeanLarge
