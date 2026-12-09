import Lean
open Lean.Grind
namespace SingleQuaternion13
variable {B : Type} [Ring B]
variable {E : Type} [IntModule E]
def comm (u v : B) : B := u*v-v*u

theorem comm_swap (u v : B) : comm u v = -(comm v u) := by
  unfold comm
  grind

theorem cyclic_of_shared (f : B → B → E)
    (neg : ∀ a b, f a (-b) = -(f a b))
    (shared : ∀ w u v, f w (comm u v) + f v (comm u w) = 0)
    (w u v : B) : f w (comm u v) = f v (comm w u) := by
  have h := shared w u v
  have h1 := comm_swap u w
  rw [h1, neg] at h
  grind

theorem relative_kill (f : B → B → E)
    (neg : ∀ a b, f a (-b) = -(f a b))
    (zero : ∀ a, f a 0 = 0)
    (shared : ∀ w u v, f w (comm u v) + f v (comm u w) = 0)
    (w u v : B) (h : w*u = u*w) : f w (comm u v) = 0 := by
  rw [cyclic_of_shared f neg shared]
  have hz : comm w u = 0 := by unfold comm; grind
  rw [hz, zero]

def sumComm (xs : List (B × B)) : B :=
  xs.foldr (fun p t => comm p.1 p.2 + t) 0

theorem relative_span_kill (f : B → B → E)
    (add : ∀ a b c, f a (b+c) = f a b + f a c)
    (neg : ∀ a b, f a (-b) = -(f a b))
    (zero : ∀ a, f a 0 = 0)
    (shared : ∀ w u v, f w (comm u v) + f v (comm u w) = 0)
    (w : B) (xs : List (B × B))
    (h : ∀ p ∈ xs, w*p.1 = p.1*w) : f w (sumComm xs) = 0 := by
  induction xs with
  | nil => simpa [sumComm] using zero w
  | cons p xs ih =>
    have hp := h p (List.mem_cons_self ..)
    have htail : ∀ q ∈ xs, w*q.1 = q.1*w := fun q hq => h q (List.mem_cons_of_mem _ hq)
    simp only [sumComm, List.foldr_cons]
    rw [add, relative_kill f neg zero shared w p.1 p.2 hp]
    have ht := ih htail
    unfold sumComm at ht
    rw [ht]
    grind

theorem fresh_commutator (b v u : B) (h : comm v u = 1)
    (hb : b*u = u*b) : comm (b*v) u = b := by
  have he : v*u = u*v+1 := by unfold comm at h; grind
  simp only [comm, Semiring.mul_assoc, he, Semiring.left_distrib, Semiring.mul_one]
  rw [← Semiring.mul_assoc b u v, hb, Semiring.mul_assoc]
  grind

theorem fresh_relative (w b v u : B) (h : comm v u = 1)
    (hb : b*u = u*b) (hw : w*u = u*w) :
    ∃ x y : B, w*x = x*w ∧ comm x y = b := by
  refine ⟨u, -(b*v), hw, ?_⟩
  have hh := fresh_commutator b v u h hb
  unfold comm at hh ⊢
  rw [Ring.mul_neg, Ring.neg_mul]
  grind

/-- The two scalar coefficients surviving cleared conjugation. -/
theorem scalar_residual (f : B → B → E) (add : ∀ a b c, f a (b+c) = f a b + f a c)
    (neg : ∀ a b, f a (-b) = -(f a b))
    (b d e : B) (h1 : f b (d+e) = 0) (h2 : f b (d-e) = 0)
    (noTwo : ∀ z : E, z+z=0 → z=0) : f b d=0 := by
  rw [add] at h1
  rw [Ring.sub_eq_add_neg, add, neg] at h2
  apply noTwo
  grind

#print axioms comm_swap
#print axioms cyclic_of_shared
#print axioms relative_kill
#print axioms relative_span_kill
#print axioms fresh_commutator
#print axioms fresh_relative
#print axioms scalar_residual
end SingleQuaternion13
