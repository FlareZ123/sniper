import Std
namespace CarryConull18

-- The digit inequality in the original counterexample is also sufficient.
-- This is exact for every integer pair count, not just for small net counts.
theorem digit_realize (M n m : Int)
    (hM : 0 ≤ M) (hn : 0 ≤ n) (hnr : n ≤ 2*M+1)
    (hmn : m ≤ n) (hmn' : -m ≤ n)
    (hmd : m ≤ 2*M+1-n) (hmd' : -m ≤ 2*M+1-n) :
    ∃ p q e : Int, 0 ≤ p ∧ p ≤ M ∧ 0 ≤ q ∧ q ≤ M ∧
      0 ≤ e ∧ e ≤ 1 ∧ p-q=m ∧ p+q+e=n := by
  let e : Int := (n-m)%2
  let p : Int := (n-e+m)/2
  let q : Int := (n-e-m)/2
  refine ⟨p,q,e,?_⟩
  dsimp [p,q,e]
  omega

-- Clamp the desired digit into the feasible interval; the new carry
-- is no larger in absolute value than the previous depth bound.
theorem clamp_digit (r x d : Int)
    (hd : 0 ≤ d) (hr : 2*d ≤ r-1) (hx : 0 ≤ x) (hxr : x ≤ r-1) :
    ∃ n : Int, d ≤ n ∧ n ≤ r-1-d ∧ -d ≤ n-x ∧ n-x ≤ d ∧
      (d ≤ x ∧ x ≤ r-1-d → n=x) := by
  by_cases h : x < d
  · exact ⟨d,by omega,by omega,by omega,by omega,by omega⟩
  · by_cases h' : x > r-1-d
    · exact ⟨r-1-d,by omega,by omega,by omega,by omega,by omega⟩
    · exact ⟨x,by omega,by omega,by omega,by omega,by omega⟩

-- If the original target digit is two positions away from both ends,
-- any successive carries in {-1,0,1} are realizable with m=-old carry.
theorem arbitrary_unit_transition (r x a b : Int)
    (hx : 2 ≤ x) (hxr : x ≤ r-3)
    (ha : -1 ≤ a) (ha' : a ≤ 1) (hb : -1 ≤ b) (hb' : b ≤ 1) :
    let n := x+b; let m := -a
    0 ≤ n ∧ n ≤ r-1 ∧ m ≤ n ∧ -m ≤ n ∧
      m ≤ r-1-n ∧ -m ≤ r-1-n ∧ b = r*(a+m)+n-x := by
  dsimp
  simp
  omega

-- Initial capacity: R_{k+1}=4/a_k, represented by d=1/a_k.
theorem initial_capacity (d c : Int)
    (hd : 2 ≤ d) (hc : -d-1 ≤ c) (hc' : c ≤ d+1) :
    c ≤ (4*d-2)/2 ∧ -c ≤ (4*d-2)/2 := by omega

#print axioms digit_realize
#print axioms clamp_digit
#print axioms arbitrary_unit_transition
#print axioms initial_capacity
end CarryConull18
