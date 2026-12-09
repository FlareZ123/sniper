import Std

/- Arithmetic cores for the biased parity-factor and biregular palette proof.
   Graph incidence, Lovasz parity-factor theorem and cut estimate are analytic. -/
namespace BiregularPalette61

/-- Find a prescribed parity integer in any real interval of length two,
    after clearing its positive denominator. -/
theorem parity_round (n d p : Nat) (hd : 0 < d) (hp : p < 2) :
    ∃ t : Nat, t % 2 = p ∧ n ≤ d*t ∧ d*t ≤ n + 2*d := by
  have hdiv := Nat.mod_add_div n d
  have hmod := Nat.mod_lt n hd
  by_cases h : (n/d+1)%2=p
  · refine ⟨n/d+1,h,?_⟩
    rw [Nat.mul_add, Nat.mul_one]
    omega
  · refine ⟨n/d+2,?_,?_⟩
    · omega
    · rw [Nat.mul_add]
      omega

/-- Any odd positive number has no common divisor >1 with 2, 4, or 8. -/
theorem odd_small_power_divisor (c n k : Nat) (hc : c = 1 ∨ c = 2 ∨ c = 4)
    (hn : n%2=1) (hkc : k ∣ 2*c) (hkn : k ∣ n) : k=1 := by
  have hcpos : 0 < 2*c := by omega
  have hkpos : 0 < k := by
    by_cases hk0 : k=0
    · subst k
      simp at hkc
      omega
    · omega
  have hkle := Nat.le_of_dvd hcpos hkc
  have hcases : k=1 ∨ k=2 ∨ k=3 ∨ k=4 ∨ k=5 ∨ k=6 ∨ k=7 ∨ k=8 := by omega
  have hmod := Nat.mod_eq_zero_of_dvd hkc
  have hnotEven : ¬ 2 ∣ k := by
    intro h
    have := Nat.mod_eq_zero_of_dvd (Nat.dvd_trans h hkn)
    omega
  rcases hcases with h|h|h|h|h|h|h|h <;> subst k
  · rfl
  · exact False.elim (hnotEven (by decide))
  · omega
  · exact False.elim (hnotEven (by decide))
  · omega
  · exact False.elim (hnotEven (by decide))
  · omega
  · exact False.elim (hnotEven (by decide))

/-- Primitive differences on the low side of half the even degree gap. -/
theorem gcd_half_minus (h c : Nat) (hc : c=1 ∨ c=2 ∨ c=4)
    (hh : c ≤ h) (ho : (h-c)%2=1) : Nat.gcd (2*h) (h-c)=1 := by
  apply Nat.gcd_eq_one_iff.mpr
  intro k hk1 hk2
  have h2 : k ∣ 2*(h-c) := Nat.dvd_trans hk2 (Nat.dvd_mul_left (h-c) 2)
  have hd := Nat.dvd_sub hk1 h2
  have heq : 2*h-2*(h-c)=2*c := by omega
  rw [heq] at hd
  exact odd_small_power_divisor c (h-c) k hc ho hd hk2

/-- Primitive differences on the high side of half the even degree gap. -/
theorem gcd_half_plus (h c : Nat) (hc : c=1 ∨ c=2 ∨ c=4)
    (ho : (h+c)%2=1) : Nat.gcd (2*h) (h+c)=1 := by
  apply Nat.gcd_eq_one_iff.mpr
  intro k hk1 hk2
  have h2 : k ∣ 2*(h+c) := Nat.dvd_trans hk2 (Nat.dvd_mul_left (h+c) 2)
  have hd := Nat.dvd_sub h2 hk1
  have heq : 2*(h+c)-2*h=2*c := by omega
  rw [heq] at hd
  exact odd_small_power_divisor c (h+c) k hc ho hd hk2

/-- All four endpoints used in the gap congruent to two mod four lane. -/
theorem even_gap_intervals (h : Nat) (hh : 5 ≤ h) (ho : h%2=1) :
    Nat.gcd (2*h) (h-4)=1 ∧ Nat.gcd (2*h) (h-2)=1 ∧
    Nat.gcd (2*h) (h+2)=1 ∧ Nat.gcd (2*h) (h+4)=1 := by
  exact ⟨gcd_half_minus h 4 (by omega) (by omega) (by omega),
    gcd_half_minus h 2 (by omega) (by omega) (by omega),
    gcd_half_plus h 2 (by omega) (by omega),
    gcd_half_plus h 4 (by omega) (by omega)⟩

/-- Both nearest odd integers to half the gap, when the gap is a multiple of four. -/
theorem multiple_four_interval (h : Nat) (hh : 2 ≤ h) (he : h%2=0) :
    Nat.gcd (2*h) (h-1)=1 ∧ Nat.gcd (2*h) (h+1)=1 := by
  exact ⟨gcd_half_minus h 1 (by omega) (by omega) (by omega),
    gcd_half_plus h 1 (by omega) (by omega)⟩

/-- For gap six and odd degrees, 9-edge connectivity suffices. -/
theorem gap_six_odd_degree (r : Nat) (hr : 15 ≤ r) :
    ∃ t : Nat, r ≤ 9*t ∧ 6*t ≤ r := by
  refine ⟨(r+8)/9, ?_⟩
  omega

/-- For gap six and even degrees, the cut size is even and the effective
    connectivity is at least ten.  Choose the fixed-shore parity r/2 mod 2;
    degree balance ensures that its odd-selected shore is even. -/
theorem gap_six_even_degree (r : Nat) (hr : 16 ≤ r) (he : r%2=0) :
    ∃ t : Nat, t%2=(r/2)%2 ∧ r ≤ 10*t ∧ 6*t ≤ r := by
  by_cases h : 30 ≤ r
  · obtain ⟨t,ht,hl,hu⟩ := parity_round r 10 ((r/2)%2) (by decide) (by omega)
    exact ⟨t,ht,hl,by omega⟩
  · have hs : r=16 ∨ r=18 ∨ r=20 ∨ r=22 ∨ r=24 ∨ r=26 ∨ r=28 := by omega
    rcases hs with h|h|h|h|h|h|h <;> subst r
    · exact ⟨2,by decide,by decide,by decide⟩
    · exact ⟨3,by decide,by decide,by decide⟩
    · exact ⟨2,by decide,by decide,by decide⟩
    · exact ⟨3,by decide,by decide,by decide⟩
    · exact ⟨4,by decide,by decide,by decide⟩
    · exact ⟨3,by decide,by decide,by decide⟩
    · exact ⟨4,by decide,by decide,by decide⟩

/-- Odd prime (indeed any modulus above two) separates a difference 1 or 2. -/
theorem one_or_two_mod (p x : Nat) (hp : 2 < p) (hx : x=1 ∨ x=2) : x%p≠0 := by
  have hxlt : x<p := by omega
  rw [Nat.mod_eq_of_lt hxlt]
  omega

/-- A fixed-shore integral target yielding only differences 1 or 2 by
    ordinary bipartite flow rounding; no condition on the parity of the gap. -/
theorem odd_mod_target (r d : Nat) (hd : 2 ≤ d) (hdr : d<r) :
    ∃ t : Nat, 0<t ∧ t≤r ∧ r≤d*t ∧ d*t<2*r := by
  have hr : 0<r := by omega
  have hq : r/d<r := Nat.div_lt_self hr (by omega)
  have hm := Nat.mod_add_div r d
  have hmod := Nat.mod_lt r (by omega : 0<d)
  refine ⟨r/d+1,Nat.succ_pos _,Nat.succ_le_of_lt hq,?_⟩
  rw [Nat.mul_add, Nat.mul_one]
  omega

/-- Scaled interval of two consecutive allowed odd differences admits either
    fixed-shore parity when the higher degree is at least the gap. -/
theorem parity_interval_scale (r d a p : Nat) (hd : 0<d) (hr : d≤r) (hp : p<2) :
    ∃ t : Nat, t%2=p ∧ r*a≤d*t ∧ d*t≤r*(a+2) := by
  obtain ⟨t,ht,hl,hu⟩ := parity_round (r*a) d p hd hp
  refine ⟨t,ht,hl,?_⟩
  rw [Nat.mul_add]
  omega

/-- The gap-ten interval for the odd-degree case (either fixed-shore parity
    is admissible when both shore cardinalities are even). -/
theorem gap_ten_odd_degree (r : Nat) (hr : 15≤r) :
    ∃ t : Nat, r≤4*t ∧ 10*t≤3*r := by
  refine ⟨(r+3)/4,?_⟩
  omega

/-- Gap ten with even degrees: exactly two small pairs require the
    additional mod-four cut-slack argument. -/
theorem gap_ten_even_degree (r : Nat) (hr : 14≤r) (he : r%2=0)
    (h14 : r≠14) (h22 : r≠22) :
    ∃ t : Nat, t%2=(r/2)%2 ∧ r≤4*t ∧ 10*t≤3*r := by
  by_cases h : 40≤r
  · obtain ⟨t,ht,hl,hu⟩ := parity_round r 4 ((r/2)%2) (by decide) (by omega)
    exact ⟨t,ht,hl,by omega⟩
  · have hs : r=16 ∨ r=18 ∨ r=20 ∨ r=24 ∨ r=26 ∨ r=28 ∨ r=30 ∨ r=32 ∨ r=34 ∨ r=36 ∨ r=38 := by omega
    rcases hs with h|h|h|h|h|h|h|h|h|h|h <;> subst r
    · exact ⟨4,by decide,by decide,by decide⟩
    · exact ⟨5,by decide,by decide,by decide⟩
    · exact ⟨6,by decide,by decide,by decide⟩
    · exact ⟨6,by decide,by decide,by decide⟩
    · exact ⟨7,by decide,by decide,by decide⟩
    · exact ⟨8,by decide,by decide,by decide⟩
    · exact ⟨9,by decide,by decide,by decide⟩
    · exact ⟨8,by decide,by decide,by decide⟩
    · exact ⟨9,by decide,by decide,by decide⟩
    · exact ⟨10,by decide,by decide,by decide⟩
    · exact ⟨11,by decide,by decide,by decide⟩

/-- Gap fourteen: lower interval [3,5], with alpha at least a quarter. -/
theorem gap_fourteen_large (r p : Nat) (hr : 19≤r) (hp : p<2) :
    ∃ t : Nat, t%2=p ∧ r≤4*t ∧ 14*t≤5*r := by
  obtain ⟨t,ht,hl,hu⟩ := parity_round r 4 p (by decide) hp
  exact ⟨t,ht,hl,by omega⟩

theorem gap_fourteen_small : ∃ t : Nat, t%2=1 ∧ 18≤4*t ∧ 14*t≤5*18 := by
  exact ⟨5,by decide,by decide,by decide⟩

/-- Biregular degree balance forces the shore of degree 2 mod 4 even
    if the other shore degree is divisible by 4. -/
theorem modfour_balance (r s a b : Nat) (hr : r%4=2) (hs : s%4=0)
    (hab : r*a=s*b) : a%2=0 := by
  have h := congrArg (fun n : Nat => n%4) hab
  rw [Nat.mul_mod r a 4, Nat.mul_mod s b 4, hr, hs] at h
  omega

/-- A bad cut-four q-odd component in the exceptional gap-ten cases
    necessarily has a boundary edge from the odd-selected A shore. -/
theorem modfour_cut (r s a b u v : Nat) (hr : r%4=2) (hs : s%4=0)
    (ha : a%2=1) (hcut : u+v=4) (hbal : r*a+v=s*b+u) :
    u%2=1 ∧ 1≤u := by
  have ha4 : a%4=1 ∨ a%4=3 := by omega
  have hra : (r*a)%4=2 := by
    rw [Nat.mul_mod r a 4,hr]
    omega
  have hsb : (s*b)%4=0 := by
    rw [Nat.mul_mod s b 4,hs]
    simp
  have h := congrArg (fun n : Nat => n%4) hbal
  rw [Nat.add_mod (r*a) v 4, Nat.add_mod (s*b) u 4,hra,hsb] at h
  omega

/-- Scaled weighted cut estimate used for every component in the biased
    parity-factor argument. -/
theorem scaled_component_cut (d t l eS eT : Nat) (ht : t≤d)
    (h1 : d≤l*t) (h2 : d≤l*(d-t)) (hb : l≤eS+eT) :
    d≤t*eS+(d-t)*eT := by
  let m := min t (d-t)
  have hm : d≤l*m := by
    dsimp [m]
    by_cases h : t≤d-t
    · simpa [Nat.min_eq_left h] using h1
    · have h' : d-t≤t := by omega
      simpa [Nat.min_eq_right h'] using h2
  have hm1 : m≤t := Nat.min_le_left _ _
  have hm2 : m≤d-t := Nat.min_le_right _ _
  calc
    d ≤ l*m := hm
    _ ≤ (eS+eT)*m := Nat.mul_le_mul_right m hb
    _ = eS*m+eT*m := Nat.add_mul _ _ _
    _ ≤ eS*t+eT*(d-t) := Nat.add_le_add (Nat.mul_le_mul_left _ hm1) (Nat.mul_le_mul_left _ hm2)
    _ = t*eS+(d-t)*eT := by rw [Nat.mul_comm eS t, Nat.mul_comm eT (d-t)]

/-- Exceptional cases: the fixed-shore target, scaled slack, and
    component-cut threshold conditions are literal. -/
theorem gap_ten_exception_data :
    (14=4+10 ∧ 3*10≥14 ∧ 3*10≤3*14 ∧ 6*3≥14 ∧
      2*14-3*4 ≥ 4*(14-4*3) ∧ 3%2=1) ∧
    (22=12+10 ∧ 5*10≥22 ∧ 5*10≤3*22 ∧ 6*5≥22 ∧
      4*22-5*12 ≥ 12*(22-4*5) ∧ 5%2=1) := by decide

/-- Two consecutive parity-compatible endpoints admit no middle value. -/
theorem odd_interval_endpoints (a x : Int) (ha : a%2=1) (hx : x%2=1)
    (hl : a≤x) (hu : x≤a+2) : x=a ∨ x=a+2 := by omega

#print axioms parity_round
#print axioms gcd_half_minus
#print axioms gcd_half_plus
#print axioms even_gap_intervals
#print axioms multiple_four_interval
#print axioms gap_six_odd_degree
#print axioms gap_six_even_degree
#print axioms one_or_two_mod
#print axioms odd_mod_target
#print axioms parity_interval_scale
#print axioms gap_ten_odd_degree
#print axioms gap_ten_even_degree
#print axioms gap_fourteen_large
#print axioms gap_fourteen_small
#print axioms modfour_balance
#print axioms modfour_cut
#print axioms scaled_component_cut
#print axioms gap_ten_exception_data
#print axioms odd_interval_endpoints
end BiregularPalette61
