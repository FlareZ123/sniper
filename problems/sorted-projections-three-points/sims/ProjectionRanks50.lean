import Std

namespace ProjectionRanks50

inductive P3 where
  | id | rot | rot2 | swap12 | swap23 | swap13
  deriving DecidableEq, Repr

def even : P3 -> Bool
  | .id | .rot | .rot2 => true
  | _ => false

def act (p : P3) (a b : Rat) : Rat × Rat :=
  match p with
  | .id => (a,b)
  | .rot => (b,-a-b)
  | .rot2 => (-a-b,a)
  | .swap12 => (b,a)
  | .swap23 => (a,-a-b)
  | .swap13 => (-a-b,b)

def sum2 (x y : Rat × Rat) : Rat × Rat := (x.1+y.1,x.2+y.2)

-- A new exceptional rank witness: the three odd directions are pair sums
-- of coordinate directions, not the original 1/2 weighted block.
theorem triangle_block (a b c d e f : Rat)
    (h12 : sum2 (act .id a b) (act .rot c d) = act .swap12 (a+c) (b+d))
    (h23 : sum2 (act .rot c d) (act .rot2 e f) = act .swap23 (c+e) (d+f))
    (h31 : sum2 (act .rot2 e f) (act .id a b) = act .swap13 (e+a) (f+b)) :
    a=0 /\ b=0 /\ c=0 /\ d=0 /\ e=0 /\ f=0 := by
  simp [sum2,act] at h12 h23 h31
  grind

-- On a fixed global-permutation plane, distinct opposite labels give
-- distinct lines. This statement directly checks the required intersection.
theorem opposite_distinct_lines (p q r : P3) (a b : Rat)
    (hqp : even q != even p) (hrp : even r != even p) (hqr : q != r)
    (hq : act p a b = act q a b) (hr : act p a b = act r a b) :
    a=0 /\ b=0 := by
  cases p <;> cases q <;> cases r <;> simp [even,act] at hqp hrp hqr hq hr <;> grind

-- Parity-class augmentation, uniformly in the direction count.
def defect (a b c : Nat) : Nat := 2 * max a (max b c) - (a+b+c)

theorem step_dominant (a b c : Nat) (h : 0 < defect a b c) :
    exists A B C : Nat, a<=A /\ b<=B /\ c<=C /\
      A+B+C=a+b+c+1 /\ defect A B C = defect a b c - 1 := by
  unfold defect at h
  by_cases ha : b+c < a
  · refine ⟨a,b+1,c,by omega,by omega,by omega,by omega,?_⟩
    unfold defect
    omega
  by_cases hb : a+c < b
  · refine ⟨a,b,c+1,by omega,by omega,by omega,by omega,?_⟩
    unfold defect
    omega
  by_cases hc : a+b < c
  · refine ⟨a+1,b,c,by omega,by omega,by omega,by omega,?_⟩
    unfold defect
    omega
  omega

theorem step_balanced (a b c : Nat) (hN : 0<a+b+c) (h : defect a b c = 0) :
    exists A B C : Nat, a<=A /\ b<=B /\ c<=C /\
      A+B+C=a+b+c+1 /\ defect A B C = 0 := by
  unfold defect at h
  by_cases ha : a<=b ∧ a<=c
  · refine ⟨a+1,b,c,by omega,by omega,by omega,by omega,?_⟩
    unfold defect
    omega
  by_cases hb : b<=a ∧ b<=c
  · refine ⟨a,b+1,c,by omega,by omega,by omega,by omega,?_⟩
    unfold defect
    omega
  refine ⟨a,b,c+1,by omega,by omega,by omega,by omega,?_⟩
  unfold defect
  omega

theorem augment (a b c r : Nat) (hN : 0<a+b+c) :
    exists A B C : Nat, a<=A /\ b<=B /\ c<=C /\
      A+B+C=a+b+c+r /\ defect A B C = defect a b c - r := by
  induction r with
  | zero => exact ⟨a,b,c,by omega,by omega,by omega,by omega,by omega⟩
  | succ r ih =>
    obtain ⟨A,B,C,ha,hb,hc,hs,hd⟩ := ih
    by_cases h : defect A B C = 0
    · obtain ⟨A',B',C',hA,hB,hC,hs',hd'⟩ := step_balanced A B C (by omega) h
      exact ⟨A',B',C',by omega,by omega,by omega,by omega,by omega⟩
    · obtain ⟨A',B',C',hA,hB,hC,hs',hd'⟩ := step_dominant A B C (by omega)
      exact ⟨A',B',C',by omega,by omega,by omega,by omega,by omega⟩

theorem augment_empty (r : Nat) (hr : 2<=r) :
    exists A B C : Nat, A+B+C=r /\ defect A B C = 0 := by
  refine ⟨r/2,r/2,r%2,by omega,?_⟩
  unfold defect
  omega

-- Minimal achievable dominance after adding q labels split over two classes.
def delta (de do' q : Nat) : Nat := max (max (de-q) (do'-q)) ((de+do'-q+1)/2)

theorem allocation (de do' q : Nat) :
    exists re ro : Nat, re+ro=q /\ de-re<=delta de do' q /\ do'-ro<=delta de do' q := by
  refine ⟨de-delta de do' q,q-(de-delta de do' q),?_,?_,?_⟩ <;> unfold delta <;> omega

theorem delta_minimal (de do' q re ro D : Nat) (hs : re+ro=q)
    (he : de-re<=D) (ho : do'-ro<=D) : delta de do' q<=D := by
  unfold delta
  omega

-- Eliminate the rounded half-sum in favor of the actual largest
-- opposite-parity pair. E and O are the parity totals; a,b the maxima.
theorem delta_pair_formula (k E O a b : Nat) (_hE : a<=E) (_hO : b<=O)
    (hm : E+O<=2*k) :
    delta (2*a-E) (2*b-O) (2*k-(E+O)) =
      max (max ((2*a-E)-(2*k-(E+O))) ((2*b-O)-(2*k-(E+O)))) (a+b-k) := by
  unfold delta
  omega

-- A cyclic-slot assignment of up to h labels of each type cannot place
-- two copies of that type in the same slot. We prove the arithmetic for
-- reduced start s (0<=s<h), then the paper applies addition modulo h.
theorem cycle_slots (h s i j : Nat) (hh : 0<h) (hs : s<h) (hi : i<j) (hj : j<h) :
    (if s+i<h then s+i else s+i-h) != (if s+j<h then s+j else s+j-h) := by
  by_cases h1 : s+i<h <;> by_cases h2 : s+j<h <;> simp [h1,h2] <;> omega

theorem max_two_slots (h t : Nat) (_hh : 0<h) (ht : t<2*h) :
    t<h ∨ (h<=t ∧ t-h<h) := by omega

end ProjectionRanks50

#print axioms ProjectionRanks50.triangle_block
#print axioms ProjectionRanks50.opposite_distinct_lines
#print axioms ProjectionRanks50.step_dominant
#print axioms ProjectionRanks50.step_balanced
#print axioms ProjectionRanks50.augment
#print axioms ProjectionRanks50.augment_empty
#print axioms ProjectionRanks50.allocation
#print axioms ProjectionRanks50.delta_minimal
#print axioms ProjectionRanks50.delta_pair_formula
#print axioms ProjectionRanks50.cycle_slots
#print axioms ProjectionRanks50.max_two_slots
