import Lean

/-! Signed-floor arithmetic for the surplus-shifted weighted profile bound.
The orbit formula and witness construction are analytic. -/
namespace WeightedProfiles27

theorem shifted_step (r z Q n B : Int) (hn : 1 <= n) :
    r-(r-(z+1)+Q)/n+B-(z+1) <= r-(r-z+Q)/n+B-z := by
  have h := Int.ediv_mul_add_emod (r-z+Q-1) n
  have hmod := Int.emod_lt_of_pos (r-z+Q-1) (by omega : 0<n)
  have hb : (r-z+Q)/n <= (r-z+Q-1)/n+1 := by
    apply (Int.ediv_le_iff_le_mul (by omega : 0<n)).2
    rw [Int.add_mul,Int.one_mul]
    omega
  have he : r-(z+1)+Q=r-z+Q-1 := by omega
  rw [he]
  omega

theorem surplus_truncate (e z m R : Int) (he : R <= e) (hz : z <= R+m) :
    -m <= e-z := by omega

theorem surplus_transfer (r K B e z m : Int) (he : m+e >= z) :
    r-K+B-m <= r-K+B+e-z := by omega

theorem lex_cost_exclusion (r L b B t : Int) (hb : b+1 <= B) (ht : t<=1) :
    r-L+b <= r-L+B-t := by omega

theorem lex_window_exclusion (n s Q Q' : Int) (hq : Q'<=Q)
    (hs : s<n-Q) : s<n-Q' := by omega

theorem gap_one (r L b : Int) : r-L+b-(r-L+b-1)=1 := by omega

example : (4:Nat)*27-5=103 := by decide
example : (4:Nat)*27=108 := by decide
example : (9:Nat)*32-6=282 := by decide

#print axioms shifted_step
#print axioms surplus_truncate
#print axioms surplus_transfer
#print axioms lex_cost_exclusion
#print axioms lex_window_exclusion
#print axioms gap_one
end WeightedProfiles27
