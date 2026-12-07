import Std

namespace PaletteDeviation36

-- A negative support degree a+d changes the support spin by -2*d.
theorem support_spin (s a e d : Int) (h : s - 2*a = e) :
    s - 2*(a+d) + 2*d = e := by omega

-- The pinned residual degree is even and the original spin is compatible.
-- q is the residual red parity after the support assignment.
theorem residual_parity (s r a e p q d : Int)
    (hr : r % 2 = 0) (ha : s - 2*a = e)
    (hp : (e - (2*p-(s+r))) % 4 = 0)
    (hq : (q - (p-s+a+d)) % 2 = 0) :
    (q - (r/2+d)) % 2 = 0 := by omega

theorem residual_count (r d : Int) (hr : r % 2 = 0)
    (hlo : -(r/2) <= d) (hhi : d <= r/2) :
    0 <= r/2+d ∧ r/2+d <= r ∧ 2*(r/2+d)-r = 2*d := by omega

-- The dummy's positive token decreases degree, the complementary token
-- increases it. Both choices cost one incidence at the common dummy.
theorem signed_token_degree (a b x y k : Int)
    (h : k+x+(b-y)=a+b) : k = a+y-x := by omega

theorem signed_token_bound (x y b : Int) (hx : 0<=x ∧ x<=b)
    (hy : 0<=y ∧ y<=b) :
    -b <= y-x ∧ y-x <= b ∧ -(x+y)<=y-x ∧ y-x<=x+y := by omega

theorem signed_token_parity (x y : Int) : (y-x)%2 = (x+y)%2 := by omega

theorem token_budget_evenness (q n : Int) (h : n%2=q%2) :
    (q+n)%2=0 := by omega

-- The half-centered factor lemma has an even Lovasz deficit eta.
-- A doubled lower bound of -3 rules out every negative even eta.
theorem even_deficit (eta : Int) (h : eta%2=0) (bound : -3<=2*eta) :
    0<=eta := by omega

theorem reserve_slack (lam k b : Int) (hl : 2<=lam)
    (hk : k<=(lam+1)/2) (hb : b<=k) : -3<=lam-2-2*b := by omega

theorem one_token_slack (b : Int) (h : b<=1) : -3<= -2*b := by omega

-- If k units on each shore are required before deviations, the selected
-- bipartite degrees have equal totals, so imbalance demands corrections.
theorem shore_imbalance (a b x y u v : Int)
    (h : a+x=b+y) (hx : -u<=x ∧ x<=u) (hy : -v<=y ∧ y<=v) :
    -(u+v)<=a-b ∧ a-b<=u+v := by omega

theorem mixed_difference (d1 d2 e : Int) (h : (d1-d2)%4=2) :
    ((2*d1+e)-(2*d2+e))%8=4 := by omega

#print axioms support_spin
#print axioms residual_parity
#print axioms residual_count
#print axioms signed_token_degree
#print axioms signed_token_bound
#print axioms signed_token_parity
#print axioms token_budget_evenness
#print axioms even_deficit
#print axioms reserve_slack
#print axioms one_token_slack
#print axioms shore_imbalance
#print axioms mixed_difference

end PaletteDeviation36
