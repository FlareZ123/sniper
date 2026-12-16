import Lean

namespace DoubleExponentialPeriods41

/-- The four-block constant gadget: three full odd-demand pentagons and
    one empty pentagon, relative to their four-edge baseline. -/
theorem constantDemand (d : Nat) (hodd : d % 2 = 1)
    (hneg : 4*d < 3*(d+1)) : d = 1 := by omega

/-- Two full blocks of the successor, and predecessor blocks totalling
    an omitted edge cost u; one constant singleton supplies the upper test. -/
theorem oddRadixRatio (u b : Nat) (hneg : u < b+1)
    (hpos : b+1 ≤ u+1) : b = u := by omega

/-- Two constant singletons supply the upper test for an even radix. -/
theorem evenRadixRatio (u b : Nat) (hu : u % 2 = 0)
    (hb : b % 2 = 1) (hneg : u < b+1) (hpos : b+1 ≤ u+2) :
    b = u+1 := by omega

def demand : Nat → Nat → Nat
  | 0, t => 2*t+1
  | j+1, t => 4*demand j t+1

theorem demandOdd (j t : Nat) : demand j t % 2 = 1 := by
  cases j <;> simp [demand] <;> omega

theorem demandStep (j t : Nat) : demand j (t+1) = demand j t + 2*4^j := by
  induction j with
  | zero => simp [demand]; omega
  | succ j ih => simp only [demand, ih, Nat.pow_succ]; omega

/-- Little-endian radix-four digit value. -/
def digitValue : List Nat → Nat
  | [] => 0
  | c::cs => c+4*digitValue cs

theorem digitRange (k a : Nat) (ha : a < 4^k) :
    ∃ cs : List Nat, cs.length = k ∧
      (∀ c ∈ cs, 3 ≤ c ∧ c ≤ 6) ∧ digitValue cs = (4^k-1)+a := by
  induction k generalizing a with
  | zero =>
    have hz : a = 0 := by simp at ha; omega
    subst a
    exact ⟨[], rfl, by simp, by simp [digitValue]⟩
  | succ k ih =>
    have hp : 0 < 4^k := Nat.pow_pos (by decide)
    have hq : a/4 < 4^k := by
      rw [Nat.pow_succ] at ha
      omega
    obtain ⟨cs, hlen, hall, hval⟩ := ih (a/4) hq
    refine ⟨(3+a%4)::cs, by simp [hlen], ?_, ?_⟩
    · intro c hc
      simp only [List.mem_cons] at hc
      rcases hc with h | h
      · subst c; omega
      · exact hall c h
    · simp only [digitValue, hval, Nat.pow_succ]
      omega

#print axioms constantDemand
#print axioms oddRadixRatio
#print axioms evenRadixRatio
#print axioms demandOdd
#print axioms demandStep
#print axioms digitRange

end DoubleExponentialPeriods41
