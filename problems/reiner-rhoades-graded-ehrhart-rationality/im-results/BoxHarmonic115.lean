import Std

/-- Finite forward differences telescope without any positivity assumption. -/
def sumDiff (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumDiff f n + (f n - f (n+1))

theorem telescoping (f : Nat → Int) (n : Nat) :
    sumDiff f n = f 0 - f n := by
  induction n with
  | zero => simp [sumDiff]
  | succ n ih =>
    rw [sumDiff, ih]
    omega

/-- Iterate finite differences over the coordinates of a finite array. -/
def diff (f : List Nat → Int) : List Nat → Int
  | [] => f []
  | a::as => diff (fun bs => f (a::bs) - f ((a+1)::bs)) as

def cornerSum (f : List Nat → Int) : List Nat → Int
  | [] => f []
  | b::bs =>
    cornerSum (fun xs => f (0::xs) - f (b::xs)) bs

def sumRange (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumRange f n + f n

def sumRect (f : List Nat → Int) : List Nat → Int
  | [] => f []
  | b::bs => sumRange (fun a => sumRect (fun xs => f (a::xs)) bs) b

theorem sumRange_sub (f g : Nat → Int) (n : Nat) :
    sumRange (fun a => f a - g a) n = sumRange f n - sumRange g n := by
  induction n with
  | zero => simp [sumRange]
  | succ n ih =>
    simp only [sumRange, ih]
    omega

theorem sumRect_sub (f g : List Nat → Int) (bs : List Nat) :
    sumRect (fun xs => f xs - g xs) bs = sumRect f bs - sumRect g bs := by
  induction bs generalizing f g with
  | nil => simp [sumRect]
  | cons b bs ih =>
    simp only [sumRect]
    have h : (fun a => sumRect (fun xs => f (a::xs) - g (a::xs)) bs) =
        (fun a => sumRect (fun xs => f (a::xs)) bs - sumRect (fun xs => g (a::xs)) bs) := by
      funext a
      exact ih _ _
    rw [h, sumRange_sub]

theorem sumRange_tel (f : Nat → Int) (n : Nat) :
    sumRange (fun a => f a - f (a+1)) n = f 0 - f n := by
  induction n with
  | zero => simp [sumRange]
  | succ n ih =>
    simp only [sumRange, ih]
    omega

theorem cornerSum_sub (f g : List Nat → Int) (bs : List Nat) :
    cornerSum (fun xs => f xs - g xs) bs = cornerSum f bs - cornerSum g bs := by
  induction bs generalizing f g with
  | nil => simp [cornerSum]
  | cons b bs ih =>
    simp only [cornerSum]
    rw [← ih]
    congr 1
    funext xs
    omega

/-- Sum of cubical Euler differences over all bounded side lengths. -/
theorem sumRect_diff (f : List Nat → Int) (bs : List Nat) :
    sumRect (diff f) bs = cornerSum f bs := by
  induction bs generalizing f with
  | nil => simp [sumRect, diff, cornerSum]
  | cons b bs ih =>
    simp only [sumRect, cornerSum]
    have h : (fun a => sumRect (fun xs => diff f (a::xs)) bs) =
        (fun a => cornerSum (fun xs => f (a::xs) - f ((a+1)::xs)) bs) := by
      funext a
      exact ih _
    rw [h]
    have h2 : (fun a => cornerSum (fun xs => f (a::xs) - f ((a+1)::xs)) bs) =
        (fun a => cornerSum (fun xs => f (a::xs)) bs -
                    cornerSum (fun xs => f ((a+1)::xs)) bs) := by
      funext a
      exact cornerSum_sub _ _ _
    rw [h2, sumRange_tel, cornerSum_sub]

/-- Every lattice point of the example triangle has 0<=x<=2m
    and x<=2y<=4m-x. Its i-column has exact integer height. -/
theorem example_column (m i y : Int) :
    (i ≤ 2*y ∧ 2*y ≤ 4*m-i) ↔
      (i+1)/2 ≤ y ∧ y ≤ 2*m-(i+1)/2 := by omega

def exS (m i j : Int) : Prop :=
  0 ≤ m ∧ 0 ≤ i ∧ 0 ≤ j ∧ j + 2*((i+1)/2) ≤ 2*m

/-- Exact box criterion: a vertical interval of length j fits in
    the smaller column at i, then all earlier columns contain it. -/
theorem example_box (m i j : Int) :
    exS m i j ↔
    0 ≤ m ∧ 0 ≤ i ∧ 0 ≤ j ∧
      ∃ y : Int, i ≤ 2*y ∧ 2*(y+j) ≤ 4*m-i := by
  unfold exS
  constructor
  · intro ⟨hm,hi,hj,h⟩
    exact ⟨hm,hi,hj,(i+1)/2,by omega,by omega⟩
  · intro ⟨hm,hi,hj,y,h1,h2⟩
    exact ⟨hm,hi,hj,by omega⟩

/-- A non-normal degree-one hole whose double lies in the semigroup. -/
theorem example_hole : ¬exS 1 1 1 ∧ exS 2 2 2 ∧ exS 1 0 0 ∧
    exS 1 1 0 ∧ exS 1 0 1 := by simp [exS]

/-- Translation along a parameter ray subtracts one dilation and two
    horizontal or vertical exponents exactly, not just asymptotically. -/
theorem example_ray_x (m i j : Int) (hi : 2 ≤ i) :
    exS m i j ↔ exS (m-1) (i-2) j := by
  unfold exS
  omega

theorem example_ray_y (m i j : Int) (hj : 2 ≤ j) :
    exS m i j ↔ exS (m-1) i (j-2) := by
  unfold exS
  omega

theorem example_residue (m i j : Int) (hi : 0 ≤ i ∧ i ≤ 1) (hj : 0 ≤ j ∧ j ≤ 1) :
    exS m i j ↔ i+j ≤ m := by
  unfold exS
  omega

#print axioms telescoping
#print axioms sumRect_diff
#print axioms example_column
#print axioms example_box
#print axioms example_hole
#print axioms example_ray_x
#print axioms example_ray_y
#print axioms example_residue
