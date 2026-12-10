import Std

namespace NBCubicHuffman47

def f (n a : Rat) : Rat := a*(n-a)
def g (n a : Rat) : Rat := 6*a*(n-a)+5*a*(n-4-a)

theorem extra_chain_cost (n : Rat) : g n 9-g n 5=44*n-696 := by unfold g; grind

theorem side_5 (n : Rat) : 2*f n 9-(f n 13+f n 5)=32 := by unfold f; grind

theorem side_11 (n : Rat) : f n 9+f n 15+f n 9+f n 5-(f n 13+f n 11+2*f n 5)=4*n-72 := by unfold f; grind

theorem side_17 (n : Rat) : 2*f n 9+f n 21-(f n 13+f n 17+f n 5)=4*n-120 := by unfold f; grind

theorem side_23 (n : Rat) : f n 15+f n 21+f n 11+2*f n 9+3*f n 5-(f n 13+f n 23+2*f n 11+4*f n 5)=2*n+16 := by unfold f; grind

theorem split_5 (n : Rat) (h : 24≤n) : g n 9-g n 5>6*32 := by unfold g; grind

theorem split_11 (n : Rat) (h : 24≤n) : g n 9-g n 5>6*(4*n-72) := by unfold g; grind

theorem split_17 (n : Rat) (h : 24≤n) : g n 9-g n 5>6*(4*n-120) := by unfold g; grind

theorem split_23 (n : Rat) (h : 36≤n) : g n 9-g n 5>6*(2*n+16) := by unfold g; grind

theorem augmented_merge (a b : Nat) : (2*a+1)+(2*b+1)+1=2*(a+b+1)+1 := by omega

theorem ratio_invariant (x y m M : Nat) (hx : x≤y) (hy : y≤m) (hM : M≤2*x) : max M (x+y)≤2*m := by omega

theorem mixed_regular_no_exception (a x : Nat) (h1 : 2*a≤x) (h2 : x≤2*a) : x=2*a := by omega

theorem no_new_current_scale (B x y : Nat) (hx : B≤x) (hy : B≤y) : 2*B≤x+y := by omega

theorem extra_single (n : Rat) : g n 5=30*(n-5)+25*(n-9) := by unfold g; grind

#print axioms extra_chain_cost
#print axioms side_5
#print axioms side_11
#print axioms side_17
#print axioms side_23
#print axioms split_5
#print axioms split_11
#print axioms split_17
#print axioms split_23
#print axioms augmented_merge
#print axioms ratio_invariant
#print axioms mixed_regular_no_exception
#print axioms no_new_current_scale
#print axioms extra_single
end NBCubicHuffman47
