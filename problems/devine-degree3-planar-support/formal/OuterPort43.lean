import Std

/-! Exact finite chord checks and abstract majority lemma for the all-boundary
linear 3-uniform planar-support obstruction. Geometry is in the manuscript. -/
namespace OuterPort43

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def orders : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | k+1, xs => xs.flatMap fun x => (orders k (xs.erase x)).map (x :: ·)

theorem orders_complete {l xs : List Nat} (h : l.Perm xs) :
    l ∈ orders l.length xs := by
  induction l generalizing xs with
  | nil => simp [orders]
  | cons a l ih =>
    have ha : a ∈ xs := h.mem_iff.mp (by simp)
    have hp : l.Perm (xs.erase a) := by
      exact ((h.trans (List.perm_cons_erase ha)).cons_inv)
    simp only [List.length_cons, orders, List.mem_flatMap, List.mem_map]
    exact ⟨a, ha, l, ih hp, rfl⟩

def pos (o : List Nat) (a : Nat) : Nat := o.idxOf a

def between (x a b : Nat) : Bool :=
  decide (min a b < x ∧ x < max a b)

def cross (o : List Nat) (a b c d : Nat) : Bool :=
  a != b && c != d && a != c && a != d && b != c && b != d &&
  (between (pos o c) (pos o a) (pos o b) !=
    between (pos o d) (pos o a) (pos o b))

def compatible (o t u : List Nat) (c d : Nat) : Bool :=
  t.all fun a => u.all fun b => !cross o c a d b

def noAlt (o t u : List Nat) : Bool :=
  t.all fun a => t.all fun b => u.all fun c => u.all fun d => !cross o a b c d

def force (o t u : List Nat) (x : Nat) : Bool :=
  t.any fun a => t.any fun b => u.any fun c => cross o a b x c

def pairShared (o : List Nat) : Bool :=
  let t := [0,1,2]
  let u := [0,3,4]
  t.all fun c => u.all fun d =>
    compatible o t u c d == ((!force o t u 0 || c == 0) && (!force o u t 0 || d == 0))

def pairDisjoint (o : List Nat) : Bool :=
  let t := [0,1,2]
  let u := [3,4,5]
  t.all fun c => u.all fun d => compatible o t u c d == noAlt o t u

def tripleFeasible (o t u v : List Nat) : Bool :=
  t.any fun c => u.any fun d => v.any fun e =>
    compatible o t u c d && compatible o t v c e && compatible o u v d e

def cwDist (o : List Nat) (a b : Nat) : Nat :=
  (pos o b + o.length - pos o a) % o.length

def cyc5 (o : List Nat) (a b c d e : Nat) : Bool :=
  decide (0 < cwDist o a b ∧ cwDist o a b < cwDist o a c ∧
    cwDist o a c < cwDist o a d ∧ cwDist o a d < cwDist o a e)

def triangleBad (o : List Nat) : Bool :=
  cyc5 o 0 1 4 2 3 || cyc5 o 0 3 2 4 1 ||
  cyc5 o 1 0 5 2 3 || cyc5 o 1 3 2 5 0 ||
  cyc5 o 3 0 5 4 1 || cyc5 o 3 1 4 5 0

def triangleCheck (o : List Nat) : Bool :=
  tripleFeasible o [0,1,2] [0,3,4] [1,3,5] == !triangleBad o

def pathCheck (o : List Nat) : Bool :=
  tripleFeasible o [0,1,2] [0,3,4] [1,5,6] == noAlt o [0,3,4] [1,5,6]

def checked (tail : List Nat) (p : List Nat → Bool) : Bool :=
  (orders tail.length tail).all fun l => p (0 :: l)

theorem shared_compute : checked [1,2,3,4] pairShared = true := by decide

theorem disjoint_compute : checked [1,2,3,4,5] pairDisjoint = true := by decide

theorem triangle_compute : checked [1,2,3,4,5] triangleCheck = true := by decide

-- Split the largest case by the first label after 0, for small kernel terms.
def checkedPrefix (a : Nat) (tail : List Nat) : Bool :=
  (orders tail.length tail).all fun l => pathCheck (0 :: a :: l)

theorem path_compute1 : checkedPrefix 1 [2,3,4,5,6] = true := by decide
theorem path_compute2 : checkedPrefix 2 [1,3,4,5,6] = true := by decide
theorem path_compute3 : checkedPrefix 3 [1,2,4,5,6] = true := by decide
theorem path_compute4 : checkedPrefix 4 [1,2,3,5,6] = true := by decide
theorem path_compute5 : checkedPrefix 5 [1,2,3,4,6] = true := by decide
theorem path_compute6 : checkedPrefix 6 [1,2,3,4,5] = true := by decide

theorem checked_sound {tail l : List Nat} {p : List Nat → Bool}
    (hc : checked tail p = true) (h : l.Perm tail) : p (0 :: l) = true := by
  unfold checked at hc
  have hm := orders_complete h
  rw [h.length_eq] at hm
  exact List.all_eq_true.mp hc _ hm

theorem shared_exact {l : List Nat} (h : l.Perm [1,2,3,4]) : pairShared (0::l) = true :=
  checked_sound shared_compute h

theorem disjoint_exact {l : List Nat} (h : l.Perm [1,2,3,4,5]) : pairDisjoint (0::l) = true :=
  checked_sound disjoint_compute h

theorem triangle_exact {l : List Nat} (h : l.Perm [1,2,3,4,5]) : triangleCheck (0::l) = true :=
  checked_sound triangle_compute h

theorem path_prefix_sound {a : Nat} {tail l : List Nat}
    (hc : checkedPrefix a tail = true) (h : l.Perm tail) : pathCheck (0 :: a :: l) = true := by
  unfold checkedPrefix at hc
  have hm := orders_complete h
  rw [h.length_eq] at hm
  exact List.all_eq_true.mp hc _ hm

theorem path_exact {l : List Nat} (h : l.Perm [1,2,3,4,5,6]) : pathCheck (0::l) = true := by
  cases l with
  | nil => have := h.length_eq; simp at this
  | cons a l =>
    have ha : a ∈ [1,2,3,4,5,6] := h.mem_iff.mp (by simp)
    have hp : l.Perm ([1,2,3,4,5,6].erase a) :=
      (h.trans (List.perm_cons_erase ha)).cons_inv
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with rfl | rfl | rfl | rfl | rfl | rfl
    · exact path_prefix_sound path_compute1 hp
    · exact path_prefix_sound path_compute2 hp
    · exact path_prefix_sound path_compute3 hp
    · exact path_prefix_sound path_compute4 hp
    · exact path_prefix_sound path_compute5 hp
    · exact path_prefix_sound path_compute6 hp

-- Majority on bit assignments. Any predicate depending on at most two
-- coordinates is preserved by majority, hence so is any conjunction of them.
def majority (a b c : Bool) : Bool := (a && b) || (a && c) || (b && c)

theorem two_coordinate_majority (a b c d e f : Bool) :
    (a = majority a b c ∧ d = majority d e f) ∨
    (b = majority a b c ∧ e = majority d e f) ∨
    (c = majority a b c ∧ f = majority d e f) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

def pointwiseMajority {ι : Type} (a b c : ι → Bool) : ι → Bool :=
  fun i => majority (a i) (b i) (c i)

def MajorityClosed {ι : Type} (P : (ι → Bool) → Prop) : Prop :=
  ∀ a b c, P a → P b → P c → P (pointwiseMajority a b c)

theorem depends_two_closed {ι : Type} (P : (ι → Bool) → Prop) (i j : ι)
    (h : ∀ a b, a i = b i → a j = b j → P a → P b) : MajorityClosed P := by
  intro a b c ha hb hc
  have hw := two_coordinate_majority (a i) (b i) (c i) (a j) (b j) (c j)
  rcases hw with ⟨hi,hj⟩ | ⟨hi,hj⟩ | ⟨hi,hj⟩
  · exact h a _ hi hj ha
  · exact h b _ hi hj hb
  · exact h c _ hi hj hc

theorem conjunction_closed {ι κ : Type} (P : κ → (ι → Bool) → Prop)
    (h : ∀ k, MajorityClosed (P k)) : MajorityClosed (fun a => ∀ k, P k a) := by
  intro a b c ha hb hc k
  exact h k a b c (ha k) (hb k) (hc k)

#print axioms orders_complete
#print axioms shared_exact
#print axioms disjoint_exact
#print axioms triangle_exact
#print axioms path_exact
#print axioms two_coordinate_majority
#print axioms depends_two_closed
#print axioms conjunction_closed
end OuterPort43
