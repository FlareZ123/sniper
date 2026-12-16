import Std

namespace PairedUniversal99

theorem four_length_identity (x y z : Int) :
    4*(x+2*y+z)-2*(x+4*y+z)-2*(x+3*y+2*z)+(x+6*y+2*z) = x := by omega

theorem four_length_gap (x y z d : Int) (hd : 0 < d)
    (hx : x >= 9*d ∨ x <= -9*d) :
    x+2*y+z >= d ∨ x+2*y+z <= -d ∨
    x+4*y+z >= d ∨ x+4*y+z <= -d ∨
    x+3*y+2*z >= d ∨ x+3*y+2*z <= -d ∨
    x+6*y+2*z >= d ∨ x+6*y+2*z <= -d := by omega

-- A bridge of a cap must separate both deleted terminal pairs.
theorem bridge_both_pairs (l r : Nat) (hl : l <= 1) (hr : r <= 1)
    (hrest : 3 <= 1+l+r) : l=1 ∧ r=1 := by omega

-- A two-edge internal cap cut must split at least one pair.
theorem two_cut_some_pair (l r : Nat) (hrest : 3 <= 2+l+r) : 1 <= l+r := by omega

-- When a bridge-cut cap is adjacent to monochromatic port pairs, at least
-- one crossing at each end is necessary, already giving total cost 3.
theorem bridge_boundary (a b : Nat) (ha : 1 <= a) (hb : 1 <= b) : 3 <= 1+a+b := by omega

-- For the paired marked-core expansion, total-degree truncation dominates
-- the height of the external count tensor and the common filter.
theorem paired_cutoff (d n : Nat) (hn : 2 <= n) :
    4*(6*n+15*d+14) < (200*d+200)*n+1 := by
  have hdn : d*2 <= d*n := Nat.mul_le_mul_left d hn
  grind

-- Finite-order exact residue certificates. Counts are integers from the
-- pinned exhaustive cube lattice enumeration and exact trace evaluation.
-- This checks the entire 35-value table's modular reduction, not the count
-- enumeration itself.
theorem residues4 : 324385728 % 5 = 3 ∧ 325184736 % 5 = 1 := by decide

theorem residues8 : 7892622197352585648 % 5 = 3 ∧
    7892618619944127632 % 5 = 2 ∧ 7892611419612104976 % 5 = 1 := by decide

theorem residues9 : 282615945622679183328 % 5 = 3 ∧ 282615945864178034736 % 5 = 1 := by decide

theorem residues12 : 1226000249711668193746592 % 3 = 2 ∧ 1226000251243837342959072 % 3 = 0 := by decide

theorem residues16 : 3583803180378297372798513872 % 23 = 1 ∧
    3583803183435831096706239984 % 23 = 6 ∧
    3583803183435830250725500848 % 23 = 11 ∧
    3583803189550273097715064752 % 23 = 15 ∧
    3583803201776656996309836720 % 23 = 14 := by decide

theorem residues18 : 86218614364511717999415125344 % 5 = 4 ∧
    86218614364520410147084672960 % 5 = 0 := by decide

theorem residues20 : 1431810548509628658597455011136 % 7 = 4 ∧
    1431810548795331904330900432736 % 7 = 2 := by decide

theorem residues24 : 173028228136567838508610574113392 % 5 = 2 ∧
    173028228145832920740347648991664 % 5 = 4 ∧
    173028228164362988840732995559536 % 5 = 1 := by decide

theorem residues25 : 500957846486523528027213346863856 % 3 = 1 ∧
    500957846486523528027339319431696 % 3 = 0 := by decide

theorem residues27 : 3682701236135237756690217739546584 % 5 = 4 ∧
    3682701236135239903753287207451848 % 5 = 3 ∧
    3682701236135246344942495616644536 % 5 = 1 := by decide

theorem residues28 : 9415120246703998330437254643237600 % 7 = 6 ∧
    9415120246862821141173559812742080 % 7 = 2 := by decide

theorem residues32 : 289646098937651723452870333189397520 % 19 = 1 ∧
    289646098939413889953036243249728688 % 19 = 13 ∧
    289646098939413889951855948032765296 % 19 = 11 ∧
    289646098942938219925320344798569584 % 19 = 4 ∧
    289646098942938219922959755570384880 % 19 = 9 ∧
    289646098949986867757697245451084272 % 19 = 8 ∧
    289646098964084114978403575706359280 % 19 = 17 := by decide

#print axioms four_length_identity
#print axioms four_length_gap
#print axioms bridge_both_pairs
#print axioms two_cut_some_pair
#print axioms bridge_boundary
#print axioms paired_cutoff
#print axioms residues4
#print axioms residues8
#print axioms residues9
#print axioms residues12
#print axioms residues16
#print axioms residues18
#print axioms residues20
#print axioms residues24
#print axioms residues25
#print axioms residues27
#print axioms residues28
#print axioms residues32
end PairedUniversal99
