import Std
namespace LimitLaw77

theorem quadratic_moment (x y : Rat) (h : x+y=1) :
    1/2-x*y=(x*x+y*y)/2 := by grind

theorem quadratic_capacity (x y : Rat) (hx : 0<=x) (hy : 0<=y)
    (h : x+y=1) :
    0<=x*y ∧ x*y<=1/4 ∧ 1/4<=1/2-x*y ∧ 1/2-x*y<=1/2 := by
  have p := Rat.mul_nonneg hx hy
  have d : 0 <= (x-y)*(x-y) := by
    by_cases hxy : x<=y
    · have dd : 0<=y-x := by grind
      have := Rat.mul_nonneg dd dd
      grind
    · have dd : 0<=x-y := by grind
      exact Rat.mul_nonneg dd dd
  have hh : (x+y)*(x+y)=1 := by rw [h]; grind
  have he : (x-y)*(x-y)=1-4*x*y := by grind
  have hp : 0<=1-4*x*y := he ▸ d
  grind

theorem conjugate_discriminant (a b c : Rat) (ha : 2*a=1)
    (hc : c=a*a+b*b) : 4*c-1=4*b*b := by grind

def counts : Nat → Nat × Nat
  | 0 => (1,0)
  | n+1 => let (e,o) := counts n; (e+o,e+o)

def weights : Nat → Nat × Nat
  | 0 => (0,0)
  | n+1 => let (e,o) := counts n
           let (u,v) := weights n
           (u+v+o,u+v+e)

theorem counts_closed (n : Nat) : counts (n+1)=(2^n,2^n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [counts, ih]
    simp [Nat.pow_succ, Nat.mul_two]

theorem weights_closed (n : Nat) : weights (n+2)=((n+2)*2^n,(n+2)*2^n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have he : counts (n+2)=(2^(n+1),2^(n+1)) := counts_closed (n+1)
    change weights ((n+2)+1) = ((n+1+2)*2^(n+1),(n+1+2)*2^(n+1))
    rw [weights, he, ih]
    simp only [Nat.pow_succ]
    congr 1 <;> grind

theorem positive_surplus (Dg DL A budget delta : Rat)
    (ha : 0<A) (hb : 0<budget) (hg : Dg<= -A)
    (hl : 0<=DL) (he : DL<=Dg+budget*delta) : 0<delta := by
  by_cases hn : 0<delta
  · exact hn
  · have hd : 0<= -delta := by grind
    have hm := Rat.mul_nonneg (show 0<=budget by grind) hd
    grind

theorem surplus_multiply (Dg DL A budget delta : Rat)
    (hg : Dg<= -A) (hl : 0<=DL)
    (he : DL<=Dg+budget*delta) : A<=budget*delta := by grind

theorem two_block_bridge (s t z : Rat) :
    (1+s*z)*(1+t*z)-z*z=1+(s+t)*z+(s*t-1)*z*z := by grind

theorem two_block_degree (s t : Nat) (hs : 2<=s) (ht : 2<=t) : 1<s*t := by
  have h := Nat.mul_le_mul hs ht
  omega

#print axioms quadratic_moment
#print axioms quadratic_capacity
#print axioms conjugate_discriminant
#print axioms counts_closed
#print axioms weights_closed
#print axioms positive_surplus
#print axioms surplus_multiply
#print axioms two_block_bridge
#print axioms two_block_degree
end LimitLaw77
