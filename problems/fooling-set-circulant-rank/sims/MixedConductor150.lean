import Std

namespace MixedConductor150

/-- The nontrivial-y excess budget after the zero-y restriction. -/
theorem residual_budget (c d x y E : Nat)
    (hd : 2 ≤ d) (hdc : d ≤ c) (hs : E = x + y)
    (hx : c-d ≤ x) (hE : E ≤ c-2) : y ≤ d-2 := by
  omega

/-- A nontrivial conductor of even order 2*k can consume the residual
budget only in the weight-two, exactly-one-stratum exceptional case. -/
theorem exceptional_budget (k w cost : Nat)
    (hk : 2 ≤ k) (hw : 2 ≤ w) (hc : k ≤ cost)
    (hb : (cost-1)*w ≤ 2*k-2) : cost = k ∧ w = 2 := by
  have hcost : cost = k := by
    by_cases hn : cost = k
    · exact hn
    · have hl : k*2 ≤ (cost-1)*w := Nat.mul_le_mul (by omega) hw
      omega
  subst cost
  have hw' : w = 2 := by
    by_cases hn : w = 2
    · exact hn
    · have hl : (k-1)*3 ≤ (k-1)*w := Nat.mul_le_mul_left _ (by omega)
      omega
  exact ⟨rfl, hw'⟩

/-- All excess is spent by the exceptional stratum. -/
theorem exceptional_saturation (c d x y t E : Nat)
    (hd : 2 ≤ d) (hdc : d ≤ c) (hE : E = x+y)
    (hbound : E ≤ c-2) (hx : c-d ≤ x)
    (hy : y = d-2+t) : x = c-d ∧ y = d-2 ∧ t = 0 := by
  omega

/-- The trivial Fourier coefficient of the restricted zero-y mean is nonzero. -/
theorem restricted_mean_nonzero (m h : Nat) (hm : 3 ≤ m) (hh : 1 ≤ h) :
    m ≠ h*(m-1) := by
  intro heq
  by_cases h1 : h = 1
  · subst h
    simp at heq
    omega
  · have hl : 2*(m-1) ≤ h*(m-1) := Nat.mul_le_mul_right _ (by omega)
    omega

/-- The order-two exceptional restriction coefficient cannot vanish for odd m. -/
theorem exceptional_trace_nonzero (m h : Nat) (hm : m % 2 = 1) :
    m ≠ 4*h := by
  omega

/-- Final two parity coefficients cannot vanish when the odd part is odd. -/
theorem parity_trace_nonzero (m c z : Int) (hm : m % 2 = 1)
    (hc : c % 2 = 0) (hz : z % 2 = 0) : 2*m ≠ c*z := by
  have hc' : c = 2*(c/2) := by omega
  have hz' : z = 2*(z/2) := by omega
  intro heq
  conv at heq => rhs; rw [hc', hz']
  have he : (2*(c/2))*(2*(z/2)) = 4*((c/2)*(z/2)) := by
    calc
      _ = (2*2)*((c/2)*(z/2)) := by ac_rfl
      _ = _ := rfl
  rw [he] at heq
  omega

/-- Finite maximal element lemma used to avoid an iterative case census. -/
theorem bounded_max (P : Nat → Prop) (n : Nat)
    (hex : ∃ d, d ≤ n ∧ P d) : ∃ d, d ≤ n ∧ P d ∧ ∀ s, s ≤ n → P s → s ≤ d := by
  classical
  induction n with
  | zero =>
    obtain ⟨d,hd,hp⟩ := hex
    exact ⟨d,hd,hp,fun s hs _ => by omega⟩
  | succ n ih =>
    by_cases hn : P (n+1)
    · exact ⟨n+1,by omega,hn,fun s hs _ => by omega⟩
    · have hsmall : ∃ d, d ≤ n ∧ P d := by
        obtain ⟨d,hd,hp⟩ := hex
        have hne : d ≠ n+1 := fun h => hn (h ▸ hp)
        exact ⟨d,by omega,hp⟩
      obtain ⟨d,hd,hp,hmax⟩ := ih hsmall
      refine ⟨d,by omega,hp,?_⟩
      intro s hs hp'
      have hne : s ≠ n+1 := fun h => hn (h ▸ hp')
      exact hmax s (by omega) hp'

/-- Abstract conductor descent: trace gives a budget for the largest
bad conductor; the cost forces the excluded exceptional case. The
hypotheses are the analytic Fourier/trace lemmas, not an assertion that
those geometric statements themselves have been formalized. -/
theorem no_large_mixed_conductor (Bad : Nat → Prop) (c y : Nat)
    (bounded : ∀ d, Bad d → d ≤ c)
    (trace : ∀ d, Bad d → (∀ s, Bad s → s ≤ d) → y ≤ d-2)
    (cost : ∀ d, Bad d → ∃ k w z, d = 2*k ∧ 2 ≤ k ∧ 2 ≤ w ∧ k ≤ z ∧
      (z-1)*w ≤ y ∧ ¬ (z=k ∧ w=2)) : ∀ d, ¬ Bad d := by
  intro d hd
  obtain ⟨e,he,hbad,hmax⟩ := bounded_max Bad c ⟨d,bounded d hd,hd⟩
  have hbudget := trace e hbad (fun s hs => hmax s (bounded s hs) hs)
  obtain ⟨k,w,z,heq,hk,hw,hz,hcost,hn⟩ := cost e hbad
  have hb : (z-1)*w ≤ 2*k-2 := by omega
  exact hn (exceptional_budget k w z hk hw hz hb)

/-- At d=2 the trace leaves no budget for a nonsimple y conductor. -/
theorem simple_saturation (c x y E : Nat) (_hc : 2 ≤ c)
    (he : E=x+y) (hx : c-2 ≤ x) (hb : E ≤ c-2) : y=0 := by
  omega

#print axioms residual_budget
#print axioms exceptional_budget
#print axioms exceptional_saturation
#print axioms restricted_mean_nonzero
#print axioms exceptional_trace_nonzero
#print axioms parity_trace_nonzero
#print axioms bounded_max
#print axioms no_large_mixed_conductor
#print axioms simple_saturation

end MixedConductor150
