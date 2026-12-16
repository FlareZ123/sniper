import Std

/-! Arithmetic checks for the two analytic arguments. This is deliberately
    not claimed as formal verification of HCIZ or the probabilistic steps. -/
namespace SeparatedRates

 theorem tableau_index (r i j v : Nat) (hr : 1 <= r)
    (_hi : 1 <= i) (hir : i <= r) (hj : 1 <= j) (hv : i <= v) :
    1 <= v+j-i ∧ v <= (v+j-i)+(r-1) := by omega

 theorem minority_even (m p : Nat) (hp : p <= m) (hm : m % 2 = 0) :
    m/2 - (m-p)/2 = (p+1)/2 := by omega

 theorem minority_odd (m p : Nat) (hp : p <= m) (hm : m % 2 = 1) :
    (m+1)/2 - (m-p+1)/2 = (p+1)/2 := by omega

 theorem top_cancellation (p : Nat) :
    p <= 2*((p+1)/2) ∧ 2*((p+1)/2)-p <= 1 := by omega

 theorem remaining_degree (m p r : Nat) (hp : p <= m) (hr : m+1 <= r) :
    m-p < r-(p+1)/2 := by omega

 theorem majority_dimension (r k u : Nat) (hu : u <= k) (hk : k <= r) :
    (r-u)-(k-u) = r-k := by omega

 theorem peel_real_rank (m d : Nat) (hd : 2*m+3 <= d) :
    3 <= d-2*m := by omega

 theorem peel_quaternion_rank (m d : Nat) (_hm : m % 2 = 0)
    (hd : m/2+2 <= d) : 2 <= d-m/2 := by omega

end SeparatedRates
