import Std

/-! Independent exact arithmetic for correlated block thinning of TI-augmentation.
The graph exchange, block construction and probability averaging are analytic. -/
namespace Thinning6Agent1

abbrev p : Rat := 1/6
abbrev q : Rat := 1/5
abbrev eps : Rat := q-p
abbrev kappa : Rat := 99/25000
abbrev delta : Rat := p^6+(1-p)^6/2-p
abbrev a : Rat := eps*((1-q)^5/2-q^5-1/8)
abbrev gain (h : Nat) : Rat :=
  let k := 6-h
  if k < 2 then 0 else
    (q^h*p^k + (1-q)^h*((1-p)^k-1+(k : Rat)*p)/2) / ((7*k : Nat) : Rat)

theorem exact_coefficients :
    a = 321/250000 ∧ delta = 25/31104 ∧
    kappa-delta = 306787/97200000 ∧
    p/2-q^2-kappa = 2953/75000 := by decide +kernel

theorem gains_all (h : Fin 7) : a*(h.val : Rat)+gain h.val ≥ kappa := by
  have H : ∀ i : Fin 7, a*(i.val : Rat)+gain i.val ≥ kappa := by decide +kernel
  exact H h

theorem positive_slack :
    (kappa-delta)*106 > (1/3 : Rat) ∧
    (p/2-q^2-kappa)*9 > (1/3 : Rat) := by decide +kernel

-- All arithmetic is scaled by 97,200,000.
abbrev groupOK (k r b c : Nat) : Prop :=
  16200000*(6*k+r) < 97200000*k+48600000+306787*b+3827088*c

theorem group_large (k r b c : Nat) (hr : r < 6) (hb : b ≥ 2*k+1)
    (h : r ≤ 3 ∨ b ≥ 106 ∨ c ≥ 9) : groupOK k r b c := by
  unfold groupOK
  omega

def fall6 (n : Nat) : Nat := n*(n-1)*(n-2)*(n-3)*(n-4)*(n-5)

abbrev fixedOK (k i b c t : Nat) : Prop :=
  t ≤ i ∧ 2*t*(i+c)*fall6 i+b*i*(2*fall6 t+fall6 (i-t)) < (2*k+1)*i*fall6 i

def sampleOK (k i b c : Nat) : Bool :=
  decide (fixedOK k i b c (i/6-1)) ||
  decide (fixedOK k i b c (i/6)) ||
  decide (fixedOK k i b c (i/6+1)) ||
  decide (fixedOK k i b c (i/6+2))

abbrev feasible (k r b c : Nat) : Prop :=
  let n := 6*k+r
  let i := n-b-c
  12 ≤ n ∧ b+c ≤ n ∧ 2*k+1 ≤ b ∧ b ≤ i ∧ 6 ≤ i ∧ 6 ≤ n-i ∧ c ≠ 1

def cell (k r b c : Nat) : Bool :=
  if feasible k r b c then
    decide (groupOK k r b c) || sampleOK k (6*k+r-b-c) b c
  else true

def plane (k r : Nat) : Bool :=
  (List.range 106).all fun b => (List.range 9).all fun c => cell k r b c

def slab (k : Nat) : Bool := plane k 4 && plane k 5

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_certificate : (List.range 53).all slab = true := by decide +kernel

theorem finite_cell (k r b c : Nat) (hk : k < 53) (hr : r = 4 ∨ r = 5)
    (hb : b < 106) (hc : c < 9) : cell k r b c = true := by
  have hs : slab k = true := (List.all_eq_true.mp finite_certificate) k (List.mem_range.mpr hk)
  unfold slab at hs
  have hp : plane k r = true := by
    rcases hr with h | h <;> subst r
    · exact (Bool.and_eq_true_iff.mp hs).1
    · exact (Bool.and_eq_true_iff.mp hs).2
  unfold plane at hp
  exact (List.all_eq_true.mp ((List.all_eq_true.mp hp) b (List.mem_range.mpr hb))) c (List.mem_range.mpr hc)

theorem sample_ex (k i b c : Nat) (h : sampleOK k i b c = true) :
    ∃ t, fixedOK k i b c t := by
  unfold sampleOK at h
  simp only [Bool.or_eq_true, decide_eq_true_eq] at h
  rcases h with ((h|h)|h)|h
  · exact ⟨i/6-1,h⟩
  · exact ⟨i/6,h⟩
  · exact ⟨i/6+1,h⟩
  · exact ⟨i/6+2,h⟩

theorem all_orders (k r b c : Nat) (hr : r < 6) (hf : feasible k r b c) :
    groupOK k r b c ∨ ∃ t, fixedOK k (6*k+r-b-c) b c t := by
  have hb : b ≥ 2*k+1 := hf.2.2.1
  by_cases h : r ≤ 3 ∨ b ≥ 106 ∨ c ≥ 9
  · exact Or.inl (group_large k r b c hr hb h)
  · have hk : k < 53 := by omega
    have hb' : b < 106 := by omega
    have hc : c < 9 := by omega
    have hr' : r = 4 ∨ r = 5 := by omega
    have hcell := finite_cell k r b c hk hr' hb' hc
    unfold cell at hcell
    rw [ite_eq_left hf] at hcell
    rcases Bool.or_eq_true_iff.mp hcell with h1 | h2
    · exact Or.inl (of_decide_eq_true h1)
    · exact Or.inr (sample_ex _ _ _ _ h2)

#print axioms exact_coefficients
#print axioms gains_all
#print axioms positive_slack
#print axioms group_large
#print axioms finite_certificate
#print axioms finite_cell
#print axioms sample_ex
#print axioms all_orders
end Thinning6Agent1
