import Std.Tactic

-- The carry at b and its reflection at d-b sum to one.
def carry (d b a : Int) : Int := if d ≤ a+b then 1 else 0

theorem reflectedCarry (d b a : Int) (_hb : 0<b) (_hb' : b<d)
    (_ha : 0≤a) (_ha' : a<d) :
    carry d b a + carry d (d-b) (d-1-a) = 1 := by
  unfold carry
  split <;> split <;> omega

theorem ySymmetry (d b a : Int) (_hb : 0≤b) (_hb' : b<d)
    (_ha : 0≤a) (_ha' : a<d) :
    carry d b a = carry d b (if a+b<d then d-1-a-b else 2*d-1-a-b) := by
  unfold carry
  split <;> split <;> split <;> omega

-- The difference between the projected integer vector and its lifted
-- endpoint term has absolute value at most 3*M.
theorem projectionRange (M v K e : Int) (_hM : 0≤M)
    (hv : -M≤v ∧ v≤M) (hK : -M≤K ∧ K≤M) (he : -2≤e ∧ e≤2) :
    -3*M≤v-K*e ∧ v-K*e≤3*M := by
  have h : e = -2 ∨ e = -1 ∨ e = 0 ∨ e = 1 ∨ e = 2 := by omega
  rcases h with h|h|h|h|h <;> subst e <;> omega

theorem smallMultiple (p a : Int) (hp : 0<p) (hlo : -p<a) (hhi : a<p)
    (hdiv : p∣a) : a=0 := by
  obtain ⟨q,hq⟩ := hdiv
  by_cases hq0 : q=0
  · subst q
    simpa using hq
  · have h : q≤ -1 ∨ 1≤q := by omega
    rcases h with h|h
    · have h1 := Int.mul_le_mul_of_nonneg_left h (show 0≤p by omega)
      simp at h1
      omega
    · have h1 := Int.mul_le_mul_of_nonneg_left h (show 0≤p by omega)
      simp at h1
      omega

-- Generic first-prime margin m^(3/2)>1344, and projection/dominance overlap.
theorem firstLarge (m : Nat) (hm : 123≤m) : 1344^2<m^3 := by
  have h := Nat.pow_le_pow_left hm 3
  omega

theorem overlapLarge (H : Nat) (hH : 1201≤H) : 3*672^2<H^2 := by
  have h := Nat.pow_le_pow_left hH 2
  omega

-- If the midpoint h=(H-1)/2 is itself a power of two, the exceptional
-- two nearby candidates h-1,h-2 have gcd with H dividing 3 and 5.
theorem midpointMinusOne (h : Int) : (2*h+1)-2*(h-1)=3 := by omega
theorem midpointMinusTwo (h : Int) : (2*h+1)-2*(h-2)=5 := by omega

#print axioms reflectedCarry
#print axioms ySymmetry
#print axioms projectionRange
#print axioms smallMultiple
#print axioms firstLarge
#print axioms overlapLarge
#print axioms midpointMinusOne
#print axioms midpointMinusTwo
