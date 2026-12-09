import Std

set_option autoImplicit false

namespace AntipodalFolding

def foldDist (D r : Nat) : Nat := min r (D-r)

theorem near_fold (D r : Nat) (h : 2*r <= D) : foldDist D r = r := by
  unfold foldDist
  exact Nat.min_eq_left (by omega)

theorem far_fold (D r : Nat) (h : D <= 2*r) : foldDist D r = D-r := by
  unfold foldDist
  exact Nat.min_eq_right (by omega)

theorem even_terminal (e : Nat) (h : 1 <= e) :
    foldDist (2*e) (e+1) = e-1 := by
  rw [far_fold (2*e) (e+1) (by omega)]
  omega

theorem odd_terminal (e : Nat) : foldDist (2*e+1) (e+1) = e := by
  rw [far_fold (2*e+1) (e+1) (by omega)]
  omega

theorem odd_terminal_witness (e : Nat) (h : 1 <= e) :
    (2*e+1)-(e+2) = e-1 /\ foldDist (2*e+1) (e-1) = e-1 := by
  constructor
  · omega
  · exact near_fold _ _ (by omega)

theorem even_penultimate_witness (e : Nat) (h : 2 <= e) :
    (2*e)-(e-1)-2 = e-1 /\ foldDist (2*e) (e-1) = e-1 := by
  constructor
  · omega
  · exact near_fold _ _ (by omega)

-- Separation is the triangle inequality between distinct antipodes.
theorem unique_close {A : Type} (D : Nat) (dist : A -> Nat)
    (sep : forall (a b : A), Not (a = b) -> D <= dist a + dist b)
    (a b : A) (ha : 2*dist a < D) (hb : 2*dist b < D) : a = b := by
  by_cases h : a = b
  · exact h
  · have hsep := sep a b h
    omega

-- The extend premise follows from geodesic extension in a distance-regular graph.
theorem far_complement {A : Type} (D : Nat) (dist : A -> Nat)
    (sep : forall (a b : A), Not (a = b) -> D <= dist a + dist b)
    (extend : forall a : A, exists b : A, dist a + dist b = D)
    (a b : A) (ha : 2*dist a < D) (hab : Not (a = b)) : dist b = D-dist a := by
  have hsep := sep a b hab
  obtain ⟨c, hc⟩ := extend b
  have hcnear : 2*dist c < D := by omega
  have heq := unique_close D dist sep a c ha hcnear
  subst c
  omega

theorem all_midpoint {A : Type} (D : Nat) (dist : A -> Nat)
    (extend : forall a : A, exists b : A, dist a + dist b = D)
    (noNear : forall a : A, D <= 2*dist a) (a : A) : 2*dist a = D := by
  obtain ⟨b, hb⟩ := extend a
  have ha := noNear a
  have hbb := noNear b
  omega

-- A union of exact disjoint label-block matchings is a bijection.
theorem assemble_blocks {A B I : Type} (la : A -> I) (lb : B -> I)
    (R : I -> A -> B -> Prop)
    (left : forall (i : I) (a : A), la a = i ->
      exists b : B, lb b = i /\ R i a b /\
        forall b' : B, lb b' = i -> R i a b' -> b' = b)
    (right : forall (i : I) (b : B), lb b = i ->
      exists a : A, la a = i /\ R i a b /\
        forall a' : A, la a' = i -> R i a' b -> a' = a) :
    exists g : A -> B,
      (forall a : A, lb (g a) = la a /\ R (la a) a (g a)) /\
      (forall a a' : A, g a = g a' -> a = a') /\
      (forall b : B, exists a : A, g a = b) := by
  classical
  let g : A -> B := fun a => Classical.choose (left (la a) a rfl)
  have hg (a : A) : lb (g a) = la a /\ R (la a) a (g a) /\
      forall b' : B, lb b' = la a -> R (la a) a b' -> b' = g a :=
    Classical.choose_spec (left (la a) a rfl)
  refine ⟨g, fun a => ⟨(hg a).1,(hg a).2.1⟩, ?_, ?_⟩
  · intro a a' h
    have hl : la a' = la a := by rw [← (hg a').1, ← h, (hg a).1]
    obtain ⟨x, _, _, hu⟩ := right (la a) (g a) (hg a).1
    have h1 := hu a rfl (hg a).2.1
    have h2 := hu a' hl (by rw [← hl, h]; exact (hg a').2.1)
    exact h1.trans h2.symm
  · intro b
    obtain ⟨a, hlabel, hr, _⟩ := right (lb b) b rfl
    exact ⟨a, ((hg a).2.2 b hlabel.symm (by rw [hlabel]; exact hr)).symm⟩

#print axioms near_fold
#print axioms far_fold
#print axioms even_terminal
#print axioms odd_terminal
#print axioms odd_terminal_witness
#print axioms even_penultimate_witness
#print axioms unique_close
#print axioms far_complement
#print axioms all_midpoint
#print axioms assemble_blocks
end AntipodalFolding
