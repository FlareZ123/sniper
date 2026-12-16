import Lean

namespace NarhoopTwoSidedCritic

def mul (k a b : Nat) : Nat := max (a - k) b
def rdiv (k c b : Nat) : Nat := if c <= b then 0 else c + k
def ldiv (k a c : Nat) : Nat := if c <= a - k then 0 else c
def le (a b : Nat) : Prop := b <= a

theorem right_res (k a b c : Nat) : le (mul k a b) c <-> le a (rdiv k c b) := by
  unfold le mul rdiv
  split <;> omega

theorem left_res (k a b c : Nat) : le (mul k a b) c <-> le b (ldiv k a c) := by
  unfold le mul ldiv
  split <;> omega

theorem cap_eq (k a b : Nat) : mul k (rdiv k a b) b = max a b := by
  unfold mul rdiv
  split <;> omega

theorem narhoop_N (k a b : Nat) : le a b <->
    mul k (rdiv k a b) b = a /\ a = mul k (rdiv k b a) a := by
  rw [cap_eq, cap_eq]
  unfold le
  omega

theorem identity_iff (k e : Nat) : (forall b, mul k e b = b) <-> e <= k := by
  constructor
  · intro h
    have h0 := h 0
    unfold mul at h0
    omega
  · intro h b
    unfold mul
    omega

theorem distinguished (k a : Nat) : rdiv k a a = 0 := by simp [rdiv]

def IsNarhoop {A : Type} (r : A -> A -> Prop) (m d : A -> A -> A) : Prop :=
  (forall a, r a a) /\
  (forall a b, r a b -> r b a -> a = b) /\
  (forall a b c, r a b -> r b c -> r a c) /\
  (forall a b c, r (m a b) c <-> r a (d c b)) /\
  (forall a b, r a b <-> m (d a b) b = a /\ a = m (d b a) a)

theorem exact_source_stronger : exists (r : Nat -> Nat -> Prop) (m d l : Nat -> Nat -> Nat),
    IsNarhoop r m d /\
    (forall a b c, r (m a b) c <-> r b (l a c)) /\
    (exists u, (forall a, d a a = u) /\ (forall b, m u b = b)) /\
    (exists e f, e != f /\ (forall b, m e b = b) /\ (forall b, m f b = b)) := by
  refine ⟨le, mul 1, rdiv 1, ldiv 1, ?_, left_res 1, ?_, ?_⟩
  · exact ⟨fun a => Nat.le_refl a, fun a b h j => Nat.le_antisymm j h,
      fun a b c h j => Nat.le_trans j h, right_res 1, narhoop_N 1⟩
  · exact ⟨0, distinguished 1, (identity_iff 1 0).2 (by omega)⟩
  · exact ⟨0, 1, by decide, (identity_iff 1 0).2 (by omega), (identity_iff 1 1).2 (by omega)⟩

-- A left residual of a left-identity element is the identity map.
theorem residual_of_left_identity {A : Type} {r : A -> A -> Prop} {m l : A -> A -> A}
    (refl : forall x, r x x) (anti : forall x y, r x y -> r y x -> x = y)
    (res : forall a b c, r (m a b) c <-> r b (l a c))
    (e : A) (he : forall x, m e x = x) (c : A) : l e c = c := by
  apply anti
  · have h := (res e (l e c) c).2 (refl _)
    simpa only [he] using h
  · exact (res e c c).1 (by rw [he]; exact refl _)

-- In a two-sided nonassociative hoop, the distinguished maximum left
-- identity is unique. The maximum property follows from right residuation
-- and a constant diagonal right residual, not an extra top-element axiom.
theorem two_sided_unique {A : Type} {r : A -> A -> Prop} {m d l : A -> A -> A}
    (refl : forall x, r x x) (anti : forall x y, r x y -> r y x -> x = y)
    (rr : forall a b c, r (m a b) c <-> r a (d c b))
    (lr : forall a b c, r (m a b) c <-> r b (l a c))
    (ln : forall a b, r a b -> m a (l a b) = a)
    (u : A) (du : forall a, d a a = u)
    (e : A) (he : forall x, m e x = x) : e = u := by
  have heu : r e u := by
    have h := (rr e u u).1 (by rw [he]; exact refl _)
    simpa only [du] using h
  have h := ln e u heu
  rw [residual_of_left_identity refl anti lr e he u, he] at h
  exact h.symm

end NarhoopTwoSidedCritic

#print axioms NarhoopTwoSidedCritic.exact_source_stronger
#print axioms NarhoopTwoSidedCritic.two_sided_unique
