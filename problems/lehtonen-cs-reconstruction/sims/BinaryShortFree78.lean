import Std
namespace BinaryShortFree78
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def pop (x : Nat) : Nat := ((List.range 15).filter (fun i => x.testBit i)).length
def masks (classes : Nat) : List Nat := (List.range (2^classes)).filter (fun x => pop x == 3)
def value (mode m u : Nat) : Bool :=
  if mode == 0 then pop (m &&& u) == 2
  else if mode == 1 then pop (m &&& u) == 0
  else decide (2 <= pop (m &&& u))
def rank (mode : Nat) := if mode == 2 then 3 else 2
def support (P : List (List Nat)) (p u : Nat) : Nat :=
  ((P[p]?.getD []).zipIdx.filter (fun z => u.testBit z.2) |>.map Prod.fst).sum
structure Step where
  p : Nat
  u : Nat
  q : Nat
  w : Nat
  v : Bool
  deriving Repr

def good (P C : List (List Nat)) (classes mode : Nat) (s : Step) : Prop :=
  s.p < P.length ∧ s.q < P.length ∧ s.u < 2^classes ∧ s.w < 2^classes ∧
  pop s.u = rank mode ∧ pop s.w = rank mode ∧
  support P s.p s.u = support P s.q s.w ∧
  support C s.p s.u = support C s.q s.w
instance (P C : List (List Nat)) (classes mode : Nat) (s : Step) : Decidable (good P C classes mode s) := by
  unfold good
  infer_instance

def consistent (P C : List (List Nat)) (classes mode : Nat) (M : Nat → Nat) : Prop :=
  ∀ s : Step, good P C classes mode s → value mode (M s.p) s.u = value mode (M s.q) s.w
abbrev Dom := Nat → List Nat
def initial (classes p m : Nat) : Dom := fun i => if i = p then [m] else masks classes
def contains (D : Dom) (M : Nat → Nat) : Prop := ∀ i, M i ∈ D i
def forceOK (D : Dom) (mode : Nat) (s : Step) : Prop := (D s.p).all (fun m => value mode m s.u == s.v) = true
instance (D : Dom) (mode : Nat) (s : Step) : Decidable (forceOK D mode s) := by
  unfold forceOK
  infer_instance

def step (P C : List (List Nat)) (classes mode : Nat) (D : Dom) (s : Step) : Dom :=
  if good P C classes mode s ∧ forceOK D mode s then
    fun i => if i = s.q then (D i).filter (fun m => value mode m s.w == s.v) else D i
  else D

theorem step_sound (P C : List (List Nat)) (classes mode : Nat) (D : Dom) (s : Step) (M : Nat → Nat)
    (hc : consistent P C classes mode M) (hD : contains D M) : contains (step P C classes mode D s) M := by
  unfold step
  split
  next h =>
    intro i
    change M i ∈ (if i = s.q then (D i).filter (fun m => value mode m s.w == s.v) else D i)
    split
    next hi =>
      subst i
      apply List.mem_filter.mpr
      constructor
      · exact hD s.q
      · have hv := (List.all_eq_true.mp h.2) (M s.p) (hD s.p)
        have hv' : value mode (M s.p) s.u = s.v := by simpa using hv
        rw [← hc s h.1, hv']
        simp
    next hi => exact hD i
  next h => exact hD

def run (P C : List (List Nat)) (classes mode : Nat) (D : Dom) (ss : List Step) : Dom :=
  match ss with
  | [] => D
  | s::rest => run P C classes mode (step P C classes mode D s) rest

theorem run_sound (P C : List (List Nat)) (classes mode : Nat) (ss : List Step) (D : Dom) (M : Nat → Nat)
    (hc : consistent P C classes mode M) (hD : contains D M) : contains (run P C classes mode D ss) M := by
  induction ss generalizing D with
  | nil => exact hD
  | cons s rest ih => exact ih (step P C classes mode D s) (step_sound P C classes mode D s M hc hD)

theorem impossible (P C : List (List Nat)) (classes mode p m q : Nat) (ss : List Step)
    (hbad : run P C classes mode (initial classes p m) ss q = [])
    (M : Nat → Nat) (hM : ∀ i, M i ∈ masks classes) (h0 : M p = m)
    (hc : consistent P C classes mode M) : False := by
  have hD : contains (initial classes p m) M := by
    intro i
    unfold initial
    split
    next h => subst i; simp [h0]
    next h => exact hM i
  have h := run_sound P C classes mode ss (initial classes p m) M hc hD q
  rw [hbad] at h
  exact List.not_mem_nil h

def validPacking (classes b n : Nat) (P : List Nat) : Bool :=
  P.length == classes && (P.take 3).all (fun x => pop x == b) &&
  (P.drop 3).all (fun x => pop x == 1) &&
  P.all (fun x => x < 2^n) && P.sum == 2^n-1 && P.foldl (fun x y => x ||| y) 0 == 2^n-1

def validColors (classes : Nat) (C : List Nat) : Bool :=
  C.length == classes && (C.take 3).all (fun x => x == 1 || x == 2 || x == 4) &&
  (C.take 3).sum == 7 && (C.drop 3).all (fun x => x == 0)

-- P and S reused from TripleMarks78 P0/S0. New C is a padding-label coloring.
def P0 : List (List Nat) := [[518,112,1408,1,8],[1030,112,896,1,8],[518,1160,352,1,16],[518,1288,224,1,16],[7,1072,448,8,512],[7,560,448,8,1024],[193,262,560,8,1024],[321,134,560,8,1024],[385,70,560,8,1024],[7,56,1408,64,512],[7,56,1600,128,256],[521,1030,112,128,256],[7,56,448,512,1024]]
def C0 : List (List Nat) := [[2,1,4,0,0],[2,1,4,0,0],[2,4,1,0,0],[2,4,1,0,0],[2,1,4,0,0],[2,1,4,0,0],[4,2,1,0,0],[4,2,1,0,0],[4,2,1,0,0],[2,1,4,0,0],[1,2,4,0,0],[4,2,1,0,0],[2,1,4,0,0]]
def S0 : List Step := [
  ⟨12,3,9,3,true⟩,⟨12,3,10,3,true⟩,⟨12,5,4,5,false⟩,⟨12,5,5,5,false⟩,
  ⟨12,5,6,3,false⟩,⟨12,5,7,3,false⟩,⟨12,5,8,3,false⟩,⟨12,9,0,9,true⟩,
  ⟨12,9,2,9,true⟩,⟨12,9,3,9,true⟩,⟨12,9,4,17,true⟩,⟨12,9,9,17,true⟩,
  ⟨12,17,1,9,false⟩,⟨12,17,5,17,false⟩,⟨12,10,5,10,true⟩,⟨12,10,6,12,true⟩,
  ⟨12,10,7,12,true⟩,⟨12,10,8,12,true⟩,⟨9,10,1,18,false⟩,⟨10,24,11,24,false⟩,
  ⟨4,12,5,12,false⟩,⟨5,6,1,6,false⟩,⟨6,18,11,18,false⟩,⟨7,18,11,10,false⟩,
  ⟨8,17,0,12,false⟩,⟨0,5,1,5,false⟩,⟨2,20,11,20,false⟩,⟨3,20,11,12,false⟩,
  ⟨1,3,11,6,false⟩]

theorem valid0 : P0.all (validPacking 5 3 11) = true ∧ C0.all (validColors 5) = true ∧ P0.length = C0.length ∧
    (S0.all (fun s => decide (good P0 C0 5 0 s))) = true := by decide

theorem no0 (M : Nat → Nat) (hM : ∀ i, M i ∈ masks 5) (h0 : M 12 = 11)
    (hc : consistent P0 C0 5 0 M) : False :=
  impossible P0 C0 5 0 12 11 11 S0 (by decide) M hM h0 hc

-- P and S reused from Modular78. The transversal induces a padding color.
def colorsFrom (P : List (List Nat)) (T : List Nat) : List (List Nat) :=
  P.map (fun row => row.map (fun B => (T.zipIdx.filter (fun z => B.testBit z.1) |>.map (fun z => 2^z.2)).sum))
def P1 : List (List Nat) := [[15,240,3840,4096,8192,16384],[15,3840,8304,128,4096,16384],[15,3840,8368,64,4096,16384],[15,3840,20528,64,128,8192],[15,3840,24624,64,128,4096],[120,3840,4103,128,8192,16384],[184,3840,4103,64,8192,16384]]
def C1 := colorsFrom P1 [0,4,8]
def S1 : List Step := [
  ⟨0,5,1,3,false⟩,⟨0,5,2,3,false⟩,⟨0,5,3,3,false⟩,⟨0,5,4,3,false⟩,
  ⟨0,9,1,17,false⟩,⟨0,9,2,17,false⟩,⟨0,9,4,33,false⟩,⟨0,12,1,18,false⟩,
  ⟨0,12,2,18,false⟩,⟨0,12,4,34,false⟩,⟨0,17,3,33,false⟩,⟨0,18,1,12,false⟩,
  ⟨0,18,2,12,false⟩,⟨0,20,3,34,true⟩,⟨0,20,5,18,true⟩,⟨0,20,6,18,true⟩,
  ⟨0,33,1,33,false⟩,⟨0,33,2,33,false⟩,⟨0,36,1,34,true⟩,⟨0,36,2,34,true⟩,
  ⟨0,36,5,34,true⟩,⟨0,36,6,34,true⟩,⟨1,9,4,17,false⟩,⟨5,10,1,10,false⟩,
  ⟨5,10,3,18,false⟩,⟨5,10,4,18,false⟩,⟨1,24,4,48,false⟩,⟨2,9,4,9,false⟩,
  ⟨6,10,2,10,false⟩,⟨6,10,3,10,false⟩,⟨6,10,4,10,false⟩,⟨2,24,4,40,false⟩,
  ⟨3,24,4,24,false⟩]

theorem valid1 : P1.all (validPacking 6 4 15) = true ∧ C1.all (validColors 6) = true ∧ P1.length = C1.length ∧
    (S1.all (fun s => decide (good P1 C1 6 1 s))) = true := by decide

theorem no1 (M : Nat → Nat) (hM : ∀ i, M i ∈ masks 6) (h0 : M 0 = 11)
    (hc : consistent P1 C1 6 1 M) : False :=
  impossible P1 C1 6 1 0 11 4 S1 (by decide) M hM h0 hc

def P2 : List (List Nat) := [[15,240,3840,4096,8192,16384],[15,240,13056,1024,2048,16384],[15,240,25344,1024,2048,4096],[240,1800,4103,2048,8192,16384],[240,2824,4103,1024,8192,16384],[240,4110,18176,1,2048,8192],[240,4110,19200,1,1024,8192]]
def C2 := colorsFrom P2 [1,4,8]
def S2 : List Step := [
  ⟨0,3,1,3,false⟩,⟨0,3,2,3,false⟩,⟨0,9,2,33,false⟩,⟨0,9,5,10,false⟩,
  ⟨0,9,6,10,false⟩,⟨0,10,2,34,false⟩,⟨0,18,3,17,false⟩,⟨0,18,4,17,false⟩,
  ⟨0,18,5,33,false⟩,⟨0,18,6,33,false⟩,⟨0,33,1,33,false⟩,⟨0,34,1,34,true⟩,
  ⟨0,34,3,33,true⟩,⟨0,34,4,33,true⟩,⟨0,36,5,20,true⟩,⟨0,36,6,20,true⟩,
  ⟨1,9,2,9,false⟩,⟨1,17,2,17,false⟩,⟨1,24,2,24,false⟩,⟨3,24,5,48,false⟩,
  ⟨4,24,6,48,false⟩,⟨5,36,2,12,false⟩,⟨2,20,6,36,true⟩]

theorem valid2 : P2.all (validPacking 6 4 15) = true ∧ C2.all (validColors 6) = true ∧ P2.length = C2.length ∧
    (S2.all (fun s => decide (good P2 C2 6 1 s))) = true := by decide

theorem no2 (M : Nat → Nat) (hM : ∀ i, M i ∈ masks 6) (h0 : M 0 = 25)
    (hc : consistent P2 C2 6 1 M) : False :=
  impossible P2 C2 6 1 0 25 6 S2 (by decide) M hM h0 hc

def P3 : List (List Nat) := [[15,240,3840,4096,8192,16384],[15,3840,16496,128,4096,8192],[15,3840,20528,64,128,8192],[15,3840,24624,64,128,4096],[78,3840,8368,1,4096,16384],[142,3840,4208,1,8192,16384],[3840,4208,16398,1,128,8192],[3840,4272,16398,1,64,8192],[3840,4320,8206,1,16,16384],[3840,8304,16398,1,128,4096]]
def C3 := colorsFrom P3 [1,5,8]
def S3 : List Step := [
  ⟨0,11,5,13,true⟩,⟨0,13,1,19,true⟩,⟨0,13,3,35,true⟩,⟨0,14,6,19,true⟩,
  ⟨0,14,7,19,true⟩,⟨0,14,8,19,true⟩,⟨0,19,4,13,true⟩,⟨0,21,1,35,false⟩,
  ⟨0,21,2,35,false⟩,⟨0,21,8,13,false⟩,⟨0,22,9,19,false⟩,⟨0,25,1,49,true⟩,
  ⟨0,26,6,50,true⟩,⟨0,26,7,50,true⟩,⟨0,26,9,50,true⟩,⟨1,21,2,13,true⟩,
  ⟨1,21,6,14,true⟩,⟨1,25,3,49,true⟩,⟨6,35,5,22,false⟩,⟨6,35,9,35,false⟩,
  ⟨6,41,5,26,false⟩,⟨6,41,7,41,false⟩,⟨6,26,8,26,true⟩,⟨9,49,1,26,true⟩,
  ⟨9,49,3,50,true⟩,⟨1,41,2,49,true⟩,⟨1,41,5,25,true⟩,⟨2,21,7,14,true⟩,
  ⟨2,25,3,25,true⟩,⟨8,22,4,21,true⟩,⟨8,22,5,21,true⟩,⟨7,35,4,22,false⟩,
  ⟨5,14,6,11,true⟩,⟨5,28,9,42,true⟩,⟨9,41,4,26,true⟩,⟨4,28,7,42,true⟩,
  ⟨4,11,2,11,true⟩,⟨4,11,3,11,true⟩,⟨3,22,4,38,true⟩]

theorem valid3 : P3.all (validPacking 6 4 15) = true ∧ C3.all (validColors 6) = true ∧ P3.length = C3.length ∧
    (S3.all (fun s => decide (good P3 C3 6 2 s))) = true := by decide

theorem no3 (M : Nat → Nat) (hM : ∀ i, M i ∈ masks 6) (h0 : M 0 = 11)
    (hc : consistent P3 C3 6 2 M) : False :=
  impossible P3 C3 6 2 0 11 4 S3 (by decide) M hM h0 hc

#print axioms valid0
#print axioms no0
#print axioms valid1
#print axioms no1
#print axioms valid2
#print axioms no2
#print axioms valid3
#print axioms no3
end BinaryShortFree78
