import Std

namespace PairFamily46

-- Algebra behind the incidence quadratic, valid for arbitrary values of the
-- two consecutive geometric sums at r and r^(-1).
theorem incidence (s t u v X : Rat) (h : (s-u)*(t-v)=1) :
    (s*X-u)*(t*X-v) = (s*t)*X^2+(1-s*t-u*v)*X+u*v := by grind

-- Quadratic Sylvester resultant once the first quadratic splits.
theorem resultant_split (a u v A B C : Rat) :
    (a*C-A*(a*u*v))^2 -
      (a*B-A*(-a*(u+v)))*((-a*(u+v))*C-B*(a*u*v)) =
    a^2*(A*u^2+B*u+C)*(A*v^2+B*v+C) := by grind

-- Small exceptional fibers have too few vertices even for the smaller of
-- the two valencies. These inequalities are uniform for every n >= 5.
theorem small_fiber_johnson (n : Nat) (h : n≥5) : n/2 < 2*(n-2)+1 := by omega

theorem small_fiber_kneser (n : Nat) (h : n≥5) : n/2 < (n-2)*(n-3)/2+1 := by
  have h1 : n-2 ≥ 3 := by omega
  have h2 : n-3 ≥ 2 := by omega
  have hp : (n-2)*2 ≤ (n-2)*(n-3) := Nat.mul_le_mul_left _ h2
  omega

-- Degree identity for the three factors of the invariant equality numerator.
theorem degree_sum (n : Nat) (h : n≥5) :
    1+2*(n-2)+(n-2)*(n-3)/2=n*(n-1)/2 := by
  have h1 : (n-2)*(n-3)+2*(1+2*(n-2))=n*(n-1) := by
    obtain ⟨k,rfl⟩ : ∃ k : Nat, n=k+5 := ⟨n-5,by omega⟩
    have e1 : k+5-2=k+3 := by omega
    have e2 : k+5-3=k+2 := by omega
    have e3 : k+5-1=k+4 := by omega
    rw [e1,e2,e3]
    grind
  omega

-- Exact arithmetic exclusion of a proper surviving simple cubic component
-- in a regular fiber with ten sheets, used in the independent A99 review.
theorem ten_sheet_obstruction (m k : Nat) (hm : 0<m) (hk : k≥4)
    (he : k%2=0) (h : m*k=10) : m=1 ∧ k=10 := by
  have hm' : m≤10 := by
    have e : m*1≤m*k := Nat.mul_le_mul_left m (by omega)
    omega
  have hk' : k≤10 := by
    have e : 1*k≤m*k := Nat.mul_le_mul_right k hm
    omega
  have table : ∀ a b : Fin 11, 0<a.val → b.val≥4 → b.val%2=0 → a.val*b.val=10 → a.val=1 ∧ b.val=10 := by decide
  exact table ⟨m,by omega⟩ ⟨k,by omega⟩ hm hk he h

-- Pair graph and collision of two distinct neighbors when natural sheets
-- 0 and 1 coalesce. The labels are ordered distinct natural endpoints.
structure Pair where
  a : Nat
  b : Nat
  deriving DecidableEq, Repr

def valid (n : Nat) (p : Pair) : Prop := p.a < p.b ∧ p.b < n

def share (p q : Pair) : Prop := p.a=q.a ∨ p.a=q.b ∨ p.b=q.a ∨ p.b=q.b

def johnson (p q : Pair) : Prop := p≠q ∧ share p q

def kneser (p q : Pair) : Prop := ¬ share p q

def merge (i : Nat) : Nat := if i=1 then 0 else i

def collapse (p : Pair) : Pair := ⟨merge p.a, merge p.b⟩

theorem johnson_collision (n : Nat) (h : n≥5) :
    ∃ p q r : Pair, valid n p ∧ valid n q ∧ valid n r ∧ q≠r ∧
      johnson p q ∧ johnson p r ∧ collapse q=collapse r := by
  refine ⟨⟨0,1⟩,⟨0,2⟩,⟨1,2⟩,?_,?_,?_,?_,?_,?_,?_⟩
  all_goals simp [valid,johnson,share,collapse,merge] <;> omega

theorem kneser_collision (n : Nat) (h : n≥5) :
    ∃ p q r : Pair, valid n p ∧ valid n q ∧ valid n r ∧ q≠r ∧
      kneser p q ∧ kneser p r ∧ collapse q=collapse r := by
  refine ⟨⟨2,3⟩,⟨0,4⟩,⟨1,4⟩,?_,?_,?_,?_,?_,?_,?_⟩
  all_goals simp [valid,kneser,share,collapse,merge] <;> omega

-- For any surjective specialization preserving edges, connectedness
-- descends. No assumption of injectivity at the critical fiber.
inductive Reach {V : Type} (e : V → V → Prop) (x : V) : V → Prop
  | refl : Reach e x x
  | step {y z : V} : Reach e x y → e y z → Reach e x z

theorem map_path {V W : Type} (e : V → V → Prop) (f : W → W → Prop)
    (s : V → W) (hm : ∀ x y, e x y → f (s x) (s y)) {x y : V}
    (h : Reach e x y) : Reach f (s x) (s y) := by
  induction h with
  | refl => exact Reach.refl
  | step h he ih => exact Reach.step ih (hm _ _ he)

theorem connected_specialization {V W : Type} (e : V → V → Prop) (f : W → W → Prop)
    (s : V → W) (hs : ∀ w, ∃ v, s v=w) (hm : ∀ x y, e x y → f (s x) (s y))
    (hc : ∀ x y, Reach e x y) : ∀ x y, Reach f x y := by
  intro x y
  obtain ⟨a,rfl⟩ := hs x
  obtain ⟨b,rfl⟩ := hs y
  exact map_path e f s hm (hc a b)

-- Explicit alternative Petersen witness (n=5).
def a5 (z : Rat) : Rat := z^4+2*z^3-z^2-2*z+1

def a4 (z : Rat) : Rat := z^3+2*z^2

def b5 (z : Rat) : Rat := 1-a5 z-a4 z

def A5 (z : Rat) : Rat := -z^4*(z+2)^2

def B5 (z : Rat) : Rat := (z^2+z-1)^5

def J5 (z w : Rat) : Rat :=
  w^6*z^3+2*w^6*z^2+w^5*z^4+5*w^5*z^3+7*w^5*z^2+2*w^5*z+
  w^4*z^5+5*w^4*z^4+6*w^4*z^3+3*w^4*z^2+6*w^4*z+w^4+
  w^3*z^6+5*w^3*z^5+6*w^3*z^4-5*w^3*z^3-11*w^3*z^2+4*w^3+
  2*w^2*z^6+7*w^2*z^5+3*w^2*z^4-11*w^2*z^3-15*w^2*z^2-8*w^2*z+4*w^2+
  2*w*z^5+6*w*z^4-8*w*z^2+z^4+4*z^3+4*z^2

def K5 (z w : Rat) : Rat := z^3*w^3+2*z^2*w^3+2*z^3*w^2+3*z^2*w^2-2*z*w^2-2*z^2*w-3*z*w+z+w

set_option maxHeartbeats 0 in
theorem n5_resultant (z w : Rat) :
    (a5 z*a4 w-a5 w*a4 z)^2-
    (a5 z*b5 w-a5 w*b5 z)*(b5 z*a4 w-b5 w*a4 z)=(z-w)^2*J5 z w := by
  simp [a5,a4,b5,J5]
  grind

set_option maxHeartbeats 0 in
theorem n5_invariant (z w : Rat) : A5 z*B5 w-B5 z*A5 w=(z-w)*J5 z w*K5 z w := by
  simp [A5,B5,J5,K5]
  grind

end PairFamily46

#print axioms PairFamily46.incidence
#print axioms PairFamily46.resultant_split
#print axioms PairFamily46.small_fiber_johnson
#print axioms PairFamily46.small_fiber_kneser
#print axioms PairFamily46.degree_sum
#print axioms PairFamily46.ten_sheet_obstruction
#print axioms PairFamily46.johnson_collision
#print axioms PairFamily46.kneser_collision
#print axioms PairFamily46.connected_specialization
#print axioms PairFamily46.n5_resultant
#print axioms PairFamily46.n5_invariant
