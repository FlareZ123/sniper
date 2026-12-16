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


/-- In the order-11 uniform case, p(R)>=231 and all eleven deletions <=147
force every deletion count to equal 147, since their sum is at least 7*231. -/
theorem order11_uniform_deletions_exact147
    (a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 : Nat)
    (hsum : 1617 <= a0+a1+a2+a3+a4+a5+a6+a7+a8+a9+a10)
    (h0 : a0 <= 147) (h1 : a1 <= 147) (h2 : a2 <= 147)
    (h3 : a3 <= 147) (h4 : a4 <= 147) (h5 : a5 <= 147)
    (h6 : a6 <= 147) (h7 : a7 <= 147) (h8 : a8 <= 147)
    (h9 : a9 <= 147) (h10 : a10 <= 147) :
    a0=147 ∧ a1=147 ∧ a2=147 ∧ a3=147 ∧ a4=147 ∧ a5=147 ∧
    a6=147 ∧ a7=147 ∧ a8=147 ∧ a9=147 ∧ a10=147 := by
  omega

/-- A 10-point system with p=147 has a p=90 deletion if its ten
9-point deletions sum to 882 and the exact census excludes p=89. -/
theorem order11_uniform_common_has_p90
    (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 : Nat)
    (hsum : x0+x1+x2+x3+x4+x5+x6+x7+x8+x9 = 882)
    (h0 : x0 <= 88 ∨ x0 = 90) (h1 : x1 <= 88 ∨ x1 = 90)
    (h2 : x2 <= 88 ∨ x2 = 90) (h3 : x3 <= 88 ∨ x3 = 90)
    (h4 : x4 <= 88 ∨ x4 = 90) (h5 : x5 <= 88 ∨ x5 = 90)
    (h6 : x6 <= 88 ∨ x6 = 90) (h7 : x7 <= 88 ∨ x7 = 90)
    (h8 : x8 <= 88 ∨ x8 = 90) (h9 : x9 <= 88 ∨ x9 = 90) :
    x0=90 ∨ x1=90 ∨ x2=90 ∨ x3=90 ∨ x4=90 ∨
    x5=90 ∨ x6=90 ∨ x7=90 ∨ x8=90 ∨ x9=90 := by
  by_contra h
  have h0' : x0 <= 88 := by rcases h0 with h0 | h0 <;> omega
  have h1' : x1 <= 88 := by rcases h1 with h1 | h1 <;> omega
  have h2' : x2 <= 88 := by rcases h2 with h2 | h2 <;> omega
  have h3' : x3 <= 88 := by rcases h3 with h3 | h3 <;> omega
  have h4' : x4 <= 88 := by rcases h4 with h4 | h4 <;> omega
  have h5' : x5 <= 88 := by rcases h5 with h5 | h5 <;> omega
  have h6' : x6 <= 88 := by rcases h6 with h6 | h6 <;> omega
  have h7' : x7 <= 88 := by rcases h7 with h7 | h7 <;> omega
  have h8' : x8 <= 88 := by rcases h8 with h8 | h8 <;> omega
  have h9' : x9 <= 88 := by rcases h9 with h9 | h9 <;> omega
  omega
