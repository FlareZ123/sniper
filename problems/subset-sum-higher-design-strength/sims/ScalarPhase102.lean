import Std
namespace ScalarPhase102

theorem last_digit_identity (p m l : Int)
    (h : 2*p*l = (p*m-2)*(p-2)) :
    p*(2*l-m*(p-2)+2)=4 := by grind

theorem even_mean (p v Z : Int) :
    2*Z*v*(p-2*v-1)+(v*Z-p)*(p-2)*(p-2*v-1)
    = p*(p-2*v-1)*(v*Z-(p-2)) := by grind

theorem odd_mean (p v Z : Int) :
    -Z*(2*v-p)*(2*v-p+1)-(v*Z-p)*(p-2)*(2*v-p+1)
    = -p*(2*v-p+1)*((v-1)*Z-(p-2)) := by grind

theorem even_slope_gap (p m v s : Int)
    (hp : 3 <= p) (hm : 2 <= m) (hv : 1 <= v)
    (he : (p-2)*s = v*(m-1)) :
    ¬ ((p-1)*(p*s+v) < v*(p*m-1)) := by
  intro h
  have h1 := Int.mul_lt_mul_of_pos_left h (show 0 < p-2 by omega)
  have h2 := Int.mul_pos (Int.mul_pos (show 0 < v by omega) (show 0 < p by omega)) (show 0 < m-1 by omega)
  have h3 : (p-2)*((p-1)*(p*s+v)-v*(p*m-1)) = v*p*(m-1) := by grind
  grind

theorem odd_slope_gap (p m v s : Int)
    (hp : 3 <= p) (hm : 2 <= m) (hv : p+1 <= 2*v)
    (hs : 2*s <= m-1) :
    (p-2)*s < (v-1)*(m-1) := by
  have h1 := Int.mul_le_mul_of_nonneg_left hs (show 0 <= p-2 by omega)
  have h2 := Int.mul_lt_mul_of_pos_right (show p-2 < 2*(v-1) by omega) (show 0 < m-1 by omega)
  grind

theorem dominance (p m : Nat) (hp : 1 <= p) (hm : 80*p^2 <= m) :
    185794560*p^4 < m^5 := by
  have h1 := Nat.pow_le_pow_left hm 5
  have h2 : (80*p^2)^5 = 3276800000*p^10 := by grind
  rw [h2] at h1
  have h3 : p^4 <= p^10 := by
    have h := Nat.pow_le_pow_left hp 6
    have h' := Nat.mul_le_mul_right (p^4) h
    grind
  have h4 := Nat.mul_lt_mul_of_pos_right (show 185794560 < 3276800000 by decide) (Nat.pow_pos (n:=4) (by omega : 0 < p))
  have h5 := Nat.mul_le_mul_left 3276800000 h3
  omega

theorem crossing_power (p q h : Nat) (hq : q <= p) (hh : h <= p) :
    q*h <= p^2 := by
  have h := Nat.mul_le_mul hq hh
  grind

theorem squarefree_scalar_rank (p d n : Nat) (hp : 1 <= p)
    (hd : d <= p) (hn : n <= d*p^3) (hm : 80*p^4 <= n) : False := by
  have h := Nat.mul_le_mul_right (p^3) hd
  have h1 := Nat.pow_pos (by omega : 0 < p) (n:=4)
  grind

#print axioms last_digit_identity
#print axioms even_mean
#print axioms odd_mean
#print axioms even_slope_gap
#print axioms odd_slope_gap
#print axioms dominance
#print axioms crossing_power
#print axioms squarefree_scalar_rank
end ScalarPhase102
