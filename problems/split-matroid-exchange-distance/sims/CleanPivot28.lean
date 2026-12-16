import Std

namespace CleanPivot28

-- A tight colour h blocks precisely the other-colour-to-h substitutions.
def Legal (h : Nat) (a z : Nat) : Prop := z != h ∨ a = h

theorem cross_legal {h a b z w : Nat}
    (_ha : Legal h a z) (hb : Legal h b w) :
    Legal h a w ∨ Legal h b z := by
  unfold Legal at *
  by_cases az : a = h
  · exact Or.inl (Or.inr az)
  by_cases bw : b = h
  · exact Or.inr (Or.inr bw)
  · exact Or.inl (Or.inl (hb.resolve_right bw))

theorem marked_out_cross (h a w : Nat) (ha : a = h) : Legal h a w :=
  Or.inr ha

-- At a slack pivot every present outgoing is universal; a prescribed
-- incoming remains marked on its crossed arc.
theorem slack_in_cross {α : Type} (allowed : α → Prop) (z : α)
    (hz : allowed z) (b : α) : (fun (_ : α) (t : α) => allowed t) b z := hz

-- For tight h distinct from target-tight j, a pair-sum margin of two
-- leaves j slack even after one insertion.
theorem margin_preserves_slack (r uh uj ch cj cj' : Nat)
    (hpair : r + 2 ≤ uh + uj) (htight : ch = uh)
    (hrow : ch + cj ≤ r) (hstep : cj' ≤ cj + 1) : cj' < uj := by omega

-- A row tight in a colour in which the target is slack must have a wrong
-- label of that colour, stated in the exact colour-incidence decomposition.
theorem tight_wrong_exists (u common wrong missing : Nat)
    (hsource : common + wrong = u) (htarget : common + missing < u) :
    0 < wrong := by omega

-- If target and current row are tight in j and every remaining missing
-- label has colour j, every remaining wrong label does too.
theorem only_missing_tight_all_wrong_tight (u common wrongJ wrongOther missingJ : Nat)
    (hsource : common + wrongJ = u) (htarget : common + missingJ = u)
    (hbal : wrongJ + wrongOther = missingJ) : wrongOther = 0 := by omega

-- A universal pivot is safe after deleting its outgoing: the residual
-- capacities of all colours are positive. One travelling label fits.
theorem one_mobile_safe (u fixed : Nat) (h : fixed < u) : fixed + 1 ≤ u := by omega

-- With a present monochrome anchor block, a dangerous residual capacity
-- one is unique: distinct residual capacities sum to at least m+2.
theorem unique_dangerous (m v w : Nat) (hm : 1 ≤ m)
    (hpair : m + 2 ≤ v + w) (hv : v = 1) : w ≠ 1 := by omega

-- Every no-usable periodic node has at least six slots, all dirty.
theorem five_dirty_zero (d : Nat) (hd : d ≤ 5) : d / 3 - 1 = 0 := by omega

theorem dirty_monotone (d e : Nat) (h : d ≤ e) : d / 3 - 1 ≤ e / 3 - 1 := by omega

theorem dirty_excess_positive (d : Nat) (h : 0 < d / 3 - 1) : 6 ≤ d := by omega

theorem dirty_combine (d e : Nat) :
    (d / 3 - 1) + (e / 3 - 1) ≤ (d + e) / 3 - 1 := by omega

def charge (d B : Nat) : Nat := min (d / 3 - 1) B

theorem charge_fold (ds : List Nat) (B : Nat) :
    (ds.map (fun d => charge d B)).sum ≤ ds.sum / 3 - 1 := by
  induction ds with
  | nil => simp
  | cons d ds ih =>
    simp only [List.map_cons, List.sum_cons]
    have h := Nat.min_le_left (d / 3 - 1) B
    unfold charge
    exact Nat.le_trans (Nat.add_le_add h ih) (dirty_combine d ds.sum)

theorem charge_floor6 (ds : List Nat) (B : Nat) :
    (ds.map (fun d => charge d B)).sum ≤ B * (ds.sum / 6) := by
  induction ds with
  | nil => simp
  | cons d ds ih =>
    simp only [List.map_cons, List.sum_cons]
    by_cases h : d < 6
    · have hzero : d / 3 - 1 = 0 := by omega
      simp only [charge, hzero, Nat.zero_min, Nat.zero_add]
      have hh : ds.sum / 6 ≤ (d + ds.sum) / 6 := by omega
      exact Nat.le_trans ih (Nat.mul_le_mul_left B hh)
    · have hh : 1 + ds.sum / 6 ≤ (d + ds.sum) / 6 := by omega
      have hb : charge d B ≤ B := Nat.min_le_right _ _
      calc
        charge d B + (ds.map (fun d => charge d B)).sum ≤ B + B * (ds.sum / 6) :=
          Nat.add_le_add hb ih
        _ = B * (1 + ds.sum / 6) := by simp [Nat.mul_add]
        _ ≤ B * ((d + ds.sum) / 6) := Nat.mul_le_mul_left B hh

-- Arithmetic of the focused pivot's exact one-membership savings.
theorem focused_sharp (r k W T cp dp excess len : Nat)
    (hk : 1 ≤ k) (hW : W + T = r*k) (hp : cp+dp=r) (hc : cp≤T)
    (he : excess ≤ T-cp) (hl : len+dp ≤ W+excess) : len ≤ r*(k-1) := by
  have hmul : r*k = r*(k-1)+r := by
    have h : k = (k-1)+1 := by omega
    calc
      r*k = r*((k-1)+1) := congrArg (r*·) h
      _ = r*(k-1)+r := by simp [Nat.mul_add]
  omega

#print axioms cross_legal
#print axioms marked_out_cross
#print axioms slack_in_cross
#print axioms margin_preserves_slack
#print axioms tight_wrong_exists
#print axioms only_missing_tight_all_wrong_tight
#print axioms one_mobile_safe
#print axioms unique_dangerous
#print axioms five_dirty_zero
#print axioms dirty_monotone
#print axioms dirty_excess_positive
#print axioms dirty_combine
#print axioms charge_fold
#print axioms charge_floor6
#print axioms focused_sharp
end CleanPivot28
