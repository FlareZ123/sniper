import Std

namespace BinnedBiasHeaders23

-- The actual source count is in a coarse A-bin. After a fixed split, all
-- padded output counts lie in the two adjacent bins starting at shiftedBin.
def shiftedBin (L i e : Nat) : Nat := (i*L-e)/L

theorem shifted_bin_range (L i A e : Nat) (hL : 0 < L)
    (hA : i*L <= A /\ A < (i+1)*L) (he : e <= i*L) :
    shiftedBin L i e * L <= A-e /\ A-e < (shiftedBin L i e+2)*L := by
  have hdiv := Nat.div_add_mod (i*L-e) L
  have hrem := Nat.mod_lt (i*L-e) hL
  unfold shiftedBin
  rw [Nat.add_mul, Nat.one_mul] at hA
  rw [Nat.add_mul, Nat.mul_comm ((i*L-e)/L) L]
  omega

-- A proper prefix implies monotonicity of actual counts. Within a parity
-- lane, overlapping two-bin ranges cannot reverse the coarse A order.
theorem parity_separates_bins (L i j A C : Nat) (_hL : 0 < L)
    (hi : i*L <= A /\ A < (i+2)*L)
    (hj : j*L <= C /\ C < (j+2)*L)
    (hpar : i%2 = j%2) (hac : A <= C) : i <= j := by
  by_cases h : i <= j
  · exact h
  · have hge : j+2 <= i := by omega
    have H := Nat.mul_le_mul_right L hge
    omega

-- A fixed split preserves every difference of source A-bin indices.
theorem shifted_bin_add (L i d e : Nat) (hL : 0 < L) (he : e <= i*L) :
    shiftedBin L (i+d) e = shiftedBin L i e + d := by
  unfold shiftedBin
  have H : (i+d)*L-e = (i*L-e)+d*L := by rw [Nat.add_mul]; omega
  rw [H, Nat.add_mul_div_right _ _ hL]

theorem fixed_shift_bin_order (L i j e : Nat) (hL : 0 < L)
    (hi : e <= i*L) (hj : e <= j*L) :
    shiftedBin L i e <= shiftedBin L j e <-> i <= j := by
  constructor
  · intro h
    by_cases hle : i <= j
    · exact hle
    · have hform : i = j+(i-j) := by omega
      have H := shifted_bin_add L j (i-j) e hL hj
      rw [← hform] at H
      omega
  · intro h
    have hform : j = i+(j-i) := by omega
    have H := shifted_bin_add L i (j-i) e hL hi
    rw [← hform] at H
    omega

structure CoarseKey where
  i : Nat
  b : Nat
  serial : Nat
  deriving DecidableEq

def prec (u v : CoarseKey) : Prop :=
  u.i <= v.i /\ u.b <= v.b /\
  (u.i+u.b < v.i+v.b \/ (u.i=v.i /\ u.b=v.b /\ u.serial<v.serial))

theorem coarse_trans (u v w : CoarseKey) (hu : prec u v) (hv : prec v w) : prec u w := by
  rcases hu with ⟨hi,hb,hr⟩
  rcases hv with ⟨ji,jb,jr⟩
  refine ⟨by omega,by omega,?_⟩
  rcases hr with hr | ⟨h1,h2,h3⟩ <;> rcases jr with jr | ⟨j1,j2,j3⟩ <;> omega

def aCount (w : List Bool) : Nat := w.count true
def bCount (w : List Bool) : Nat := w.count false

theorem prefix_counts {u v : List Bool} (h : u <+: v) :
    aCount u <= aCount v /\ bCount u <= bCount v := by
  obtain ⟨w,rfl⟩ := h
  simp [aCount,bCount,List.count_append]

theorem coarse_comparable_of_literal_prefix (L : Nat) (hL : 0 < L)
    (x y : CoarseKey) (u v : List Bool) (hne : x ≠ y)
    (hx : x.i*L <= aCount u /\ aCount u < (x.i+2)*L /\ bCount u=x.b)
    (hy : y.i*L <= aCount v /\ aCount v < (y.i+2)*L /\ bCount v=y.b)
    (hpar : x.i%2=y.i%2) (hp : u <+: v) : prec x y \/ prec y x := by
  have H := prefix_counts hp
  have hi := parity_separates_bins L x.i y.i (aCount u) (aCount v) hL
    ⟨hx.1,hx.2.1⟩ ⟨hy.1,hy.2.1⟩ hpar H.1
  have hb : x.b <= y.b := by omega
  by_cases hs : x.i+x.b < y.i+y.b
  · exact Or.inl ⟨hi,hb,Or.inl hs⟩
  · have ei : x.i=y.i := by omega
    have eb : x.b=y.b := by omega
    have es : x.serial≠y.serial := by
      intro h
      apply hne
      cases x; cases y; simp_all
    by_cases hs' : x.serial<y.serial
    · exact Or.inl ⟨hi,hb,Or.inr ⟨ei,eb,hs'⟩⟩
    · exact Or.inr ⟨by omega,by omega,Or.inr ⟨ei.symm,eb.symm,by omega⟩⟩

-- Padding distinct equal-length skeletons with a's never creates a prefix
-- conflict, even when the final lengths differ.
def padA (u : List Bool) (n : Nat) : List Bool := u ++ List.replicate n true

theorem pad_counts (u : List Bool) (n : Nat) :
    aCount (padA u n)=aCount u+n /\ bCount (padA u n)=bCount u /\
      (padA u n).length=u.length+n := by
  simp [padA,aCount,bCount,List.count_append,List.count_replicate]

theorem padded_prefix_skeleton_equal (u v : List Bool) (m n : Nat)
    (hlen : u.length=v.length) (hp : padA u m <+: padA v n) : u=v := by
  have hu : u <+: padA u m := List.prefix_append _ _
  have hv : v <+: padA v n := List.prefix_append _ _
  have h := List.prefix_of_prefix_length_le (hu.trans hp) hv (by omega)
  exact h.eq_of_length hlen

theorem exact_padded_split (a0 e d m : Nat) (he : e<=a0) :
    (m*2^e)*2^(a0-e+d)=m*2^(a0+d) := by
  have H : e+(a0-e+d)=a0+d := by omega
  rw [Nat.mul_assoc,←Nat.pow_add,H]

-- Each biased child interval is nested in its parent. Integer-scaled
-- coordinates suffice: all interval boundaries are rational at finite depth.
structure Interval where
  lo : Nat
  hi : Nat
  deriving DecidableEq

def contained (u v : Interval) : Prop := v.lo<=u.lo /\ u.hi<=v.hi

def child (parent : Interval) (leftWidth : Nat) (digit : Bool) : Interval :=
  if digit then ⟨parent.lo,parent.lo+leftWidth⟩
  else ⟨parent.lo+leftWidth,parent.hi⟩

theorem child_contained (p : Interval) (w : Nat) (b : Bool)
    (hw : p.lo+w<=p.hi) : contained (child p w b) p := by
  cases b <;> simp [child,contained,hw]

theorem contained_trans (x y z : Interval) (hxy : contained x y)
    (hyz : contained y z) : contained x z := by
  exact ⟨Nat.le_trans hyz.1 hxy.1,Nat.le_trans hxy.2 hyz.2⟩

theorem no_disjoint_containment (x y : Interval) (hx : x.lo<x.hi) (hy : y.lo<y.hi)
    (hd : x.hi<=y.lo) : Not (contained x y) /\ Not (contained y x) := by
  constructor <;> intro H <;> rcases H with ⟨h1,h2⟩ <;> omega

-- Midpoint extraction: no uniform lower bound on child mass is assumed
-- except parent <= L*child (true for a binary bias with min fraction 1/L).
theorem midpoint_cell_inside (l w lo hi mid : Nat)
    (hm : 2*mid=2*l+w) (hc : lo<=mid /\ mid<=hi)
    (hlen : lo<=hi) (hsmall : 2*(hi-lo)<=w) : l<=lo /\ hi<=l+w := by
  omega

theorem midpoint_cell_mass (parent child L w : Nat)
    (hgain : parent<=L*child) (hlarge : w<2*parent) : w<2*L*child := by
  rw [Nat.mul_assoc]
  omega

#print axioms shifted_bin_range
#print axioms parity_separates_bins
#print axioms fixed_shift_bin_order
#print axioms coarse_trans
#print axioms coarse_comparable_of_literal_prefix
#print axioms pad_counts
#print axioms padded_prefix_skeleton_equal
#print axioms exact_padded_split
#print axioms child_contained
#print axioms contained_trans
#print axioms no_disjoint_containment
#print axioms midpoint_cell_inside
#print axioms midpoint_cell_mass
end BinnedBiasHeaders23
