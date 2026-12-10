import Std

/-! Uniform first-gap and second-gap classification for P=1, both long
outer arms. The exact transfer and p-adic convergence are analytic. -/
namespace ForestEndpointFirstGap74

-- A tied competitor at the first positive gap forces a correction-free
-- window through the last gap of either outer arm (even Q=1).
theorem tied_window (a b S T g u v bR B1 B c M ai bj : Nat)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hS : S=a+b)
    (hg : g ≤ u) (hu : a+u < S) (hv : b+v=bR)
    (hbR : bR < B1) (hB1 : B1 ≤ T) (hT : T=S+g)
    (hB : B1 ≤ B) (hM : M=S+B+c)
    (hai : a ≤ ai) (hai' : ai ≤ a+u) (hbj : b ≤ bj) (hbj' : bj ≤ bR) :
    u < S ∧ v < S ∧ u < B1 ∧ v < B1 ∧
    u < M-bj ∧ v < M-bj ∧ u < M-B+bj ∧ v < M-B+bj ∧
    u < M-S+ai ∧ v < M-S+ai ∧ u < M-ai ∧ v < M-ai := by omega

-- If the earliest gap occurs only on the left, the second exponent is
-- no larger than the first gap of the right arm. No cross term can
-- occur at or below it. The reversed case is obtained by symmetry.
theorem no_cross_at_second (g e u v : Nat)
    (hg : 0 < g) (hu : g ≤ u) (hv : e ≤ v) : e < u+v := by omega

theorem no_cross_at_first (g u v : Nat)
    (hg : 0 < g) (hu : g ≤ u) (hv : g ≤ v) : g < u+v := by omega

-- At the first tied degree the integer coefficient is s-m, with
-- m=1 or 2 and s=0,+1,-1. For odd p only the listed cases can vanish.
theorem odd_prime_residual (p m : Nat) (s : Int)
    (hp : 3 ≤ p) (hm : m=1 ∨ m=2) (hs : s=-1 ∨ s=0 ∨ s=1)
    (hd : p ∣ Int.natAbs (s-(m:Int))) :
    (m=1 ∧ s=1) ∨ (p=3 ∧ m=2 ∧ s=-1) := by
  rcases hm with hm|hm <;> rcases hs with hs|hs|hs <;> subst m <;> subst s <;>
    first
    | exact Or.inl ⟨rfl,rfl⟩
    | (have h := Nat.le_of_dvd (by decide) hd; omega)

-- The second coefficient has multiplicity at most two and is a unit
-- at any odd prime.
theorem second_unit (p m : Nat) (hp : 3 ≤ p) (hm : m=1 ∨ m=2) : ¬ p ∣ m := by
  intro h
  have hpos : 0 < m := by omega
  have hle := Nat.le_of_dvd hpos h
  omega

-- Complete first-degree binary possibilities before any exact carry.
theorem binary_residual (m : Nat) (s : Int)
    (hm : m=1 ∨ m=2) (hs : s=-1 ∨ s=0 ∨ s=1)
    (hd : 2 ∣ Int.natAbs (s-(m:Int))) :
    (m=1 ∧ s=1) ∨ (m=1 ∧ s=-1) ∨ (m=2 ∧ s=0) := by
  rcases hm with hm|hm <;> rcases hs with hs|hs|hs <;> subst m <;> subst s <;>
    first | decide | (exfalso; exact (by decide : ¬ 2 ∣ Int.natAbs (_ - (_ : Int))) hd)

#print axioms tied_window
#print axioms no_cross_at_second
#print axioms no_cross_at_first
#print axioms odd_prime_residual
#print axioms second_unit
#print axioms binary_residual
end ForestEndpointFirstGap74
