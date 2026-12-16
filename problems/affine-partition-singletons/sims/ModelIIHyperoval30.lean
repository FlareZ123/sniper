import Std

/- Arithmetic cores of the hyperoval switching argument. The finite-field
   cut classification and point/line geometry are analytic. -/
theorem nonsecant_cap (q j : Nat) (hq : 2≤q)
    (h : j*q≤4*(q-1)) : j≤3 := by
  by_cases hn : j≤3
  · exact hn
  · have hj : 4≤j := by omega
    have hl := Nat.mul_le_mul_right q hj
    omega

theorem secant_cap (q j t : Nat) (hq : 0<q)
    (h : j*q≤t*q) (ht : t≤2) : j≤2 := by
  have hj : j≤t := Nat.le_of_mul_le_mul_right h hq
  omega

theorem period_excess (m k s p d : Nat) (hs : 0<s)
    (hk : k=m+s) (hd : d+1=s) (hp : d+1≤p)
    (hpm : p∣m) (hpk : p∣k) : p=s := by
  have hps : p∣s := by
    have h : p∣m+s := hk ▸ hpk
    exact (Nat.dvd_add_iff_right (n := s) hpm).mpr h
  have hl := Nat.le_of_dvd hs hps
  omega

theorem period_upper_band (m k s p : Nat) (hk : k=m+s)
    (_hs : s<m) (hp : p=s) (hsmall : 2*p≤m) : 2*k≤3*m := by omega

#print axioms nonsecant_cap
#print axioms secant_cap
#print axioms period_excess
#print axioms period_upper_band
