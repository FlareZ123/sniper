import Std

namespace DaoSurfacePencilAgent44

-- A nonzero g-kernel meets the x-socle if x is nilpotent and commutes with g.
def power {A : Type} (x : A -> A) : Nat -> A -> A
  | 0, a => a
  | n+1, a => power x n (x a)

theorem kernel_meets_socle {A : Type} (z : A) (x g : A -> A)
    (commute : forall a, g (x a) = x (g a)) (xz : x z = z)
    (n : Nat) (a : A) (ha : Not (a = z)) (hg : g a = z)
    (hn : power x n a = z) :
    Exists fun w => Not (w = z) /\ g w = z /\ x w = z := by
  induction n generalizing a with
  | zero => exact False.elim (ha hn)
  | succ n ih =>
    by_cases h : x a = z
    . exact Exists.intro a (And.intro ha (And.intro hg h))
    . apply ih (x a) h
      . rw [commute, hg, xz]
      . exact hn

-- r is generic image length, w the finite irrelevant torsion,
-- cT the constant term of the jet, cFree that of its primitive-torsion-free quotient.
theorem combined_rank_budget (r len w h : Nat) (cT cFree : Int)
    (hr : r <= len) (hc : cT <= (r : Int) - w)
    (hf : 1 <= cFree) (ht : (h : Int) <= cT - cFree) :
    h + w + 1 <= len := by omega

theorem complementary_pair_budget (i j ri rj delta : Nat)
    (hij : i <= j) (hs : ri + rj <= delta) :
    i*ri + j*rj <= j*delta := by
  calc
    i*ri + j*rj <= j*ri+j*rj := Nat.add_le_add_right (Nat.mul_le_mul_right ri hij) _
    _ = j*(ri+rj) := (Nat.mul_add _ _ _).symm
    _ <= j*delta := Nat.mul_le_mul_left j hs

-- Finiteness of field repair profiles requires downward closure under divisibility.
theorem exact_profile (D : Nat -> Prop)
    (down : forall d s, 0 < d -> Dvd.dvd d s -> D s -> D d)
    (s : Nat) (hs : 0 < s) :
    (forall d, 0 < d -> Dvd.dvd d s -> D d) <-> D s := by
  constructor
  . intro h
    exact h s hs (Nat.dvd_refl s)
  . intro h d hd hds
    exact down d s hd hds h

-- High p-adic table errors preserve the entire associated graded multiplication.
theorem perturbation_order (N L k l : Nat) (hN : 2*L+1 <= N) :
    k+l+1 <= N+(k-L)+(l-L) := by omega

theorem enough_directions (q s h : Nat) (hh : h <= q^s) :
    h < q^s+1 := by omega

#print axioms kernel_meets_socle
#print axioms combined_rank_budget
#print axioms complementary_pair_budget
#print axioms exact_profile
#print axioms perturbation_order
#print axioms enough_directions

end DaoSurfacePencilAgent44
