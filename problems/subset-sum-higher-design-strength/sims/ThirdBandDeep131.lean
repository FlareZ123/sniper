import Std

namespace ThirdBandDeep131

-- All denominators cleared in the scalar active-order bound.
theorem rank_bound_nonzero_D (p : Nat) (h : 5 <= p) :
    12*(8*p*p+14*p) < 27*p*p*p*(p-3) := by
  have h1 : 10 <= p*(p-3) := Nat.mul_le_mul h (show 2 <= p-3 by omega)
  have h2 : 10*(p*p) <= (p*(p-3))*(p*p) := Nat.mul_le_mul_right (p*p) h1
  have h3 : 168*p <= 34*(p*p) := by
    have hh := Nat.mul_le_mul_right p (show 168 <= 34*p by omega)
    simpa [Nat.mul_assoc] using hh
  have h4 : 0 < p*p := Nat.mul_pos (by omega) (by omega)
  calc
    12*(8*p*p+14*p) = 96*(p*p)+168*p := by simp only [Nat.mul_add, Nat.mul_assoc]; omega
    _ <= 96*(p*p)+34*(p*p) := Nat.add_le_add_left h3 _
    _ < 270*(p*p) := by omega
    _ = 27*(10*(p*p)) := by omega
    _ <= 27*((p*(p-3))*(p*p)) := Nat.mul_le_mul_left 27 h2
    _ = 27*p*p*p*(p-3) := by ac_rfl

theorem rank_bound_zero_D (p : Nat) (h : 7 <= p) :
    4*(8*p*p+2*p) < 3*p*p*p*(p-3) := by
  have h1 : 28 <= p*(p-3) := Nat.mul_le_mul h (show 4 <= p-3 by omega)
  have h2 : 28*(p*p) <= (p*(p-3))*(p*p) := Nat.mul_le_mul_right (p*p) h1
  have h3 : 8*p <= 2*(p*p) := by
    have hh := Nat.mul_le_mul_right p (show 8 <= 2*p by omega)
    simpa [Nat.mul_assoc] using hh
  have h4 : 0 < p*p := Nat.mul_pos (by omega) (by omega)
  calc
    4*(8*p*p+2*p) = 32*(p*p)+8*p := by simp only [Nat.mul_add, Nat.mul_assoc]; omega
    _ <= 32*(p*p)+2*(p*p) := Nat.add_le_add_left h3 _
    _ < 84*(p*p) := by omega
    _ = 3*(28*(p*p)) := by omega
    _ <= 3*((p*(p-3))*(p*p)) := Nat.mul_le_mul_left 3 h2
    _ = 3*p*p*p*(p-3) := by ac_rfl

theorem large_D_singular (p : Int) (h : 41 <= p) : 6*p+4+28 < 7*(p-1) := by omega

theorem five_D_singular (p : Int) (h : 41 <= p) : 6*p+4+20 < 10*(p-1) := by omega

theorem outside_singular (p : Int) (h : 7 <= p) : (2*p+3)/3 < p-1 := by omega

theorem nonzero_target_largeD (p : Int) (h : 37 <= p) : 10*p+52 < 13*p := by omega

theorem nonzero_target_smallD (p : Int) (h : 37 <= p) : 88 < 3*(p-2) := by omega

theorem adjacent_mass_bound (p e n : Int) (hp : 7 <= p) (_he : 5 <= e)
    (hn : 1 <= n) (h : n <= (4*p+4)/5) : 0 < n /\ n < p := by omega

theorem odd_alternation (p u n1 n2 n3 : Int) (hodd : p%2=1)
    (h1 : n1=u) (h2 : n2=p-u) (h3 : n3=u)
    (h12 : n2<=n1) (h23 : n3<=n2) : False := by omega

theorem alternating_five (a b c d : Nat) (ha : a<=1) (hb : b<=1)
    (hc : c<=1) (hd : d<=1) (h1 : Not (a=b)) (h2 : Not (b=c))
    (h3 : Not (c=d)) : a+b+c+d=2 := by omega

theorem alternating_seven (a b c d e f : Nat) (ha : a<=1) (hb : b<=1)
    (hc : c<=1) (hd : d<=1) (he : e<=1) (hf : f<=1)
    (h1 : Not (a=b)) (h2 : Not (b=c)) (h3 : Not (c=d))
    (h4 : Not (d=e)) (h5 : Not (e=f)) : a+b+c+d+e+f=3 := by omega

#print axioms rank_bound_nonzero_D
#print axioms rank_bound_zero_D
#print axioms large_D_singular
#print axioms five_D_singular
#print axioms outside_singular
#print axioms nonzero_target_largeD
#print axioms nonzero_target_smallD
#print axioms adjacent_mass_bound
#print axioms odd_alternation
#print axioms alternating_five
#print axioms alternating_seven
end ThirdBandDeep131
