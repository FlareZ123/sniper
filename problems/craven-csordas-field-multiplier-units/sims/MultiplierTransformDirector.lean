import Std
namespace MultiplierTransformDirector
open Lean.Grind
universe u
variable {K : Type u} [Field K]
local instance : NatCast K := Semiring.natCast

def delta (g : Nat -> K) (c : K) (n : Nat) : K :=
  c*g n + (NatCast.natCast (R := K) n)*g (n-1)

theorem delta_recurrence (g : Nat -> K) (c lambda : K) (p : Nat)
    (hp : (NatCast.natCast (R := K) p) = 0) (h : forall i, g (i+p) = lambda*g i) (i : Nat) :
    delta g c (i+p) = lambda*delta g c i := by
  by_cases hi : i=0
  ·
    subst i
    simp only [delta, Nat.zero_add, Nat.zero_sub, Semiring.natCast_zero, hp]
    have he := h 0
    simp only [Nat.zero_add] at he
    rw [he]
    grind
  ·
    have he : i+p-1 = i-1+p := by omega
    simp only [delta, he, h, Semiring.natCast_add, hp]
    grind

theorem delta_zero_iff (g : Nat -> K) (c : K) (n : Nat)
    (hn : Not (g n=0)) :
    delta g c n = 0 <-> c = -((NatCast.natCast (R := K) n)*g (n-1))/g n := by
  unfold delta
  rw [Field.div_eq_mul_inv]
  have he := Field.mul_inv_cancel hn
  grind

theorem unit_transform_nonzero (g : Nat -> K) (c : K)
    (h0 : Not (g 0=0)) :
    Not (delta g c 0=0 /\ delta g c 1=0) := by
  intro h
  simp only [delta, Semiring.natCast_zero, Semiring.natCast_one, Nat.zero_sub, Nat.sub_self] at h
  grind

#print axioms delta_recurrence
#print axioms delta_zero_iff
#print axioms unit_transform_nonzero
end MultiplierTransformDirector
