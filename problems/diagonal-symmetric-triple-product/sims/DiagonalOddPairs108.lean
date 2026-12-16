import Lean
namespace DiagonalOddPairs108

-- The two red arcs of odd length L,K have total size equal to the base count.
theorem odd_sizes_balance (a b : Nat) (ha : a%2=1) (hb : b%2=1) :
    (a+b)%2=0 ∧ (a-1)/2+(b-1)/2=(a+b)/2-1 := by omega

theorem even_sizes_balance (a b : Nat) (ha : a%2=0) (hb : b%2=0)
    (ha' : 2≤a) (hb' : 2≤b) :
    (a-1)+(b+1)=a+b ∧ (a-2)/2+b/2=(a+b)/2-1 := by omega

-- If each color consists of one nontrivial cycle plus fixed points and both
-- sizes have the same parity, equal signs force equal fixed-count parity.
theorem fixed_parity (R B fR fB : Nat) (hR : fR<R) (hB : fB<B)
    (h : R%2=B%2) (hs : (R-fR-1)%2=(B-fB-1)%2) :
    fR%2=fB%2 := by omega

theorem parity_deletion (n fR fB : Nat) (hR : fR<n) (hB : fB<n)
    (hf : fR%2=fB%2) :
    let d:=fR%2
    d≤fR ∧ d≤fB ∧ (n-d-1)%2=(n-fR-1)%2 ∧
      (n-d-1)%2=(n-fB-1)%2 := by
  dsimp
  omega

-- With both partner labels present, an odd number of straight full bases
-- permits one deletion without losing a label.
theorem reserve_after_odd_delete (a b : Nat) (ha : 1≤a) (hb : 1≤b)
    (h : (a+b)%2=1) : 2≤a ∨ 2≤b := by omega

-- Two minority-two components put one double-visit base into each color.
theorem minority_two_fixed_balance (k l : Nat) (hk : 1≤k) (hl : 1≤l) :
    (k-1)+(l-1)=(l-1)+(k-1) := by omega

-- Long-run geometry for unequal antipodes in an odd cyclic word.
theorem odd_long_run_cut (m L q : Nat) (hm : 3≤m) (hL : m≤L)
    (hq : L+1≤q) (hq' : q≤2*m-2) :
    1≤q-m ∧ q-m≤L-2 := by omega

-- At length m-1, the antipodal point may be an endpoint of the long run.
theorem odd_border_cut (m q : Nat) (hm : 3≤m)
    (hq : m≤q) (hq' : q≤2*m-2) : q-m≤m-2 := by omega

-- For an even m, a long run of length at least m-1 supplies an interior
-- point at distance m-1 or m+1 from every interior point of its complement.
theorem even_long_run_cut (m L q : Nat) (hm : 6≤m) (hL : m-1≤L)
    (hq : L+1≤q) (hq' : q≤2*m-2) :
    (1≤q-(m-1) ∧ q-(m-1)≤L-2) ∨
    (1≤q-(m+1) ∧ q-(m+1)≤L-2) := by omega

theorem even_border_cut (m q : Nat) (hm : 6≤m)
    (hq : m≤q) (hq' : q≤2*m-3) :
    (1≤q-(m-1) ∧ q-(m-1)≤m-4) ∨
    (1≤q-(m+1) ∧ q-(m+1)≤m-4) := by omega

-- Equal endpoints in a run of length at least m give a mixed long interior.
theorem equal_near_cut (m L q : Nat) (hm : 4≤m) (hL : m≤L)
    (hq : L+1≤q) (hq' : q≤2*m-2) : 2≤q-(m-1) ∧ q-(m-1)≤L-1 := by omega

-- Rank-zero/full-cross even-size boundary: two explicit equal long cycles.
theorem zero_full_equal (a b : Nat) (ha : a%2=0) (hb : b%2=0)
    (ha' : 2≤a) (hb' : 2≤b) :
    2*(a/2+b/2)=a+b ∧ (a+b)-(a/2-1)=a/2+b+1 := by omega

#print axioms odd_sizes_balance
#print axioms even_sizes_balance
#print axioms fixed_parity
#print axioms parity_deletion
#print axioms reserve_after_odd_delete
#print axioms minority_two_fixed_balance
#print axioms odd_long_run_cut
#print axioms odd_border_cut
#print axioms even_long_run_cut
#print axioms even_border_cut
#print axioms equal_near_cut
#print axioms zero_full_equal
end DiagonalOddPairs108
