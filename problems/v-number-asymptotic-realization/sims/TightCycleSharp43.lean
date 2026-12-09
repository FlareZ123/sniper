import Std

/-! Unbounded arithmetic, odd-gap parity, and periodic witness core for
    the sharp tight-cycle independent isolation theorem. The cycle-type
    graph reduction and cyclic mark-block classification are analytic. -/
namespace TightCycleSharp43

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem reverse_triple_budget (g m a b c : Nat)
    (hg : g = 3*m) (hs : a+b+c=g)
    (ha : a%3=2) (hb : b%3=2) (hc : c%3=2) :
    3+(a-2)/3+(b-2)/3+(c-2)/3=m+1 := by omega

theorem full_blocks_count (g m t : Nat)
    (hg : g=3*m) (ht : 3≤t) (h : g=3*(t-3)+3) : t=m+2 := by omega

def sameParityCount (p : Nat) : List Nat → Nat
  | [] => 0
  | d::ds => (if (p+d)%2=0 then 1 else 0)+sameParityCount (p+d) ds

theorem odd_gap_parity_count (ds : List Nat)
    (h : ∀ d ∈ ds, d%2=1) (p : Nat) :
    sameParityCount p ds = (ds.length+p%2)/2 := by
  induction ds generalizing p with
  | nil => simp [sameParityCount]
  | cons d ds ih =>
    have hd := h d (by simp)
    have hds : ∀ e ∈ ds, e%2=1 := by intro e he; exact h e (by simp [he])
    simp only [sameParityCount, List.length_cons, ih hds]
    split <;> omega

theorem interior_same_parity (k : Nat) (ds : List Nat)
    (h : ∀ d ∈ ds, d%2=1) (hl : ds.length=2*k+1) :
    sameParityCount 0 ds=k := by
  rw [odd_gap_parity_count ds h]; omega

theorem parity_pigeonhole (k a b : Nat) (h : 2*k-1 ≤ a+b) :
    k≤a ∨ k≤b := by omega

theorem anchor_budget (m k : Nat) (hm : m=2*k+1) :
    3*k+1-k=m ∧ 3*(m-1)=6*k := by omega

theorem same_parity_not_consecutive (a b : Nat) (h : a%2=b%2) :
    a+1≠b ∧ b+1≠a := by omega

-- The one missing mark in residue class zero, with class two empty.
-- Skip centers 5,11,...,6k-1 lie on the interior step-two anchor path
-- from 1 to 6k+1 and all have residue two.
theorem one_hole_skip (k r : Nat) (hr : r<k) :
    1<5+6*r ∧ 5+6*r<6*k+1 ∧ (5+6*r)%2=1 ∧ (5+6*r)%3=2 := by omega

theorem one_hole_skip_spacing (r s : Nat) (h : r≠s) :
    5+6*r≠5+6*s ∧ 5+6*r+2≠5+6*s ∧ 5+6*s+2≠5+6*r := by omega

-- g≥9, four matching edges: c0-u0, c2-x3, c5-p4, c_(g-2)-u_(g-2).
def cyc1 (g i j : Nat) : Prop :=
  i+1=j ∨ j+1=i ∨ i=0 ∧ j+1=g ∨ j=0 ∧ i+1=g

def cyc02 (g i j : Nat) : Prop :=
  i=j ∨ i+2=j ∨ j+2=i ∨ i+g=j+2 ∨ j+g=i+2

def wIdx (g i : Nat) : Nat :=
  match i with
  | 0 => 0 | 1 => 0 | 2 => 2 | 3 => 3
  | 4 => 5 | 5 => 4 | _ => g-2

def wOnC (i : Nat) : Bool := i%2==0
def wU (i : Nat) : Bool := i==1 || i==7

def cHits (g c i : Nat) : Prop :=
  if wU i then c=wIdx g i else cyc1 g c (wIdx g i)

def wAllowed (g a b : Nat) : Prop :=
  if a=b then False else
  if wOnC a then cHits g (wIdx g a) b else
  if wOnC b then cHits g (wIdx g b) a else
  if (a=3 ∧ b=5) ∨ (a=5 ∧ b=3) then False else
  if wU a = wU b then cyc1 g (wIdx g a) (wIdx g b)
  else cyc02 g (wIdx g a) (wIdx g b)

def paired (a b : Nat) : Prop := a≠b ∧ a/2=b/2

theorem periodic_witness_mask (g a b : Nat)
    (hg : 9≤g) (ha : a<8) (hb : b<8) :
    wAllowed g a b ↔ paired a b := by
  have ha' : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 := by omega
  have hb' : b=0 ∨ b=1 ∨ b=2 ∨ b=3 ∨ b=4 ∨ b=5 ∨ b=6 ∨ b=7 := by omega
  rcases ha' with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
  rcases hb' with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
  simp [wAllowed,wIdx,wOnC,wU,cHits,cyc1,cyc02,paired] <;> omega

theorem periodic_residual_anticomplete (g i a : Nat)
    (hg : 9≤g) (hi : 7≤i) (hj : i+4≤g) (ha : a<8) :
    ¬ cHits g i a ∧ (wOnC a=true → i≠wIdx g a) := by
  have ha' : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 := by omega
  rcases ha' with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp [cHits,wIdx,wOnC,wU,cyc1] <;> omega

theorem periodic_matching_budget (g m : Nat) (hm : 3≤m) (hg : g=3*m) :
    4+(g-9)/3=m+1 := by omega

#print axioms reverse_triple_budget
#print axioms full_blocks_count
#print axioms odd_gap_parity_count
#print axioms interior_same_parity
#print axioms parity_pigeonhole
#print axioms anchor_budget
#print axioms same_parity_not_consecutive
#print axioms one_hole_skip
#print axioms one_hole_skip_spacing
#print axioms periodic_witness_mask
#print axioms periodic_residual_anticomplete
#print axioms periodic_matching_budget
end TightCycleSharp43
