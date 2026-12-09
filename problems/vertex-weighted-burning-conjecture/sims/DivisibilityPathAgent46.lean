import Lean

namespace DivisibilityPathAgent46

def pot (a r : Nat) : Nat := (r % a) * (a - r % a)

theorem pot_dvd_strong (a b r : Nat) (ha : 0 < a) (hb : 0 < b)
    (h : a ∣ b) : pot a r + r % b ≤ pot b r + r % a := by
  let x := r % b
  let y := r % a
  have hyx : x % a = y := Nat.mod_mod_of_dvd r h
  have hxy : y ≤ x := by rw [← hyx]; exact Nat.mod_le x a
  have hya : y < a := Nat.mod_lt r ha
  have hxb : x < b := Nat.mod_lt r hb
  obtain ⟨k, hk⟩ := h
  have hxlt : x < a * k := by simpa [← hk] using hxb
  have hdiv : x / a < k := Nat.div_lt_of_lt_mul hxlt
  have hmul := Nat.mul_le_mul_left a (show x / a + 1 ≤ k by omega)
  rw [Nat.mul_add, Nat.mul_one, ← hk] at hmul
  have hdec := Nat.mod_add_div x a
  rw [hyx] at hdec
  have hgap : a - y ≤ b - x := by omega
  have hpos : 1 ≤ a - y := by omega
  have hone : x-y ≤ (x-y)*(a-y) := by
    simpa using Nat.mul_le_mul_left (x-y) hpos
  have hmain : y*(a-y)+(x-y) ≤ x*(b-x) := by
    calc
      y*(a-y)+(x-y) ≤ y*(a-y)+(x-y)*(a-y) := Nat.add_le_add_left hone _
      _ = x*(a-y) := by rw [← Nat.add_mul, Nat.add_sub_of_le hxy]
      _ ≤ x*(b-x) := Nat.mul_le_mul_left x hgap
  change y*(a-y)+x ≤ x*(b-x)+y
  omega

theorem pot_step (a r : Nat) (ha : 0 < a) :
    pot a (r+1) + 2*(r%a) + 1 = pot a r + a := by
  let u := r%a
  have hu : u < a := Nat.mod_lt r ha
  have hm : (r+1)%a = (u+1)%a := by
    exact (Nat.mod_add_mod r a 1).symm
  unfold pot
  change ((r+1)%a)*(a-(r+1)%a)+2*u+1 = u*(a-u)+a
  rw [hm]
  by_cases h : u+1 < a
  · rw [Nat.mod_eq_of_lt h]
    have he : a-u = (a-(u+1))+1 := by omega
    have ha' : a = (a-(u+1)) + u + 1 := by omega
    rw [he, Nat.mul_add, Nat.mul_one, Nat.add_mul, Nat.one_mul]
    omega
  · have he : u+1=a := by omega
    rw [he, Nat.mod_self, Nat.zero_mul, Nat.zero_add]
    have hsub : a-u=1 := by omega
    rw [hsub, Nat.mul_one]
    omega

-- The two modular remainders in a greedy ball are exact.
theorem exact_slack (r s c : Nat) (_hc : 0 < c) (hs : s ≤ r)
    (hd : c ∣ s) (hsmall : r-s < c) : r-s = r%c := by
  obtain ⟨k,hk⟩ := hd
  have he : r = c*k + (r-s) := by omega
  calc
    r-s = (r-s)%c := (Nat.mod_eq_of_lt hsmall).symm
    _ = (c*k+(r-s))%c := by
      rw [Nat.add_mod, Nat.mul_mod_right, Nat.zero_add, Nat.mod_mod]
    _ = r%c := congrArg (fun x => x%c) he.symm

-- Local greedy-ball mass inequality. b,c,d,a are the weights at
-- first vertex, center, last covered vertex, first remaining vertex.
theorem greedy_mass_step (a b c d r mass : Nat)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (hab : a ∣ d) (hcd : d ∣ c) (hbc : c ∣ b)
    (hm : mass+c+r%c+r%d = 2*r+b+d) :
    mass + pot b r ≥ 2*r+1 + pot a (r+1) := by
  have h1 := pot_dvd_strong c b r hc hb hbc
  have h2 := pot_dvd_strong d c r hd hc hcd
  have h3 := pot_dvd_strong a d (r+1) ha hd hab
  have h4 := pot_step d r hd
  have hu : r%c ≤ r%b := by
    rw [← Nat.mod_mod_of_dvd r hbc]
    exact Nat.mod_le _ _
  have hv : (r+1)%a ≤ (r+1)%d := by
    rw [← Nat.mod_mod_of_dvd (r+1) hab]
    exact Nat.mod_le _ _
  have hcb : c ≤ b := Nat.le_of_dvd hb hbc
  omega

-- Telescoping step; remaining positive mass after B slots contradicts S≤B².
theorem accumulate (r mass covered prevPot nextPot : Nat)
    (h0 : covered ≥ r*r+prevPot)
    (h1 : mass+prevPot ≥ 2*r+1+nextPot) :
    covered+mass ≥ (r+1)*(r+1)+nextPot := by
  rw [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

theorem final_contradiction (B covered remaining p : Nat)
    (h : covered ≥ B*B+p) (hr : 0 < remaining)
    (hs : covered+remaining ≤ B*B) : False := by omega

#print axioms pot_dvd_strong
#print axioms pot_step
#print axioms exact_slack
#print axioms greedy_mass_step
#print axioms accumulate
#print axioms final_contradiction
end DivisibilityPathAgent46
