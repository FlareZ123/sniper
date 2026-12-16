import Std

set_option maxHeartbeats 4000000

/-- The signed Walsh comparison after XOR-normalizing an odd set
    with cardinality 3 mod 4. -/
theorem signed_walsh_point (u v : Int) (hu : u % 4 = 3) :
    (u+1)*(u+1)*v*v ≤ 2*(u*u-1)*v*v := by
  have h : u ≤ -1 ∨ 3 ≤ u := by omega
  have hprod : 0 ≤ (u-3)*(u+1) := by
    rcases h with h | h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  have hv : 0 ≤ v*v := by
    by_cases h : 0 ≤ v
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have hh := Int.mul_nonneg hprod hv
  grind

/-- The signed Parseval comparison for a=27,b=20,e=28 forces q>=60
    because collision degree sum is even. c is the overlap <E,B>. -/
theorem excess28_energy (q c : Int) (hc : 0 ≤ c) (hpar : (q+28)%4=0)
    (h : 512*(q+20+2*c)-(28+20)^2 ≤ 2*(512*(q-20)-28^2+20^2)) :
    60 ≤ q := by omega

/-- Peak representation counts obey the mass-28 bound. -/
theorem excess28_peak (t : Nat) (hbudget : (t-1)+t*(t-1)/2 ≤ 28) : t ≤ 7 := by
  by_cases hn : t ≤ 7
  · exact hn
  · have hm := Nat.mul_le_mul (show 8 ≤ t by omega) (show 7 ≤ t-1 by omega)
    omega

/-- Exhaustive integer profile reduction. -/
theorem excess28_profiles (n1 n2 n3 n4 n5 n6 : Nat)
    (hm : n1+2*n2+3*n3+4*n4+5*n5+6*n6=28)
    (ht : 19 ≤ n1+n3+n5)
    (hq : 60 ≤ n1+4*n2+9*n3+16*n4+25*n5+36*n6)
    (hc : (28+n1+4*n2+9*n3+16*n4+25*n5+36*n6)%4=0) :
    (n1=18 ∧ n2=0 ∧ n3=0 ∧ n4=0 ∧ n5=2 ∧ n6=0) ∨
    (n1=19 ∧ n2=0 ∧ n3=1 ∧ n4=0 ∧ n5=0 ∧ n6=1) ∨
    (n1=20 ∧ n2=1 ∧ n3=0 ∧ n4=0 ∧ n5=0 ∧ n6=1) ∨
    (n1=19 ∧ n2=0 ∧ n3=0 ∧ n4=1 ∧ n5=1 ∧ n6=0) ∨
    (n1=17 ∧ n2=0 ∧ n3=2 ∧ n4=0 ∧ n5=1 ∧ n6=0) := by
  have hb : n2+n3+2*n4+2*n5+3*n6 ≤ 4 := by omega
  have hpar : (n2+n3+n6)%2=0 := by omega
  have h6 : n6=0 ∨ n6=1 := by omega
  rcases h6 with h6|h6
  · subst n6
    have h5 : n5=0 ∨ n5=1 ∨ n5=2 := by omega
    rcases h5 with h5|h5|h5
    · subst n5; omega
    · subst n5
      have h4 : n4=0 ∨ n4=1 := by omega
      rcases h4 with h4|h4
      · subst n4; right;right;right;right;omega
      · subst n4; right;right;right;left;omega
    · subst n5; left;omega
  · subst n6
    have h5 : n5=0 := by omega
    have h4 : n4=0 := by omega
    subst n5;subst n4
    have h23 : n2+n3=1 := by omega
    by_cases h2 : n2=0
    · right;left;omega
    · right;right;left;omega

/-- The collision graph high-degree budget eliminates all five
    surviving profiles once high-high multiplicity is at most one. -/
theorem excess28_degrees (n1 n2 n3 n4 n5 n6 h : Nat)
    (hp : (n1=18 ∧ n2=0 ∧ n3=0 ∧ n4=0 ∧ n5=2 ∧ n6=0) ∨
    (n1=19 ∧ n2=0 ∧ n3=1 ∧ n4=0 ∧ n5=0 ∧ n6=1) ∨
    (n1=20 ∧ n2=1 ∧ n3=0 ∧ n4=0 ∧ n5=0 ∧ n6=1) ∨
    (n1=19 ∧ n2=0 ∧ n3=0 ∧ n4=1 ∧ n5=1 ∧ n6=0) ∨
    (n1=17 ∧ n2=0 ∧ n3=2 ∧ n4=0 ∧ n5=1 ∧ n6=0))
    (hh : h ≤ (n2+n3+n4+n5+n6)*(n2+n3+n4+n5+n6-1)/2)
    (hd : 3*n2+6*n3+10*n4+15*n5+21*n6 ≤ n1+2*h) : False := by
  rcases hp with ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩|⟨rfl,rfl,rfl,rfl,rfl,rfl⟩|⟨rfl,rfl,rfl,rfl,rfl,rfl⟩|⟨rfl,rfl,rfl,rfl,rfl,rfl⟩|⟨rfl,rfl,rfl,rfl,rfl,rfl⟩ <;> omega

#print axioms signed_walsh_point
#print axioms excess28_energy
#print axioms excess28_peak
#print axioms excess28_profiles
#print axioms excess28_degrees
