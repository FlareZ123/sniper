import Std.Tactic

theorem dual_u (x1 x2 A : Int) (h : A = x1 + 16*x2) :
    10*A = 10*x1 + 160*x2 := by omega

theorem dual_v (x3 x4 B : Int) (h : B = x3 + 5*x4) :
    32*B = 32*x3 + 160*x4 := by omega

theorem dual_shared (x1 x2 x3 x4 x5 A B C : Int)
    (ha : A = x1 + 16*x2) (hb : B = x3 + 5*x4)
    (hc : C = 2*x5 - x2 - 7*x4) :
    5*A + 112*B + 80*C = 5*x1 + 112*x3 + 160*x5 := by omega

theorem low_norm_wrap_classification (a b c : Int)
    (ha : -42 <= 10*a ∧ 10*a <= 42)
    (hb : -42 <= 32*b ∧ 32*b <= 42)
    (hc : -42 <= 5*a+112*b+80*c ∧ 5*a+112*b+80*c <= 42)
    (hab : -42 <= 10*a+32*b ∧ 10*a+32*b <= 42)
    (hac : -42 <= 15*a+112*b+80*c ∧ 15*a+112*b+80*c <= 42)
    (hbc : -42 <= 5*a+144*b+80*c ∧ 5*a+144*b+80*c <= 42) :
    b = 0 ∧ c = 0 ∧ -2 <= a ∧ a <= 2 := by
  have hb' : b = -1 ∨ b = 0 ∨ b = 1 := by omega
  have ha' : -4 <= a ∧ a <= 4 := by omega
  rcases hb' with h | h | h
  · have hsmall : -1 <= a := by omega
    have hc' : c = 1 ∨ c = 2 := by omega
    rcases hc' with h' | h' <;> omega
  · have hc' : c = 0 := by omega
    omega
  · have hsmall : a <= 1 := by omega
    have hc' : c = -1 ∨ c = -2 := by omega
    rcases hc' with h' | h' <;> omega

theorem threshold_wrap :
    let a : Int := 1
    let b : Int := 1
    let c : Int := -2
    10*a = 10 ∧ 32*b = 32 ∧ 5*a+112*b+80*c = -43 := by decide

theorem shared_five_budget (B alpha beta betaCarry c : Int)
    (ha : 1 <= alpha) (_hb : 1 <= beta)
    (hcarry : betaCarry <= B-1)
    (hpos : 0 <= c+7*betaCarry)
    (hhit : c+alpha+7*beta = -1) :
    beta <= B-2 ∧ 10 <= 10*(B-beta)-1 := by omega

theorem carry_four_budget (B beta : Int)
    (hb : 1 <= beta) (hs : 0 <= 10*(B-beta)-1) :
    10 <= 10*B-1 := by omega

theorem family_gap (j E : Int)
    (h : 160*(E+1) >= 43*(160*j+14)) : E >= 43*j+3 := by omega

#print axioms dual_u
#print axioms dual_v
#print axioms dual_shared
#print axioms low_norm_wrap_classification
#print axioms threshold_wrap
#print axioms shared_five_budget
#print axioms carry_four_budget
#print axioms family_gap
