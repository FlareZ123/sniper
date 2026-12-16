import Lean

namespace BooleanScalar16

-- All additive group data are explicit: no Mathlib or external axiom.
structure E2 (V : Type) where
  zero : V
  add : V → V → V
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  self_add : ∀ a, add a a = zero

variable {V : Type} (e : E2 V)

local notation "zv" => e.zero
local infixl:65 " +v " => e.add

theorem add_zero (a : V) : a +v zv = a := by
  rw [e.comm, e.zero_add]

theorem cancel_left {a b c : V} (h : a +v b = a +v c) : b = c := by
  have h' := congrArg (fun x => a +v x) h
  simp only [← e.assoc, e.self_add, e.zero_add] at h'
  exact h'

theorem cancel_right {a b c : V} (h : b +v a = c +v a) : b = c := by
  apply cancel_left e (a:=a)
  simpa only [e.comm a b, e.comm a c] using h

theorem add_eq_zero_iff (a b : V) : a +v b = zv ↔ a=b := by
  constructor
  · intro h
    apply cancel_left e (a:=a)
    rw [h,e.self_add]
  · intro h; rw [h,e.self_add]

theorem interchange (a b c d : V) :
    (a +v b) +v (c +v d) = (a +v c) +v (b +v d) := by
  rw [e.assoc a b, ← e.assoc b c d, e.comm b c,
    e.assoc c b d, ← e.assoc a c]

-- Diagonal is forced by the order-two subgroup <rs> of D8; left action
-- idempotence is forced by the lifted inversion action in D16.
structure Data (V : Type) (e : E2 V) where
  mul : V → V → V
  add_left : ∀ a b c, mul (e.add a b) c = e.add (mul a c) (mul b c)
  add_right : ∀ a b c, mul a (e.add b c) = e.add (mul a b) (mul a c)
  diag : ∀ a, mul a a = a
  left_idem : ∀ a b, mul a (mul a b) = mul a b

variable (d : Data V e)
local infixl:70 " *v " => d.mul

theorem zero_mul (a : V) : zv *v a = zv := by
  have h := d.add_left zv zv a
  rw [e.zero_add,e.self_add] at h
  exact h

theorem mul_zero (a : V) : a *v zv = zv := by
  have h := d.add_right a zv zv
  rw [e.zero_add,e.self_add] at h
  exact h

-- Polarizing x*x=x yields commutativity.
theorem mul_comm (a b : V) : a *v b = b *v a := by
  have h := d.diag (a +v b)
  rw [d.add_left,d.add_right,d.add_right,d.diag,d.diag] at h
  have h' : (a +v b) +v (a *v b +v b *v a) = (a +v b) +v zv := by
    calc
      _ = (a +v a *v b) +v (b *v a +v b) := by
        rw [interchange e a b (a *v b) (b *v a), e.comm b (b *v a)]
      _ = a +v b := h
      _ = _ := (add_zero e _).symm
  exact (add_eq_zero_iff e _ _).mp (cancel_left e h')

-- Polarizing L_(a+b)^2=L_(a+b) shows the operators commute.
theorem left_comm (a b c : V) : a *v (b *v c) = b *v (a *v c) := by
  have h := d.left_idem (a +v b) c
  rw [d.add_left a b c,d.add_left,d.add_right,d.add_right,
    d.left_idem,d.left_idem] at h
  have h' : (a *v c +v b *v c) +v (a *v (b *v c) +v b *v (a *v c)) =
      (a *v c +v b *v c) +v zv := by
    calc
      _ = (a *v c +v a *v (b *v c)) +v (b *v (a *v c) +v b *v c) := by
        rw [interchange e (a *v c) (b *v c) (a *v (b *v c)) (b *v (a *v c)),
          e.comm (b *v c) (b *v (a *v c))]
      _ = a *v c +v b *v c := h
      _ = _ := (add_zero e _).symm
  exact (add_eq_zero_iff e _ _).mp (cancel_left e h')

-- This is the ring associativity theorem, not an assumed axiom.
theorem mul_assoc (a b c : V) : (a *v b) *v c = a *v (b *v c) := by
  rw [mul_comm e d (a *v b) c,left_comm e d c a b,mul_comm e d c b]

-- An independent obstruction if three nonzero algebraic parameters have
-- zero-or-identity slices (as forced by Laurent-Frobenius idempotence).
theorem nonzero_slice_is_id (a : V) (ha : a ≠ zv)
    (h : (∀ x, a *v x = zv) ∨ (∀ x, a *v x = x)) : ∀ x, a *v x = x := by
  rcases h with hz | hi
  · exact False.elim (ha ((d.diag a).symm.trans (hz a)))
  · exact hi

theorem three_slice_obstruction (a b : V) (ha : a ≠ zv) (hb : b ≠ zv)
    (hab : a ≠ b)
    (ha' : (∀ x, a *v x = zv) ∨ (∀ x, a *v x = x))
    (hb' : (∀ x, b *v x = zv) ∨ (∀ x, b *v x = x)) : False := by
  have hne : a +v b ≠ zv := fun h => hab ((add_eq_zero_iff e a b).mp h)
  have h := d.diag (a +v b)
  rw [d.add_left,nonzero_slice_is_id e d a ha ha',
    nonzero_slice_is_id e d b hb hb',e.self_add] at h
  exact hne h.symm

-- Algebraic layer check: the square of a chosen diagonal involution is
-- zero. The discrepancy between x and rho_t x is mu(m(t,qx)). Doubling
-- identifies the first and second layers via mu.
theorem diagonal_from_involution {M W : Type} (z : M) (add : M → M → M)
    (assoc : ∀ a b c, add (add a b) c = add a (add b c))
    (zero_add : ∀ a, add z a = a)
    (q : M → W) (mu : W → M) (rho : W → M → M) (m : W → W → W)
    (mu_inj : ∀ a b, mu a = mu b → a=b)
    (dbl : ∀ x, add x x = mu (q x))
    (discrep : ∀ t x, add (rho t x) (mu (m t (q x))) = x)
    (lift : ∀ t, ∃ x, q x = t ∧ add x (rho t x) = z) : ∀ t, m t t = t := by
  intro t
  obtain ⟨x,hq,hord⟩ := lift t
  apply mu_inj
  have h := congrArg (add x) (discrep t x)
  rw [← assoc,hord,zero_add,dbl,hq] at h
  exact h

-- Integer extreme-index argument for a finite nonzero Laurent-Frobenius
-- support. Frobenius twists do not kill nonzero coefficients; the extreme
-- coefficients arise from a unique pair of indices.
theorem unique_lower_pair (a i j : Int) (hi : a ≤ i) (hj : a ≤ j)
    (h : i+j=2*a) : i=a ∧ j=a := by omega

theorem unique_upper_pair (b i j : Int) (hi : i ≤ b) (hj : j ≤ b)
    (h : i+j=2*b) : i=b ∧ j=b := by omega

theorem idempotent_extrema (a b aa bb : Int)
    (hlo : aa=2*a) (hhi : bb=2*b) (hidlo : aa=a) (hidhi : bb=b) :
    a=0 ∧ b=0 := by omega

-- If the extreme support exponents of a nonzero p-fold composition are
-- p*a,p*b, equality with the original forces both to be zero for p>=2.
theorem ppotent_extrema (p a b : Int) (hp : 2 ≤ p)
    (ha : p*a=a) (hb : p*b=b) : a=0 ∧ b=0 := by
  have h (x : Int) (hx : p*x=x) : x=0 := by
    have he : (p-1)*x=0 := by rw [Int.sub_mul,Int.one_mul,hx,Int.sub_self]
    rcases Int.mul_eq_zero.mp he with hz | hz
    · omega
    · exact hz
  exact ⟨h a ha,h b hb⟩

#print axioms add_zero
#print axioms cancel_left
#print axioms cancel_right
#print axioms add_eq_zero_iff
#print axioms interchange
#print axioms zero_mul
#print axioms mul_zero
#print axioms mul_comm
#print axioms left_comm
#print axioms mul_assoc
#print axioms nonzero_slice_is_id
#print axioms three_slice_obstruction
#print axioms diagonal_from_involution
#print axioms unique_lower_pair
#print axioms unique_upper_pair
#print axioms idempotent_extrema
#print axioms ppotent_extrema

end BooleanScalar16
