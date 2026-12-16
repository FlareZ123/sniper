import Std

namespace PaletteGenuineCore86

/-- The two antipodal residues have centered representatives whose
    absolute values add to four. -/
theorem antipodal (x : Int) : ∃ s t : Int,
    -4 ≤ s ∧ s ≤ 4 ∧ -4 ≤ t ∧ t ≤ 4 ∧
    s % 8 = x % 8 ∧ t % 8 = (x+4) % 8 ∧ s.natAbs + t.natAbs = 4 := by
  let r := x % 8
  have hr : 0 ≤ r ∧ r < 8 := by omega
  by_cases h : r ≤ 4
  · refine ⟨r,r-4,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega
  · refine ⟨r-8,r-4,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega

/-- The capped interval lengths dominate a template with total length q mod 8. -/
theorem interval_reduction (q c d : Nat) (hc : c+d ≤ q) :
    ∃ a b : Nat, a+b = q%8 ∧ a ≤ min 7 (q-c) ∧ b ≤ min 7 (q-d) := by
  let a := min (q%8) (min 7 (q-c))
  refine ⟨a,q%8-a,?_,?_,?_⟩ <;> dsimp [a] <;> omega

/-- Residual pin degree parity is preserved by anti-aligning m pairs. -/
theorem pin_parity (d m f a : Int) (hd : d%2=1) (hf : f=0 ∨ f=1) :
    (2*f-1+4*a-m)%2=(d-m)%2 := by omega

/-- Free vertex corrections absorb edges to all h genuine neighbors. -/
theorem free_coefficient (h p l : Int) (hl : 2 ≤ l) (hh : l ≤ h)
    (hp : 0 ≤ p ∧ p ≤ h) : 0 ≤ l*(h-2)-(l-2)*p := by
  have h1 : 0 ≤ l-2 := by omega
  have h2 : 0 ≤ h-p := by omega
  have h3 := Int.mul_nonneg h1 h2
  have he : l*(h-2)-(l-2)*p = (l-2)*(h-p)+2*(h-l) := by
    simp only [Int.sub_mul, Int.mul_sub]
    omega
  omega

/-- Degree-eight, three-edge-connected critical triples cannot share the
    prescribed one-plus-multiples-of-three genuine degree. -/
theorem critical_degree (k : Nat) : 8 ≠ 1+3*k := by omega

/-- Degree-six, four-edge-connected equality would require a cut size
    simultaneously a multiple of four and two modulo four. -/
theorem degree_six_equality (p k : Nat) : 6+4*p ≠ 4*k := by omega

/-- For odd total boundary, reversing all adverse pin sides toggles the
    parity counted by the parity-factor component term. -/
theorem odd_boundary_toggle (b t w : Nat) (ht : t ≤ b) (hb : b%2=1) :
    (w+t)%2 ≠ (w+(b-t))%2 := by omega

/-- Analytic outside-center bound for the degree-eight exceptional repair:
    only a pure triple or quadruple of adverse norm-four pins can fail.
    a,b,c count norm-four, norm-three, and norm-at-most-two pins. -/
theorem eight_outside (a b c : Int) (ha : 0 ≤ a ∧ a ≤ 4)
    (hb : 0 ≤ b ∧ b ≤ 1) (hc : 0 ≤ c)
    (ht : a+b+c ≤ 8) (hm : a=4 → b=0)
    (he : ¬ (3 ≤ a ∧ b=0 ∧ c=0)) :
    -12 < -4*a-b+2*c+2*max 0 (a+b+c-3) := by omega

/-- Both center-containing sides pass after balancing norm-four signs. -/
theorem eight_inside (v a b : Int) (hv : -1 ≤ v ∧ v ≤ 1)
    (ha : 0 ≤ a ∧ a ≤ 2) (hb : 0 ≤ b ∧ b ≤ 1) :
    -12 < 8+3*v-6*a-3*b := by omega

#print axioms antipodal
#print axioms interval_reduction
#print axioms pin_parity
#print axioms free_coefficient
#print axioms critical_degree
#print axioms degree_six_equality
#print axioms odd_boundary_toggle
#print axioms eight_outside
#print axioms eight_inside

end PaletteGenuineCore86
