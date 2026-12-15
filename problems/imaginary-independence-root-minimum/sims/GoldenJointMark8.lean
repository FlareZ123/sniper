import Std

/- Local proof primitives for the two-mark atom separation. The C++ replay
   certifies the finite numerical coverage; the graph-polynomial
   decomposition and connection to the replay are proved in the note. -/
namespace GoldenJointMark8
set_option linter.unusedSimpArgs false

def bval (b : Bool) : Int := if b then 1 else 0

def cnt (xs : List α) (p : α → Bool) : Int := (xs.map (fun x => bval (p x))).sum

theorem atom00 (xs : List α) (p q : α → Bool) :
    cnt xs (fun x => !p x && !q x) =
      (xs.length : Int) - cnt xs p - cnt xs q + cnt xs (fun x => p x && q x) := by
  induction xs with
  | nil => simp [cnt]
  | cons x xs ih =>
    simp only [cnt, List.map_cons, List.sum_cons, List.length_cons, Int.natCast_succ] at *
    cases hp : p x <;> cases hq : q x <;> simp [bval, hp, hq] at ih ⊢ <;> omega

theorem atom10 (xs : List α) (p q : α → Bool) :
    cnt xs (fun x => p x && !q x) = cnt xs p - cnt xs (fun x => p x && q x) := by
  induction xs with
  | nil => simp [cnt]
  | cons x xs ih =>
    simp only [cnt, List.map_cons, List.sum_cons] at *
    cases hp : p x <;> cases hq : q x <;> simp [bval, hp, hq] at ih ⊢ <;> omega

theorem atom01 (xs : List α) (p q : α → Bool) :
    cnt xs (fun x => !p x && q x) = cnt xs q - cnt xs (fun x => p x && q x) := by
  simpa [Bool.and_comm] using atom10 xs q p

def cross (E : α → β → Bool) (S : List α) (T : List β) : Bool :=
  S.all (fun s => T.all (E s))

theorem cross_transpose (E : α → β → Bool) (S : List α) (T : List β) :
    cross E S T = cross (fun t s => E s t) T S := by
  apply Bool.eq_iff_iff.mpr
  simp only [cross, List.all_eq_true]
  exact ⟨fun h t ht s hs => h s hs t ht, fun h s hs t ht => h t ht s hs⟩

theorem sum_add (xs : List α) (f g : α → Int) :
    (xs.map fun x => f x + g x).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons]; omega

theorem sum_transpose (xs : List α) (ys : List β) (f : α → β → Int) :
    (xs.map fun x => (ys.map (f x)).sum).sum =
      (ys.map fun y => (xs.map fun x => f x y).sum).sum := by
  induction xs with
  | nil =>
    simp only [List.map_nil, List.sum_nil]
    induction ys with
    | nil => simp
    | cons y ys ih => simp only [List.map_cons, List.sum_cons, Int.zero_add, ← ih]
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [sum_add, ih]

/- Count any complete rectangles with exact own-side mark classes. The lists
   S and T may be the corresponding enumerations of a- and b-subsets. -/
theorem rectangle_moment (E : α → β → Bool) (SS : List (List α)) (TT : List (List β))
    (p : List α → Bool) (u : List β → Bool) :
    (SS.map fun S => cnt TT (fun T => p S && u T && cross E S T)).sum =
    (TT.map fun T => cnt SS (fun S => u T && p S && cross (fun t s => E s t) T S)).sum := by
  unfold cnt
  rw [sum_transpose]
  congr 1
  apply List.map_congr_left
  intro T _
  congr 1
  apply List.map_congr_left
  intro S _
  change bval (p S && u T && cross E S T) = bval (u T && p S && cross (fun t s => E s t) T S)
  rw [cross_transpose, Bool.and_comm (p S) (u T)]

/- A valid nonnegative price on a lower bound cannot produce a negative
   augmented residue when the residue and signed rectangle moments vanish. -/
theorem price_nonnegative (L N w : Int) (h : L ≤ N) (hw : 0 ≤ w) : 0 ≤ w*(N-L) :=
  Int.mul_nonneg hw (Int.sub_nonneg.mpr h)

theorem priced_contradiction (r m w N L B : Int)
    (hr : r = 0) (hm : m = 0) (hw : 0 ≤ w) (h : L ≤ N)
    (hu : r+m+w*(N-L) ≤ B) (hn : B < 0) : False := by
  have hh := price_nonnegative L N w h hw
  omega

end GoldenJointMark8
#print axioms GoldenJointMark8.atom00
#print axioms GoldenJointMark8.atom10
#print axioms GoldenJointMark8.atom01
#print axioms GoldenJointMark8.cross_transpose
#print axioms GoldenJointMark8.rectangle_moment
#print axioms GoldenJointMark8.priced_contradiction
