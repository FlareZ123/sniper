import Lean

/- Arithmetic only; graph incidence assignments and the exceptional connector
   classifications are proved in the accompanying manuscript. -/
namespace FarMarkDischarge142

theorem leaf_sensitive_step (p deg : Int) (_hp : 1 ≤ p) (hd : 3 ≤ deg) :
    p ≤ p - 1 + (deg - 2) := by omega

theorem paid_connector (delta eta rho i z m R : Int)
    (_he : 0 ≤ eta) (_hr : 0 ≤ rho)
    (hassign : i + 2*z + m ≤ 2*eta + delta)
    (hR : R = delta - 1 + 3*eta + rho - i - z) :
    eta + rho + z + m - 1 ≤ R := by omega

theorem positive_mass (i z m eta rho R : Int)
    (hact : i + m ≤ 2*eta)
    (hR : eta + rho + z + m - 1 ≤ R)
    (hr : 0 ≤ rho) (hpos : 1 ≤ R) :
    i + 2*z + 3*m ≤ 4*R := by omega

theorem singleton_mass (k i m ell R : Int)
    (hk : 3 ≤ k) (hi : 0 ≤ i) (hm : 0 ≤ m) (him : i+m ≤ k) (hell : ell ≤ 1)
    (hR : R = 3*k-4-ell-i) : i + 3*m ≤ 4*R := by omega

theorem zero_port_residual (delta rho z R : Int)
    (hd : 2*z ≤ delta) (hz : 1 ≤ z) (hr : 0 ≤ rho)
    (hR : R = delta-1+rho-z) (h0 : R = 0) :
    z=1 ∧ rho=0 ∧ delta=2 := by omega

theorem positive_group (v e ell g : Int) (he : v-1 ≤ e)
    (hl : ell ≤ v) (hg : g=3*e-ell-v) (hp : 1 ≤ g) :
    v ≤ 4*g := by omega

theorem uniform_mark_bound (a d T N I Z : Int)
    (ha : a ≤ 4*T+I+2*Z) (hT : T=d+N)
    (hI : 0 ≤ I) (hN : N ≤ 16) (hjoint : N+I+Z ≤ 17) :
    a ≤ 4*d+66 := by omega

theorem multiple_and_sole (a d : Int) (h : a ≤ 4*d+66) :
    (d ≤ 0 → a ≤ 66) ∧ (d ≤ 6 → a ≤ 90) := by omega

theorem next_charge (d f r Q : Int) (hQ : Q=d+1+f-r)
    (hd : d≤0) (h3 : r+3≤d+f) (h4 : Q=4 → 1≤d)
    (h5 : Q=5 → 1≤d) : r+5≤d+f := by omega

end FarMarkDischarge142
