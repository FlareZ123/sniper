import Std.Tactic
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false

/- Arithmetic endpoint obstruction. Each hypothesis is derived in
   eventual-three-clique-agent6.md. This certifies the arithmetic step,
   not the additive-combinatorial reductions to it. -/
theorem endpoint_arithmetic_impossible
    (h e g a b m x f o lF lO qF qO C : Int)
    (hh : h ≥ 5) (he : e ≥ h) (hg : g ≥ h)
    (heg : e - g ≤ 1) (hge : g - e ≤ 1)
    (hcases : (m = 0 ∧ b = 0 ∧ a ≤ -1) ∨ (m = 1 ∧ a = 0 ∧ b ≤ 0))
    (hf : f = b + g) (ho : o = a + e)
    (hx : x ≥ m+1)
    (hlF : 0 ≤ lF ∧ lF ≤ h+1) (hlO : 0 ≤ lO ∧ lO ≤ h+1)
    (hqF : 0 ≤ qF ∧ qF ≤ lF ∧ qF ≤ e)
    (hqO : 0 ≤ qO ∧ qO ≤ lO ∧ qO ≤ g)
    (hc1 : C ≤ x+h) (hc2 : C ≤ 2*f) (hc3 : C ≤ 2*o+1)
    (hc0 : C ≥ h+m+1)
    (hc4 : C ≥ 2*(f-lF)-2) (hc5 : C-1 ≥ 2*(o-lO)-2)
    (ha1 : 2*(e-qF)-3 ≤ C-h-m-1)
    (ha2 : 2*(g-qO)-3 ≤ C-h-m-1)
    (h1 : 2*(e-qF)-3 ≤ x-m-1)
    (h2 : 2*(g-qO)-3 ≤ x-m-1)
    (h3 : 2*qF-lF ≥ h+m-2*(f-e)-2)
    (h4 : 2*qO-lO ≥ h+m-2*(o-g)-3)
    (h5 : lF ≤ 2*f-h-m-1)
    (h6 : lO ≤ 2*o-h-m)
    (h7 : 2*x ≥ 2*o-h+m+1)
    (h8 : 2*x ≥ 2*f-h+m)
    (h9 : qF=e ∨ x ≤ f+o-e-lF+qF)
    (h10 : qO=g ∨ x ≤ f+o-g-lO+qO)
    (h11 : qF=0 ∨ qF ≤ x-a+h-1-f+lF)
    (h12 : qO=0 ∨ qO ≤ x-b+h-1-o+lO)
    (crossF : qF=e ∨ qF=0 ∨ C < f-lF+x-o+h ∨ 2*e-qF-2 ≤ C-h-m-1 ∨ x ≥ o-f+lF+e-qF+m+1)
    (crossO : qO=g ∨ qO=0 ∨ C-1 < o-lO+x-f+h ∨ 2*g-qO-2 ≤ C-h-m-1 ∨ x ≥ f-o+lO+g-qO+m) : False := by
  rcases hcases with hcase | hcase
  · obtain ⟨hm,hb,ha⟩ := hcase
    subst m; subst b; subst f; subst o
    omega
  · obtain ⟨hm,ha,hb⟩ := hcase
    subst m; subst a; subst f; subst o
    omega

#print axioms endpoint_arithmetic_impossible
