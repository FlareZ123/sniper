import Std
set_option warningAsError true
namespace PowerSupport53

-- The carry term in the explicit class-two coordinate model.
-- We use integers so no assumption of primality is needed for these identities.
def carry (p x y : Int) : Int := (x+y)/p-x/p-y/p

theorem carry_cocycle (p x y z : Int) :
    carry p x y + carry p (x+y) z =
      carry p y z + carry p x (y+z) := by
  simp only [carry,Int.add_assoc]; omega

theorem carry_symmetric (p x y : Int) : carry p x y=carry p y x := by
  unfold carry
  rw [Int.add_comm x y]
  omega

theorem carry_shift (p x y k : Int) (hp : p ≠ 0) :
    carry p (x+p*k) y=carry p x y := by
  unfold carry
  have h : x+p*k+y=x+y+p*k := by omega
  rw [h,Int.add_mul_ediv_left _ _ hp,Int.add_mul_ediv_left _ _ hp]
  omega

-- An integer lift of a central extension with arbitrary bilinear cocycle
-- and a linear power term, using the same carry for every coordinate.
theorem central_cocycle {V : Type} (add : V -> V -> V)
    (B C : V -> V -> Int)
    (hB : forall x y z, B x y+B (add x y) z=B y z+B x (add y z))
    (hC : forall x y z, C x y+C (add x y) z=C y z+C x (add y z))
    (x y z : V) :
    (B x y+C x y)+(B (add x y) z+C (add x y) z)=
      (B y z+C y z)+(B x (add y z)+C x (add y z)) := by
  have hb := hB x y z
  have hc := hC x y z
  omega

def carrySum (p x : Int) : Nat -> Int
  | 0 => 0
  | n+1 => carrySum p x n + carry p ((n:Int)*x) x

theorem carry_sum (p x : Int) (n : Nat) :
    carrySum p x n=((n:Int)*x)/p-(n:Int)*(x/p) := by
  induction n with
  | zero => simp [carrySum]
  | succ n ih =>
    rw [carrySum,ih]
    simp only [carry,Int.natCast_succ]
    have h : (n:Int)*x+x=((n:Int)+1)*x := by grind
    rw [h]
    grind

theorem p_power_carry (p : Nat) (hp : 0<p) (x : Int)
    (hx : 0<=x) (hx' : x<(p:Int)) : carrySum (p:Int) x p=x := by
  rw [carry_sum]
  have hz : x/(p:Int)=0 := Int.ediv_eq_zero_of_lt hx hx'
  rw [hz,Int.mul_zero,Int.sub_zero]
  have hpn : (p:Int) ≠ 0 := by omega
  exact Int.mul_ediv_cancel_left x hpn

-- Transfer-image bookkeeping and the exact bad-root criterion.
-- The predicates stand for the linear algebra proved in the manuscript.
theorem no_self_equiv {V W : Type} (zero : V) (q : W -> V)
    (support : W -> V -> Prop) (S : V -> V -> Prop)
    (fiber : forall g h, g ≠ zero -> h ≠ zero ->
      (S g h <-> exists l, q l=h /\ support l g)) :
    (forall g, g ≠ zero -> Not (S g g)) <->
    (forall l, q l ≠ zero -> Not (support l (q l))) := by
  constructor
  · intro hn l hl hs
    exact hn (q l) hl ((fiber (q l) (q l) hl hl).mpr ⟨l,rfl,hs⟩)
  · intro hn g hg hs
    rcases (fiber g g hg hg).mp hs with ⟨l,hl,hsl⟩
    exact hn l (by rw [hl]; exact hg) (by rw [hl]; exact hsl)

theorem safe_on_line {V W : Type} (zero f g : V) (sub : V -> V -> V)
    (q : W -> V) (T : V -> Prop) (support : W -> V -> Prop)
    (S : V -> V -> Prop)
    (hf : T f) (hg : g ≠ zero)
    (hfib : forall x y, x ≠ zero -> y ≠ zero ->
      S x y -> exists l, q l=y /\ support l x)
    (hspan : forall l x, q l ≠ zero -> support l x -> T (q l))
    (hclose : T f -> T (sub g f) -> T g)
    (hcut : forall l x, q l ≠ zero -> support l x -> T x -> x=zero)
    (heq : sub g f=zero -> g=f) (hs : S g (sub g f)) : g=f := by
  by_cases h : sub g f=zero
  · exact heq h
  · rcases hfib g (sub g f) hg h hs with ⟨l,hl,hsl⟩
    have hq : q l ≠ zero := by rw [hl]; exact h
    have ht : T (sub g f) := by rw [←hl]; exact hspan l g hq hsl
    exact False.elim (hg (hcut l g hq hsl (hclose hf ht)))

-- A nonzero power image may be proper.  Each lift fiber of q has p^w
-- elements, so counting lambdas removes the varying local rank defect.
theorem fiber_weight (p a w : Nat) :
    p^(a-1+w)=p^(a-1)*p^w := by rw [Nat.pow_add]

theorem pure_coefficient_carry (p a : Nat) (hp : 1<=p) (ha : 1<=a) :
    p^(a-1)*(1+(p-1))=p^a := by
  have h : 1+(p-1)=p := by omega
  rw [h,←Nat.pow_succ]
  congr 1 <;> omega

-- The new complete-digraph tensor construction: each chosen root has
-- precisely p-1 other incoming axes, hence one extra power of p.
theorem other_indices_count (p j : Nat) (hj : j<p) :
    ((List.range p).erase j).length=p-1 := by
  rw [List.length_erase,ite_eq_left (List.mem_range.mpr hj),List.length_range]

#print axioms carry_cocycle
#print axioms carry_symmetric
#print axioms carry_shift
#print axioms central_cocycle
#print axioms carry_sum
#print axioms p_power_carry
#print axioms no_self_equiv
#print axioms safe_on_line
#print axioms fiber_weight
#print axioms pure_coefficient_carry
#print axioms other_indices_count
end PowerSupport53
