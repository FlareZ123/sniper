import Std
set_option maxHeartbeats 0

-- Scalar consequences only; analytic group-counting and interval bridges are in the manuscript.
theorem energyChord (a r c : Int) (ha : a <= r) (hc : r <= c) :
    r*r + a*c <= (a+c)*r := by
  have h := Int.mul_nonneg (show 0 <= r-a by omega) (show 0 <= c-r by omega)
  grind

theorem twoReflection (c d u a : Int) (ha : a = 2*d-u)
    (h : 2*c*d <= u*(2*c-a)) :
    2*c*d <= u*u+2*(c-d)*u := by
  rw [ha] at h
  grind

theorem witnessMargin (p k : Int) (hp : 29 <= p) (hk : 0 <= k) (hk' : k <= 6) :
    0 < 10*p+k*p-20*k*k+45*k := by
  have h1 := Int.mul_nonneg hk (show 0 <= p-29 by omega)
  have h2 := Int.mul_nonneg hk (show 0 <= 6-k by omega)
  grind

theorem cutoff (p : Nat) (hp : p >= 1000) :
    1069*70*(p+1)*(12*p+35) < 25000*12*p*(3*p+5) := by
  obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le hp
  subst p
  simp only [Nat.mul_add, Nat.add_mul]
  grind

theorem radicalChecks :
    (40*6147^2-17*5000^2 : Int)^2 < (40^2+17^2)*5000^4 ∧
    (17*5000^2*25000 : Nat) < 40*2*(5000+6147)^2*1069 := by decide

#print axioms energyChord
#print axioms twoReflection
#print axioms witnessMargin
#print axioms cutoff
#print axioms radicalChecks
