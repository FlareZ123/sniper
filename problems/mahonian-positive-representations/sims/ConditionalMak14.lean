import Std.Tactic

namespace ConditionalMak14

theorem noBoundedEndpointExchange (m B x y : Int)
    (hm : B < m+1) (hb1 : x-y ≤ B) (hb2 : y-x ≤ B)
    (h : x=y ∨ x-y=m+1 ∨ y-x=m+1) : x=y := by omega

theorem edgeTable (a b c d e f : Int)
    (hl : a-b=e-f) (hr : c-e=b-d) :
    ∃ r l p q : Int,
      a=p+r+l ∧ b=p+r ∧ c=q+r+l ∧
      d=p ∧ e=q+l ∧ f=q := by
  refine ⟨b-d,a-b,d,f,?_⟩
  omega

theorem survivorCollapse (m l r tail : Int)
    (h : l=0 ∨ l=1) :
    (2-4*l-r)+(m-3-tail)-(m-4)*l = (m-1)*(1-l)-(l+r+tail) := by
  rcases h with h | h <;> subst l <;> omega

theorem rightEqBoth (q t k kp power prev curr next : Nat)
    (h1 : kp=k+power) :
    kp*(t*prev+(q+t)*curr+q*next) =
      t*k*prev+(q*k+t*kp)*curr+q*kp*next+t*power*prev+q*power*curr := by
  rw [h1]
  simp only [Nat.mul_add, Nat.add_mul]
  ac_rfl

theorem sourceEquality (E R : Nat → Nat) (h : ∀ i,E i=R i) (j : Nat) :
    R (j+1)+E j=R (j+1)+R j := by rw [h j]

theorem historiesEqual (E R A B : Nat → Nat → Nat)
    (eqER : ∀ n j, E n j=R n j)
    (base : ∀ j,A 0 j=B 0 j)
    (K : Nat → (Nat → Nat) → Nat → Nat)
    (ha : ∀ n j,A (n+1) j=K n (A n) j+R n j+ (if j=0 then 0 else R n (j-1)))
    (hb : ∀ n j,B (n+1) j=K n (B n) j+R n j+ (if j=0 then 0 else E n (j-1))) :
    ∀ n j,A n j=B n j := by
  intro n
  induction n with
  | zero => exact base
  | succ n ih =>
    intro j
    have H : A n=B n := funext ih
    rw [ha,hb,H,eqER]

#print axioms noBoundedEndpointExchange
#print axioms edgeTable
#print axioms survivorCollapse
#print axioms rightEqBoth
#print axioms sourceEquality
#print axioms historiesEqual
end ConditionalMak14
