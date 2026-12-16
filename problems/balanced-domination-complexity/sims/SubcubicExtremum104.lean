import Std

namespace SubcubicExtremum104

-- The closed-neighborhood equations on the two nonzero label classes.
theorem weight_even (p m pp mm cross : Int)
    (hp : p + 2*pp = cross) (hm : m + 2*mm = cross) :
    p - m = 2*(mm-pp) := by omega

-- Sum of all closed-neighborhood equations and the handshake lemma.
theorem degree_deficit (delta n edges w dp dm dz r : Int)
    (hclosed : (delta+1)*w = dp-dm)
    (hhand : dp+dm+dz = delta*n-2*edges)
    (hr : r = edges-n+1) :
    (delta+1)*w = (delta-2)*n+2-2*r-2*dm-dz := by
  rw [hclosed, Int.sub_mul]
  omega

theorem slack_identity (n w edges dp dm dz r : Int)
    (hclosed : 8*w = dp-dm) (hhand : dp+dm+dz = 3*n-2*edges)
    (hr : r = edges-n+1) :
    n+2-8*w = 2*r+2*dm+dz := by omega

-- H is induced by all zero vertices and the negative vertices with one
-- positive neighbor and no negative neighbor. Their H-degrees are 2-deficit,
-- except pure zeros (3-deficit). Thus the handshake lemma gives hH.
theorem nonempty_H_slack (s r dm dz rh ch pure : Int)
    (hs : s = 2*r+2*dm+dz)
    (hH : 2*rh-2*ch = pure-dm-dz)
    (hrh : rh ≤ r) (hch : 1 ≤ ch) :
    2+dm+pure ≤ s := by omega

-- a = number of high positives (even), b = low negatives,
-- c = mixed zeros, d = pure zeros. The graph proof gives hn by cross-edge
-- counting; if H is empty then b=c=d=0. dm=0 gives c=2*b.
theorem near_extremal (n w a aHalf b c d dm dz r s : Int)
    (ha : a = 2*aHalf)
    (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hdm : 0 ≤ dm) (hdz : 0 ≤ dz) (hr : 0 ≤ r)
    (hn : n = 6*w+2*a+2*b+c+d)
    (hs : s = n+2-8*w) (hslack : s = 2*r+2*dm+dz)
    (hH : b+c+d > 0 → 2+dm+d ≤ s)
    (hfull : dm = 0 → c = 2*b) :
    0 ≤ s ∧ s ≠ 1 ∧ (s = 0 → w % 2 = 1) ∧
      (s = 2 → w % 2 = 0) := by
  have hempty : s < 2 → b+c+d = 0 := by
    intro h
    by_cases hnz : b+c+d = 0
    · exact hnz
    · have hh := hH (by omega)
      omega
  refine ⟨by omega, ?_, ?_, ?_⟩
  · intro h
    have hh := hempty (by omega)
    omega
  · intro h
    have hh := hempty (by omega)
    omega
  · intro h
    by_cases h0 : b+c+d = 0
    · omega
    · have hh := hH (by omega)
      have hm : dm = 0 := by omega
      have hcb := hfull hm
      omega

-- From the order defect and parity exclusions to the exact all-order upper bound.
def maxHalf (n : Nat) : Nat :=
  let q := (n+2)/8
  let s := n+2-8*q
  if q = 0 then 0 else
    if s = 1 || (s = 0 && q%2 = 0) || (s = 2 && q%2 = 1) then q-1 else q

theorem exact_upper (n w : Nat)
    (h : 8*w ≤ n+2)
    (h1 : n+2-8*w ≠ 1)
    (h0 : n+2-8*w = 0 → w%2 = 1)
    (h2 : n+2-8*w = 2 → w%2 = 0) :
    w ≤ maxHalf n := by
  have hq : w ≤ (n+2)/8 := by omega
  dsimp [maxHalf]
  split
  · rename_i hzero; omega
  · rename_i hnonzero
    split
    · rename_i hex
      simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at hex
      by_cases hw : w ≤ (n+2)/8-1
      · exact hw
      · have heq : w = (n+2)/8 := by omega
        rcases hex with (hbad | ⟨hbad,hpar⟩) | ⟨hbad,hpar⟩
        · omega
        · have ho := h0 (by omega); omega
        · have he := h2 (by omega); omega
    · exact hq

-- An ordered rooted limb has at most two children, so adding its parent
-- gives degree at most three. For a whole tree use parent label zero but
-- no parent vertex. Validity is exactly the literal closed-neighborhood
-- equation and ternarity, recursively at every vertex.
inductive Limb where
  | leaf (a : Int)
  | one (a : Int) (t : Limb)
  | two (a : Int) (t u : Limb)
  deriving Repr

def label : Limb → Int
  | .leaf a | .one a _ | .two a _ _ => a

attribute [simp] label.eq_1 label.eq_2 label.eq_3

def order : Limb → Nat
  | .leaf _ => 1
  | .one _ t => 1+order t
  | .two _ t u => 1+order t+order u

def weight : Limb → Int
  | .leaf a => a
  | .one a t => a+weight t
  | .two a t u => a+weight t+weight u

def valid : Int → Limb → Prop
  | p, .leaf a => -1 ≤ a ∧ a ≤ 1 ∧ p+a=0
  | p, .one a t => -1 ≤ a ∧ a ≤ 1 ∧ p+a+label t=0 ∧ valid a t
  | p, .two a t u => -1 ≤ a ∧ a ≤ 1 ∧ p+a+label t+label u=0 ∧ valid a t ∧ valid a u

-- B has a negative root with a positive parent: one negative partner
-- and three positive leaves. It is the five-vertex limb of a double star.
def B : Limb := .two (-1) (.two (-1) (.leaf 1) (.leaf 1)) (.leaf 1)

def oddLimb : Nat → Limb
  | 0 => B
  | k+1 => .two (-1) (.two (-1) (.leaf 1) (.leaf 1))
      (.two 1 (.two 1 B B) (oddLimb k))

theorem oddLimb_data (k : Nat) : label (oddLimb k) = -1 ∧
    valid 1 (oddLimb k) ∧ order (oddLimb k) = 16*k+5 ∧
    weight (oddLimb k) = 4*(k:Int)+1 := by
  induction k with
  | zero => simp [oddLimb, B, valid, order, weight]
  | succ k ih =>
    rcases ih with ⟨hl,hv,ho,hw⟩
    simp [oddLimb, B, valid, order, weight, hl, hv, ho, hw]
    constructor <;> omega

def oddTree (k : Nat) : Limb := .one 1 (oddLimb k)

theorem oddTree_data (k : Nat) : valid 0 (oddTree k) ∧
    order (oddTree k) = 16*k+6 ∧ weight (oddTree k) = 4*(k:Int)+2 := by
  rcases oddLimb_data k with ⟨hl,hv,ho,hw⟩
  simp [oddTree, valid, order, weight, hl, hv, ho, hw]
  constructor <;> omega

def zeroChain : Nat → Limb
  | 0 => .leaf 0
  | k+1 => .one 0 (zeroChain k)

theorem zeroChain_data (k : Nat) : label (zeroChain k) = 0 ∧
    valid 0 (zeroChain k) ∧ order (zeroChain k) = k+1 ∧
    weight (zeroChain k) = 0 := by
  induction k with
  | zero => simp [zeroChain, valid, order, weight]
  | succ k ih =>
    rcases ih with ⟨hl,hv,ho,hw⟩
    simp [zeroChain, valid, order, weight, hl, hv, ho, hw]
    omega

-- A mixed zero with positive child and negative parent; arbitrary neutral
-- padding hangs off its otherwise unused third port.
def padMixed (t : Limb) : Nat → Limb
  | 0 => .one 0 t
  | k+1 => .two 0 t (zeroChain k)

theorem padMixed_data (t : Limb) (k : Nat) (hl : label t = 1) (hv : valid 0 t) :
    label (padMixed t k) = 0 ∧ valid (-1) (padMixed t k) ∧
      order (padMixed t k) = 1+order t+k ∧ weight (padMixed t k) = weight t := by
  cases k with
  | zero => simp [padMixed, valid, order, weight, hl, hv]
  | succ k =>
    rcases zeroChain_data k with ⟨hz,hv0,ho,hw⟩
    simp [padMixed, valid, order, weight, hl, hv, hz, hv0, ho, hw]

def arm (k extra : Nat) : Limb := padMixed (.one 1 (oddLimb k)) extra

theorem arm_data (k extra : Nat) : label (arm k extra) = 0 ∧
    valid (-1) (arm k extra) ∧ order (arm k extra) = 16*k+7+extra ∧
    weight (arm k extra) = 4*(k:Int)+2 := by
  rcases oddTree_data k with ⟨hv,ho,hw⟩
  have h := padMixed_data (oddTree k) extra (by rfl) hv
  rcases h with ⟨hl,hv',ho',hw'⟩
  change order (arm k extra) = 1+order (oddTree k)+extra at ho'
  change weight (arm k extra) = weight (oddTree k) at hw'
  exact ⟨hl,hv',by omega,by omega⟩

-- Stretch the root edge of the odd tree by three vertices, then pad.
def paddedOdd (k extra : Nat) : Limb := .one 1 (.one (-1) (arm k extra))

theorem paddedOdd_data (k extra : Nat) : valid 0 (paddedOdd k extra) ∧
    order (paddedOdd k extra) = 16*k+9+extra ∧
    weight (paddedOdd k extra) = 4*(k:Int)+2 := by
  rcases arm_data k extra with ⟨hl,hv,ho,hw⟩
  simp [paddedOdd, valid, order, weight, hl, hv, ho, hw]
  omega

-- A negative low center with a positive leaf and two mixed-zero arms.
def evenTree (k extra : Nat) : Limb := .one 1 (.two (-1) (arm 0 extra) (arm k 0))

theorem evenTree_data (k extra : Nat) : valid 0 (evenTree k extra) ∧
    order (evenTree k extra) = 16*k+16+extra ∧
    weight (evenTree k extra) = 4*(k:Int)+4 := by
  rcases arm_data 0 extra with ⟨hl0,hv0,ho0,hw0⟩
  rcases arm_data k 0 with ⟨hl,hv,ho,hw⟩
  simp [evenTree, valid, order, weight, hl0,hv0,ho0,hw0,hl,hv,ho,hw]
  constructor <;> omega

-- Complete constructive attainability for all admissible positive weights.
theorem attainable (n w : Nat) (hw : 0 < w)
    (hsize : 8*w ≤ n+2) (h1 : n+2-8*w ≠ 1)
    (h0 : n+2-8*w = 0 → w%2=1)
    (h2 : n+2-8*w = 2 → w%2=0) :
    ∃ t : Limb, valid 0 t ∧ order t = n ∧ weight t = 2*(w:Int) := by
  by_cases ho : w%2 = 1
  · let k := w/2
    have wk : w = 2*k+1 := by dsimp [k]; omega
    by_cases hz : n+2-8*w = 0
    · rcases oddTree_data k with ⟨hv,hn,hw'⟩
      refine ⟨oddTree k,hv,?_,?_⟩ <;> omega
    · have hn : 16*k+9 ≤ n := by
        have hs2 : n+2-8*w ≠ 2 := by intro h; have := h2 h; omega
        omega
      let extra := n-(16*k+9)
      rcases paddedOdd_data k extra with ⟨hv,hn',hw'⟩
      refine ⟨paddedOdd k extra,hv,?_,?_⟩ <;> dsimp [extra] at * <;> omega
  · let k := w/2-1
    have wk : w = 2*k+2 := by dsimp [k]; omega
    have hn : 16*k+16 ≤ n := by
      have hs0 : n+2-8*w ≠ 0 := by intro h; exact ho (h0 h)
      omega
    let extra := n-(16*k+16)
    rcases evenTree_data k extra with ⟨hv,hn',hw'⟩
    refine ⟨evenTree k extra,hv,?_,?_⟩ <;> dsimp [extra] at * <;> omega

#print axioms weight_even
#print axioms degree_deficit
#print axioms slack_identity
#print axioms nonempty_H_slack
#print axioms near_extremal
#print axioms exact_upper
#print axioms oddLimb_data
#print axioms oddTree_data
#print axioms zeroChain_data
#print axioms padMixed_data
#print axioms arm_data
#print axioms paddedOdd_data
#print axioms evenTree_data
#print axioms attainable
end SubcubicExtremum104
