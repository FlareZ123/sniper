import Std

/-! Abstract core of coarse exterior-anchor alignment.
The literal parking, label classification and code counting bridge is in
punctured-mask-alignment-agent92.md.  No end-to-end formalization claim. -/
namespace HAlignment92

abbrev Wire := Nat × Nat

def Before (p q : Wire) : Prop := max p.1 p.2 < min q.1 q.2

def Ordered : List Wire → Prop
  | [] => True
  | p :: ps => (∀ q, q ∈ ps → Before p q) ∧ Ordered ps

def Match (H : Nat → Int) (P : Nat → Bool) (w : Wire) : Prop :=
  H w.1 = H w.2 ∧ P w.1 = P w.2

/-- Opposite-side deletion of a common exterior anchor and its two mates.
The surviving wires retain the same H-value and parity. -/
theorem splice_match {H : Nat → Int} {P : Nat → Bool} {a a' b b' r : Nat}
    (hl : Match H P (a,a')) (hr : Match H P (b',b))
    (ha : H a = H r) (hb : H b = H r)
    (hpa : P a = P b) : Match H P (b',a') := by
  rcases hl with ⟨hlh, hlp⟩
  rcases hr with ⟨hrh, hrp⟩
  exact ⟨hrh.trans (hb.trans (ha.symm.trans hlh)), hrp.trans (hpa.symm.trans hlp)⟩

theorem splice_before_left {p : Wire} {a a' b b' r : Nat}
    (h : Before p (a,a')) (hab : Before (a,a') (r,r))
    (hbr : Before (r,r) (b',b)) : Before p (b',a') := by
  simp [Before] at *
  omega

theorem splice_before_right {p : Wire} {a a' b b' r : Nat}
    (h : Before (b',b) p) (hab : Before (a,a') (r,r))
    (hbr : Before (r,r) (b',b)) : Before (b',a') p := by
  simp [Before] at *
  omega

def delta (t : Nat) (w : Wire) : Int :=
  (if w.1 < t then 1 else 0) - (if w.2 < t then 1 else 0)

def totalDelta (t : Nat) : List Wire → Int
  | [] => 0
  | p::ps => delta t p + totalDelta t ps

theorem delta_unit (t : Nat) (p : Wire) : -1 ≤ delta t p ∧ delta t p ≤ 1 := by
  unfold delta
  split <;> split <;> omega

theorem nonzero_straddles {t : Nat} {p : Wire} (h : delta t p ≠ 0) :
    t ≤ max p.1 p.2 := by
  by_cases ht : t ≤ max p.1 p.2
  · exact ht
  · have h1 : p.1 < t := by omega
    have h2 : p.2 < t := by omega
    exact False.elim (h (by simp [delta,h1,h2]))

theorem after_straddler_zero {t : Nat} {p q : Wire}
    (h : delta t p ≠ 0) (hb : Before p q) : delta t q = 0 := by
  have ht := nonzero_straddles h
  unfold Before at hb
  have h1 : ¬ q.1 < t := by omega
  have h2 : ¬ q.2 < t := by omega
  simp [delta,h1,h2]

theorem total_zero (t : Nat) (ps : List Wire)
    (h : ∀ p, p ∈ ps → delta t p = 0) : totalDelta t ps = 0 := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp [totalDelta,hp,ht]

/-- Disjoint ordered spans imply at most one net unmatched event at any cut. -/
theorem ordered_rank_one (t : Nat) (ps : List Wire) (h : Ordered ps) :
    -1 ≤ totalDelta t ps ∧ totalDelta t ps ≤ 1 := by
  induction ps with
  | nil => simp [totalDelta]
  | cons p ps ih =>
    rcases h with ⟨hbefore,hord⟩
    by_cases hz : delta t p = 0
    · simpa [totalDelta,hz] using ih hord
    · have ht := total_zero t ps (fun q hq => after_straddler_zero hz (hbefore q hq))
      simpa [totalDelta,ht] using delta_unit t p

/-- At a common exterior anchor the endpoint ranks differ only by the
retained-event prefix count discrepancy. -/
theorem anchor_label_shift {base d t u v : Int}
    (h : -1 ≤ u-v ∧ u-v ≤ 1) :
    -1 ≤ (base-(t-u)-d)-(base-(t-v)-d) ∧
          (base-(t-u)-d)-(base-(t-v)-d) ≤ 1 := by omega

/-- Adjacent exterior labels cannot cross a label excluded from both
exterior-only sets, such as a mixed double or inherited singleton. -/
theorem no_cross_fixed {a b j : Int}
    (hab : -1 ≤ a-b ∧ a-b ≤ 1) (ha : a ≠ j) (hb : b ≠ j) :
    (a < j ↔ b < j) := by omega

theorem threshold_count (j : Int) (ps : List (Int × Int))
    (h : ∀ p, p ∈ ps → -1 ≤ p.1-p.2 ∧ p.1-p.2 ≤ 1 ∧ p.1 ≠ j ∧ p.2 ≠ j) :
    (ps.filter (fun p => decide (p.1 < j))).length =
    (ps.filter (fun p => decide (p.2 < j))).length := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    have he := no_cross_fixed ⟨hp.1,hp.2.1⟩ hp.2.2.1 hp.2.2.2
    by_cases h1 : p.1 < j
    · have h2 := he.mp h1
      simp [List.filter,h1,h2,ht]
    · have h2 : ¬ p.2 < j := fun z => h1 (he.mpr z)
      simp [List.filter,h1,h2,ht]

/-- Equality of shifted values for corresponding retained events rules
out delaying an unchanged internal move through exterior-only events. -/
theorem no_delay_same_disp {a b : Nat} {d e : Int}
    (h : d+(a:Int)=e+(b:Int)) (hde : d=e) : a=b := by omega

/-- Mixed opening or inherited exterior-singleton label is forced by
completed exterior-pair anchors and earlier protected exterior events. -/
theorem protected_rank {n e r s d : Int} :
    n+e-1-(r+r+s)-d = n+e-1-(2*r+s)-d := by omega

/-- Nonroot budget for a chosen parity skeleton: every wholly exterior
pair consumes a positive even event, and each even mixed opening consumes
another, so the internal-only positive-even count is at most the remainder. -/
theorem nonroot_budget {k R a b u : Nat} (h : k = R+a+b+u) :
    b ≤ k-R-a := by omega

end HAlignment92

#print axioms HAlignment92.splice_match
#print axioms HAlignment92.splice_before_left
#print axioms HAlignment92.splice_before_right
#print axioms HAlignment92.delta_unit
#print axioms HAlignment92.nonzero_straddles
#print axioms HAlignment92.after_straddler_zero
#print axioms HAlignment92.total_zero
#print axioms HAlignment92.ordered_rank_one
#print axioms HAlignment92.anchor_label_shift
#print axioms HAlignment92.no_cross_fixed
#print axioms HAlignment92.threshold_count
#print axioms HAlignment92.no_delay_same_disp
#print axioms HAlignment92.protected_rank
#print axioms HAlignment92.nonroot_budget
