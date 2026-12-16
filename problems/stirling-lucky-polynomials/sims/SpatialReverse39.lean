import Std.Tactic

/-! Arithmetic core of reverse spatial characterization. A higher-labelled
pair wholly before the current lower endpoint has both endpoints strictly
between the current label and lower endpoint. Hence 2H <= l-j (strict if l>j).
After erasing higher labels, the remaining lower endpoint is l-2H and at most
2i lower-label endpoints can precede it. -/
namespace SpatialReverse39

theorem compressed_rank (j l H i : Nat)
    (hgap : j + 2 * H <= l) (hprefix : l <= 2 * H + 2 * i) :
    j <= l - 2 * H ∧ l - 2 * H - j <= 2 * i - j ∧ j <= 2 * i := by
  omega

theorem exceptional_rank_positive (j l H : Nat)
    (hgap : j + 2 * H < l) : 0 < l - 2 * H - j := by omega

theorem ordinary_rank_zero (j l H : Nat)
    (h : j = l) (hgap : j + 2 * H <= l) : l - 2 * H - j = 0 := by omega

theorem prefix_nonnegative (k i t next : Nat)
    (hk : k <= 2 * t) (hi : i <= t)
    (hnext : i < t → k <= next) (hup : i < t → next <= 2 * i) : k <= 2 * i := by
  by_cases h : i < t
  · have h1 := hnext h
    have h2 := hup h
    omega
  · omega

#print axioms compressed_rank
#print axioms exceptional_rank_positive
#print axioms ordinary_rank_zero
#print axioms prefix_nonnegative
end SpatialReverse39
