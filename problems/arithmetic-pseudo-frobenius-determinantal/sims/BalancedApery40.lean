import Std

namespace BalancedApery40

-- Width induction: p records plateau widths; g records newly introduced atoms.
def peak (p : Nat → Nat) : Nat → Nat
  | 0 => p 0
  | k+1 => max (peak p k) (p (k+1))
def mass (g : Nat → Nat) : Nat → Nat
  | 0 => g 0
  | k+1 => mass g k + g (k+1)

theorem peak_step_bound (p g : Nat → Nat) (k : Nat)
    (h : p (k+1) ≤ peak p k + g (k+1)) :
    peak p (k+1) ≤ peak p k + g (k+1) := by
  simp only [peak]
  omega

theorem peak_mass_bound (p g : Nat → Nat)
    (h0 : p 0 ≤ g 0)
    (h : ∀ k, p (k+1) ≤ peak p k + g (k+1)) :
    ∀ k, peak p k ≤ mass g k := by
  intro k
  induction k with
  | zero => simpa [peak, mass] using h0
  | succ k ih =>
    have hb := peak_step_bound p g k (h k)
    simp only [mass]
    omega

theorem deficit_persists (p g : Nat → Nat)
    (h : ∀ k, p (k+1) ≤ peak p k + g (k+1))
    (j : Nat) (hj : peak p j < mass g j) :
    ∀ d, peak p (j+d) < mass g (j+d) := by
  intro d
  induction d with
  | zero => simpa using hj
  | succ d ih =>
    have hb := peak_step_bound p g (j+d) (h (j+d))
    change peak p (j+d+1) < mass g (j+d+1)
    rw [mass]
    omega

theorem saturated_atom_plateau (p g : Nat → Nat)
    (h0 : p 0 ≤ g 0)
    (h : ∀ k, p (k+1) ≤ peak p k + g (k+1))
    (N k : Nat) (hk : k+1 ≤ N) (hs : peak p N = mass g N)
    (hg : 0 < g (k+1)) : p (k+1) = mass g (k+1) := by
  have hprev := peak_mass_bound p g h0 h k
  have hnext := peak_mass_bound p g h0 h (k+1)
  have heq : peak p (k+1) = mass g (k+1) := by
    by_cases hn : peak p (k+1) = mass g (k+1)
    · exact hn
    · have hl : peak p (k+1) < mass g (k+1) := by omega
      have hd := deficit_persists p g h (k+1) hl (N-(k+1))
      have hsum : k+1+(N-(k+1)) = N := by omega
      rw [hsum, hs] at hd
      omega
  simp only [peak] at heq
  simp only [mass] at heq ⊢
  omega

-- Width of a decomposable prefix is bounded by an earlier plateau width.
theorem decomposable_prefix_width (Rprev a b RprevCost Rcost : Nat)
    (hsub : a + RprevCost ≤ Rprev) (hb : b ≤ Rcost)
    (hmon : RprevCost ≤ Rcost) :
    a+b-Rprev ≤ Rcost-RprevCost := by omega

-- Balanced residue window: any two nonmaximal representatives sum to an
-- integer in the same window or an adjacent maximal arc; no wrap back.
theorem balanced_residue_no_wrap (L R t i j q : Int)
    (hL : 0 ≤ L) (hR : 0 ≤ R) (hLt : L ≤ t) (hRt : R ≤ t)
    (hi : -L ≤ i ∧ i ≤ R) (hj : -L ≤ j ∧ j ≤ R)
    (hq : -L ≤ q ∧ q ≤ R) :
    -(R+L+t+1) < i+j-q ∧ i+j-q < R+L+t+1 := by omega

theorem balanced_positive_top (R t i j : Int)
    (hRt : R ≤ t) (hi : 1 ≤ i ∧ i ≤ R) (hj : 1 ≤ j ∧ j ≤ R)
    (h : R < i+j) : R+1 ≤ i+j ∧ i+j ≤ R+t := by omega

-- Complement partner and monotonicity force the first eligible pair tight.
theorem tight_first_partner (ki first partner K : Int)
    (hmin : first ≤ partner) (hK : K ≤ ki+first)
    (htight : ki+partner=K) : ki+first=K := by omega

theorem flat_partner (ki first partner K : Int)
    (h1 : ki+first=K) (h2 : ki+partner=K) : first=partner := by omega

-- Strict carrying improves value at identical total cost.
theorem strict_carry (q c b g cNew bNew : Nat) (hg : 0 < g)
    (hc : cNew = q*c) (hb : bNew = q*b+g) :
    q*c = cNew ∧ q*b < bNew := by omega

-- Carry increment telescoping at one step, in additive form.
theorem carry_increment_step (old carry gain total next : Nat)
    (hnext : next = old+carry+gain) (htotal : total ≤ old) :
    next - carry = old+gain ∧ total+gain ≤ next-carry := by omega

#print axioms peak_step_bound
#print axioms peak_mass_bound
#print axioms deficit_persists
#print axioms saturated_atom_plateau
#print axioms decomposable_prefix_width
#print axioms balanced_residue_no_wrap
#print axioms balanced_positive_top
#print axioms tight_first_partner
#print axioms flat_partner
#print axioms strict_carry
#print axioms carry_increment_step

end BalancedApery40
