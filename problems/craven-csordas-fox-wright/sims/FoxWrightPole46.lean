import Std

namespace FoxWrightPole46

-- At the n-th positive numerator pole, cancellation requires a denominator
-- zero. Here n indexes the pole s=(n+1)/a; j indexes the denominator zero.
def Covered (a c d : Rat) (n : Nat) : Prop :=
  ∃ j : Nat, c * ((n : Rat)+1) = a * (d+1+(j : Rat))

-- If the first two numerator poles are covered, the two integer indices
-- differ by a positive integer q, with c=a*q and d=q-1-j0.
theorem first_two (a c d : Rat) (ha : 0 < a) (hc : 0 < c)
    (h0 : Covered a c d 0) (h1 : Covered a c d 1) :
    ∃ q j : Nat, 0 < q ∧ c = a*(q : Rat) ∧
      (q : Rat) = d+1+(j : Rat) := by
  obtain ⟨j0, hj0⟩ := h0
  obtain ⟨j1, hj1⟩ := h1
  simp at hj0 hj1
  have hdiff : c = a*((j1 : Rat)-(j0 : Rat)) := by grind
  have hj : j0 < j1 := by
    by_cases hn : j0 < j1
    · exact hn
    · exfalso
      have hjle : j1 ≤ j0 := by omega
      have hcast : (j1 : Rat) ≤ (j0 : Rat) := by exact_mod_cast hjle
      have hh := Rat.mul_nonneg (show 0 ≤ a by grind) (show 0 ≤ (j0 : Rat)-(j1 : Rat) by grind)
      grind
  have hq : (j1-j0 : Nat) > 0 := by omega
  have hsum : (j1-j0)+j0=j1 := Nat.sub_add_cancel (by omega)
  have hsumRat := congrArg (fun n : Nat => (n : Rat)) hsum
  push_cast at hsumRat
  have hcast : ((j1-j0 : Nat) : Rat) = (j1 : Rat)-(j0 : Rat) := by grind
  refine ⟨j1-j0,j0,hq,?_,?_⟩
  · rw [hcast]; exact hdiff
  · have hh : a*((j1 : Rat)-(j0 : Rat)-(d+1+(j0 : Rat))) = 0 := by grind
    have hz : (j1 : Rat)-(j0 : Rat)-(d+1+(j0 : Rat)) = 0 := by grind
    grind

-- The arithmetic progression condition is also sufficient at every pole.
theorem covers_all (a c d : Rat) (q j0 : Nat)
    (hc : c = a*(q : Rat)) (hd : (q : Rat) = d+1+(j0 : Rat)) :
    ∀ n : Nat, Covered a c d n := by
  intro n
  refine ⟨j0+q*n, ?_⟩
  push_cast
  grind

-- Exact classification of complete coverage of a single pole grid.
theorem coverage_iff (a c d : Rat) (ha : 0 < a) (hc : 0 < c) :
    (∀ n : Nat, Covered a c d n) ↔
    ∃ q j : Nat, 0 < q ∧ c = a*(q : Rat) ∧
      (q : Rat) = d+1+(j : Rat) := by
  constructor
  · intro h
    exact first_two a c d ha hc (h 0) (h 1)
  · intro h
    obtain ⟨q,j,hq,hc',hd⟩ := h
    exact covers_all a c d q j hc' hd

-- Exact positive pole location shared by two numerator grids.
theorem shared_pole_witness (a b c : Rat) (p q : Nat)
    (ha : 0 < a) (_hp0 : 0 < p) (hq0 : 0 < q)
    (hp : c = a*(p : Rat)) (hq : c = b*(q : Rat)) :
    ∃ s : Rat, 0 < s ∧ a*s=(q : Rat) ∧ b*s=(p : Rat) := by
  let s : Rat := (q : Rat)/a
  have hqa : s*a = (q : Rat) := Rat.div_mul_cancel (by grind)
  have hqpos : (0 : Rat) < (q : Rat) := Rat.natCast_pos.mpr hq0
  have hsp : 0 < s := by
    by_cases h : 0 < s
    · exact h
    · exfalso
      have hh := Rat.mul_nonneg (show 0 ≤ a by grind) (show 0 ≤ -s by grind)
      grind
  have h := calc
    a*(b*s-(p : Rat)) = b*(s*a)-a*(p : Rat) := by grind
    _ = 0 := by grind
  have hs : b*s-(p : Rat)=0 := by grind
  exact ⟨s,hsp,by grind,by grind⟩

-- If both numerator grids are individually covered, a common positive pole
-- remains. An analytic denominator zero of multiplicity one cannot cancel
-- the two simultaneous simple numerator poles.
theorem two_grids_overlap (a b c d : Rat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hA : ∀ n : Nat, Covered a c d n)
    (hB : ∀ n : Nat, Covered b c d n) :
    ∃ s : Rat, ∃ p q : Nat, 0 < s ∧ 0 < p ∧ 0 < q ∧
      a*s=(q : Rat) ∧ b*s=(p : Rat) := by
  obtain ⟨p,j,hp0,hp,hj⟩ := (coverage_iff a c d ha hc).mp hA
  obtain ⟨q,k,hq0,hq,hk⟩ := (coverage_iff b c d hb hc).mp hB
  obtain ⟨s,hs,h1,h2⟩ := shared_pole_witness a b c p q ha hp0 hq0 hp hq
  exact ⟨s,p,q,hs,hp0,hq0,h1,h2⟩

-- Nonnegative d means the integer offset cannot exceed q-1.
theorem offset_bounds (d : Rat) (q j : Nat) (hd : 0 ≤ d)
    (h : (q : Rat) = d+1+(j : Rat)) : 1+(j : Rat) ≤ (q : Rat) := by grind

end FoxWrightPole46
#print axioms FoxWrightPole46.first_two
#print axioms FoxWrightPole46.covers_all
#print axioms FoxWrightPole46.coverage_iff
#print axioms FoxWrightPole46.two_grids_overlap
#print axioms FoxWrightPole46.shared_pole_witness
#print axioms FoxWrightPole46.offset_bounds
