import Std

namespace ReservoirRouting21

-- A two-sided saturated quota interval forces equality in every cut slack.
-- dI,dU are the intersection and union boundary sizes, e the cross edges.
theorem saturated_interval (M kI kU dI dU e L R : Nat)
    (hu : kU ≤ M) (hi : kI ≤ dI)
    (hcut : (L : Int) + R = (kI : Int) + kU - dI - dU - 2*e)
    (hsat : L+R=M) :
    kU=M ∧ dI=kI ∧ dU=0 ∧ e=0 := by omega

theorem quota_parity (lo hi parity : Nat) (h : lo < hi) :
    ∃ j, lo ≤ j ∧ j ≤ hi ∧ j%2=parity%2 := by
  by_cases hp : lo%2=parity%2
  · exact ⟨lo, by omega, by omega, hp⟩
  · exact ⟨lo+1, by omega, by omega, by omega⟩

-- If the free-trail graph has no edge across a proposed partition, all
-- free/free incidences on a side occur in pairs. A quota mismatch forces
-- a crossing, independent of signed edge values.
theorem endpoint_mismatch (d j internal : Nat) (h : d=j+2*internal) :
    d%2=j%2 := by omega

-- Opposite transitions at a pin contribute exactly one red incidence.
-- A signed edge contributes its sign bit to total endpoint-red parity.
theorem signed_edge_parity (a b t : Nat) (ha : a<2) (_hb : b<2)
    (ht : t<2) (h : (a+b)%2=t) : ((1-a)+(1-b))%2=t := by omega

theorem opposite_pair_toggle (a b : Nat) (ha : a<2) (_hb : b<2)
    (h : a+b=1) : (1-a)+(1-b)=1 := by omega

-- Each star leaf with slack d-k=0 consumes two units in a containing-center
-- cut; any positive even slack costs nothing or supplies extra capacity.
def leafCost (xs : List Nat) : Int := (xs.map fun a : Nat => 2*(a : Int)-2).sum

def zeroCount (xs : List Nat) : Nat := (xs.filter fun a => a==0).length

theorem star_slack_bound (xs : List Nat) :
    leafCost xs ≥ -2*(zeroCount xs : Int) := by
  induction xs with
  | nil => simp [leafCost,zeroCount]
  | cons a as ih =>
    by_cases h : a=0
    · subst a
      simp [leafCost,zeroCount] at ih ⊢
      omega
    · simp [leafCost,zeroCount,h] at ih ⊢
      omega

theorem strict_star_slack (center : Nat) (xs : List Nat)
    (hc : center ≥ 2) (hl : ∀ a ∈ xs, a ≥ 1) :
    (center : Int) + leafCost xs ≥ 2 := by
  have hz : zeroCount xs=0 := by
    induction xs with
    | nil => rfl
    | cons a as ih =>
      have ha := hl a (by simp)
      have h' : ∀ b ∈ as, b≥1 := by
        intro b hb
        exact hl b (by simp [hb])
      have hne : a ≠ 0 := by omega
      have hh := ih h'
      simp [zeroCount,hne] at hh ⊢
      exact hh
  have h := star_slack_bound xs
  omega

#print axioms saturated_interval
#print axioms quota_parity
#print axioms endpoint_mismatch
#print axioms signed_edge_parity
#print axioms opposite_pair_toggle
#print axioms star_slack_bound
#print axioms strict_star_slack
end ReservoirRouting21
