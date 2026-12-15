import Std

namespace FourSiteQ12LowMutual90

/-- When m_y<=1 and no unit is universal, all charge inequalities are
    tight (n=9,p_y=1,o_y=1); this is independent of B. -/
theorem tight_charge (B S Du H Zs Zt : Nat)
    (du : Du <= 3) (parity : 7 <= S + Du)
    (zero : Zs + Zt <= 2*B)
    (site : 4 + Du <= H + Zt)
    (sat : 9 + 2*S + H + 2*B <= 24 + Zs) :
    S = 4 ∧ Du = 3 ∧ Zs + Zt = 2*B ∧ H + Zt = 7 := by omega

/-- Four residual leaves: two good and two bad. If the first bad leaf
    receives no good-source internal tags, clique conflicts force it to
    hit both good leaves. Its two image slots are full, so the second bad
    leaf must hit it. Here `a,b` are good-to-bad, `c,d` bad-to-good,
    and `e,f` the two directions of the bad-bad conflict. -/
theorem bad_zero_forces (a b c d e f : Bool)
    (zeroa : a = false) (zerob : b = false)
    (cliquea : a = true ∨ c = true)
    (cliqueb : b = true ∨ d = true)
    (cliquebad : e = true ∨ f = true)
    (capacity : ¬ (c = true ∧ d = true ∧ e = true)) :
    c = true ∧ d = true ∧ e = false ∧ f = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> simp_all

/-- No fixed-point-free involution on three unit sites. The variables
    record the unique bad-zero neighbor of each unit. -/
theorem no_three_unit_matching (a b c : Nat)
    (aa : a <= 2) (bb : b <= 2) (cc : c <= 2)
    (na : a ≠ 0) (nb : b ≠ 1) (nc : c ≠ 2)
    (ab : a = 1 -> b = 0) (ac : a = 2 -> c = 0)
    (ba : b = 0 -> a = 1) (bc : b = 2 -> c = 1)
    (ca : c = 0 -> a = 2) (cb : c = 1 -> b = 2) : False := by omega

end FourSiteQ12LowMutual90
#print axioms FourSiteQ12LowMutual90.tight_charge
#print axioms FourSiteQ12LowMutual90.bad_zero_forces
#print axioms FourSiteQ12LowMutual90.no_three_unit_matching
