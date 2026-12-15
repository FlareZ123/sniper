import Lean

namespace SuffixConductor36

-- Denominator-cleared adjacent subgroup mean identities. All rational
-- origin values can be scaled by one positive common denominator.
theorem suffix_component (s p H lower B component : Int)
    (h1 : s * (lower + component + B) = H)
    (h0 : (s*p) * (lower+B) = H) :
    s*p*component = (p-1)*H := by
  grind

theorem suffix_component_positive (s p H lower B component : Int)
    (hs : 0 < s) (hp : 2 <= p) (hH : 0 < H)
    (h1 : s * (lower+component+B) = H)
    (h0 : (s*p)*(lower+B) = H) : 0 < component := by
  have he := suffix_component s p H lower B component h1 h0
  have hr : 0 < (p-1)*H := Int.mul_pos (by omega) hH
  have hsp : 0 <= s*p := Int.mul_nonneg (by omega) (by omega)
  apply Classical.byContradiction
  intro hn
  have hc : component <= 0 := by omega
  have hm := Int.mul_nonpos_of_nonneg_of_nonpos hsp hc
  omega

theorem incompatible_clean_suffixes (P Q A B H : Int)
    (hp : 3 <= P) (hq : 3 <= Q) (hh : 0 < H)
    (hs : A+B=H) (hb : P*B=H) (ha : Q*A=H) : False := by
  have he : P*Q*H=(P+Q)*H := by grind
  have hn : 0 <= (P-3)*(Q-3) := Int.mul_nonneg (by omega) (by omega)
  have heq : P*Q-P-Q=(P-3)*(Q-3)+2*(P-3)+2*(Q-3)+3 := by grind
  have hf : 0 < P*Q-P-Q := by omega
  have hc : 0 < (P*Q-P-Q)*H := Int.mul_pos hf hh
  have hz : (P*Q-P-Q)*H=0 := by grind
  omega

end SuffixConductor36
#print axioms SuffixConductor36.suffix_component
#print axioms SuffixConductor36.suffix_component_positive
#print axioms SuffixConductor36.incompatible_clean_suffixes
