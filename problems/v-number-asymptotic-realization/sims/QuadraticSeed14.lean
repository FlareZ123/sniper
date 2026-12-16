import Std.Tactic

-- Pure arithmetic in the minimum-seed and low-intercept reductions.
-- The graph and algebra hypotheses are established in the companion note.
namespace QuadraticSeed14

theorem strict_seed_vertex (gamma m gammaH mH : Nat)
    (hstrict : m < gamma) (hselect : gamma <= 1 + gammaH)
    (hminimal : gammaH <= mH) (hmono : mH <= m) :
    gamma = m + 1 ∧ gammaH = mH ∧ mH = m := by omega

theorem strict_seed_dominated_edge (gamma m gammaH mH : Nat)
    (hselect : gamma <= 1 + gammaH)
    (hminimal : gammaH <= mH) (hdisjoint : mH + 1 <= m) :
    gamma <= m := by omega

theorem strict_seed_triangle (gamma m gammaH mH : Nat)
    (hstrict : m < gamma) (hselect : gamma <= 2 + gammaH)
    (hminimal : gammaH <= mH) (hdisjoint : mH + 1 <= m) :
    gamma = m + 1 ∧ gammaH = mH ∧ mH + 1 = m := by omega

theorem small_residual (gamma rho sigma : Nat)
    (hrho : rho <= 2) (hsigma : sigma + 1 <= rho)
    (hgamma : gamma <= sigma + 2 ∨ gamma <= 2 * sigma + 1) :
    gamma <= 3 := by omega

theorem loop_low_intercept (gamma gammaH d : Nat)
    (hd : d = 2) (hselect : gamma <= 1 + gammaH)
    (hsmall : gammaH <= 3) : gamma <= d + 2 := by omega

theorem triangle_d2_obstruction (gamma gammaH mH deltaH : Nat)
    (hbad : gamma > 4) (hselect : gamma <= 2 + gammaH)
    (hsmall : gammaH <= 3) (hm : mH <= 2)
    (_hone : mH <= 1 → gammaH <= 1)
    (hzero : deltaH = 0 → gammaH <= 2)
    (hdelta : deltaH + 1 <= mH) :
    gammaH = 3 ∧ mH = 2 ∧ deltaH = 1 := by omega

theorem disconnected_d2_two_components (m1 m2 g1 g2 d1 d2 d : Nat)
    (hpos1 : 0 < m1) (hpos2 : 0 < m2)
    (hd : d <= 2) (h1 : d1 + m2 <= d) (h2 : d2 + m1 <= d)
    (hg1 : g1 <= 3) (hg2 : g2 <= 3)
    (hsmall1 : m1 = 1 → g1 <= 1) (hsmall2 : m2 = 1 → g2 <= 1)
    (hzero1 : d1 = 0 → g1 <= 2) (hzero2 : d2 = 0 → g2 <= 2) :
    g1 + g2 <= d + 2 := by omega

end QuadraticSeed14
