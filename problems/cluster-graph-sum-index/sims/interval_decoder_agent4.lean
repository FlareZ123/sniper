import Std

/-! Arithmetic kernels for the interval triangle and copied wedge decoders.
These lemmas do not formalize probability or the entropy chain rules. -/

theorem midpoint_outside_same_side (a b l u l' u' : Int)
    (hlo : 2*l ≤ a+b) (hhi : a+b ≤ 2*u)
    (hlo' : 2*l' ≤ a+b) (hhi' : a+b ≤ 2*u')
    (ha : a<l ∨ u<a) (hb : b<l' ∨ u'<b) :
    (a<l ∧ u'<b) ∨ (u<a ∧ b<l') := by
  omega

theorem triangle_interval_decoder
    (a b c la ua lb ub lc uc : Int)
    (hab1 : 2*la ≤ a+b ∧ a+b ≤ 2*ua)
    (hab2 : 2*lb ≤ a+b ∧ a+b ≤ 2*ub)
    (hac1 : 2*la ≤ a+c ∧ a+c ≤ 2*ua)
    (hac2 : 2*lc ≤ a+c ∧ a+c ≤ 2*uc)
    (hbc1 : 2*lb ≤ b+c ∧ b+c ≤ 2*ub)
    (hbc2 : 2*lc ≤ b+c ∧ b+c ≤ 2*uc) :
    (la ≤ a ∧ a ≤ ua) ∨ (lb ≤ b ∧ b ≤ ub) ∨ (lc ≤ c ∧ c ≤ uc) := by
  omega

theorem two_coordinate_change_impossible
    (a b la ua lb ub : Int)
    (hla : 0<la) (hlb : 0<lb)
    (haa : 2*la ≤ a ∧ a ≤ 2*ua)
    (hbb : 2*lb ≤ b ∧ b ≤ 2*ub)
    (hab1 : 2*la ≤ a+b ∧ a+b ≤ 2*ua)
    (hab2 : 2*lb ≤ a+b ∧ a+b ≤ 2*ub) :
    (la ≤ a ∧ a ≤ ua) ∨ (lb ≤ b ∧ b ≤ ub) := by
  omega

theorem critical_intervals_overlap
    (l m l' m' r : Int)
    (h1 : l'=l+r) (h2 : m'=m+r)
    (h3 : l<l') (h4 : l<m') (h5 : m<l') (h6 : m<m') :
    (l ≤ m ∧ m ≤ l') ∨ (m ≤ l ∧ l ≤ m') := by
  omega

theorem wedge_overlap_gap
    (x y lo hi low high : Int)
    (hx : lo ≤ x ∧ x ≤ hi) (hy : lo ≤ y ∧ y ≤ hi)
    (h0 : lo ≤ 0 ∧ 0 ≤ hi)
    (hxw : low ≤ x ∧ x ≤ high) (hyw : low ≤ y ∧ y ≤ high) :
    (lo ≤ x-y ∧ x-y ≤ hi) ∨ (lo ≤ y-x ∧ y-x ≤ hi) ∨
    (low ≤ x+y ∧ x+y ≤ high) := by
  omega

theorem parity_copy_gap (x y b₁ b₂ : Int)
    (h : x+y=b₁) (hb : b₁ % 2 = b₂ % 2) :
    (x-y + (b₁-b₂)) % 2 = b₁ % 2 := by
  omega

#print axioms midpoint_outside_same_side
#print axioms triangle_interval_decoder
#print axioms two_coordinate_change_impossible
#print axioms critical_intervals_overlap
#print axioms wedge_overlap_gap
#print axioms parity_copy_gap
