import Std

/-! Finite rank and atom budgets for the five-row common planar theorem.
Hilbert's theorem, real conic parametrization and the positive-moment
arguments are in the manuscript. -/
namespace PlanarNoSign35

theorem five_row_rank (m p b : Nat) (hm : 1 <= m) (hm5 : m <= 5)
    (hp : p <= 4) (hb : b = 0) : p + b + (m-1)*3 <= 16 := by omega

theorem symmetry_full (g : Nat) (hg : g <= 2) :
    6 + (3*g+3) < 21 := by omega

theorem symmetry_conic (g : Nat) (hg : g <= 2) :
    3*g+3-1 < 9 := by omega

theorem conic_rank (m : Nat) (hm : m <= 5) : 3*m+3-1 <= 17 := by omega

theorem one_pure_pigeonhole : ∀ a b c d e : Fin 4,
    a.val+b.val+c.val+d.val+e.val < 16 := by decide

theorem two_pure_pigeonhole : ∀ a b c d e : Fin 3,
    a.val+b.val+c.val+d.val+e.val < 15 := by decide

theorem save_one (n : Nat) (h : n <= 17) : n-5+4 <= 16 := by omega

theorem pure_line (m : Nat) (hm : m <= 5) : 2*m+3 <= 16 := by omega

theorem rank_three_counterexample : 6*3 > 16 ∧ 6+3-1 = 8 := by decide

#print axioms five_row_rank
#print axioms symmetry_full
#print axioms symmetry_conic
#print axioms conic_rank
#print axioms one_pure_pigeonhole
#print axioms two_pure_pigeonhole
#print axioms save_one
#print axioms pure_line
#print axioms rank_three_counterexample
end PlanarNoSign35
