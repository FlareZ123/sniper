import Std

namespace IsolatedBurning11

-- Number of heavy positions in an alternating word.
def altCount : Bool → Nat → Nat
  | _, 0 => 0
  | s, n+1 => (if s then 1 else 0) + altCount (!s) n

theorem altCount_formula (s : Bool) (n : Nat) :
    altCount s n = if s then (n+1)/2 else n/2 := by
  induction n generalizing s with
  | zero => cases s <;> decide
  | succ n ih =>
    cases s <;> simp [altCount, ih] <;> omega

theorem alternating_tile_capable (s : Bool) (k t : Nat)
    (h : altCount s k ≤ t) :
    k ≤ 2*t+1 ∧ (k = 2*t+1 → s = false) := by
  rw [altCount_formula] at h
  cases s <;> simp at h ⊢ <;> omega

theorem alternating_tile_flexible (s : Bool) (k t : Nat)
    (h : k ≤ 2*t) : altCount s k ≤ t := by
  rw [altCount_formula]
  cases s <;> simp <;> omega

theorem alternating_tile_conditional (t : Nat) :
    altCount false (2*t+1) = t := by
  rw [altCount_formula]
  simp
  omega

-- A non-capable tile's endpoint may be exempt, but its departures are not.
theorem noncap_heavy_prefix (k t len : Nat)
    (hk : 2*t+1 < k)
    (h : altCount false (min k (len-1)) ≤ t) :
    len ≤ 2*t+2 := by
  rw [altCount_formula] at h
  simp at h
  by_cases hh : k ≤ len-1
  · rw [Nat.min_eq_left hh] at h
    omega
  · rw [Nat.min_eq_right (by omega : len-1 ≤ k)] at h
    omega

theorem noncap_light_prefix (k t len : Nat)
    (hk : 2*t+1 < k)
    (h : altCount true (min k (len-1)) ≤ t) :
    len ≤ 2*t+1 := by
  rw [altCount_formula] at h
  simp at h
  by_cases hh : k ≤ len-1
  · rw [Nat.min_eq_left hh] at h
    omega
  · rw [Nat.min_eq_right (by omega : len-1 ≤ k)] at h
    omega

theorem alternating_prefix_exhaustion (P P0 part T : Nat)
    (hP : P ≤ P0) (hp : part ≤ 2*T+2)
    (h : P+part = P0+2*T+2) :
    P = P0 ∧ part = 2*T+2 := by omega

theorem separator_light_left (T tl tr l r : Nat)
    (htl : tl ≤ T) (htr : tr ≤ T)
    (hl : l ≤ 2*tl+1) (hr : r ≤ 2*tr+2)
    (hs : l+r = 4*T+3) :
    tl = T ∧ tr = T ∧ l = 2*T+1 ∧ r = 2*T+2 := by omega

theorem separator_heavy_left (T tl tr l r : Nat)
    (htl : tl ≤ T) (htr : tr ≤ T)
    (hl : l ≤ 2*tl+2) (hr : r ≤ 2*tr+1)
    (hs : l+r = 4*T+3) :
    tl = T ∧ tr = T ∧ l = 2*T+2 ∧ r = 2*T+1 := by omega

theorem variable_internal_heavy (T eleft eright : Int)
    (_hl : 0 ≤ eleft ∧ eleft ≤ 1) (_hr : 0 ≤ eright ∧ eright ≤ 1) :
    (2*T+2-eleft+eright) - (1-eleft) - eright = 2*T+1 := by omega

theorem core_volume_exhaustion (V e extra : Nat)
    (he : e ≤ 1) (hx : extra = 0 ∨ 5 ≤ extra)
    (h : V+extra = V+e) :
    e = 0 ∧ extra = 0 := by omega

theorem offset_parity (nom actual eleft eright : Int)
    (hl : 0 ≤ eleft ∧ eleft ≤ 1) (hr : 0 ≤ eright ∧ eright ≤ 1)
    (h : actual = nom+eright-eleft)
    (hp : actual % 2 = nom % 2) : eleft = eright := by omega

-- Expansion tree: a multi-child filler is represented by binary
-- branches, with zero-error dummy branches as needed. Unary fillers
-- have exact length because all tile lengths are odd.
inductive Expansion where
  | leaf (len : Int)
  | unary (child : Expansion)
  | branch (err : Int) (left right : Expansion)

def leafCount : Expansion → Int
  | .leaf _ => 1
  | .unary t => leafCount t
  | .branch _ l r => leafCount l + leafCount r

def leafMass : Expansion → Int
  | .leaf n => n
  | .unary t => leafMass t
  | .branch _ l r => leafMass l + leafMass r

def nominalMass : Expansion → Int
  | .leaf n => n
  | .unary t => nominalMass t
  | .branch e l r => nominalMass l + nominalMass r - e

def valid : Expansion → Prop
  | .leaf _ => True
  | .unary t => valid t
  | .branch e l r => -1 ≤ e ∧ e ≤ 1 ∧ valid l ∧ valid r

theorem expansion_error (t : Expansion) (h : valid t) :
    1 ≤ leafCount t ∧
    -(leafCount t - 1) ≤ leafMass t - nominalMass t ∧
    leafMass t - nominalMass t ≤ leafCount t - 1 := by
  induction t with
  | leaf n => simp [leafCount, leafMass, nominalMass]
  | unary t ih =>
    exact ih h
  | branch e l r ihl ihr =>
    simp [valid] at h
    have hl := ihl h.2.2.1
    have hr := ihr h.2.2.2
    simp [leafCount, leafMass, nominalMass]
    omega

theorem expansion_root_error (t : Expansion) (h : valid t)
    (target d : Int) (hd : -1 ≤ d ∧ d ≤ 1)
    (hn : nominalMass t = target+d) :
    1 ≤ leafCount t ∧
    -leafCount t ≤ leafMass t-target ∧
    leafMass t-target ≤ leafCount t := by
  have hh := expansion_error t h
  omega

theorem unary_filler_exact (f child d : Int)
    (hf : f % 2 = 1) (hc : child % 2 = 1)
    (hd : -1 ≤ d ∧ d ≤ 1) (h : child = f+d) :
    d=0 ∧ child=f := by omega

theorem branching_child_strict (f child others d : Int)
    (ho : 5 ≤ others) (hd : -1 ≤ d ∧ d ≤ 1)
    (h : child+others=f+d) : child < f := by omega

-- Encoded numerical items all lie in a narrow interval around 2C.
-- The target is around 4C; even after one unit error per leaf the
-- expansion tree has exactly two leaves.
theorem two_leaf_forced (C D P k mass target : Int)
    (hC : D+P+2 < C) (hP : 0 < P) (hD : 0 < D)
    (hk : 1 ≤ k)
    (hlo : k*(2*C+3) ≤ mass)
    (hhi : mass ≤ k*(2*(C+D+P)+1))
    (htlo : 4*C+2*D+4 ≤ target)
    (hthi : target ≤ 4*C+2*D+2*P+2)
    (he : -k ≤ mass-target ∧ mass-target ≤ k) :
    k = 2 := by
  by_cases h1 : k=1
  · subst k
    simp at hhi
    omega
  · by_cases h2 : k=2
    · exact h2
    · have h3 : 3 ≤ k := by omega
      have hh := Int.mul_le_mul_of_nonneg_right h3 (show 0 ≤ 2*C+2 by omega)
      have hl : k*(2*C+3) = k*(2*C+2)+k := by
        rw [show 2*C+3 = (2*C+2)+1 by omega, Int.mul_add]
        simp
      rw [hl] at hlo
      omega

theorem pair_congruence_exact (mass target : Int)
    (hm : mass % 8 = 2) (ht : target % 8 = 2)
    (he : -2 ≤ mass-target ∧ mass-target ≤ 2) :
    mass = target := by omega

theorem x_pair_impossible (D P x x' z : Int)
    (hD : 2*P < D) (hx : x ≤ P) (hx' : x' ≤ P)
    (hz : 0 < z) : x+x' < D+z := by omega

theorem y_pair_impossible (D P y y' z : Int)
    (hD : 2*P < D) (hP : 0 < P)
    (hy : 0 < y) (hy' : 0 < y') (hz : z ≤ P) :
    D+y+y' > z := by omega

-- General adjacent-sum mass rounding.
theorem local_adjacent_defect (p c next slackl slackr M a : Int)
    (hp : a ≤ p) (hM : c+next ≤ M)
    (hl : slackl < next) (hr : 1 ≤ slackr) :
    1-p+c+slackl-slackr ≤ M-a-1 := by omega

theorem endpoint_allowance (a b M x y : Int)
    (ha : 1 ≤ a) (hb : a+b ≤ M) (hx : x ≤ b) (hy : y ≤ b) :
    x+y-M ≤ M-a-1 := by omega

theorem augmented_capacity (B d : Int) :
    (B+d)*(B+d)-d*(B+d-1) = B*B+d*B+d := by
  simp [Int.add_mul, Int.mul_add, Int.mul_sub]
  rw [Int.mul_comm B d]
  omega

end IsolatedBurning11

#print axioms IsolatedBurning11.altCount_formula
#print axioms IsolatedBurning11.alternating_tile_capable
#print axioms IsolatedBurning11.alternating_tile_flexible
#print axioms IsolatedBurning11.alternating_tile_conditional
#print axioms IsolatedBurning11.noncap_heavy_prefix
#print axioms IsolatedBurning11.noncap_light_prefix
#print axioms IsolatedBurning11.alternating_prefix_exhaustion
#print axioms IsolatedBurning11.separator_light_left
#print axioms IsolatedBurning11.separator_heavy_left
#print axioms IsolatedBurning11.variable_internal_heavy
#print axioms IsolatedBurning11.core_volume_exhaustion
#print axioms IsolatedBurning11.offset_parity
#print axioms IsolatedBurning11.expansion_error
#print axioms IsolatedBurning11.expansion_root_error
#print axioms IsolatedBurning11.unary_filler_exact
#print axioms IsolatedBurning11.branching_child_strict
#print axioms IsolatedBurning11.two_leaf_forced
#print axioms IsolatedBurning11.pair_congruence_exact
#print axioms IsolatedBurning11.x_pair_impossible
#print axioms IsolatedBurning11.y_pair_impossible
#print axioms IsolatedBurning11.local_adjacent_defect
#print axioms IsolatedBurning11.endpoint_allowance
#print axioms IsolatedBurning11.augmented_capacity
