import Std
namespace AdjacencyExclusive26

theorem quadratic_bound (a d : Int) : 4*(d*(a-d)) ≤ a*a := by
  have h : 0 ≤ (a-2*d)*(a-2*d) := by
    by_cases h : 0 ≤ a-2*d
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  grind

theorem necessary_palette (q s d : Int) (hq : 1 ≤ q) (hs : 1 ≤ s)
    (h : s*q ≤ d*(q-1-d)) : 4*s+2 ≤ q := by
  by_cases hn : 4*s+2 ≤ q
  · exact hn
  have hsmall : q-1 ≤ 4*s := by omega
  have hnonneg : 0 ≤ q-1 := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hsmall hnonneg
  have h2 := quadratic_bound (q-1) d
  grind

theorem equality_degrees (s d : Int) (_hs : 1 ≤ s)
    (h : s*(4*s+2) ≤ d*(4*s+1-d)) : d=2*s ∨ d=2*s+1 := by
  have hfact : (d-2*s)*(d-2*s-1) ≤ 0 := by grind
  by_cases hd : d ≤ 2*s
  · have hnot : ¬ d < 2*s := by
      intro hlt
      have hp : 0 < (2*s-d)*(2*s+1-d) := Int.mul_pos (by omega) (by omega)
      grind
    exact Or.inl (by omega)
  · have hnot : ¬ 2*s+1 < d := by
      intro hlt
      have hp : 0 < (d-2*s)*(d-2*s-1) := Int.mul_pos (by omega) (by omega)
      omega
    exact Or.inr (by omega)

theorem propagation_deficit (s d : Nat) (hs : 1 ≤ s)
    (hd : d=2*s ∨ d=2*s+1) (h : d-1 ≤ s) : s=1 ∧ d=2 := by omega

theorem integer_consecutive_nonneg (x : Int) : 0 ≤ x*(x+1) := by
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx (by omega)
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem critical_overlap (s d defect overlap : Int)
    (h : s*(4*s) ≤ d*(4*s-1-d)+defect+overlap) :
    2*s ≤ defect+overlap := by
  have h0 := integer_consecutive_nonneg (d-2*s)
  grind

theorem next_overlap (s d defect overlap : Int)
    (h : s*(4*s+1) ≤ d*(4*s-d)+defect+overlap) :
    s ≤ defect+overlap := by
  have h0 := quadratic_bound (4*s) d
  grind

def seq (s : Nat) : Nat → Int
  | 0 => 2
  | 1 => 4*(s:Int)+1
  | n+2 => (4*(s:Int)+1)*seq s (n+1) - (s:Int)*(4*(s:Int)+2)*seq s n

theorem seq_closed (s n : Nat) : seq s n = (2*(s:Int))^n + (2*(s:Int)+1)^n := by
  match n with
  | 0 => rfl
  | 1 => simp [seq, Int.pow_succ]; omega
  | n+2 =>
    rw [seq, seq_closed s n, seq_closed s (n+1)]
    simp only [Int.pow_succ]
    grind
termination_by n

#print axioms quadratic_bound
#print axioms necessary_palette
#print axioms equality_degrees
#print axioms propagation_deficit
#print axioms seq_closed
#print axioms critical_overlap
#print axioms next_overlap
end AdjacencyExclusive26
