import Std

set_option warningAsError true

namespace LateAlternation96

def PairEq (a b c d : Nat) : Prop :=
  (a = c ∧ b = d) ∨ (a = d ∧ b = c)

def residues (a b c e i : Nat) : Nat :=
  if i=0 then b else if i=1 then a else if i=2 then b else if i=3 then c else e

/-- Relative indices are measured from t-3. A two-step crossing from
minimum <=t-2 to top >=t, where t is the first nonalternation, has
only one possible pair shape: M_(t-2) to M_t. -/
theorem late_boundary (a b c e l h L H : Nat)
    (_hab : a ≠ b) (hac : a ≠ c)
    (hl : l ≤ 1) (hle : l ≤ h) (hh : h ≤ l+1)
    (hLe : L ≤ H) (hHe : H ≤ L+1)
    (hhi : 3 ≤ H) (hstep : H ≤ h+2) (lstep : L ≤ l+2)
    (hp : PairEq (residues a b c e l) (residues a b c e h)
      (residues a b c e L) (residues a b c e H)) :
    l=1 ∧ h=2 ∧ L=3 ∧ H=4 := by
  have hL : l=0 ∨ l=1 := by omega
  have hH : h=1 ∨ h=2 := by omega
  have hU : L=2 ∨ L=3 := by omega
  have hV : H=3 ∨ H=4 := by omega
  rcases hL with hL | hL <;> rcases hH with hH | hH <;>
    rcases hU with hU | hU <;> rcases hV with hV | hV <;>
    subst l <;> subst h <;> subst L <;> subst H <;>
    simp [PairEq, residues] at hp ⊢ <;> omega

/-- The preceding mixed prefix at t-3 versus t-1 cannot have equal
unordered residues when t is the first nonalternation. -/
theorem late_prefix_conflict (a b c : Nat)
    (hac : a ≠ c) (hp : PairEq b a b c) : False := by
  rcases hp with h | h <;> omega

/-- The cut output l>=t-1 means rank >=2t-2. -/
theorem late_rank (l h t : Nat) (hl : t-1 ≤ l) (hh : l≤h) :
    2*t-2 ≤ l+h := by omega

/-- A fully alternating residue sequence separates a scalar pair
from a mixed pair of adjacent grades. -/
theorem scalar_mixed_distinct (a b c : Nat) (hab : a ≠ b) :
    ¬ PairEq c c a b := by
  intro h;rcases h with h | h <;> omega

/-- Distinct actual traces of the two unit-axis grade pairs. -/
theorem different_axis_traces (a b c : Int) (hac : a ≠ c) :
    a+b ≠ b+c := by omega

#print axioms late_boundary
#print axioms late_prefix_conflict
#print axioms late_rank
#print axioms scalar_mixed_distinct
#print axioms different_axis_traces
end LateAlternation96
