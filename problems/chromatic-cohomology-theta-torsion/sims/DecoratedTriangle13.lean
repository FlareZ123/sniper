import Std

namespace DecoratedTriangle13

-- A small additive-group interface, avoiding Mathlib dependencies.
class AddAb (G : Type) where
  zero : G
  add : G -> G -> G
  neg : G -> G
  assoc : forall a b c, add (add a b) c = add a (add b c)
  comm : forall a b, add a b = add b a
  zero_add : forall a, add zero a = a
  add_neg : forall a, add a (neg a) = zero

section Group
variable {G : Type} [AddAb G]
local infixl:65 " +g " => AddAb.add
local prefix:75 "-g" => AddAb.neg
local notation "zeroG" => AddAb.zero

theorem add_zero (a : G) : a +g zeroG = a := by
  rw [AddAb.comm, AddAb.zero_add]

theorem neg_add (a : G) : (-g a) +g a = zeroG := by
  rw [AddAb.comm, AddAb.add_neg]

theorem cancel_right {a b c : G} (h : a +g c = b +g c) : a = b := by
  have t := congrArg (fun x => x +g (-g c)) h
  simp only [AddAb.assoc, AddAb.add_neg, add_zero] at t
  exact t

theorem cancel_left {a b c : G} (h : a +g b = a +g c) : b = c := by
  apply cancel_right (c := a)
  simpa only [AddAb.comm] using h

-- Difference in one slice direction equals difference in the other.
def diff (a b : G) : G := a +g (-g b)

theorem diff_eq {a a' b b' c : G}
    (h1 : a +g b +g c = zeroG) (h2 : a' +g b' +g c = zeroG) :
    diff a' a = diff b b' := by
  have h : a +g b = a' +g b' := cancel_right (h1.trans h2.symm)
  apply cancel_right (c := a +g b')
  unfold diff
  calc
    (a' +g (-g a)) +g (a +g b') = a' +g b' := by
      rw [AddAb.assoc, <- AddAb.assoc (-g a) a b', neg_add, AddAb.zero_add]
    _ = a +g b := h.symm
    _ = b +g a := AddAb.comm _ _
    _ = (b +g (-g b')) +g (a +g b') := by
      rw [AddAb.comm a b', AddAb.assoc, <- AddAb.assoc (-g b') b' a,
          neg_add, AddAb.zero_add]

theorem diff_add (a b : G) : diff a b +g b = a := by
  simp only [diff, AddAb.assoc, neg_add, add_zero]

def ns (s : G) : Nat -> G
  | 0 => zeroG
  | n+1 => s +g ns s n

theorem affine_of_diff (X : Nat -> G) (s : G) (A : Nat)
    (h : forall i, i < A -> diff (X (i+1)) (X i) = s) :
    forall i, i <= A -> X i = X 0 +g ns s i := by
  intro i
  induction i with
  | zero => intro _; simp [ns, add_zero]
  | succ i ih =>
    intro hi
    have hi' : i < A := by omega
    have h' := diff_add (X (i+1)) (X i)
    rw [h i hi', ih (by omega)] at h'
    rw [<- h', ns]
    rw [<- AddAb.assoc, AddAb.comm s (X 0), AddAb.assoc]

end Group

-- Tight boxes have every coordinate feasible.  For a two-step move in
-- X there is a feasible pair j,k both positive.
theorem positive_pair (B C n : Nat) (hB : 0 < B) (hC : 0 < C)
    (hn : 2 <= n) (hu : n <= B+C) :
    Exists fun j => Exists fun k => 1 <= j /\ j <= B /\ 1 <= k /\ k <= C /\ j+k=n := by
  let j := max 1 (n-C)
  let k := n-j
  refine ⟨j,k,?_⟩
  dsimp [j,k]
  omega

theorem left_positive_pair (B C n : Nat) (hB : 0 < B)
    (hn : 1 <= n) (hu : n <= B+C) :
    Exists fun j => Exists fun k => 1 <= j /\ j <= B /\ k <= C /\ j+k=n := by
  let j := max 1 (n-C)
  let k := n-j
  refine ⟨j,k,?_⟩
  dsimp [j,k]
  omega

section Slices
variable {G : Type} [AddAb G]
local infixl:65 " +g " => AddAb.add
local notation "zeroG" => AddAb.zero

def slice (X Y Z : Nat -> G) (A B C D : Nat) : Prop :=
  forall i j k, i <= A -> j <= B -> k <= C -> i+j+k=D -> X i +g Y j +g Z k = zeroG

theorem adjacent_X (X Y Z : Nat -> G) (A B C D i : Nat)
    (h : slice X Y Z A B C D) (hB : 0 < B) (hC : 0 < C)
    (hAD : A <= D) (hD : D <= B+C) (hi : i+2 <= A) :
    diff (X (i+1)) (X i) = diff (X (i+2)) (X (i+1)) := by
  obtain ⟨j,k,hj,hjB,hk,hkC,hs⟩ := positive_pair B C (D-i) hB hC (by omega) (by omega)
  have p := h i j k (by omega) hjB hkC (by omega)
  have q := h (i+1) (j-1) k (by omega) (by omega) hkC (by omega)
  have r := h (i+1) j (k-1) (by omega) hjB (by omega) (by omega)
  have s := h (i+2) (j-1) (k-1) hi (by omega) (by omega) (by omega)
  exact (diff_eq p q).trans (diff_eq r s).symm

theorem all_X (X Y Z : Nat -> G) (A B C D : Nat)
    (h : slice X Y Z A B C D) (hB : 0 < B) (hC : 0 < C)
    (hAD : A <= D) (hD : D <= B+C) :
    forall i, i < A -> diff (X (i+1)) (X i) = diff (X 1) (X 0) := by
  intro i
  induction i with
  | zero => intro _; rfl
  | succ i ih =>
    intro hi
    exact (adjacent_X X Y Z A B C D i h hB hC hAD hD (by omega)).symm.trans (ih (by omega))

theorem swap_XY (X Y Z : Nat -> G) (A B C D : Nat)
    (h : slice X Y Z A B C D) : slice Y X Z B A C D := by
  intro i j k hi hj hk hs
  rw [AddAb.comm (Y i) (X j)]
  exact h j i k hj hi hk (by omega)

theorem rotate (X Y Z : Nat -> G) (A B C D : Nat)
    (h : slice X Y Z A B C D) : slice Z X Y C A B D := by
  intro i j k hi hj hk hs
  rw [AddAb.assoc, AddAb.comm (Z i) (X j +g Y k)]
  exact h j k i hj hk hi (by omega)

theorem common_slope (X Y Z : Nat -> G) (A B C D : Nat)
    (h : slice X Y Z A B C D)
    (hA : 0 < A) (hB : 0 < B) (hC : 0 < C)
    (ha : A <= D) (hb : B <= D) (hc : C <= D)
    (hda : D <= B+C) (hdb : D <= A+C) (hdc : D <= A+B) :
    Exists fun s : G =>
       (forall i, i <= A -> X i = X 0 +g ns s i) /\
       (forall j, j <= B -> Y j = Y 0 +g ns s j) /\
       (forall k, k <= C -> Z k = Z 0 +g ns s k) := by
  let s := diff (X 1) (X 0)
  have hx := all_X X Y Z A B C D h hB hC ha hda
  have hy := all_X Y X Z B A C D (swap_XY X Y Z A B C D h) hA hC hb hdb
  have hz := all_X Z X Y C A B D (rotate X Y Z A B C D h) hA hB hc hdc
  obtain ⟨j,k,hj,hjB,hk,hs⟩ := left_positive_pair B C D hB (by omega) hda
  have eqY : s = diff (Y 1) (Y 0) := by
    have p := h 0 j k (by omega) hjB hk (by omega)
    have q := h 1 (j-1) k (by omega) (by omega) hk (by omega)
    have e := diff_eq p q
    have hy' := hy (j-1) (by omega)
    have he : j-1+1=j := by omega
    rw [he] at hy'
    exact e.trans hy'
  obtain ⟨i,k',hi,hiA,hk',hs'⟩ := left_positive_pair A B D hA (by omega) hdc
  have eqZ : diff (Z 1) (Z 0) = s := by
    have hh := rotate X Y Z A B C D h
    have p := hh 0 i k' (by omega) hiA hk' (by omega)
    have q := hh 1 (i-1) k' (by omega) (by omega) hk' (by omega)
    have e := diff_eq p q
    have hx' := hx (i-1) (by omega)
    have he : i-1+1=i := by omega
    rw [he] at hx'
    exact e.trans hx'
  refine ⟨s, affine_of_diff X s A hx, affine_of_diff Y s B ?_, affine_of_diff Z s C ?_⟩
  · intro j hj; exact (hy j hj).trans eqY.symm
  · intro k hk; exact (hz k hk).trans eqZ

-- Two distinct consecutive forced zeros kill the common slope.
theorem two_zero (X : Nat -> G) (s : G) (i : Nat)
    (h : diff (X (i+1)) (X i) = s) (h0 : X i = zeroG) (h1 : X (i+1) = zeroG) :
    s = zeroG := by
  rw [h0,h1,diff,AddAb.add_neg] at h
  exact h.symm

end Slices

-- Arithmetic after tight-box translation and single inactive top index.
theorem single_suffix_equal (d a b c delta : Nat)
    (ha : 1 <= a) (hb : 1 <= b) (hc : 1 <= c)
    (hd : d <= delta)
    (h1 : a-1 = delta-d+1) (h2 : b-1 = delta-d+1) (h3 : c-1 = delta-d+1) :
    a=b /\ b=c /\ delta=d+a-2 := by omega

theorem exceptional_order (m a delta : Int)
    (h : delta = m+a-3) : 3*(a-1)-delta=2*a-m := by omega

theorem interval_tight (A B C D i : Nat) (h : i <= A) (ha : A <= D) (hd : D <= B+C) :
    Exists fun j => Exists fun k => j <= B /\ k <= C /\ i+j+k=D := by
  refine ⟨min B (D-i), D-i-min B (D-i), ?_⟩
  omega

#print axioms diff_eq
#print axioms affine_of_diff
#print axioms positive_pair
#print axioms adjacent_X
#print axioms all_X
#print axioms common_slope
#print axioms two_zero
#print axioms single_suffix_equal
#print axioms exceptional_order
#print axioms interval_tight
end DecoratedTriangle13
