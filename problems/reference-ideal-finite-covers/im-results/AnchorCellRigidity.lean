import Std.Tactic

/-! Core discrete-cut and interval consistency lemmas for the high-density
reference-ideal product decomposition. No Mathlib dependency. -/
namespace AnchorCellRigidity

/-- A double-cut phase straddles the mandatory included lower segment and
mandatory excluded upper segment. -/
theorem double_cut_straddles (N b h d t : Nat)
    (hbelow : b + h <= N - 1) (habove : d + h <= N - 1)
    (hcell : t + N <= b + h + d) (hN : 0 < N) :
    t < b ∧ b + h < t + N := by
  omega

/-- Single-cut phases have exactly the central cuts. -/
theorem forced_segment_lengths (N b h d : Nat)
    (hN : 0 < N)
    (hbelow : b + h <= N - 1) (habove : d + h <= N - 1)
    (hlen : N - 1 <= b + h + d)
    (hleft : b <= b + h + d - (N - 1))
    (hright : N - 1 <= b + h) :
    b = b + h + d - (N - 1) ∧ b = d ∧
      h = 2 * (N - 1) - (b + h + d) := by
  omega

/-- Each length-N interval crosses both non-neutral end segments. -/
theorem cell_meets_ends (N b h d t : Nat)
    (hbelow : b + h <= N - 1) (habove : d + h <= N - 1)
    (hcell : t + N <= b + h + d) (hN : 0 < N) :
    t + 1 <= b ∧ b + h + 1 <= t + N := by
  omega

/-- Every element of a chain of length at least N belongs to a full N-cell. -/
theorem covered_by_cell (N L p : Nat) (hN : 0 < N) (hL : N <= L)
    (hp : 0 < p) (hpL : p <= L) :
    ∃ t : Nat, t < p ∧ p <= t + N ∧ t + N <= L := by
  by_cases h : p <= N
  · exact ⟨0, by omega, by omega, by omega⟩
  · exact ⟨p - N, by omega, by omega, by omega⟩

/-- If one full interval contains a comparison below and a comparison
above an anchor, all equal-length intervals meet that anchor by monotonicity.
Here lo and hi record comparison with that fixed anchor on either side. -/
theorem constant_anchor (N s : Nat) (lo hi : Nat → Prop)
    (lower : ∀ x y, x <= y → lo y → lo x)
    (upper : ∀ x y, x <= y → hi x → hi y)
    (hN : 0 < N)
    (wlo : ∃ p, s < p ∧ p <= s + N ∧ lo p)
    (whi : ∃ q, s < q ∧ q <= s + N ∧ hi q) :
    ∀ t, ∃ p, t < p ∧ p <= t + N ∧ (lo p ∨ hi p) := by
  intro t
  obtain ⟨p, hp1, hp2, hpl⟩ := wlo
  obtain ⟨q, hq1, hq2, hqh⟩ := whi
  by_cases h : t <= s
  · exact ⟨t + 1, by omega, by omega, Or.inl (lower (t + 1) p (by omega) hpl)⟩
  · exact ⟨t + N, by omega, by omega, Or.inr (upper q (t + N) (by omega) hqh)⟩

#print axioms double_cut_straddles
#print axioms forced_segment_lengths
#print axioms cell_meets_ends
#print axioms covered_by_cell
#print axioms constant_anchor
end AnchorCellRigidity
