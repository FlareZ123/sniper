import Lean

namespace QuarticShared36

def cost (m e : Nat) : Int := 3 * (6 - 3 * (e : Int) - 2 * (m : Int))^2

def d2 (a : Nat) : Nat := a*(a-1)/2

def dr (a b : Nat) : Nat := d2 a + d2 b

def U (a b r D : Nat) : Int :=
  cost (a+b) 0 - 3*(a*b : Nat) + 39*(D-dr a b : Nat) + 33*(a+b-r : Nat)

theorem noninitial_multiple (a b : Nat) (ha : a ≤ 4) (hb : b ≤ 4)
    (hs : 2 ≤ a+b) : cost (a+b) 1 ≤ (3*(a*b)+39*dr a b : Nat) := by
  have A : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 := by omega
  have B : b=0 ∨ b=1 ∨ b=2 ∨ b=3 ∨ b=4 := by omega
  rcases A with A|A|A|A|A <;> subst a <;>
    rcases B with B|B|B|B|B <;> subst b <;>
    first | decide | omega

theorem satellite_multiple (s : Nat) (hs : 2 ≤ s) (hS : s ≤ 8) :
    cost s 2 - cost s 1 ≤ 33*(s : Int) := by
  have h : s=2 ∨ s=3 ∨ s=4 ∨ s=5 ∨ s=6 ∨ s=7 ∨ s=8 := by omega
  rcases h with h|h|h|h|h|h|h <;> subst s <;> decide

theorem smooth_costs : cost 1 1 = 3 ∧ cost 1 2 = 12 := by decide

theorem satellite_budget (u v t m r : Nat) (hu : u ≤ v)
    (hv : v+t+r ≤ m) : 33*t+3*u+12*v ≤ 33*(m-r) := by omega

theorem root_envelope (a b : Nat) (ha : 1 ≤ a) (hA : a ≤ 4)
    (hb : 1 ≤ b) (hB : b ≤ 4) (hs : 3 ≤ a+b) :
    cost (a+b) 0 + (33*(a+b-2)+12 : Nat) ≤ (3*(a*b)+39*dr a b : Nat) := by
  have A : a=1 ∨ a=2 ∨ a=3 ∨ a=4 := by omega
  have B : b=1 ∨ b=2 ∨ b=3 ∨ b=4 := by omega
  rcases A with A|A|A|A <;> subst a <;>
    rcases B with B|B|B|B <;> subst b <;>
    first | decide | omega

theorem root_penalty (a b : Nat) (ha : 1 ≤ a) (hA : a ≤ 4)
    (hb : 1 ≤ b) (hB : b ≤ 4) (hs : 3 ≤ a+b) :
    cost (a+b) 0 + (54*(a+b)+60 : Nat) ≤ (108*dr a b+108+3*(a*b) : Nat) := by
  have A : a=1 ∨ a=2 ∨ a=3 ∨ a=4 := by omega
  have B : b=1 ∨ b=2 ∨ b=3 ∨ b=4 := by omega
  rcases A with A|A|A|A <;> subst a <;>
    rcases B with B|B|B|B <;> subst b <;>
    first | decide | omega

theorem U_upper (a b r D : Nat) (ha : 1 ≤ a) (hA : a ≤ 4)
    (hb : 1 ≤ b) (hB : b ≤ 4) (hs : 3 ≤ a+b)
    (hr : 2 ≤ r) (hR : r ≤ a+b) (hD : dr a b ≤ D) :
    U a b r D + 12 ≤ (39*D : Nat) := by
  have h := root_envelope a b ha hA hb hB hs
  unfold U
  omega

theorem U_penalty (a b r D : Nat) (ha : 1 ≤ a) (hA : a ≤ 4)
    (hb : 1 ≤ b) (hB : b ≤ 4) (hs : 3 ≤ a+b)
    (_hr : 2 ≤ r) (hR : r ≤ a+b) (hD : dr a b ≤ D) :
    54*(2*(D : Int)-r+2)-U a b r D ≥ 60 := by
  have h := root_penalty a b ha hA hb hB hs
  unfold U
  omega

def pairPenalty8 (k : Nat) : Nat := if k=2 then 351 else if k=3 then 648 else 8*(33*k-36)

theorem shared_gap (k : Nat) (hk : 2 ≤ k) :
    pairPenalty8 k+8*51 ≤ 8*(33*k+33) := by
  by_cases h2 : k=2
  · subst k; decide
  by_cases h3 : k=3
  · subst k; decide
  simp [pairPenalty8,h2,h3]
  omega

theorem mixed_quartic_budget (di ds q n : Nat) (hD : di+ds ≤ 6)
    (hQ : q+21*n ≤ 48*di+39*ds) (h0 : n=0 → di=0) : q ≤ 267 := by
  by_cases hn : n=0
  · have := h0 hn; omega
  · omega

theorem pair_cost_global (k t : Nat) (hk : k≤96) (ht : 4*t≤k) : 3*k+9*t≤504 := by omega

theorem terminal_scalar : 27*102*8+4*351+51*8 > 2976*8 := by decide

#print axioms noninitial_multiple
#print axioms satellite_multiple
#print axioms smooth_costs
#print axioms satellite_budget
#print axioms root_envelope
#print axioms root_penalty
#print axioms U_upper
#print axioms U_penalty
#print axioms shared_gap
#print axioms mixed_quartic_budget
#print axioms pair_cost_global
#print axioms terminal_scalar

end QuarticShared36
