import Std.Tactic

namespace SunAgent3

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 2000

def moduli : List Nat := [3,5,7,11,13,19,29,31,37,41,43,61,71,73,109,113,127,151,181,211,281,331,337,421,631,1321,1429,2521]

def p3test (k p : Nat) : Bool := ((3 * (2^k % p) + 1) % p == 0)
def qtest (k p : Nat) : Bool := ((2 * (2^k % p)) % p == 3 % p) || ((4 * (2^k % p)) % p == 5 % p)
def covered (k : Nat) : Bool := moduli.any (p3test k) && moduli.any (qtest k)

theorem period_checks : moduli.all (fun p => 1 < p && p ≤ 2521 && 2^1260 % p == 1) = true := by decide

theorem cover_count : ((List.range 1260).filter covered).length = 796 := by decide

private theorem pow_period (p t : Nat) (hp : 1 < p) (h : 2^1260 % p = 1) : 2^(1260*t) % p = 1 := by
  induction t with
  | zero => simp [Nat.mod_eq_of_lt hp]
  | succ t ih =>
    rw [Nat.mul_succ, Nat.pow_add, Nat.mul_mod, ih, h]
    exact Nat.mod_eq_of_lt hp

theorem power_residue (k p : Nat) (hp : p ∈ moduli) : 2^k % p = 2^(k%1260) % p := by
  have h := List.all_eq_true.mp period_checks p hp
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  have hdec : k = 1260*(k/1260) + k%1260 := by omega
  conv => lhs; rw [hdec, Nat.pow_add, Nat.mul_mod, pow_period p (k/1260) h.1.1 h.2, Nat.one_mul, Nat.mod_mod]

theorem cover_witnesses (k : Nat) (hc : covered (k%1260) = true) :
    ∃ p q : Nat, p ∈ moduli ∧ q ∈ moduli ∧
      (3*2^k+1)%p=0 ∧ ((2*2^k)%q=3%q ∨ (4*2^k)%q=5%q) := by
  simp only [covered, Bool.and_eq_true, List.any_eq_true] at hc
  obtain ⟨⟨p,hp,hpt⟩,⟨q,hq,hqt⟩⟩ := hc
  refine ⟨p,q,hp,hq,?_,?_⟩
  · simp only [p3test, beq_iff_eq] at hpt
    rw [← power_residue k p hp] at hpt
    rw [← Nat.mod_add_mod (3*(2^k%p)) p 1, Nat.mul_mod_mod, Nat.mod_add_mod] at hpt
    exact hpt
  · simp only [qtest, Bool.or_eq_true, beq_iff_eq] at hqt
    rw [← power_residue k q hq, Nat.mul_mod_mod, Nat.mul_mod_mod] at hqt
    exact hqt

theorem safe_pair_div_three (k : Nat) : (2^(k+1)-1)%3 = 0 ∨ (2^(k+2)-1)%3 = 0 := by
  have h : ∀ t : Nat, 2^(2*t)%3=1 := by
    intro t
    induction t with
    | zero => decide
    | succ t ih => rw [Nat.mul_succ, Nat.pow_add, Nat.mul_mod, ih]
  by_cases hk : k%2=0
  · right
    have heq : k+2=2*(k/2+1) := by omega
    have hh := h (k/2+1)
    rw [← heq] at hh
    omega
  · left
    have heq : k+1=2*(k/2+1) := by omega
    have hh := h (k/2+1)
    rw [← heq] at hh
    omega

-- A factor-pair obstruction, independent of the order/CRT arguments.
theorem factor_bound (q r c : Nat) (hq : c ≤ q) (hr : c ≤ r) : c*(q+r) ≤ q*r+c*c := by
  obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le hq
  obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le hr
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm x c]
  omega

theorem no_balanced_pair (n d q r : Nat) (hn : 10 ≤ n)
    (hq : 5 ≤ q) (hr : 5 ≤ r) (hprod : q*r = 2*d)
    (hs : 2*n+1 ≤ q+r) (hd : d < 4*n) : False := by
  have hh := factor_bound q r 5 hq hr
  omega

theorem odd_order_endpoint (n d phi m : Nat) (hn : 2 ≤ n)
    (hd : 2*n-1 ≤ d) (hphi : 2*d ≤ phi) (hpm : phi ≤ m-1) (hm : m < 4*n) :
    d=2*n-1 ∧ phi=4*n-2 ∧ m=4*n-1 := by omega

theorem twice_prime_endpoint (n q d : Nat) (hn : 3 ≤ n)
    (hq : q%2=1) (hd : d=2*q) (hcap : 2*n+1 ≤ q+4) (hlt : d < 4*n) :
    q=2*n-3 ∨ q=2*n-1 := by omega

theorem dyadic_gap (k s : Nat) (hk : 2 ≤ k) (hlo : 2^k-1 ≤ 2^s) (hhi : 3*2^s < 4*2^k) : s=k := by
  by_cases hsk : s < k
  · have hs : s+1 ≤ k := by omega
    have hh := Nat.pow_le_pow_right (n:=2) (by decide) hs
    rw [Nat.pow_succ] at hh
    have h4 : 4 ≤ 2^k := Nat.pow_le_pow_right (n:=2) (by decide) hk
    omega
  · by_cases hks : k < s
    · have hs : k+1 ≤ s := by omega
      have hh := Nat.pow_le_pow_right (n:=2) (by decide) hs
      rw [Nat.pow_succ] at hh
      omega
    · omega

#print axioms period_checks
#print axioms cover_count
#print axioms power_residue
#print axioms cover_witnesses
#print axioms safe_pair_div_three
#print axioms no_balanced_pair
#print axioms odd_order_endpoint
#print axioms twice_prime_endpoint
#print axioms dyadic_gap

end SunAgent3
