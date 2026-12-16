import Lean
namespace Unequal108

-- A balanced short odd path has f and g fixed points of the same parity.
theorem unequal_deletion (m f g : Nat) (hm : 12 ≤ m)
    (hp : f % 2 = g % 2) (hg : 2 ≤ g) :
    let t := f % 2
    t ≤ f ∧ t+2 ≤ g ∧ (m-1-t) = (m+1-(t+2)) ∧ (t+(t+2)) % 2 = 0 := by
  dsimp
  omega

-- A crossing base remains if fixed bases alone are removed. If all internal
-- pairs are straight and both labels occur, reserve one of each label.
theorem reserve_two_labels (a b d : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hd : d+2 ≤ a+b) :
    ∃ da db : Nat, da+db=d ∧ da<a ∧ db<b := by
  by_cases h : d < a
  · exact ⟨d,0,by omega,by omega,by omega⟩
  · exact ⟨a-1,d-(a-1),by omega,by omega,by omega⟩

-- If both opposite-parity half counts are >=2, absence of an eligible cut
-- forces the removed and inserted bits equal to the half-window parity.
theorem interior_step_zero (p a b : Nat) (ha : a=p) (hb : b=p) : b=a := by omega

-- Low strip: the removed bit equals parity. Two consecutive strict increases
-- at fixed other coordinate would require parity zero twice, impossible.
theorem low_strip_no_two_increases (A B : Nat)
    (h1 : (A+B)%2=0) (h2 : ((A+1)+B)%2=0) : False := by omega

theorem high_strip_no_two_increases (A B : Nat)
    (h1 : (A+B)%2=1) (h2 : ((A+1)+B)%2=1) : False := by omega

theorem middle_requires_two_steps (S a : Nat) (hS : 5 ≤ S) (ha : a=2) : a+1 < S-1 := by omega

-- With a unique unmatched antipodal pair and one straight in the other parity,
-- an odd short-window count at the omitted boundary cannot have complement <=1.
theorem singleton_other_contradiction (q a : Nat) (hq : 1 ≤ q)
    (ha : a=q ∨ a=q+1) (hp : a%2=1) : ¬ (2*q+1-a ≤ 1) := by omega

-- Long-run geometry: the two possible longer-arc pieces have total L+3 bits.
theorem long_run_pieces (m L p : Nat) (hm : 12 ≤ m) (hL : m-2 ≤ L)
    (hp : 3 ≤ p) (hp' : p ≤ L-2) :
    1 ≤ p-2 ∧ p-2 ≤ L-2 ∧ (6 ≤ p+1 ∨ 6 ≤ L-(p-2)) := by omega

theorem central_run_length (m L : Nat) (hm : 12 ≤ m) (hL : m-2 ≤ L) : 6 ≤ L-4 := by omega

-- The three base-cycle sizes in the explicit rank-(m-1) construction.
theorem near_full_gap_lengths (k b : Nat) (hk : 3 ≤ k) (hb : b < k-1) :
    1 ≤ b+1 ∧ 1 ≤ k-b-1 ∧ (b+1)+(k-b-1)=k ∧
    2*(b+1)+2*(k-b-1)=2*k := by omega

theorem near_full_boundary_lengths (k : Nat) (hk : 3 ≤ k) :
    1 ≤ k-1 ∧ 2+2*(k-1)=2*k := by omega

#print axioms unequal_deletion
#print axioms reserve_two_labels
#print axioms interior_step_zero
#print axioms low_strip_no_two_increases
#print axioms high_strip_no_two_increases
#print axioms middle_requires_two_steps
#print axioms singleton_other_contradiction
#print axioms long_run_pieces
#print axioms central_run_length
#print axioms near_full_gap_lengths
#print axioms near_full_boundary_lengths
end Unequal108
