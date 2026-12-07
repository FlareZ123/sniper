import Std
import Std.Tactic

namespace PaletteRelayCubic27

-- Exactly two residue pairs A={1,2}, B={3,0}.
def inA (r : Nat) : Bool := r%4==1 || r%4==2

def zeroSafe (a n1 n3 m : Fin 4) : Bool :=
  (List.range (m.val+1)).any (fun b => inA (a.val+n1.val+b)) ||
  (List.range (m.val+1)).any (fun b => !(inA (a.val+n3.val+b)))

-- If all three incident paths are relays, failure of a fully safe star
-- is exactly an odd offset matching the majority constant type.
theorem cubic_zero_exact : ∀ a n1 n3 m : Fin 4,
    n1.val+n3.val+m.val=3 →
    zeroSafe a n1 n3 m = !( (a.val==1 && n1.val>=2) || (a.val==3 && n3.val>=2)) := by decide

-- Opposite pair and physical parity when the hub alone is flipped.
-- l=true is a physical odd-length path (opposite bipartition colours).
def opposite (r : Fin 4) (l : Bool) : Nat :=
  if l then (r.val+2)%4 else if r.val%2=0 then r.val+1 else r.val-1

theorem opposite_correct : ∀ r : Fin 4, ∀ l : Bool,
    opposite r l < 4 ∧ inA (opposite r l) = !(inA r.val) ∧
    (opposite r l + r.val)%2 = (if l then 0 else 1) := by decide

def need (r : Fin 4) (l : Bool) (a : Fin 4) (b : Nat) : Nat :=
  (opposite r l + 8 - a.val - b)%4

-- A majority-D1 edge can be the sole unsafe path either with (r,b)=(2,0)
-- or with (r,b)=(3,1). Two remaining ports realize counts 0,1,2.
theorem two_trials_D1 : ∀ a : Fin 4, ∀ l : Bool,
    (need 2 l a 0 > 2 ∧ need 3 l a 1 > 2) ↔ (a.val=1 ∧ l=true) := by decide

theorem two_trials_D3 : ∀ a : Fin 4, ∀ l : Bool,
    (need 0 l a 0 > 2 ∧ need 1 l a 1 > 2) ↔ (a.val=3 ∧ l=true) := by decide

-- For the hard mixed majority, the two majority star bits are zero;
-- all other edges incident to either mark can be one, even if they meet.
theorem two_majority_ports : ∀ a : Fin 4, (a.val=1 ∨ a.val=3) →
    need a true a 0 = 2 := by decide

-- Uniform hub, two same-colour neighbours: choose their bits zero and
-- the third star bit one. Each mark again needs both other bits one.
theorem two_same_colour_ports : ∀ a : Fin 4, (a.val=1 ∨ a.val=3) →
    (opposite ⟨(a.val+1)%4, by omega⟩ false + 8 - a.val)%4 = 2 := by decide

-- At an all-cross cubic star, all three marks can take both other bits one.
theorem allcross_three_ports : ∀ a : Fin 4, (a.val=1 ∨ a.val=3) →
    (a.val+3)%2=0 ∧ (a.val+2)%2=1 ∧ (a.val+1)%2=0 ∧
    inA (a.val+2) = !(inA a.val) ∧ inA (a.val+1)=inA a.val := by decide

-- The residual side of a three-edge cut in a cubic graph has odd order.
theorem cubic_cut_odd (n e : Nat) (h : 3*n = 2*e+3) : n%2=1 := by omega

-- Both physical colour classes odd when total order is even and one is odd.
theorem other_colour_odd (p q : Nat) (h : (p+q)%2=0) (hp : p%2=1) : q%2=1 := by omega

-- A same-colour matching cannot cover an odd colour class.
theorem odd_matching_uncovered (n e u : Nat) (h : n=2*e+u) (hn : n%2=1) : 0<u := by omega

-- In the bad star-cut case the centre-colour count is even on each side.
-- Switching the parity orientation on one odd side changes its demand to
-- the opposite-colour count, now odd; the other side still has even demand.
theorem odd_component_switch (p q : Nat) (h : (p+q)%2=1) (hp : p%2=0) :
    q%2=1 ∧ (1+0+0)%2=q%2 ∧ (0+1+1)%2=p%2 := by omega

#print axioms cubic_zero_exact
#print axioms opposite_correct
#print axioms two_trials_D1
#print axioms two_trials_D3
#print axioms two_majority_ports
#print axioms two_same_colour_ports
#print axioms allcross_three_ports
#print axioms cubic_cut_odd
#print axioms other_colour_odd
#print axioms odd_matching_uncovered
#print axioms odd_component_switch
end PaletteRelayCubic27
