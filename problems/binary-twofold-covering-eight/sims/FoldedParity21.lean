import Lean
set_option linter.unusedVariables false

-- Only scalar consequences; the graph and Fourier identities are proved in prose.
set_option maxHeartbeats 2000000 in
theorem low_energy_62
    (a b c d Q s T tau F1 F2 : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hmass : a+2*b+3*c+4*d = 46)
    (hQ : Q = a+4*b+9*c+16*d)
    (hs : s = a+c) (hT : T = 3*a+5*c)
    (hpar : Q % 4 = 2) (hQlo : Q ≥ 90) (hQhi : Q ≤ 94)
    (hodd : s ≥ 12) (hwit : T ≥ 62) (hmod : a+b+d ≥ 20)
    (htau : tau ≥ 0) (htaupar : tau % 2 = 0)
    (henergy : F1+F2+16*tau = 8*Q-636)
    (hbound : 6*Q ≥ 464+2*T-2*s+12*tau+3*F1)
    (hx : (F1 ≥ 36 ∧ F2 ≥ 144) ∨ (F1 ≥ 28 ∧ F2 ≥ 88) ∨
          (F1 ≥ 20 ∧ F2 ≥ 64) ∨ (F1 ≥ 12 ∧ F2 ≥ 72) ∨
          (F1 ≥ 4 ∧ F2 ≥ 112)) :
    Q = 94 ∧ a = 22 ∧ b = 6 ∧ c = 0 ∧ d = 3 ∧ tau = 0 ∧ F1 = 4 := by
  have hq : Q = 90 ∨ Q = 94 := by omega
  have hc' : c = 0 ∨ c = 1 ∨ c = 2 ∨ c = 3 ∨ c = 4 ∨ c = 5 ∨ c = 6 ∨ c = 7 ∨ c = 8 := by omega
  have hd' : d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 := by omega
  rcases hq with hq|hq <;> rcases hx with h|h|h|h|h <;> rcases hc' with hc'|hc'|hc'|hc'|hc'|hc'|hc'|hc'|hc' <;> rcases hd' with hd'|hd'|hd'|hd'|hd' <;> omega

set_option maxHeartbeats 2000000 in
theorem low_energy_63
    (a b c d e Q s T tau F1 F2 : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) (he : 0 ≤ e)
    (hmass : a+2*b+3*c+4*d+5*e = 55)
    (hQ : Q = a+4*b+9*c+16*d+25*e)
    (hs : s = a+c+e) (hT : T = 3*a+5*c+7*e)
    (hQlo : Q ≥ 79) (hQhi : Q ≤ 79)
    (hodd : s ≥ 12) (hwit : T ≥ 63) (hmod : a+b+d+e ≥ 20)
    (htau : tau ≥ 0) (htaupar : tau % 2 = 1)
    (henergy : F1+F2+16*tau = 8*Q-571)
    (hbound : 6*Q ≥ 299+2*T-2*s+12*tau+3*F1)
    (hf1 : F1 ≥ 9) (hf2 : F2 ≥ 36) :
    a = 31 ∧ b = 12 ∧ c = 0 ∧ d = 0 ∧ e = 0 ∧ tau = 1 ∧ F1 = 9 := by
  have hc' : c = 0 ∨ c = 1 ∨ c = 2 ∨ c = 3 ∨ c = 4 := by omega
  have hd' : d = 0 ∨ d = 1 ∨ d = 2 := by omega
  have he' : e = 0 ∨ e = 1 := by omega
  rcases hc' with hc'|hc'|hc'|hc'|hc' <;> rcases hd' with hd'|hd'|hd' <;> rcases he' with he'|he' <;> omega

#print axioms low_energy_62
#print axioms low_energy_63
