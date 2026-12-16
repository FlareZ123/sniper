import Std
namespace TernaryPair78

def pop (x : Nat) : Nat := ((List.range 10).filter (fun i => x.testBit i)).length

def masks : List Nat := (List.range 64).filter (fun x => pop x == 2)

def validMatching (m : List Nat) : Bool :=
  m.length == 3 && m.all (fun x => x < 64 && pop x == 2) && m.sum == 63 &&
  m.foldl (fun x y => x ||| y) 0 == 63

def value (m : Nat) (u : List Nat) : Bool := u.contains m

def support (P : List (List Nat)) (p u : Nat) : Nat :=
  ((P[p]?.getD []).zipIdx.filter (fun z => u.testBit z.2) |>.map Prod.fst).sum

def insertSorted (a : Nat) : List Nat → List Nat
  | [] => [a]
  | b::bs => if a <= b then a::b::bs else b::insertSorted a bs

def word (P : List (List Nat)) (p : Nat) (u : List Nat) : List Nat :=
  (u.map (support P p)).foldr insertSorted []

structure Step where
  p : Nat
  u : List Nat
  q : Nat
  w : List Nat
  v : Bool
  deriving Repr

def good (P : List (List Nat)) (s : Step) : Prop :=
  s.p < P.length ∧ s.q < P.length ∧ validMatching s.u = true ∧
  validMatching s.w = true ∧ word P s.p s.u = word P s.q s.w

instance (P : List (List Nat)) (s : Step) : Decidable (good P s) := by
  unfold good
  infer_instance

def consistent (P : List (List Nat)) (M : Nat → Nat) : Prop :=
  ∀ s : Step, good P s → value (M s.p) s.u = value (M s.q) s.w

abbrev Dom := Nat → List Nat

def initial : Dom := fun i => if i = 0 then [5] else masks

def contains (D : Dom) (M : Nat → Nat) : Prop := ∀ i, M i ∈ D i

def forceOK (D : Dom) (s : Step) : Prop :=
  (D s.p).all (fun m => value m s.u == s.v) = true

instance (D : Dom) (s : Step) : Decidable (forceOK D s) := by
  unfold forceOK
  infer_instance

def step (P : List (List Nat)) (D : Dom) (s : Step) : Dom :=
  if good P s ∧ forceOK D s then
    fun i => if i = s.q then (D i).filter (fun m => value m s.w == s.v) else D i
  else D

theorem step_sound (P : List (List Nat)) (D : Dom) (s : Step) (M : Nat → Nat)
    (hc : consistent P M) (hD : contains D M) : contains (step P D s) M := by
  unfold step
  split
  next h =>
    intro i
    change M i ∈ (if i = s.q then (D i).filter (fun m => value m s.w == s.v) else D i)
    split
    next hi =>
      subst i
      apply List.mem_filter.mpr
      constructor
      · exact hD s.q
      · have hv := (List.all_eq_true.mp h.2) (M s.p) (hD s.p)
        have hv' : value (M s.p) s.u = s.v := by simpa using hv
        rw [← hc s h.1, hv']
        simp
    next hi => exact hD i
  next h => exact hD

def run (P : List (List Nat)) (D : Dom) (ss : List Step) : Dom :=
  match ss with
  | [] => D
  | s::rest => run P (step P D s) rest

theorem run_sound (P : List (List Nat)) (ss : List Step) (D : Dom) (M : Nat → Nat)
    (hc : consistent P M) (hD : contains D M) : contains (run P D ss) M := by
  induction ss generalizing D with
  | nil => exact hD
  | cons s rest ih => exact ih (step P D s) (step_sound P D s M hc hD)

theorem initial_sound (M : Nat → Nat) (hM : ∀ i, M i ∈ masks) (h0 : M 0 = 5) :
    contains initial M := by
  intro i
  unfold initial
  split
  next h => subst i; simp [h0]
  next h => exact hM i

def restrict (D : Dom) (m : Nat) : Dom := fun i => if i = 1 then [m] else D i

theorem restrict_sound (D : Dom) (M : Nat → Nat) (m : Nat) (hD : contains D M) (h1 : M 1 = m) :
    contains (restrict D m) M := by
  intro i
  unfold restrict
  split
  next h => subst i; simp [h1]
  next h => exact hD i

def P : List (List Nat) := [[7, 56, 64, 128, 256, 512], [7, 88, 32, 128, 256, 512], [7, 152, 32, 64, 256, 512], [7, 280, 32, 64, 128, 512], [7, 536, 32, 64, 128, 256], [11, 52, 64, 128, 256, 512], [11, 84, 32, 128, 256, 512], [67, 28, 32, 128, 256, 512], [67, 56, 4, 128, 256, 512], [67, 152, 4, 32, 256, 512], [67, 176, 4, 8, 256, 512], [67, 304, 4, 8, 128, 512], [67, 560, 4, 8, 128, 256], [131, 88, 4, 32, 256, 512], [69, 56, 2, 128, 256, 512], [69, 296, 2, 16, 128, 512], [69, 304, 2, 8, 128, 512], [133, 26, 32, 64, 256, 512], [41, 84, 2, 128, 256, 512], [41, 324, 2, 16, 128, 512], [97, 276, 2, 8, 128, 512], [385, 536, 2, 4, 32, 64], [70, 168, 1, 16, 256, 512], [70, 296, 1, 16, 128, 512], [70, 552, 1, 16, 128, 256], [98, 268, 1, 16, 128, 512], [772, 224, 1, 2, 8, 16]]
def S : List Step := [
  ⟨0, [3, 12, 48], 5, [3, 12, 48], false⟩,
  ⟨0, [3, 20, 40], 5, [3, 20, 40], false⟩,
  ⟨0, [3, 36, 24], 5, [3, 36, 24], false⟩,
  ⟨0, [5, 10, 48], 2, [9, 6, 48], true⟩,
  ⟨0, [5, 10, 48], 8, [5, 10, 48], true⟩,
  ⟨0, [5, 10, 48], 9, [5, 10, 48], true⟩,
  ⟨0, [5, 10, 48], 10, [5, 10, 48], true⟩,
  ⟨0, [5, 10, 48], 14, [5, 10, 48], true⟩,
  ⟨0, [5, 10, 48], 22, [5, 10, 48], true⟩,
  ⟨0, [5, 18, 40], 3, [9, 6, 48], true⟩,
  ⟨0, [5, 18, 40], 8, [5, 18, 40], true⟩,
  ⟨0, [5, 18, 40], 11, [5, 10, 48], true⟩,
  ⟨0, [5, 18, 40], 14, [5, 18, 40], true⟩,
  ⟨0, [5, 18, 40], 15, [5, 10, 48], true⟩,
  ⟨0, [5, 18, 40], 16, [5, 10, 48], true⟩,
  ⟨0, [5, 18, 40], 23, [5, 10, 48], true⟩,
  ⟨0, [5, 34, 24], 4, [9, 6, 48], true⟩,
  ⟨0, [5, 34, 24], 12, [5, 10, 48], true⟩,
  ⟨0, [5, 34, 24], 24, [5, 10, 48], true⟩,
  ⟨0, [9, 6, 48], 1, [9, 6, 48], false⟩,
  ⟨0, [9, 6, 48], 13, [5, 10, 48], false⟩,
  ⟨0, [9, 18, 36], 3, [17, 6, 40], false⟩,
  ⟨0, [9, 34, 20], 4, [17, 6, 40], false⟩,
  ⟨0, [17, 6, 40], 1, [17, 6, 40], false⟩,
  ⟨0, [17, 10, 36], 2, [17, 6, 40], false⟩,
  ⟨0, [33, 6, 24], 1, [33, 6, 24], false⟩,
  ⟨3, [17, 10, 36], 1, [9, 18, 36], false⟩,
  ⟨3, [17, 10, 36], 13, [5, 18, 40], false⟩,
  ⟨4, [17, 10, 36], 1, [9, 34, 20], false⟩,
  ⟨4, [17, 10, 36], 13, [5, 34, 24], false⟩,
  ⟨2, [17, 10, 36], 1, [17, 10, 36], false⟩,
  ⟨4, [33, 10, 20], 1, [17, 34, 12], false⟩,
  ⟨2, [3, 20, 40], 17, [3, 20, 40], false⟩,
  ⟨2, [3, 36, 24], 17, [3, 36, 24], false⟩,
  ⟨8, [9, 6, 48], 7, [9, 6, 48], false⟩,
  ⟨8, [17, 6, 40], 7, [17, 6, 40], false⟩,
  ⟨9, [17, 6, 40], 7, [17, 10, 36], false⟩,
  ⟨8, [33, 6, 24], 7, [33, 6, 24], false⟩,
  ⟨9, [33, 6, 24], 7, [33, 10, 20], false⟩,
  ⟨8, [9, 18, 36], 11, [17, 10, 36], false⟩,
  ⟨8, [9, 34, 20], 12, [17, 10, 36], false⟩,
  ⟨8, [17, 10, 36], 9, [17, 10, 36], false⟩,
  ⟨8, [17, 10, 36], 10, [17, 10, 36], false⟩,
  ⟨9, [3, 20, 40], 13, [3, 20, 40], false⟩,
  ⟨9, [3, 36, 24], 13, [3, 36, 24], false⟩,
  ⟨14, [3, 12, 48], 18, [3, 12, 48], false⟩,
  ⟨14, [3, 20, 40], 18, [3, 20, 40], false⟩,
  ⟨14, [3, 36, 24], 18, [3, 36, 24], false⟩,
  ⟨14, [9, 6, 48], 17, [9, 6, 48], false⟩,
  ⟨14, [9, 18, 36], 15, [17, 10, 36], false⟩,
  ⟨14, [9, 18, 36], 16, [17, 10, 36], false⟩,
  ⟨15, [3, 20, 40], 19, [3, 20, 40], false⟩,
  ⟨15, [3, 36, 24], 19, [3, 36, 24], false⟩,
  ⟨16, [3, 20, 40], 20, [3, 20, 40], false⟩,
  ⟨16, [3, 36, 24], 20, [3, 36, 24], false⟩,
  ⟨22, [17, 6, 40], 19, [17, 6, 40], false⟩,
  ⟨24, [33, 6, 24], 19, [33, 6, 24], false⟩,
  ⟨23, [3, 20, 40], 25, [3, 20, 40], false⟩,
  ⟨23, [3, 36, 24], 25, [3, 36, 24], false⟩
]
def start : Dom := run P initial S
set_option maxRecDepth 10000
set_option maxHeartbeats 0
theorem branch_domain : start 1 = [3,5] := by decide
def B0 : List Step := [
  ⟨1, [3, 12, 48], 6, [3, 12, 48], true⟩,
  ⟨1, [3, 12, 48], 7, [3, 12, 48], true⟩,
  ⟨1, [3, 20, 40], 6, [3, 20, 40], true⟩,
  ⟨1, [3, 20, 40], 7, [3, 20, 40], true⟩,
  ⟨1, [5, 10, 48], 2, [5, 10, 48], false⟩,
  ⟨1, [5, 18, 40], 3, [5, 10, 48], false⟩,
  ⟨1, [5, 34, 24], 4, [5, 10, 48], false⟩,
  ⟨2, [3, 12, 48], 17, [3, 12, 48], false⟩,
  ⟨2, [9, 18, 36], 9, [5, 18, 40], true⟩,
  ⟨6, [9, 6, 48], 5, [9, 6, 48], false⟩,
  ⟨6, [17, 6, 40], 5, [17, 6, 40], false⟩,
  ⟨6, [33, 6, 24], 5, [33, 6, 24], false⟩,
  ⟨6, [5, 10, 48], 18, [5, 10, 48], false⟩,
  ⟨6, [5, 18, 40], 18, [5, 18, 40], false⟩,
  ⟨6, [5, 18, 40], 19, [5, 10, 48], false⟩,
  ⟨6, [5, 34, 24], 18, [5, 34, 24], false⟩,
  ⟨7, [5, 18, 40], 20, [5, 10, 48], false⟩,
  ⟨7, [5, 18, 40], 25, [5, 10, 48], false⟩,
  ⟨9, [3, 12, 48], 13, [3, 12, 48], false⟩,
  ⟨19, [17, 10, 36], 18, [9, 18, 36], false⟩,
  ⟨19, [33, 10, 20], 18, [33, 18, 12], false⟩,
  ⟨18, [17, 6, 40], 23, [9, 6, 48], true⟩,
  ⟨23, [3, 12, 48], 25, [3, 12, 48], true⟩,
  ⟨25, [17, 34, 12], 26, [17, 10, 36], true⟩,
  ⟨23, [5, 18, 40], 15, [5, 18, 40], false⟩,
  ⟨23, [5, 18, 40], 22, [5, 18, 40], false⟩,
  ⟨15, [5, 34, 24], 24, [5, 34, 24], false⟩,
  ⟨26, [33, 6, 24], 20, [17, 34, 12], false⟩,
  ⟨15, [3, 12, 48], 19, [3, 12, 48], true⟩,
  ⟨20, [3, 12, 48], 16, [3, 12, 48], false⟩,
  ⟨16, [5, 18, 40], 10, [5, 18, 40], true⟩,
  ⟨16, [5, 18, 40], 11, [5, 18, 40], true⟩,
  ⟨10, [5, 34, 24], 12, [5, 18, 40], true⟩,
  ⟨10, [9, 6, 48], 5, [5, 10, 48], false⟩,
  ⟨11, [9, 6, 48], 5, [5, 18, 40], false⟩,
  ⟨5, [5, 34, 24], 12, [9, 6, 48], true⟩
]
theorem branch_empty0 : run P (restrict start 3) B0 12 = [] := by decide
def B1 : List Step := [
  ⟨1, [3, 12, 48], 6, [3, 12, 48], false⟩,
  ⟨1, [3, 12, 48], 7, [3, 12, 48], false⟩,
  ⟨1, [3, 20, 40], 6, [3, 20, 40], false⟩,
  ⟨1, [3, 36, 24], 6, [3, 36, 24], false⟩,
  ⟨1, [5, 10, 48], 2, [5, 10, 48], true⟩,
  ⟨1, [5, 18, 40], 3, [5, 10, 48], true⟩,
  ⟨1, [5, 34, 24], 4, [5, 10, 48], true⟩,
  ⟨2, [3, 12, 48], 17, [3, 12, 48], true⟩,
  ⟨2, [9, 18, 36], 9, [5, 18, 40], false⟩,
  ⟨9, [9, 6, 48], 7, [5, 10, 48], true⟩,
  ⟨7, [5, 18, 40], 20, [5, 10, 48], true⟩,
  ⟨7, [5, 18, 40], 25, [5, 10, 48], true⟩,
  ⟨9, [3, 12, 48], 13, [3, 12, 48], true⟩,
  ⟨13, [17, 34, 12], 21, [5, 34, 24], true⟩,
  ⟨17, [17, 34, 12], 21, [9, 6, 48], true⟩
]
theorem branch_empty1 : run P (restrict start 5) B1 21 = [] := by decide
theorem noMixed (M : Nat → Nat) (hM : ∀ i, M i ∈ masks) (h0 : M 0 = 5)
    (hc : consistent P M) : False := by
  have hD := run_sound P S initial M hc (initial_sound M hM h0)
  have h1 := hD 1
  change M 1 ∈ start 1 at h1
  rw [branch_domain] at h1
  simp only [List.mem_cons, List.not_mem_nil, or_false] at h1
  rcases h1 with h1 | h1
  · have h := run_sound P B0 (restrict start 3) M hc (restrict_sound start M _ hD h1) 12
    rw [branch_empty0] at h
    exact List.not_mem_nil h
  · have h := run_sound P B1 (restrict start 5) M hc (restrict_sound start M _ hD h1) 21
    rw [branch_empty1] at h
    exact List.not_mem_nil h

def validPacking (p : List Nat) : Bool :=
  p.length == 6 && (p.take 2).all (fun x => pop x == 3) &&
  (p.drop 2).all (fun x => pop x == 1) && p.all (fun x => x < 1024) &&
  p.sum == 1023 && p.foldl (fun x y => x ||| y) 0 == 1023

theorem packings_valid : P.all validPacking = true := by decide
#print axioms noMixed
#print axioms packings_valid
end TernaryPair78
