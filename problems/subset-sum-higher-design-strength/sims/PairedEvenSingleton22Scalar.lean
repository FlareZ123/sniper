import Std
namespace PairedEvenSingleton22
-- All coefficient indices are natural numbers; N=floor(n/2).
theorem large_index_bounds (n k : Nat) (hn:512<=n) (hk:39<=k) (hr:k<=n/2-1) :
  10 <= (k-1)/2-(k-1)/4 ∧
  (k-1)/2-(k-1)/4+10 <= n/2-3-n/4 := by omega

theorem large_top (n : Nat) (hn:512<=n) :
  7*n <= 32*(n/2-3-n/4-9) := by omega

theorem large_degree (n k : Nat) (hn:512<=n) (hk:k<=n/2-1) :
  64*(k+3)<=33*n := by omega

theorem coefficient_range (n k : Nat) (hn:512<=n) (hk:k<=n/2-1) :
  2*((k-1)/4)<=n/4 := by omega

theorem degree_bound (k : Nat) (hk:6<=k) :
  (k-1)/4+1<=(k-1)/2 ∧ (k-1)/6+1<=(k-1)/2 := by omega

theorem large_constant :
  3628800 * 33^4 * 32^10 < (48:Nat)*7^10*512^4*64^4 := by decide

theorem large_q_margin (n q u : Nat) (hq:32<=q) (hu:u<=n) :
  32*(u-q)+32*(n-u)<=q*n := by
  have h : 32*n<=q*n := Nat.mul_le_mul_right n hq
  omega

#print axioms large_index_bounds
#print axioms large_top
#print axioms large_degree
#print axioms coefficient_range
#print axioms degree_bound
#print axioms large_constant
#print axioms large_q_margin
end PairedEvenSingleton22
