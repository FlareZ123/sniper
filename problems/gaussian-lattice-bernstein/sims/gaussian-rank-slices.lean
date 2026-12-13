import Lean

/-
Finite combinatorial core of the rank-slice reduction for arbitrary lattice
supports. In dimension two, a fixed rank x+y=r is an antichain for the
coordinatewise order, and projection to the first coordinate is injective.
The higher-dimensional cardinality bound follows by the same projection
argument: fixing x_1+...+x_d fixes x_d once x_1,...,x_{d-1} are given.
-/

def rank2 (a : Nat × Nat) : Nat := a.1 + a.2

theorem rank2_strict_mono {a b : Nat × Nat}
    (h1 : a.1 ≤ b.1) (h2 : a.2 ≤ b.2) (hne : a ≠ b) :
    rank2 a < rank2 b := by
  by_cases h : a.1 = b.1
  · have hne2 : a.2 ≠ b.2 := by
      intro hEq
      apply hne
      exact Prod.ext h hEq
    have h2' : a.2 < b.2 := lt_of_le_of_ne h2 hne2
    simpa [rank2, h] using Nat.add_lt_add_left h2' a.1
  · have h1' : a.1 < b.1 := lt_of_le_of_ne h1 h
    have hlt : a.1 + a.2 < b.1 + a.2 :=
      Nat.add_lt_add_right h1' a.2
    have hle : b.1 + a.2 ≤ b.1 + b.2 :=
      Nat.add_le_add_left h2 b.1
    exact lt_of_lt_of_le hlt hle

theorem rank2_slice_fst_injective (r : Nat) :
    Function.Injective
      (fun a : {x : Nat × Nat // rank2 x = r} => a.1.1) := by
  intro a b hfst
  apply Subtype.ext
  have hsum : a.1.1 + a.1.2 = b.1.1 + b.1.2 := by
    simpa [rank2] using a.2.trans b.2.symm
  have hsecond : a.1.2 = b.1.2 := by
    apply Nat.add_left_cancel
    simpa [hfst] using hsum
  exact Prod.ext hfst hsecond

theorem rank2_slice_antichain (r : Nat) {a b : Nat × Nat}
    (ha : rank2 a = r) (hb : rank2 b = r)
    (h1 : a.1 ≤ b.1) (h2 : a.2 ≤ b.2) : a = b := by
  by_contra hne
  have hlt := rank2_strict_mono h1 h2 hne
  rw [ha, hb] at hlt
  exact (Nat.lt_irrefl r) hlt
