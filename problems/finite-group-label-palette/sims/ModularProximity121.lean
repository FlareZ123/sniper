import Std
namespace ModularProximity121

-- A surplus endpoint moves a red-degree difference toward the reference.
theorem relative_step (d q : Nat) (hq : q ≤ d) (hp : 0 < q) :
    d - q < d := by omega

theorem modular_flip (r q m : Int) (h : q % m = 0) :
    (r-q)%m=r%m ∧ (r+q)%m=r%m := by
  constructor
  · rw [Int.sub_emod, h, Int.sub_zero, Int.emod_emod]
  · rw [Int.add_emod, h, Int.add_zero, Int.emod_emod]

-- Complement-based normalization never increases absolute spin.
theorem no_overshoot (s q : Int) (_hs : 0 ≤ s) (hq : 0 ≤ q ∧ q ≤ s) :
    -s ≤ s-2*q ∧ s-2*q ≤ s := by omega

theorem strict_partial (s q : Int) (hq : 0 < q ∧ q < s) :
    -s < s-2*q ∧ s-2*q < s := by omega

theorem parallel_four (s : Int) (hs : 4 < s) : -s < s-8 ∧ s-8 < s := by omega

theorem parallel_bound (k n : Nat) (hk : 1 ≤ k) (h : n ≤ 3*(k-1)+2) :
    n ≤ 3*k-1 := by omega

theorem two_pin_near (s : Int) (h : -5 ≤ s ∧ s ≤ 5) (he : s%2=0) :
    -4 ≤ s ∧ s ≤ 4 := by omega

-- Endpoint group H = (Z4)^(k-1) x Z2; quotient by c common phases.
theorem rank_budget_even (k c a b : Nat) (h : a+c+1=k) (hb : b=c+1) :
    3*a+b+2*c+2=3*k := by omega

theorem rank_budget_odd (k c a b : Nat) (h : a+c=k) (hb : b+1=c) :
    3*a+b+2*c+1=3*k := by omega

theorem common_high (a b x y : Int) (_hx : x%4=0 ∨ x%4=2)
    (hy : y%4=x%4) : (a+x-(b+y))%4=(a-b)%4 := by omega

theorem signed_common_high (q : Int) (h : q%4=0 ∨ q%4=2) :
    (-q)%4=q%4 := by omega

theorem component_budget (k c m : Nat) (hc : 1 ≤ c) (h : m+c ≤ 3*k) :
    2*m+2 ≤ 6*k := by omega

-- The three-mark sharp example: three positive cross incidences at a-b,
-- three at a-c, one b-c, and one positive loop at a. The b,c target forces
-- all four incidences equal; their shared edge forces the same sign.
theorem sharp_three (t u : Int) (ht : t=1 ∨ t= -1) (hu : u=1 ∨ u= -1)
    (h : (6*t+2*u)%8=0) :
    (6*t+2*u=8 ∧ 4*t=4) ∨ (6*t+2*u= -8 ∧ 4*t= -4) := by omega

theorem degree_budget (d k : Nat) (hk : 1 ≤ k) (h : d+4 ≤ 6*k) :
    d ≤ 6*k-4 := by omega
end ModularProximity121
#print axioms ModularProximity121.relative_step
#print axioms ModularProximity121.modular_flip
#print axioms ModularProximity121.no_overshoot
#print axioms ModularProximity121.strict_partial
#print axioms ModularProximity121.parallel_four
#print axioms ModularProximity121.parallel_bound
#print axioms ModularProximity121.two_pin_near
#print axioms ModularProximity121.rank_budget_even
#print axioms ModularProximity121.rank_budget_odd
#print axioms ModularProximity121.common_high
#print axioms ModularProximity121.signed_common_high
#print axioms ModularProximity121.component_budget
#print axioms ModularProximity121.sharp_three
#print axioms ModularProximity121.degree_budget
