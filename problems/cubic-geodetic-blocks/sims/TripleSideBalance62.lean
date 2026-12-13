import Std

set_option linter.unusedVariables false

namespace TripleSideBalance62

-- The four blocks are determined by their two sheet offsets, each 0 or 1.
-- 00=long, 01 and 10=double, 11=triple. Length is s-(a+b+1).
abbrev Block := Fin 4

def a (p : Block) : Int := if p.val ≥ 2 then 1 else 0
def b (p : Block) : Int := if p.val % 2 = 1 then 1 else 0
def m (p : Block) : Int := a p + b p + 1
def u (p q : Block) : Int := m p + a q - a p
def v (p q : Block) : Int := m p + b q - b p
def w (p q : Block) : Int := m p + a q - b p
def z (p q : Block) : Int := m p + b q - a p
def dw (p q : Block) : Int := Int.ofNat (Int.natAbs (a q-a p))
def dz (p q : Block) : Int := Int.ofNat (Int.natAbs (b q-b p))
def admissible (len dist : Int) : Prop :=
  (len=1 ∧ dist=0) ∨ (len=2 ∧ dist=1) ∨ (len=3 ∧ dist=0)
instance (l d : Int) : Decidable (admissible l d) := inferInstanceAs (Decidable ((_ ∧ _) ∨ (_ ∧ _) ∨ (_ ∧ _)))

theorem all_connector_patterns : ∀ p q : Block,
  1 ≤ u p q ∧ u p q ≤ 3 ∧ 1 ≤ v p q ∧ v p q ≤ 3 ∧
  u p q+v p q=m p+m q ∧ w p q+z p q=m p+m q ∧
  w p q=1+a p+a q ∧ z p q=1+b p+b q := by decide

theorem all_reciprocal_chords : ∀ p q : Block,
  admissible (w p q) (dw p q) ∧ admissible (z p q) (dz p q) := by decide

-- Old antipode is at b+a-b; new antipode is p steps past b along F.
-- The length of transport is p-a+b=1+2*b. The terminal layer is short
-- iff the reciprocal chord through x is triple (both b-offsets 1).
theorem upper_transport : ∀ p q : Block,
  m p-a p+b p=1+2*b p ∧
  (b p=0 → m p≤v p q) ∧
  (b p=1 → ((b q=0 ∧ v p q=m p-1 ∧ z p q=2) ∨
             (b q=1 ∧ v p q=m p ∧ z p q=3))) := by decide

theorem lower_transport : ∀ p q : Block,
  m p-b p+a p=1+2*a p ∧
  (a p=0 → m p≤u p q) ∧
  (a p=1 → ((a q=0 ∧ u p q=m p-1 ∧ w p q=2) ∨
             (a q=1 ∧ u p q=m p ∧ w p q=3))) := by decide

-- Both the girth-cycle and (g+2)-cycle identities have this form:
-- c = H2 bits and k = active bits, or c = M bits and k = long bits.
def balance (c k : Nat → Nat) (s i : Nat) : Nat :=
  k i+c i+c (i+1)+c (i+s)

theorem balance_shift (c k : Nat → Nat) (s L : Nat)
    (hL : 2*s=L+1)
    (hc : ∀ i, c (i+L)=c i)
    (hstatus : ∀ i, c i+k i=c (i+s+1)+k (i+s))
    (i : Nat) : balance c k s (i+s)=balance c k s i := by
  have h := hstatus i
  have h2 : c (i+s+s)=c (i+1) := by
    rw [show i+s+s=(i+1)+L by omega, hc]
  unfold balance
  rw [h2]
  omega

theorem balance_adjacent (c k : Nat → Nat) (s L : Nat)
    (hL : 2*s=L+1)
    (hc : ∀ i, c (i+L)=c i)
    (hk : ∀ i, k (i+L)=k i)
    (hstatus : ∀ i, c i+k i=c (i+s+1)+k (i+s))
    (i : Nat) : balance c k s (i+1)=balance c k s i := by
  have h1 := balance_shift c k s L hL hc hstatus i
  have h2 := balance_shift c k s L hL hc hstatus (i+s)
  have h3 : balance c k s (i+s+s)=balance c k s (i+1) := by
    unfold balance
    rw [show i+s+s=(i+1)+L by omega, hk, hc]
    rw [show i+1+L+1=i+1+1+L by omega, hc]
    rw [show i+1+L+s=i+1+s+L by omega, hc]
  omega

theorem balance_constant (c k : Nat → Nat) (s L : Nat)
    (hL : 2*s=L+1)
    (hc : ∀ i, c (i+L)=c i)
    (hk : ∀ i, k (i+L)=k i)
    (hstatus : ∀ i, c i+k i=c (i+s+1)+k (i+s))
    (i : Nat) : balance c k s i=balance c k s 0 := by
  induction i with
  | zero => rfl
  | succ i ih => exact (balance_adjacent c k s L hL hc hk hstatus i).trans ih

-- Girth-cycle triple of H2 bits in half-step order, plus the active bit.
-- If inactive, the two end bits agree by slide invariance.
theorem girth_g1 (a b c k : Nat) (ha : a≤1) (hb : b≤1) (hc : c≤1) (hk : k≤1)
    (hf : a+b+c+k=1) (hinactive : k=0 → a=c)
    : a=0 ∧ c=0 := by omega
-- If a G=1 cycle has no H2 bits, all active bits are 1 (global corollary).

theorem girth_h1_activity (a b c k G : Nat) (ha : a≤1) (hb : b≤1) (hc : c≤1) (hk : k≤1)
    (hf : a+b+c+k=G) (hinactive : k=0 → a=c)
    (hpositive : 2≤G) (h1 : a=0 ∨ c=0) : k=1 := by omega

theorem girth_g2_triples (a b c k : Nat) (ha : a≤1) (hb : b≤1) (hc : c≤1) (hk : k≤1)
    (hf : a+b+c+k=2) (hinactive : k=0 → a=c) :
    (a=1 ∧ b=0 ∧ c=0 ∧ k=1) ∨
    (a=0 ∧ b=1 ∧ c=0 ∧ k=1) ∨
    (a=0 ∧ b=0 ∧ c=1 ∧ k=1) ∨
    (a=1 ∧ b=0 ∧ c=1 ∧ k=0) := by omega

theorem girth_g3_triples (a b c k : Nat) (ha : a≤1) (hb : b≤1) (hc : c≤1) (hk : k≤1)
    (hf : a+b+c+k=3) : 2≤a+b+c := by omega

-- Q-cycle triple of M bits in half-step order; long can only have zero endpoints.
theorem q_f1_spacing (a b c k : Nat) (hf : a+b+c+k=1) : a+b+c≤1 := by omega

theorem q_f2_triples (a b c k : Nat) (ha : a≤1) (hb : b≤1) (hc : c≤1) (hk : k≤1)
    (hf : a+b+c+k=2) (hlong : k=1 → a=0 ∧ c=0) :
    (a=0 ∧ b=1 ∧ c=1 ∧ k=0) ∨
    (a=1 ∧ b=0 ∧ c=1 ∧ k=0) ∨
    (a=1 ∧ b=1 ∧ c=0 ∧ k=0) ∨
    (a=0 ∧ b=1 ∧ c=0 ∧ k=1) := by omega

-- Each 1 in an F=2 word has a 1 at distance two on at least one side.
-- The distance-two neighbors are the ordinary cyclic neighbors.
theorem q_f2_no_isolated_marked (a b c d e : Nat)
    (hb : b≤1) (hd : d≤1) (hc : c=1)
    (hleft : 1≤a+b) (hright : 1≤d+e) (hmiddle : b+c+d≤2) :
    0<a ∨ 0<e := by omega

-- In F=1, a 1 followed by a gap >3 gives an impossible 00 pair of
-- ordinary adjacent windows, one of which is not long.
theorem q_f1_long_gap (a b c k : Nat) (hb : b=1) (ha : a=0) (hc : c=0)
    (hf : a+b+c+k=1) : k=0 := by omega

-- On F=2, a marked endpoint partner's Q-horizontal mate is R3
-- when the original window is R2. The other window has one marked
-- end by opposite-bit balance and the other by endpoint closure.
theorem q_f2_r2_mate (a b k : Nat) (hb : b=1) (hstatus : a+k=1)
    (hlong : k=1 → b=0) : a=1 ∧ k=0 := by omega

-- Final local counting consequences of the 3-coloured side-cycle graph.
theorem endpoint_congruences (S2 h1 h2 mix f e b u delta t : Nat)
    (hS : S2%3=0) (hsize : h1+h2=S2)
    (hb : b=h2+h1+mix+f) (hb3 : b%3=0)
    (he : e=b+2*u) (hdefect : e+2*t=delta+h2+f) (hd : delta%2=0)
    : (mix+f)%3=0 ∧ (h1+mix)%2=0 := by omega

end TripleSideBalance62
