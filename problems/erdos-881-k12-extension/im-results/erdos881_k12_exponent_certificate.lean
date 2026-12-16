import Lean

/-!
# Order-12 residue-trap: BEL phase exponent and planting certificates

This file uses Lean core only. The tuple (beta, theta, gamma) = (13, 14, 141)
and the 142-phase budget belong to the 11-slot BEL one-phase argument. The
separate provisional planting/stage tuple (16, 17, 172) is recorded in
`erdos881_k12_counting.lean`. This file also formalizes the P3
constant-multiplicity reduction and planting interval arithmetic; it does not
formalize the full probabilistic phase or the stage recursion.
-/

def sumRange (f : Nat → Nat) (n : Nat) : Nat := ((List.range n).map f).sum

def k12Beta : Nat := 13
def k12Theta : Nat := 14
def k12Gamma : Nat := 141
def k12W : Nat := 11
def k12PhaseCount : Nat := 142
def k12B : Nat := 8192
def k12A : Nat := 16384

theorem k12_minimal_exponent_certificate :
    k12Theta ≥ k12Beta + 1 ∧
    k12Gamma ≥ 10 * k12Theta + 1 ∧
    k12Beta * k12W ≥ k12Gamma + 2 ∧
    k12Gamma ≥ k12Beta * (k12W - 1) + 2 ∧
    2 * k12Gamma ≥ k12Beta * (2 * k12W - 1) + 2 ∧
    k12Gamma ≥ 10 * k12Beta + 1 := by
  unfold k12Theta k12Beta k12Gamma k12W
  omega

/-- The first three exponent constraints force beta >= 13 at w = 11. -/
theorem k12_beta_lower_bound (beta theta gamma : Nat)
    (h1 : theta ≥ beta + 1)
    (h2 : gamma ≥ 10 * theta + 1)
    (h3 : beta * 11 ≥ gamma + 2) :
    13 ≤ beta := by
  omega

theorem k12_minimum_is_attained :
    k12Beta = 13 ∧ k12Theta = 14 ∧ k12Gamma = 141 := by
  exact ⟨rfl, rfl, rfl⟩

theorem k12_phase_count : k12Gamma + 1 = k12PhaseCount := by
  rfl

/-- A phase adds at most 11K labels; 142 phases add at most 1562K. -/
theorem k12_one_level_label_bound : k12PhaseCount * k12W = 1562 := by
  rfl

/-- The new level bases are B=2^13 for X and A=2^14 for the old-set budget. -/
theorem k12_scale_constants : k12B = 8192 ∧ k12A = 16384 ∧ k12A = 2 * k12B := by
  exact ⟨rfl, rfl, rfl⟩

/-- The geometric sum of 1562*B^j over earlier levels is below 1600*B^i. -/
theorem k12_low_geometric_constant : 1562 * k12B ≤ 1600 * (k12B - 1) := by
  unfold k12B
  omega

/-- The start-state and one-level contributions fit the 3200*B^i stage budget. -/
theorem k12_stage_x_constant : 1600 + 1562 * k12B ≤ 3200 * k12B := by
  unfold k12B
  omega

theorem sumRange_const (n k : Nat) : sumRange (fun _ => k) n = n * k := by
  induction n with
  | zero => simp [sumRange]
  | succ n ih =>
      change ((List.range (n + 1)).map (fun _ => k)).sum = (n + 1) * k
      simp only [List.range_succ, List.map_append, List.sum_append,
        List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
      have ih' : ((List.range n).map (fun _ => k)).sum = n * k := ih
      rw [ih', Nat.add_mul]
      omega

/-- If every multiplicity in a nine-label group is constant, its total is nine times
    the multiplicity of the distinguished last label. -/
theorem k12_group_constant_total (m : Nat → Nat) (r : Nat) :
    sumRange (fun g => sumRange (fun _ => m g) 9) r = 9 * sumRange m r := by
  induction r with
  | zero => simp [sumRange]
  | succ r ih =>
      change ((List.range r.succ).map (fun g => sumRange (fun _ => m g) 9)).sum =
        9 * ((List.range r.succ).map m).sum
      simp only [List.range_succ, List.map_append, List.sum_append,
        List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
      have ih' : ((List.range r).map (fun g => sumRange (fun _ => m g) 9)).sum =
          9 * ((List.range r).map m).sum := ih
      have hlast : sumRange (fun _ => m r) 9 = 9 * m r := sumRange_const 9 (m r)
      rw [ih', hlast, Nat.mul_add]
      omega

/-- The constant-multiplicity P3 case leaves exactly four old/X terms. -/
theorem k12_p3_constant_arithmetic (old x planted groups : Nat)
    (htotal : old + x + planted = 13) (hold : 2 ≤ old)
    (hpositive : 0 < planted) (hgroups : planted = 9 * groups) :
    groups = 1 ∧ planted = 9 ∧ old + x = 4 := by
  omega

theorem k12_p3_constant_case (m : Nat → Nat) (r old x planted : Nat)
    (hplanted : planted = sumRange (fun g => sumRange (fun _ => m g) 9) r)
    (htotal : old + x + planted = 13) (hold : 2 ≤ old)
    (hpositive : 0 < planted) :
    sumRange m r = 1 ∧ planted = 9 ∧ old + x = 4 := by
  have hgroups : planted = 9 * sumRange m r := by
    rw [hplanted, k12_group_constant_total]
  have h := k12_p3_constant_arithmetic old x planted (sumRange m r)
    htotal hold hpositive hgroups
  exact ⟨by omega, h.2.1, h.2.2⟩

/-- Eight free values in (13L/2,7L] have doubled sum in (104L,112L]. -/
theorem k12_free_sum_bounds (L z0 z1 z2 z3 z4 z5 z6 z7 : Nat)
    (h0 : 13 * L < 2 * z0) (h1 : 13 * L < 2 * z1)
    (h2 : 13 * L < 2 * z2) (h3 : 13 * L < 2 * z3)
    (h4 : 13 * L < 2 * z4) (h5 : 13 * L < 2 * z5)
    (h6 : 13 * L < 2 * z6) (h7 : 13 * L < 2 * z7)
    (u0 : 2 * z0 ≤ 14 * L) (u1 : 2 * z1 ≤ 14 * L)
    (u2 : 2 * z2 ≤ 14 * L) (u3 : 2 * z3 ≤ 14 * L)
    (u4 : 2 * z4 ≤ 14 * L) (u5 : 2 * z5 ≤ 14 * L)
    (u6 : 2 * z6 ≤ 14 * L) (u7 : 2 * z7 ≤ 14 * L) :
    104 * L < 2 * (z0 + z1 + z2 + z3 + z4 + z5 + z6 + z7) ∧
    2 * (z0 + z1 + z2 + z3 + z4 + z5 + z6 + z7) ≤ 112 * L := by
  omega

theorem k12_J_unfiltered_size (L : Nat) (heven : L % 2 = 0) :
    7 * L - (13 * L / 2) = L / 2 := by
  omega

/-- The dependent ninth label lies in [15L/2,25L/2), hence above every free label. -/
theorem k12_plant_last_label_tight_bounds (L kappa freeSum last : Nat)
    (hklo : 127 * L ≤ 2 * kappa)
    (hkhi : 2 * kappa ≤ 129 * L)
    (hslo : 104 * L < 2 * freeSum)
    (hshi : 2 * freeSum ≤ 112 * L)
    (hdef : last + freeSum = kappa) :
    15 * L ≤ 2 * last ∧ 2 * last < 25 * L := by
  omega

theorem k12_plant_last_gt_free (L last z : Nat)
    (hlast : 15 * L ≤ 2 * last) (hfree : 2 * z ≤ 14 * L) (hL : 0 < L) :
    z < last := by
  omega
