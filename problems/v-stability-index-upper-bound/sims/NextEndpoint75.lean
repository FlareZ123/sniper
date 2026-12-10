import Std
namespace NextEndpoint75
set_option maxHeartbeats 5000000
-- Classification of the b=2 signed-cutoff scalar frontier after one-unit repairs.
theorem profile (e f t H L s p q : Int)
    (hs0 : 0 ≤ s) (hs2 : s ≤ 2) (ht : 1 ≤ t)
    (hH : 1 ≤ H) (hL : 1 ≤ L)
    (hp0 : 0 ≤ p) (hq0 : 0 ≤ q) (hSigned : 0 < p+q)
    (hOrient : f ≤ e)
    (hSum : e+f=t+H+L-s-3)
    (hqLo : t+L+e-2 ≤ q) (hqHi : q ≤ s+2*e+f)
    (hpLo : t+H+f-2 ≤ p) (hpHi : p ≤ s+e+2*f)
    (hpSave : p ≤ 2*t) (hqSave : q ≤ 2*t)
    (hSaving : p+q ≤ 2*t+2)
    (hTransferU : 0 < p → t+L+e-1 ≤ q)
    (hTransferV : 0 < q → t+H+f-1 ≤ p) :
    (s=1 ∧ t=1 ∧ H=1 ∧ L=2 ∧ e=1 ∧ f=(-1) ∧ p=0 ∧ q=2) ∨
    (s=2 ∧ t=1 ∧ H=1 ∧ L=2 ∧ e=0 ∧ f=(-1) ∧ p=0 ∧ q=1) ∨
    (s=2 ∧ t=2 ∧ H=1 ∧ L=2 ∧ e=2 ∧ f=(-2) ∧ p=0 ∧ q=4) ∨
    (s=2 ∧ t=1 ∧ H=2 ∧ L=2 ∧ e=0 ∧ f=0 ∧ p=2 ∧ q=2) := by
  by_cases hp : p = 0
  · subst p
    have hq : 0 < q := by omega
    have hpp := hTransferV hq
    have hHL : H=1 ∧ L=2 := by omega
    obtain ⟨rfl,rfl⟩ := hHL
    have hst : (s=1 ∧ t=1) ∨ (s=2 ∧ t=1) ∨ (s=2 ∧ t=2) := by omega
    rcases hst with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> omega
  · have hp' : 0 < p := by omega
    have hqq := hTransferU hp'
    by_cases hq : q = 0
    · subst q; omega
    · have hq' : 0 < q := by omega
      have hpp := hTransferV hq'
      have hh : H=2 ∧ L=2 ∧ t=1 ∧ s=2 := by omega
      obtain ⟨rfl,rfl,rfl,rfl⟩ := hh
      omega
-- Pure-period endpoint: the reduction formula and arm bound force g=2,
-- and the two relative orders differ by at most one.
theorem pureProfile (R g P Q k : Int)
    (hg : 2 ≤ g) (hq : 4 ≤ Q) (hp : Q ≤ P)
    (hR : R=g*P+Q-2) (hk : (4*R-7)/3 ≤ k) (hcap : k ≤ R+Q-3) :
    g=2 ∧ (P=Q ∨ P=Q+1) := by
  have hlim : R ≤ 3*Q := by omega
  by_cases hg2 : g=2
  · subst g; omega
  · have h3 : 3 ≤ g := by omega
    have hm := Int.mul_le_mul_of_nonneg_right h3 (show 0 ≤ P by omega)
    omega

theorem pureResidue (R P Q : Int) (hR : R=2*P+Q-2)
    (hp : P=Q ∨ P=Q+1) : R%3=0 ∨ R%3=1 := by omega

theorem oneMoreThreshold (R k n : Int)
    (hk : (4*R-10)/3 ≤ k) (hn : 3 ≤ n) :
    (4*R-1)/3 ≤ k+n := by omega
end NextEndpoint75
#print axioms NextEndpoint75.profile
#print axioms NextEndpoint75.pureProfile
#print axioms NextEndpoint75.pureResidue
#print axioms NextEndpoint75.oneMoreThreshold
