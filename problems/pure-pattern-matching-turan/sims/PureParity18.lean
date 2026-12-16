import Std

set_option linter.unusedVariables false
namespace PureParity18

-- A sorted list of 2k used vertices is represented by its 1-indexed
-- rank map u. lo, hi and gap follow from strict increasingness in [1,n].
def OddEdge (r n x y : Nat) : Prop := x ≤ r ∨ n-r < y ∨ y-x ≤ 2*r

def EvenEdge (r n x y : Nat) : Prop :=
  x < r ∨ n-r+1 < y ∨ y-x < 2*r ∨ (y-x=2*r ∧ (x-r)%2=0)

-- The rank (r+1,3r+2) occurs in BOTH pure patterns of size 2r+1.
theorem odd_middle_missing (r n : Nat) (u : Nat → Nat)
    (hr : 1 ≤ r) (hn : 4*r+2 ≤ n)
    (lo : ∀ i, i ≤ u i)
    (hi : ∀ i, i ≤ 4*r+2 → u i + (4*r+2-i) ≤ n)
    (gap : ∀ i j, i ≤ j → u i + (j-i) ≤ u j) :
    ¬ OddEdge r n (u (r+1)) (u (3*r+2)) := by
  have h1 := lo (r+1)
  have h2 := hi (3*r+2) (by omega)
  have h3 := gap (r+1) (3*r+2) (by omega)
  unfold OddEdge
  omega

-- For even size 2r, the nested rank-(r,3r+1) edge is an interior
-- edge of length at least 2r+1, which never occurs.
theorem even_nested_missing (r n : Nat) (u : Nat → Nat)
    (hr : 1 ≤ r) (hn : 4*r ≤ n)
    (lo : ∀ i, i ≤ u i)
    (hi : ∀ i, i ≤ 4*r → u i + (4*r-i) ≤ n)
    (gap : ∀ i j, i ≤ j → u i + (j-i) ≤ u j) :
    ¬ EvenEdge r n (u r) (u (3*r+1)) := by
  have h1 := lo r
  have h2 := hi (3*r+1) (by omega)
  have h3 := gap r (3*r+1) (by omega)
  unfold EvenEdge
  omega

-- The two middle crossing edges must both have length 2r, hence
-- adjacent starts. The length-2r edges have alternate starts.
theorem even_cross_missing (r n : Nat) (u : Nat → Nat)
    (hr : 1 ≤ r) (hn : 4*r ≤ n)
    (lo : ∀ i, i ≤ u i)
    (hi : ∀ i, i ≤ 4*r → u i + (4*r-i) ≤ n)
    (gap : ∀ i j, i ≤ j → u i + (j-i) ≤ u j) :
    ¬ (EvenEdge r n (u r) (u (3*r)) ∧ EvenEdge r n (u (r+1)) (u (3*r+1))) := by
  have h1 := lo r
  have h2 := lo (r+1)
  have h3 := hi (3*r) (by omega)
  have h4 := hi (3*r+1) (by omega)
  have h5 := gap r (3*r) (by omega)
  have h6 := gap (r+1) (3*r+1) (by omega)
  have h7 := gap r (r+1) (by omega)
  have h8 := gap (r+1) (3*r) (by omega)
  unfold EvenEdge
  omega

-- k=3 boundary witnesses (all sorted 6-subsets, all three pure types).
def validTriple (E : Nat → Nat → Bool) (a b c d e f : Nat) : Bool :=
  !(E a d && E b e && E c f) &&
  !(E a f && E b e && E c d) &&
  !(E a b && E c d && E e f)

def allTriples (n : Nat) (E : Nat → Nat → Bool) : Bool :=
  (List.range' 1 n).all (fun a =>
  (List.range' (a+1) (n-a)).all (fun b =>
  (List.range' (b+1) (n-b)).all (fun c =>
  (List.range' (c+1) (n-c)).all (fun d =>
  (List.range' (d+1) (n-d)).all (fun e =>
  (List.range' (e+1) (n-e)).all (fun f => validTriple E a b c d e f))))))

def E7 (a b : Nat) : Bool := ![(2,6),(3,4),(3,6),(3,7),(6,7)].contains (a,b)
def E8 (a b : Nat) : Bool := ![(1,2),(2,5),(2,6),(2,7),(3,6),(3,7),(4,5),(4,7),(7,8)].contains (a,b)

theorem witness7 : allTriples 7 E7 = true := by decide
theorem witness8 : allTriples 8 E8 = true := by decide

#print axioms odd_middle_missing
#print axioms even_nested_missing
#print axioms even_cross_missing
#print axioms witness7
#print axioms witness8
end PureParity18
