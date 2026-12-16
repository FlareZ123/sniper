import Lean

/-!
Arithmetic boundary case for a hypothetical order-13 counterexample.

The variables a0,...,a12 stand for the planar-quartet counts of the
13 twelve-point deletions. The deletion identity gives their sum at
least 4419 when p(R) >= 491, and each is at most 345.
-/

theorem order13_exact_two_high_distribution
    (a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 : Nat)
    (hsum : 4419 <= a0+a1+a2+a3+a4+a5+a6+a7+a8+a9+a10+a11+a12)
    (hcap0 : a0 <= 345) (hcap1 : a1 <= 345)
    (hcap2 : a2 <= 345) (hcap3 : a3 <= 345) (hcap4 : a4 <= 345)
    (hcap5 : a5 <= 345) (hcap6 : a6 <= 345) (hcap7 : a7 <= 345)
    (hcap8 : a8 <= 345) (hcap9 : a9 <= 345) (hcap10 : a10 <= 345)
    (hcap11 : a11 <= 345) (hcap12 : a12 <= 345)
    (hhigh0 : 340 <= a0) (hhigh1 : 340 <= a1)
    (hrest : a2 <= 339 ∧ a3 <= 339 ∧ a4 <= 339 ∧ a5 <= 339 ∧
      a6 <= 339 ∧ a7 <= 339 ∧ a8 <= 339 ∧ a9 <= 339 ∧
      a10 <= 339 ∧ a11 <= 339 ∧ a12 <= 339)
    : a0 = 345 ∧ a1 = 345 ∧ a2 = 339 ∧ a3 = 339 ∧ a4 = 339 ∧
      a5 = 339 ∧ a6 = 339 ∧ a7 = 339 ∧ a8 = 339 ∧ a9 = 339 ∧
      a10 = 339 ∧ a11 = 339 ∧ a12 = 339 := by
  rcases hrest with ⟨h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12⟩
  omega

theorem order13_no_two_high_if_492
    (a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 : Nat)
    (hsum : 4428 <= a0+a1+a2+a3+a4+a5+a6+a7+a8+a9+a10+a11+a12)
    (hcap0 : a0 <= 345) (hcap1 : a1 <= 345)
    (hrest : a2 <= 339 ∧ a3 <= 339 ∧ a4 <= 339 ∧ a5 <= 339 ∧
      a6 <= 339 ∧ a7 <= 339 ∧ a8 <= 339 ∧ a9 <= 339 ∧
      a10 <= 339 ∧ a11 <= 339 ∧ a12 <= 339)
    : False := by
  rcases hrest with ⟨h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12⟩
  omega

theorem order12_maximum_deletion_sum : 8 * 345 = 12 * 230 := by decide

theorem order13_boundary_low_row_residual : 8 * 339 - 2 * 230 = 2252 := by decide

theorem order13_boundary_low_rows_total : 11 * 2252 = 2 * 12386 := by decide


theorem order13_many_high_11_cut_arithmetic :
    11 * 230 + 67 * 226 < 36 * 491 ∧
    25 * 230 + 53 * 225 < 36 * 491 := by
  decide


theorem order12_all_maximal_deletions_230
    (b0 b1 b2 b3 b4 b5 b6 b7 b8 b9 b10 b11 : Nat)
    (hsum : b0+b1+b2+b3+b4+b5+b6+b7+b8+b9+b10+b11 = 12*230)
    (hcap : b0<=230 ∧ b1<=230 ∧ b2<=230 ∧ b3<=230 ∧ b4<=230 ∧ b5<=230 ∧
      b6<=230 ∧ b7<=230 ∧ b8<=230 ∧ b9<=230 ∧ b10<=230 ∧ b11<=230)
    : b0=230 ∧ b1=230 ∧ b2=230 ∧ b3=230 ∧ b4=230 ∧ b5=230 ∧
      b6=230 ∧ b7=230 ∧ b8=230 ∧ b9=230 ∧ b10=230 ∧ b11=230 := by
  rcases hcap with ⟨h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11⟩
  omega


theorem order13_boundary_low_row_has_226
    (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 : Nat)
    (hsum : x0+x1+x2+x3+x4+x5+x6+x7+x8+x9 = 2252)
    : 226<=x0 ∨ 226<=x1 ∨ 226<=x2 ∨ 226<=x3 ∨ 226<=x4 ∨
      226<=x5 ∨ 226<=x6 ∨ 226<=x7 ∨ 226<=x8 ∨ 226<=x9 := by
  omega
