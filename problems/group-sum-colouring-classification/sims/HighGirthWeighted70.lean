import Std

namespace HighGirthWeighted70

/-- Prime-power size estimate used for every positive-valuation cell. -/
theorem pow_ge_mul (q w : Nat) (hq : 2 ≤ q) (hw : 1 ≤ w) : q*w ≤ q^w := by
  induction w with
  | zero => omega
  | succ w ih =>
    by_cases hz : w = 0
    · subst w; simp
    · have hp : q*w ≤ q^w := ih (by omega)
      have h2 : w+1 ≤ w*q := by
        have hh := Nat.mul_le_mul_left w hq
        omega
      rw [Nat.pow_succ]
      calc
        q*(w+1) ≤ q*(w*q) := Nat.mul_le_mul_left q h2
        _ = (q*w)*q := by rw [Nat.mul_assoc]
        _ ≤ q^w*q := Nat.mul_le_mul_right q hp

/-- The factor 2 per extra valuation is what makes both leading layers rigid. -/
theorem cell_cost (q w : Nat) (hq : 2 ≤ q) (hw : 1 ≤ w) :
    (6*q^w : Int) - 2 ≥ (6*(q:Int)-2)*(w:Int) + 2*((w:Int)-1) := by
  have hp := pow_ge_mul q w hq hw
  have hp' : (q:Int)*(w:Int) ≤ (q:Int)^(w:Nat) := by exact_mod_cast hp
  rw [Int.sub_mul, Int.mul_assoc]
  omega

/-- Combine the forest boundary, support size and matching-rank inequalities. -/
theorem cost_from_forest (v t b f r rank s ell bad : Int)
    (hb : v+t+1 ≤ b) (hr : r = f-t+rank) (hv : s ≤ v)
    (hf : s-ell ≤ f) (hm : ell-1-bad ≤ rank) :
    2*s-bad ≤ b+r := by omega

/-- The aggregate valuation bound, including all possible sources of slack. -/
theorem aggregate_cost (c q k w cells ell bad excess : Int)
    (hq : 2 ≤ q) (hk : 1 ≤ k) (hw : k ≤ w)
    (hcells : 0 ≤ cells) (hwm : cells ≤ w) (hml : cells ≤ ell)
    (hb : 0 ≤ bad) (he : 0 ≤ excess)
    (hc : (6*q-2)*w-2 + 2*(w-cells) + 4*(ell-cells) + 5*bad + 2*excess ≤ c) :
    (6*q-2)*k-2 ≤ c := by
  have hpos : 0 ≤ 6*q-2 := by omega
  have hm := Int.mul_le_mul_of_nonneg_left hw hpos
  omega

/-- Cost at most one more than the minimum forces unit valuations, no zero
    positive matching edges, no bad negative edges, and minimal cell sizes. -/
theorem two_layer_rigidity (c q k w cells ell bad excess : Int)
    (hq : 2 ≤ q) (hk : 1 ≤ k) (hw : k ≤ w)
    (hcells : 0 ≤ cells) (hwm : cells ≤ w) (hml : cells ≤ ell)
    (hb : 0 ≤ bad) (he : 0 ≤ excess)
    (hc : (6*q-2)*w-2 + 2*(w-cells) + 4*(ell-cells) + 5*bad + 2*excess ≤ c)
    (hu : c ≤ (6*q-2)*k-1) :
    w=k ∧ cells=k ∧ ell=k ∧ bad=0 ∧ excess=0 := by
  have hpos : 0 ≤ 6*q-2 := by omega
  have hm := Int.mul_le_mul_of_nonneg_left hw hpos
  have hwk : w=k := by
    by_cases hn : w=k
    · exact hn
    · have hh : k+1 ≤ w := by omega
      have h := Int.mul_le_mul_of_nonneg_left hh hpos
      rw [Int.mul_add, Int.mul_one] at h
      omega
  subst w
  omega

/-- Exact nonnegative four-part slack identity at a rigid alternating path. -/
theorem slack_identity (c b v t f rank s k : Int)
    (hc : c = b+f-t+rank) :
    c = 2*s + (b-v-t-1) + (v-s) + (f-(s-k)) + (rank-(k-1)) := by omega

/-- If the retained vertices contain the whole path and one extra vertex,
    there can be no excess comparison edge. The graph argument then removes
    that last possibility by identifying all comparison endpoints. -/
theorem slack_two_layers (c b v t f rank s k : Int)
    (hc : c=b+f-t+rank) (hu : c≤2*s+1)
    (hb : v+t+1≤b) (hv : s≤v) (hf : s-k≤f) (hr : k-1≤rank) :
    (v=s ∨ f=s-k) ∧ (f=s-k ∨ f=s-k+1) ∧ (rank=k-1 ∨ rank=k) := by omega

/-- Once the single nonunit invariant is known, only two excess-edge cases
    are possible; their sign is the opposite of the leading term. -/
theorem two_edge_cases (c b f s k : Int)
    (hc : c=b+f-1) (hb : s+k+1≤b) (hf : s-k≤f) (hu : c≤2*s+1) :
    (c=2*s ∧ b=s+k+1 ∧ f=s-k) ∨
    (c=2*s+1 ∧ b=s+k+2 ∧ f=s-k) ∨
    (c=2*s+1 ∧ b=s+k+1 ∧ f=s-k+1) := by omega

/-- Count correction terms: one added outside deletion, or one added
    comparison outside the induced core. -/
theorem correction_count (m s : Int) : (m-2*s-1)+(m-s+1)=2*m-3*s := by omega

/-- Valuation bound for the tie between 2^(8u) and 3^(5u). -/
theorem tie_valuation_bound (a u d : Int) (hu : 1≤u) (hd : 1≤d)
    (ha : (8*u-1)*d≤a) : 7≤a ∧ 8*u≤a+1 ∧ d≤a := by
  have hh : 0≤8*u-1 := by omega
  have hh2 := Int.mul_le_mul_of_nonneg_left hd hh
  rw [Int.mul_one] at hh2
  have hh3 : 1≤8*u-1 := by omega
  have hh4 := Int.mul_le_mul_of_nonneg_right hh3 (show 0≤d by omega)
  rw [Int.one_mul] at hh4
  omega

/-- Integer inequality excluding the two-prime tie at all sizes. -/
theorem exp_beats_linear (j : Nat) (hj : 3≤j) : 7*(2*j+1)+5 < 2^(j+4) := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases he : j=2
    · subst j; decide
    · have hj' : 3≤j := by omega
      have hp := ih hj'
      have heq : j+1+4=j+4+1 := by omega
      rw [heq, Nat.pow_succ]
      omega

#print axioms pow_ge_mul
#print axioms cell_cost
#print axioms cost_from_forest
#print axioms aggregate_cost
#print axioms two_layer_rigidity
#print axioms slack_identity
#print axioms slack_two_layers
#print axioms two_edge_cases
#print axioms correction_count
#print axioms tie_valuation_bound
#print axioms exp_beats_linear
end HighGirthWeighted70
