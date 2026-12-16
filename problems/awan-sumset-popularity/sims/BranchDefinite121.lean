import Std
namespace BranchDefinite121
theorem group_difference (p q : Rat) :
    p-(-q)=p+q ∧ p-0=p ∧ 0-(-q)=q := by grind
theorem three_patterns (a b c : Rat)
    (h1 : a-b-c=0) (h2 : a+b-c=0) (h3 : a+b+c=0) :
    a=0 ∧ b=0 ∧ c=0 := by grind
theorem third_group_separate (s t : Rat) (hs : s≠0) (ht : t≠0)
    (hst : t+s≠0) : t≠-s ∧ -s≠0 ∧ t≠0 := by grind
theorem star_form (j rX rY sX sY : Rat) :
    (rX+(j+1)*sX)+(rY+j*sY) = (rX+rY+sX)+j*(sX+sY) := by grind
theorem rat_mul_pow (a b : Rat) (m : Nat) : (a*b)^m = a^m*b^m := by
  induction m with
  | zero => simp
  | succ n ih => rw [Rat.pow_succ, ih, Rat.pow_succ, Rat.pow_succ]; grind
theorem disjoint_power (a b u w : Rat) (m : Nat) (h : u=0 ∨ w=0) :
    (a*u+b*w)^(m+1) = a^(m+1)*u^(m+1)+b^(m+1)*w^(m+1) := by
  rcases h with h | h <;> subst_vars <;> rw [Rat.pow_succ, Rat.pow_succ, Rat.pow_succ] <;> simp only [Rat.mul_zero, Rat.add_zero, Rat.zero_add] <;> rw [rat_mul_pow] <;> grind
#print axioms group_difference
#print axioms three_patterns
#print axioms third_group_separate
#print axioms star_form
#print axioms disjoint_power
end BranchDefinite121
