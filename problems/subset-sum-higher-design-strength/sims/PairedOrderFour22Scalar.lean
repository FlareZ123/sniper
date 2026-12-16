import Std
namespace PairedOrderFour22

theorem large_index_bounds (n k : Nat) (hn:512<=n) (hk:86<=k) (hr:k<=n/2-1) (hm:n%4=0) (he:k%2=0) :
  11 <= (k-2)/4-(k-1)/8 ∧
  (k-2)/4-(k-1)/8+11 <= n/4-2-n/8 := by omega

theorem large_top (n : Nat) (hn:512<=n) (hm:n%4=0) :
  13*n <= 128*(n/4-2-n/8-10) := by omega

theorem coefficient_range (n k : Nat) (hn:512<=n) (hk:k<=n/2-1) :
  2*((k-1)/8)<=n/8 := by omega

theorem polynomial_degree (k : Nat) (hk:10<=k) :
  (k-1)/8 <= (k-2)/4 ∧ (k-1)/12+1 <= (k-2)/4 := by omega

theorem large_constant :
  39916800 * 33^4 * 128^11 < (24:Nat)*13^11*512^6*64^4 := by decide

theorem triple_layer_margin (n t : Nat) (hn:512<=n) (ht:9<=t) :
  81*t+216 < (n-3)*t := by
  have h : 509*t <= (n-3)*t := Nat.mul_le_mul_right t (by omega)
  omega

theorem low_k6_mass (n D : Nat) (hD:D<=132) (hn:n/2-2<=D) (he:n%2=0) : n<=268 := by omega

theorem low_k8_mass (n D : Nat) (hD:D<=284) (hn:n/2-2<=D) (he:n%2=0) : n<=572 := by omega

theorem low_k8_split (n : Nat) (h:512<=n) (h1:n<=572)
  (h2:n<=404 ∨ n<=380 ∨ 980<=n) : False := by omega

#print axioms large_index_bounds
#print axioms large_top
#print axioms coefficient_range
#print axioms polynomial_degree
#print axioms large_constant
#print axioms triple_layer_margin
#print axioms low_k6_mass
#print axioms low_k8_mass
#print axioms low_k8_split
end PairedOrderFour22
