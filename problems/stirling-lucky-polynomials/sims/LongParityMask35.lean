import Std

namespace LongParityMask35

-- A valid deletion of the highest singleton at the maximal remaining
-- endpoint forces its label among every candidate with the same word value.
theorem forced_maximum (s j b ep w : Nat)
    (blocker : s <= j) (maximal : ep <= b)
    (actual : ep = j+w) (test : b = s+w) : j=s ∧ ep=b := by omega

-- If an earlier endpoint cannot lie in the pending singleton interval,
-- distinctness and the singleton blocker force it above that interval.
theorem preceding_exterior (s j b ep p : Nat)
    (hj : s < j) (he : j <= ep) (hs : p < b)
    (hcover : ¬ (s <= ep ∧ ep < b)) (hdist : ep ≠ b) : p < ep := by omega

theorem preceding_even_long (j ep b p w : Nat)
    (hj : j < p) (hb : p < b) (he : b < ep)
    (hw : ep=j+w) (hpar : w%2=0) : 4 <= w := by omega

theorem preceding_odd_long (j ep b p w : Nat)
    (hj : j < p) (hb : p < b) (he : b < ep)
    (hw : ep=j+w) (hpar : w%2=1) : 3 <= w := by omega

-- The exact endpoint budget after deleting m inherited target-parity
-- exterior events. s is the number of complement endpoints strictly >p.
theorem residual_balance (t r v e h d eps eta s m L V O k q : Int)
    (hM : t+r=h+d) (hE : e+r-v=2*d+eps)
    (hL : L=e-eta-s-m) (hV : V=v-m) (hO : O=t+V)
    (hk : k=O-L) (hq : q=eta+s-eps) :
    L-V=2*d-r-q ∧ O-h=d-r+V ∧ k=h-d+q ∧
    r+L+V=2*d+2*V-q := by omega

theorem single_mask_exponent (d r V L q : Int)
    (hr : 0 <= r) (h : L-V=2*d-r-q) :
    2*(d-r+V) <= L+V+q := by omega

theorem paired_mask_exponent (d r V L q : Int)
    (hr : d <= r) (hV : 0 <= V) (h : L-V=2*d-r-q) :
    2*(2*d-r+V+max 0 (r-d-V)) <= r+L+V+q := by omega

theorem count_factor (J : Nat) : J+1 <= 2^J := by
  induction J with
  | zero => decide
  | succ J ih =>
    rw [Nat.pow_succ]
    omega

-- Removing J exceptional doubles leaves descending short-positive suffixes.
-- The maximum of the long-exception orbit saving and chain saving pays
-- a third of the remaining positive count.
theorem dense_chain (B K R r J : Nat) (hK : K<=2*R+2*r) :
    B<=3*max (R-J) (B-K-2*J)+2*r+4*J := by omega

theorem scalar_constants : 18*49 > 80*11 ∧ 24*7 > 15*11 ∧
    14*10 >= 9*15 ∧ 7*16384 >= 5*(54*(12*30)+18*49) := by decide

#print axioms forced_maximum
#print axioms preceding_exterior
#print axioms preceding_even_long
#print axioms preceding_odd_long
#print axioms residual_balance
#print axioms single_mask_exponent
#print axioms paired_mask_exponent
#print axioms count_factor
#print axioms dense_chain
#print axioms scalar_constants

end LongParityMask35
