import Std

namespace PrismBoundary23

-- Replacing a positive cyclic gap by its representative 1 or 2 preserves
-- the parity of every consecutive block of gaps. This is also the parity
-- arithmetic for refinement of a Tait class whose constituent gaps are odd.
def parityGap (x : Nat) : Nat := if x % 2 = 0 then 2 else 1

theorem sum_gap_replacement (xs : List Nat) :
    (xs.map parityGap).sum % 2 = xs.sum % 2 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have ha : parityGap a % 2 = a % 2 := by
      unfold parityGap
      split <;> omega
    omega

theorem sum_odd_gaps (xs : List Nat) (h : ∀ x ∈ xs, x % 2 = 1) :
    xs.sum % 2 = xs.length % 2 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ xs, x % 2 = 1 := fun x hx => h x (by simp [hx])
    have hi := ih ht
    simp only [List.sum_cons, List.length_cons]
    omega

theorem wrap_odd (n a b : Nat) (hn : n % 2 = 1) (_hab : a ≤ b)
    (hb : b < n) (hp : a % 2 = b % 2) : (n - b + a) % 2 = 1 := by omega

-- Exhaustive permutation generator, with a proof of completeness for arbitrary
-- list permutations. No assumption that the generator is exhaustive by inspection.
def permGen : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | n+1, xs => xs.flatMap fun x => (permGen n (xs.erase x)).map (x :: ·)

theorem permGen_complete {a b : List Nat} (h : a.Perm b) :
    a ∈ permGen a.length b := by
  induction a generalizing b with
  | nil => simp [permGen]
  | cons x a ih =>
    have hx : x ∈ b := h.mem_iff.mp (by simp)
    have hp : a.Perm (b.erase x) := (h.trans (List.perm_cons_erase hx)).cons_inv
    simp only [List.length_cons, permGen, List.mem_flatMap, List.mem_map]
    exact ⟨x, hx, a, ih hp, rfl⟩

def orders6 : List (List Nat) := (permGen 5 [1,2,3,4,5]).map (0 :: ·)

theorem rooted_complete (b : List Nat) (h : b.Perm [0,1,2,3,4,5])
    (h0 : b.head? = some 0) : b ∈ orders6 := by
  cases b with
  | nil => simp at h0
  | cons x xs =>
    simp at h0
    subst x
    have hp := h.cons_inv
    have hl := hp.length_eq
    have hm := permGen_complete hp
    change xs.length = 5 at hl
    rw [hl] at hm
    exact List.mem_map.mpr ⟨xs, hm, rfl⟩

-- A normalized six-label boundary has actual internal pair gaps 1, and
-- positive interpair gaps with parities represented by 1 (odd) or 2 (even).
def gaps6 (p : Nat) : List Nat :=
  (List.range 3).flatMap fun i => [1, if p.testBit i then 1 else 2]

def positions6 (b : List Nat) (p m : Nat) : List Nat :=
  (b.zip ((gaps6 p).scanl (· + ·) 0)).filterMap fun (x,t) =>
    if m.testBit x then some t else none

def goodTriple (b : List Nat) (p m : Nat) : Bool :=
  match positions6 b p m with
  | [a,c,d] => (c-a)%2 == 1 && (d-c)%2 == 1 && ((gaps6 p).sum-d+a)%2 == 1
  | _ => false

def hasFourSplit (p q : Nat) (b : List Nat) : Bool :=
  (List.range 64).any fun m => goodTriple [0,1,2,3,4,5] p m && goodTriple b q m

-- Four nonempty odd-cardinality classes on six labels must have sizes 3,1,1,1.
theorem four_odd_sizes (a b c d : Nat) (ha : a%2=1) (hb : b%2=1)
    (hc : c%2=1) (hd : d%2=1) (hs : a+b+c+d=6) :
    (a=3 ∧ b=1 ∧ c=1 ∧ d=1) ∨ (a=1 ∧ b=3 ∧ c=1 ∧ d=1) ∨
    (a=1 ∧ b=1 ∧ c=3 ∧ d=1) ∨ (a=1 ∧ b=1 ∧ c=1 ∧ d=3) := by omega

def failures (p q : Nat) : List (List Nat) := orders6.filter fun b => !hasFourSplit p q b

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem boundary6_p0 :
    failures 0 0 = [] ∧ failures 0 3 = [] ∧ failures 0 5 = [] ∧ failures 0 6 = [] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem boundary6_p3 :
    failures 3 0 = [] ∧
    failures 3 3 = [[0,2,4,1,3,5],[0,3,1,4,2,5]] ∧
    failures 3 5 = [] ∧ failures 3 6 = [] := by decide

-- Exact normalized statement: every rooted order, not merely the generated
-- test cases, has a four-split unless it is one of the two literal exceptions.
theorem normalized_boundary6 (p q : Nat) (b : List Nat)
    (hp : p=0 ∨ p=3) (hq : q=0 ∨ q=3 ∨ q=5 ∨ q=6)
    (hb : b.Perm [0,1,2,3,4,5]) (h0 : b.head? = some 0)
    (hf : hasFourSplit p q b = false) :
    p=3 ∧ q=3 ∧ (b=[0,2,4,1,3,5] ∨ b=[0,3,1,4,2,5]) := by
  have hm : b ∈ failures p q := List.mem_filter.mpr ⟨rooted_complete b hb h0, by simp [hf]⟩
  rcases hp with rfl | rfl <;> rcases hq with rfl | rfl | rfl | rfl
  · simp [boundary6_p0.1] at hm
  · simp [boundary6_p0.2.1] at hm
  · simp [boundary6_p0.2.2.1] at hm
  · simp [boundary6_p0.2.2.2] at hm
  · simp [boundary6_p3.1] at hm
  · rw [boundary6_p3.2.1] at hm
    simp at hm
    exact ⟨rfl,rfl,hm⟩
  · simp [boundary6_p3.2.2.1] at hm
  · simp [boundary6_p3.2.2.2] at hm

#print axioms sum_gap_replacement
#print axioms sum_odd_gaps
#print axioms wrap_odd
#print axioms permGen_complete
#print axioms rooted_complete
#print axioms four_odd_sizes
#print axioms boundary6_p0
#print axioms boundary6_p3
#print axioms normalized_boundary6

end PrismBoundary23
