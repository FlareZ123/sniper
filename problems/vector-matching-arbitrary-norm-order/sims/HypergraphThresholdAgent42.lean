import Lean

/-! Integer bookkeeping for the expander obstruction in complete hypergraphs.
The expander existence and matching construction are proved in the manuscript. -/
namespace HypergraphThreshold

theorem threshold_plus (n a c d : Int)
    (hn : a+c+d=n) (hd : 0<=d) (hc : 0<=c) (hexp : c<=7*d) :
    -15*d <= a-c-n ∧ a-c-n <= 15*d := by omega

theorem threshold_minus (n a c d : Int)
    (hn : a+c+d=n) (hd : 0<=d) (ha : 0<=a) (hexp : a<=7*d) :
    -15*d <= a-c+n ∧ a-c+n <= 15*d := by omega

theorem sign_sum_parity (l : List Int)
    (hs : ∀ z ∈ l, z=1 ∨ z= -1) : l.sum % 2 = (l.length : Int) % 2 := by
  induction l with
  | nil => simp
  | cons z rest ih =>
    have hz := hs z (by simp)
    have hrest : ∀ w ∈ rest, w=1 ∨ w= -1 := by
      intro w hw
      exact hs w (by simp [hw])
    have hh := ih hrest
    simp only [List.sum_cons, List.length_cons, Int.natCast_succ]
    omega

theorem odd_sign_sum_nonzero (l : List Int)
    (hs : ∀ z ∈ l, z=1 ∨ z= -1) (ho : l.length % 2=1) : l.sum ≠ 0 := by
  have hp := sign_sum_parity l hs
  omega

theorem arbitrary_norm_scaled_bound (n B d D5 : Int)
    (hgap : d>=n-15*B) (hpen : D5>=8*B) (hbal : D5>=2*d) :
    19*D5>=8*n := by omega

theorem max_norm_bound (n B d D : Int)
    (hgap : d>=n-15*B) (hpen : D>=2*B) (hbal : D>=d) :
    17*D>=2*n := by omega

theorem two_coordinate_bound (n B d D2 : Int)
    (hgap : d>=n-15*B) (hpen : 0<=d) (hbal : D2>=B+d) :
    15*D2>=n := by omega

theorem three_colour_max_bound (n B d D : Int)
    (hgap : d>=n-15*B) (hpen : D>=B) (hbal : 2*D>=B+d) :
    16*D>=n := by omega

theorem three_colour_l1_bound (n B d D : Int)
    (hgap : d>=n-15*B) (hpen : D>=2*B) (hbal : D>=B+d) :
    8*D>=n := by omega

end HypergraphThreshold
#print axioms HypergraphThreshold.threshold_plus
#print axioms HypergraphThreshold.threshold_minus
#print axioms HypergraphThreshold.sign_sum_parity
#print axioms HypergraphThreshold.odd_sign_sum_nonzero
#print axioms HypergraphThreshold.arbitrary_norm_scaled_bound
#print axioms HypergraphThreshold.max_norm_bound
#print axioms HypergraphThreshold.two_coordinate_bound
#print axioms HypergraphThreshold.three_colour_max_bound
#print axioms HypergraphThreshold.three_colour_l1_bound
