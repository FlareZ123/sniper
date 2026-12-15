import Lean

/-! Supporting arithmetic and abstract cofactor induction for the analytic
proof in cofactor-descent-agent145.md. Not an end-to-end Fourier proof. -/
namespace CofactorDescent145

/-- The uniform size condition, expressed without truncated subtraction. -/
def Good (A m : Nat) : Prop :=
  m <= 2*A ∧ (∀ t : Nat, m = 3*t → 2*m <= 3*A)

theorem good_half {A u : Nat} (h : Good A (2*u)) : Good A u := by
  constructor
  · have := h.1
    omega
  · intro t ht
    have hs := h.2 (2*t) (by omega)
    omega

theorem good_third {A u : Nat} (h : Good A (3*u)) : Good A u := by
  constructor
  · have := h.1
    omega
  · intro t ht
    have hs := h.2 (3*t) (by omega)
    omega

theorem fourfold_budget {E A m r : Nat} (hE : 2*E <= 3*A)
    (hm : m <= 2*A) (hr : 4*A <= r) : E+m <= r+1 := by
  omega

theorem degree_two_half {E A u r s : Nat} (hg : Good A (2*u))
    (hs : E+u <= s+1) (hr : s+A <= r) : E+2*u <= r+1 := by
  have := hg.1
  omega

theorem degree_two_third {E A u r s : Nat} (hg : Good A (3*u))
    (hs : E+u <= s+1) (hr : s+A <= r) : E+3*u <= r+1 := by
  have := hg.2 u rfl
  omega

/-- The primitive orbit size condition E=p*q, A=E-q, p>=3. -/
theorem prime_power_budget {E A q : Nat} (hE : E = A+q)
    (hp : 3*q <= E) : 2*E <= 3*A := by
  omega

theorem collapse_surplus {h phi : Nat} (hh : 3 <= h)
    (ht : 2*h <= 3*phi) : h-1 <= 2*(phi-1) := by
  omega

theorem odd_no_top {E h m r : Nat} (hh : h <= E) (hh1 : 1 <= h)
    (hr : (E-h)+m+(h-1) <= r) : E+m <= r+1 := by
  omega

/-- New even doubled-high case includes the entire half-cofactor baseline. -/
theorem doubled_high_baseline {E A q h v r : Nat}
    (hE : E=A+q) (hh : h<=q) (hh1 : 1<=h) (hv : v<=A)
    (hr : 2*(E-h)+v+(h-1)<=r) : E+2*v<=r+1 := by
  omega

theorem single_high_extra {E h v r : Nat} (hh : h<=E) (hh1 : 1<=h)
    (hv : 1<=v) (hr : (E-h)+(2*v-2)+2+(h-1)<=r) : E+2*v<=r+1 := by
  omega

/-- A >= u suffices for the singly-even no-top case even if 3 divides u,
provided its deficit is bounded by the prime-power quotient q. -/
theorem singly_even_deficit {E A q u D r : Nat}
    (hE : E=A+q) (hu : u<=A) (hD : D<=q)
    (hr : 2*E+u<=r+D+1) : E+2*u<=r+1 := by
  omega

theorem base_three_top {E A q r : Nat} (hE : E=A+q)
    (hq : 1<=q) (hp : 5*q<=E) (hr : 2*A<=r) : E+3<=r+1 := by
  omega

/-- Strong induction closes all remaining conductor cases, assuming the
analytic support-count lemmas and the two small base cases. R indexes
cofactors, with E fixed. A bound on rank r is stated as E+m <= r+1. -/
theorem cofactor_induction (E A : Nat) (R : Nat → Nat)
    (hE : 2*E<=3*A)
    (base2 : E+2<=R 2+1)
    (base3 : Good A 3 → E+3<=R 3+1)
    (cases : ∀ m : Nat, 4<=m → Good A m →
      E+m<=R m+1 ∨ 4*A<=R m ∨
      (∃ u : Nat, 2<=u ∧ m=2*u ∧ R u+A<=R m) ∨
      (∃ u : Nat, 2<=u ∧ m=3*u ∧ R u+A<=R m)) :
    ∀ m : Nat, 2<=m → Good A m → E+m<=R m+1 := by
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    intro hm hg
    by_cases h2 : m=2
    · subst m
      exact base2
    by_cases h3 : m=3
    · subst m
      exact base3 hg
    have h4 : 4<=m := by omega
    rcases cases m h4 hg with h | h | h | h
    · exact h
    · exact fourfold_budget hE hg.1 h
    · obtain ⟨u, hu, heq, hr⟩ := h
      have hlt : u<m := by omega
      have hg' : Good A (2*u) := heq ▸ hg
      have hs := ih u hlt hu (good_half hg')
      have hn := degree_two_half hg' hs hr
      omega
    · obtain ⟨u, hu, heq, hr⟩ := h
      have hlt : u<m := by omega
      have hg' : Good A (3*u) := heq ▸ hg
      have hs := ih u hlt hu (good_third hg')
      have hn := degree_two_third hg' hs hr
      omega

#print axioms good_half
#print axioms good_third
#print axioms fourfold_budget
#print axioms degree_two_half
#print axioms degree_two_third
#print axioms prime_power_budget
#print axioms collapse_surplus
#print axioms odd_no_top
#print axioms doubled_high_baseline
#print axioms single_high_extra
#print axioms singly_even_deficit
#print axioms base_three_top
#print axioms cofactor_induction

end CofactorDescent145
