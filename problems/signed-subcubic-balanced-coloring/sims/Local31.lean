import Std

namespace Local31
-- Cube vertices are 0,...,7. An edge is its eight-bit set of two corners.
def bits (x : Nat) : Nat := 1 <<< x
def dirs : List Nat := [1,2,4]
def faces : List Nat := (List.range 8).flatMap fun x =>
  dirs.filterMap fun d => if x &&& d == 0 then some (bits x ||| bits (x ^^^ d)) else none

def anti (a : Nat) : Nat := (List.range 8).foldl (fun z i =>
  if a &&& bits i != 0 then z ||| bits (i ^^^ 7) else z) 0

def meet (a b : Nat) : Bool := a &&& b != 0

def common (a b e : Nat) : Bool := faces.any fun p => meet p a && meet p b && meet p e

def f0 : Nat := 3

-- All-negative triangle and diamond proofs are analytic; the three larger
-- gadgets are checked directly by eliminating independent port variables.
def k23 (s t : Bool) (e0 e1 e2 : Nat) : Bool := faces.any fun a => faces.any fun b =>
  common a b e0 && common a (if s then anti b else b) e1 && common a (if t then anti b else b) e2

def cube (s0 s1 s2 : Bool) (e0 e1 e2 : Nat) : Bool :=
  faces.any fun c =>
    let arms := faces.filter (meet c)
    arms.any fun a => arms.any fun b =>
      common a (if s0 then anti b else b) e0 &&
      arms.any fun d => common b (if s1 then anti d else d) e1 && common d (if s2 then anti a else a) e2

def square (s : Bool) (e0 e1 e2 e3 : Nat) : Bool :=
  faces.any fun a => meet a e0 && faces.any fun b => meet b e2 &&
    common a b e1 && common b (if s then anti a else a) e3

def checkK23 (s t : Bool) : Bool := faces.all fun e1 => faces.all fun e2 => k23 s t f0 e1 e2

def checkCube (s0 s1 s2 : Bool) : Bool := faces.all fun e1 => faces.all fun e2 =>
  cube s0 s1 s2 f0 e1 e2 == !(s0 && s1 && s2 && e1 == f0 && e2 == f0)

def checkSquare (s : Bool) : Bool := faces.all fun e1 => faces.all fun e2 => faces.all fun e3 =>
  !(meet f0 e1 && meet e2 e3) || square s f0 e1 e2 e3

-- Distance-set version of the two-edge gluing theorem. Transitivity of cube
-- automorphisms on ordered pairs of corners at a given Hamming distance
-- converts equal distances into the required common signed permutation.
def pop3 (x : Nat) : Nat := (x &&& 1) + ((x >>> 1) &&& 1) + ((x >>> 2) &&& 1)
def dset (a b : Nat) : Nat := (List.range 8).foldl (fun z x =>
  if a &&& bits x == 0 then z else (List.range 8).foldl (fun w y =>
    if b &&& bits y == 0 then w else w ||| bits (pop3 (x ^^^ y))) z) 0

def checkGlue : Bool := faces.all fun b => faces.all fun d =>
  ((dset f0 b &&& dset f0 d) != 0) == !((b == f0 && d == anti f0) || (b == anti f0 && d == f0))

-- Exact balance of an induced signed graph: existence of a vertex switching
-- assignment that makes every induced edge positive (source Definition 2).
structure Edge where
  u : Nat
  v : Nat
  neg : Bool
  deriving Repr, DecidableEq

def E (u v : Nat) (neg : Bool := true) : Edge := ⟨u,v,neg⟩
def selected (m v : Nat) : Bool := m &&& bits v != 0
def isBal (es : List Edge) (m sw : Nat) : Bool := es.all fun e =>
  !(selected m e.u && selected m e.v) || ((selected sw e.u != selected sw e.v) == e.neg)

def balanced (n : Nat) (es : List Edge) (m : Nat) : Bool :=
  (List.range (2^n)).any (isBal es m)

def count (n m : Nat) : Nat := ((List.range n).filter (selected m)).length

def maxCheck (n : Nat) (es : List Edge) (k : Nat) : Bool :=
  (List.range (2^n)).all fun m => count n m <= k || !(balanced n es m)

def coverCheck (n : Nat) (es : List Edge) (q : Nat) (cs : List Nat) : Bool :=
  cs.all (balanced n es) && (List.range n).all (fun v => (cs.filter fun m => selected m v).length == q)

def K : List Edge := [E 0 1,E 0 2,E 0 3,E 1 2,E 1 3,E 2 3]
def F : List Edge := [E 0 2,E 0 3,E 1 2,E 1 3,E 2 3,E 0 4,E 1 4 false]
def A : List Edge := [E 0 1 false,E 0 2 false,E 0 4 false,E 1 3 false,E 1 7,E 2 4,E 2 6 false,E 3 5 false,E 3 6,E 4 7 false,E 5 6 false,E 5 7 false]
def B : List Edge := [E 0 1 false,E 0 2 false,E 0 4 false,E 1 3,E 1 7,E 2 4,E 2 6 false,E 3 5 false,E 3 7,E 4 6 false,E 5 6 false,E 5 7 false]
def C : List Edge := [E 0 1 false,E 0 2 false,E 0 3 false,E 1 4,E 1 6,E 2 4 false,E 2 7,E 3 6 false,E 3 7 false,E 4 5 false,E 5 6,E 5 7 false]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem faces_exact : faces.length = 12 ∧ faces.Nodup := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem glue_exact : checkGlue = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem k23_00 : checkK23 false false = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem k23_01 : checkK23 false true = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem k23_10 : checkK23 true false = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem k23_11 : checkK23 true true = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem cube_0 : checkCube false false false = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem cube_1 : checkCube true false false = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem cube_2 : checkCube false true false = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem cube_3 : checkCube true true false = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem cube_4 : checkCube false false true = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem cube_5 : checkCube true false true = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem cube_6 : checkCube false true true = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem cube_7 : checkCube true true true = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem square_0 : checkSquare false = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem square_1 : checkSquare true = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem bound_K : maxCheck 4 K 2 = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem cover_K : coverCheck 4 K 1 [12,3] = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem bound_F : maxCheck 5 F 3 = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem cover_F : coverCheck 5 F 3 [26,28,7,7,25] = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem bound_A : maxCheck 8 A 5 = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem cover_A : coverCheck 8 A 5 [218,220,241,241,47,47,47,214] = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem bound_B : maxCheck 8 B 5 = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem cover_B : coverCheck 8 B 5 [217,217,230,241,47,62,62,199] = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem bound_C : maxCheck 8 C 5 = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem cover_C : coverCheck 8 C 5 [218,220,241,241,47,47,47,214] = true := by decide +kernel

-- Reflection: these statements quantify over every allowed finite vertex mask
-- and every switch assignment, not just the witnesses selected by a search.
def Balanced (n : Nat) (es : List Edge) (m : Nat) : Prop :=
  ∃ sw < 2^n, ∀ e ∈ es, selected m e.u = true → selected m e.v = true →
    (selected sw e.u != selected sw e.v) = e.neg

theorem balanced_reflect (n : Nat) (es : List Edge) (m : Nat) :
    balanced n es m = true ↔ Balanced n es m := by
  unfold balanced Balanced isBal
  simp only [List.any_eq_true, List.mem_range, List.all_eq_true]
  constructor
  · rintro ⟨sw, hs, h⟩
    refine ⟨sw, hs, ?_⟩
    intro e he hu hv
    have t := h e he
    simpa [hu, hv] using t
  · rintro ⟨sw, hs, h⟩
    refine ⟨sw, hs, ?_⟩
    intro e he
    cases hu : selected m e.u <;> cases hv : selected m e.v <;> simp_all

theorem bound_reflect (n : Nat) (es : List Edge) (k : Nat)
    (h : maxCheck n es k = true) (m : Nat) (hm : m < 2^n) (hb : Balanced n es m) : count n m ≤ k := by
  have t := List.all_eq_true.mp h m (List.mem_range.mpr hm)
  have t2 := (balanced_reflect n es m).mpr hb
  simp [t2] at t
  exact t

theorem cover_reflect (n : Nat) (es : List Edge) (q : Nat) (cs : List Nat)
    (h : coverCheck n es q cs = true) :
    (∀ m ∈ cs, Balanced n es m) ∧
    (∀ v < n, (cs.filter fun m => selected m v).length = q) := by
  unfold coverCheck at h
  have h' := (Bool.and_eq_true _ _).mp h
  refine ⟨?_, ?_⟩
  · intro m hm
    exact (balanced_reflect n es m).mp (List.all_eq_true.mp h'.1 m hm)
  · intro v hv
    exact beq_iff_eq.mp (List.all_eq_true.mp h'.2 v (List.mem_range.mpr hv))

-- Every proper edge deletion has a literal (3,2) cover.
def deletionCheck (n : Nat) (es : List Edge) (cs : List (List Nat)) : Bool :=
  cs.length == es.length && (List.range es.length).all fun i =>
    coverCheck n (es.take i ++ es.drop (i+1)) 2 (cs[i]?.getD [])
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem deletion_K : deletionCheck 4 K [[12, 11, 7], [13, 10, 7], [13, 11, 6], [14, 9, 7], [14, 11, 5], [14, 13, 3]] = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem deletion_F : deletionCheck 5 F [[29, 26, 7], [29, 27, 6], [30, 25, 7], [30, 27, 5], [30, 29, 3], [28, 27, 7], [28, 27, 7]] = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem deletion_A : deletionCheck 8 A [[243, 220, 47], [242, 221, 47], [243, 221, 46], [241, 222, 47], [243, 222, 45], [246, 221, 43], [246, 217, 47], [249, 214, 47], [249, 222, 39], [246, 219, 45], [252, 231, 27], [246, 217, 47]] = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem deletion_B : deletionCheck 8 B [[243, 205, 62], [242, 205, 63], [243, 205, 62], [241, 207, 62], [243, 207, 60], [246, 221, 43], [246, 217, 47], [249, 199, 62], [249, 207, 54], [246, 217, 47], [243, 205, 62], [249, 231, 30]] = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem deletion_C : deletionCheck 8 C [[241, 206, 63], [241, 206, 63], [241, 207, 62], [243, 222, 45], [243, 222, 45], [245, 222, 43], [245, 222, 43], [249, 222, 39], [249, 222, 39], [246, 217, 47], [250, 231, 29], [252, 231, 27]] = true := by decide +kernel

-- A formal double-counting bridge to the fractional balanced chromatic bound.
def sumBy {α : Type} (f : α → Nat) : List α → Nat
  | [] => 0
  | x :: xs => f x + sumBy f xs

theorem sumBy_add {α : Type} (f g : α → Nat) (xs : List α) :
    sumBy (fun x => f x + g x) xs = sumBy f xs + sumBy g xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [sumBy, ih]; omega

theorem sumBy_const {α : Type} (f : α → Nat) (xs : List α) (c : Nat)
    (h : ∀ x ∈ xs, f x = c) : sumBy f xs = xs.length * c := by
  induction xs with
  | nil => simp [sumBy]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, f y = c := fun y hy => h y (by simp [hy])
    simp [sumBy, hx, ih ht, Nat.succ_mul, Nat.add_comm]

theorem sumBy_le {α : Type} (f : α → Nat) (xs : List α) (c : Nat)
    (h : ∀ x ∈ xs, f x ≤ c) : sumBy f xs ≤ xs.length * c := by
  induction xs with
  | nil => simp [sumBy]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, f y ≤ c := fun y hy => h y (by simp [hy])
    have hi := ih ht
    simp only [sumBy, List.length_cons, Nat.succ_mul]
    omega

theorem sumBy_swap {α β : Type} (f : α → β → Nat) (xs : List α) (ys : List β) :
    sumBy (fun x => sumBy (f x) ys) xs = sumBy (fun y => sumBy (fun x => f x y) xs) ys := by
  induction xs with
  | nil =>
    have h := sumBy_const (fun _ : β => 0) ys 0 (by simp)
    simpa [sumBy] using h.symm
  | cons x xs ih =>
    simp only [sumBy, ih]
    exact (sumBy_add (f x) (fun y => sumBy (fun z => f z y) xs) ys).symm

theorem sumBy_filter {α : Type} (p : α → Bool) (xs : List α) :
    sumBy (fun x => if p x then 1 else 0) xs = (xs.filter p).length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => cases h : p x <;> simp [sumBy, ih, h, Nat.add_comm]

theorem fractional_bound (n : Nat) (es : List Edge) (k q : Nat) (cs : List Nat)
    (h : maxCheck n es k = true)
    (hv : ∀ m ∈ cs, m < 2^n ∧ Balanced n es m)
    (hc : ∀ v < n, (cs.filter fun m => selected m v).length = q) :
    n * q ≤ cs.length * k := by
  let f := fun (m v : Nat) => if selected m v then 1 else 0
  have h1 : ∀ m ∈ cs, sumBy (f m) (List.range n) ≤ k := by
    intro m hm
    have hb := bound_reflect n es k h m (hv m hm).1 (hv m hm).2
    rw [sumBy_filter]
    exact hb
  have h2 : ∀ v ∈ List.range n, sumBy (fun m => f m v) cs = q := by
    intro v hv'
    rw [sumBy_filter]
    exact hc v (List.mem_range.mp hv')
  have t := sumBy_le (fun m => sumBy (f m) (List.range n)) cs k h1
  rw [sumBy_swap f cs (List.range n), sumBy_const _ _ q h2, List.length_range] at t
  exact t

-- Instantiate the lower bound for each of the exact source graphs.
theorem lower_F (q : Nat) (cs : List Nat)
    (hv : ∀ m ∈ cs, m < 2^5 ∧ Balanced 5 F m)
    (hc : ∀ v < 5, (cs.filter fun m => selected m v).length = q) :
    5*q ≤ 3*cs.length := by
  simpa [Nat.mul_comm] using fractional_bound 5 F 3 q cs bound_F hv hc

theorem lower_ABC (es : List Edge) (he : es = A ∨ es = B ∨ es = C) (q : Nat) (cs : List Nat)
    (hv : ∀ m ∈ cs, m < 2^8 ∧ Balanced 8 es m)
    (hc : ∀ v < 8, (cs.filter fun m => selected m v).length = q) :
    8*q ≤ 5*cs.length := by
  have h : maxCheck 8 es 5 = true := by rcases he with rfl | rfl | rfl; exact bound_A; exact bound_B; exact bound_C
  simpa [Nat.mul_comm] using fractional_bound 8 es 5 q cs h hv hc

end Local31
#print axioms Local31.faces_exact
#print axioms Local31.glue_exact
#print axioms Local31.k23_00
#print axioms Local31.k23_01
#print axioms Local31.k23_10
#print axioms Local31.k23_11
#print axioms Local31.cube_0
#print axioms Local31.cube_1
#print axioms Local31.cube_2
#print axioms Local31.cube_3
#print axioms Local31.cube_4
#print axioms Local31.cube_5
#print axioms Local31.cube_6
#print axioms Local31.cube_7
#print axioms Local31.square_0
#print axioms Local31.square_1
#print axioms Local31.bound_K
#print axioms Local31.cover_K
#print axioms Local31.bound_F
#print axioms Local31.cover_F
#print axioms Local31.bound_A
#print axioms Local31.cover_A
#print axioms Local31.bound_B
#print axioms Local31.cover_B
#print axioms Local31.bound_C
#print axioms Local31.cover_C
#print axioms Local31.balanced_reflect
#print axioms Local31.bound_reflect
#print axioms Local31.cover_reflect
#print axioms Local31.deletion_K
#print axioms Local31.deletion_F
#print axioms Local31.deletion_A
#print axioms Local31.deletion_B
#print axioms Local31.deletion_C
#print axioms Local31.sumBy_add
#print axioms Local31.sumBy_const
#print axioms Local31.sumBy_le
#print axioms Local31.sumBy_swap
#print axioms Local31.sumBy_filter
#print axioms Local31.fractional_bound
#print axioms Local31.lower_F
#print axioms Local31.lower_ABC
