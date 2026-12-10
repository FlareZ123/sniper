import Std
namespace TripleMarks78
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def pop (x : Nat) : Nat := ((List.range 11).filter (fun i => x.testBit i)).length
def masks : List Nat := (List.range 32).filter (fun x => pop x == 3)
def value (m u : Nat) : Bool := pop (m &&& u) == 2
def support (P : List (List Nat)) (p u : Nat) : Nat :=
  ((P[p]?.getD []).zipIdx.filter (fun z => u.testBit z.2) |>.map Prod.fst).sum
structure Step where
  p : Nat
  u : Nat
  q : Nat
  w : Nat
  v : Bool
  deriving Repr

def good (P : List (List Nat)) (s : Step) : Prop :=
  s.p < P.length ∧ s.q < P.length ∧ s.u < 32 ∧ s.w < 32 ∧
  pop s.u = 2 ∧ pop s.w = 2 ∧ support P s.p s.u = support P s.q s.w
instance (P : List (List Nat)) (s : Step) : Decidable (good P s) := by
  unfold good
  infer_instance

def consistent (P : List (List Nat)) (M : Nat → Nat) : Prop :=
  ∀ s : Step, good P s → value (M s.p) s.u = value (M s.q) s.w
abbrev Dom := Nat → List Nat
def initial (p m : Nat) : Dom := fun i => if i = p then [m] else masks
def contains (D : Dom) (M : Nat → Nat) : Prop := ∀ i, M i ∈ D i
def forceOK (D : Dom) (s : Step) : Prop := (D s.p).all (fun m => value m s.u == s.v) = true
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

theorem initial_sound (M : Nat → Nat) (p m : Nat) (hM : ∀ i, M i ∈ masks) (h0 : M p = m) :
    contains (initial p m) M := by
  intro i
  unfold initial
  split
  next h => subst i; simp [h0]
  next h => exact hM i
def P0 : List (List Nat) := [[518,112,1408,1,8],[1030,112,896,1,8],[518,1160,352,1,16],[518,1288,224,1,16],[7,1072,448,8,512],[7,560,448,8,1024],[193,262,560,8,1024],[321,134,560,8,1024],[385,70,560,8,1024],[7,56,1408,64,512],[7,56,1600,128,256],[521,1030,112,128,256],[7,56,448,512,1024]]
def S0 : List Step := [
  ⟨12, 3, 9, 3, true⟩,
  ⟨12, 3, 10, 3, true⟩,
  ⟨12, 5, 4, 5, false⟩,
  ⟨12, 5, 5, 5, false⟩,
  ⟨12, 5, 6, 3, false⟩,
  ⟨12, 5, 7, 3, false⟩,
  ⟨12, 5, 8, 3, false⟩,
  ⟨12, 9, 0, 9, true⟩,
  ⟨12, 9, 2, 9, true⟩,
  ⟨12, 9, 3, 9, true⟩,
  ⟨12, 9, 4, 17, true⟩,
  ⟨12, 9, 9, 17, true⟩,
  ⟨12, 17, 1, 9, false⟩,
  ⟨12, 17, 5, 17, false⟩,
  ⟨12, 10, 5, 10, true⟩,
  ⟨12, 10, 6, 12, true⟩,
  ⟨12, 10, 7, 12, true⟩,
  ⟨12, 10, 8, 12, true⟩,
  ⟨9, 10, 1, 18, false⟩,
  ⟨10, 24, 11, 24, false⟩,
  ⟨4, 12, 5, 12, false⟩,
  ⟨5, 6, 1, 6, false⟩,
  ⟨6, 18, 11, 18, false⟩,
  ⟨7, 18, 11, 10, false⟩,
  ⟨8, 17, 0, 12, false⟩,
  ⟨0, 5, 1, 5, false⟩,
  ⟨2, 20, 11, 20, false⟩,
  ⟨3, 20, 11, 12, false⟩,
  ⟨1, 3, 11, 6, false⟩
]
theorem empty0 : run P0 (initial 12 11) S0 11 = [] := by decide
theorem impossible0 (M : Nat → Nat) (hM : ∀ i, M i ∈ masks) (h0 : M 12 = 11)
    (hc : consistent P0 M) : False := by
  have h := run_sound P0 S0 (initial 12 11) M hc (initial_sound M 12 11 hM h0) 11
  rw [empty0] at h
  exact List.not_mem_nil h
#print axioms impossible0
def P1 : List (List Nat) := [[1090,536,416,1,4],[642,88,1312,1,4],[70,176,1792,1,8],[518,112,1408,1,8],[518,208,1312,1,8],[518,336,1184,1,8],[518,1296,224,1,8],[518,168,1344,1,16],[518,392,1120,1,16],[518,152,1344,1,32],[518,280,1216,1,32],[14,1072,448,1,512],[70,1048,416,1,512],[70,1288,176,1,512],[134,88,1312,1,512],[1058,28,448,1,512],[69,560,1408,2,8],[13,1072,448,2,512],[69,56,1408,2,512],[69,1048,416,2,512],[69,1064,400,2,512],[73,386,1568,4,16],[7,1072,448,8,512],[1029,50,448,8,512],[517,386,112,8,1024],[1537,262,104,16,128],[261,1538,88,32,128],[1029,642,88,32,256],[7,56,1408,64,512],[1029,386,56,64,512],[385,1030,56,64,512],[7,56,896,64,1024],[7,56,1344,128,512],[7,56,448,512,1024],[7,88,416,512,1024],[7,104,400,512,1024],[7,328,176,512,1024],[11,52,448,512,1024],[35,28,448,512,1024],[13,50,448,512,1024],[13,162,336,512,1024],[21,42,448,512,1024],[37,26,448,512,1024],[69,386,56,512,1024],[25,38,448,512,1024],[265,22,224,512,1024],[49,14,448,512,1024],[145,14,352,512,1024],[385,70,56,512,1024]]
def S1 : List Step := [
  ⟨33, 3, 28, 3, false⟩,
  ⟨33, 3, 31, 3, false⟩,
  ⟨33, 3, 32, 3, false⟩,
  ⟨33, 3, 37, 3, false⟩,
  ⟨33, 3, 38, 3, false⟩,
  ⟨33, 3, 39, 3, false⟩,
  ⟨33, 3, 41, 3, false⟩,
  ⟨33, 3, 42, 3, false⟩,
  ⟨33, 3, 44, 3, false⟩,
  ⟨33, 3, 46, 3, false⟩,
  ⟨33, 5, 22, 5, false⟩,
  ⟨33, 5, 43, 3, false⟩,
  ⟨33, 5, 48, 3, false⟩,
  ⟨33, 9, 3, 9, true⟩,
  ⟨33, 9, 4, 9, true⟩,
  ⟨33, 9, 5, 9, true⟩,
  ⟨33, 9, 6, 9, true⟩,
  ⟨33, 9, 7, 9, true⟩,
  ⟨33, 9, 8, 9, true⟩,
  ⟨33, 9, 9, 9, true⟩,
  ⟨33, 9, 10, 9, true⟩,
  ⟨33, 9, 22, 17, true⟩,
  ⟨33, 9, 28, 17, true⟩,
  ⟨33, 9, 32, 17, true⟩,
  ⟨33, 9, 34, 9, true⟩,
  ⟨33, 9, 35, 9, true⟩,
  ⟨33, 9, 36, 9, true⟩,
  ⟨33, 17, 31, 17, true⟩,
  ⟨33, 17, 34, 17, true⟩,
  ⟨33, 17, 35, 17, true⟩,
  ⟨33, 17, 36, 17, true⟩,
  ⟨33, 10, 16, 18, false⟩,
  ⟨33, 10, 18, 18, false⟩,
  ⟨33, 10, 29, 20, false⟩,
  ⟨33, 10, 30, 20, false⟩,
  ⟨33, 10, 43, 12, false⟩,
  ⟨33, 10, 48, 12, false⟩,
  ⟨33, 18, 43, 20, false⟩,
  ⟨33, 18, 48, 20, false⟩,
  ⟨33, 12, 11, 20, false⟩,
  ⟨33, 12, 15, 20, false⟩,
  ⟨33, 12, 17, 20, false⟩,
  ⟨33, 12, 23, 20, false⟩,
  ⟨33, 12, 37, 12, false⟩,
  ⟨33, 12, 38, 12, false⟩,
  ⟨33, 12, 39, 12, false⟩,
  ⟨33, 12, 41, 12, false⟩,
  ⟨33, 12, 42, 12, false⟩,
  ⟨33, 12, 44, 12, false⟩,
  ⟨33, 12, 46, 12, false⟩,
  ⟨33, 20, 37, 20, false⟩,
  ⟨33, 20, 38, 20, false⟩,
  ⟨33, 20, 39, 20, false⟩,
  ⟨33, 20, 41, 20, false⟩,
  ⟨33, 20, 42, 20, false⟩,
  ⟨33, 20, 44, 20, false⟩,
  ⟨33, 20, 46, 20, false⟩,
  ⟨33, 24, 40, 24, true⟩,
  ⟨33, 24, 45, 24, true⟩,
  ⟨33, 24, 47, 24, true⟩,
  ⟨28, 6, 12, 6, false⟩,
  ⟨28, 6, 13, 6, false⟩,
  ⟨28, 6, 18, 6, false⟩,
  ⟨28, 6, 19, 6, false⟩,
  ⟨28, 6, 20, 6, false⟩,
  ⟨28, 10, 24, 12, false⟩,
  ⟨28, 10, 25, 12, false⟩,
  ⟨28, 10, 26, 12, false⟩,
  ⟨28, 10, 27, 12, false⟩,
  ⟨28, 10, 29, 12, false⟩,
  ⟨28, 10, 30, 12, false⟩,
  ⟨31, 6, 0, 6, false⟩,
  ⟨32, 6, 1, 6, false⟩,
  ⟨32, 6, 14, 6, false⟩,
  ⟨32, 10, 2, 18, false⟩,
  ⟨37, 5, 21, 3, false⟩,
  ⟨38, 6, 15, 6, false⟩,
  ⟨39, 5, 17, 5, false⟩,
  ⟨39, 6, 23, 6, false⟩,
  ⟨39, 6, 24, 6, false⟩,
  ⟨41, 5, 20, 5, false⟩,
  ⟨42, 5, 19, 5, false⟩,
  ⟨44, 6, 12, 5, false⟩,
  ⟨46, 6, 11, 5, false⟩,
  ⟨22, 6, 11, 6, false⟩,
  ⟨22, 6, 17, 6, false⟩,
  ⟨22, 12, 23, 12, false⟩,
  ⟨43, 5, 18, 3, false⟩,
  ⟨43, 6, 29, 6, false⟩,
  ⟨48, 5, 30, 5, false⟩,
  ⟨3, 20, 16, 20, false⟩,
  ⟨4, 18, 26, 20, false⟩,
  ⟨5, 18, 27, 20, false⟩,
  ⟨6, 20, 25, 20, false⟩,
  ⟨7, 20, 40, 20, false⟩,
  ⟨8, 20, 24, 20, false⟩,
  ⟨9, 20, 47, 20, false⟩,
  ⟨10, 20, 45, 20, false⟩,
  ⟨34, 10, 14, 18, false⟩,
  ⟨34, 12, 12, 20, false⟩,
  ⟨34, 12, 19, 20, false⟩,
  ⟨35, 12, 20, 20, false⟩,
  ⟨36, 12, 13, 20, false⟩,
  ⟨18, 10, 23, 10, false⟩,
  ⟨29, 5, 17, 3, false⟩,
  ⟨30, 6, 11, 3, false⟩,
  ⟨30, 6, 15, 3, false⟩,
  ⟨11, 12, 15, 12, false⟩,
  ⟨11, 24, 12, 24, true⟩,
  ⟨11, 24, 13, 24, true⟩,
  ⟨11, 24, 14, 24, true⟩,
  ⟨15, 5, 0, 5, false⟩,
  ⟨17, 24, 19, 24, true⟩,
  ⟨17, 24, 20, 24, true⟩,
  ⟨23, 5, 16, 5, false⟩,
  ⟨23, 17, 24, 17, true⟩,
  ⟨40, 5, 26, 5, false⟩,
  ⟨45, 6, 2, 3, false⟩,
  ⟨47, 6, 25, 6, false⟩,
  ⟨12, 12, 0, 12, false⟩,
  ⟨13, 12, 2, 10, false⟩,
  ⟨19, 3, 27, 5, false⟩,
  ⟨20, 12, 21, 18, false⟩,
  ⟨24, 5, 16, 3, false⟩,
  ⟨25, 5, 21, 5, false⟩,
  ⟨26, 6, 0, 3, false⟩,
  ⟨27, 6, 1, 3, false⟩,
  ⟨0, 24, 1, 24, true⟩,
  ⟨1, 5, 21, 6, false⟩,
  ⟨14, 10, 21, 17, false⟩,
  ⟨2, 6, 16, 6, false⟩,
  ⟨21, 9, 16, 17, false⟩
]
theorem empty1 : run P1 (initial 33 25) S1 16 = [] := by decide
theorem impossible1 (M : Nat → Nat) (hM : ∀ i, M i ∈ masks) (h0 : M 33 = 25)
    (hc : consistent P1 M) : False := by
  have h := run_sound P1 S1 (initial 33 25) M hc (initial_sound M 33 25 hM h0) 16
  rw [empty1] at h
  exact List.not_mem_nil h
#print axioms impossible1
def validPacking (P : List Nat) : Bool :=
  P.length == 5 && (P.take 3).all (fun x => pop x == 3) &&
  (P.drop 3).all (fun x => pop x == 1) &&
  P.all (fun x => x < 2048) && P.sum == 2047 &&
  P.foldl (fun x y => x ||| y) 0 == 2047

theorem packings_valid : (P0 ++ P1).all validPacking = true := by decide
#print axioms packings_valid
end TripleMarks78
