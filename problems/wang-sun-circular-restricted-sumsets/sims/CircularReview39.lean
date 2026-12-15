import Std

namespace CircularReview39

def A : List (Fin 7) := [0,1]
def B : List (Fin 7) := [0,1,3,4]
def C : List (Fin 7) := [3,4,6]
def D : List (Fin 7) := [0,1,3,4,6]

def inA (x : Fin 7) : Prop := x ∈ A
def inB (x : Fin 7) : Prop := x ∈ B
def inC (x : Fin 7) : Prop := x ∈ C
def inD (x : Fin 7) : Prop := x ∈ D
instance (x : Fin 7) : Decidable (inA x) := by unfold inA; infer_instance
instance (x : Fin 7) : Decidable (inB x) := by unfold inB; infer_instance
instance (x : Fin 7) : Decidable (inC x) := by unfold inC; infer_instance
instance (x : Fin 7) : Decidable (inD x) := by unfold inD; infer_instance

-- Literal cyclic adjacency, finite group addition (not a precomputed image).
def attains (s : Fin 7) : Prop :=
  ∃ a b c d : Fin 7, inA a ∧ inB b ∧ inC c ∧ inD d ∧
  a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ d ≠ a ∧ a+b+c+d=s
instance (s : Fin 7) : Decidable (attains s) := by
  unfold attains
  infer_instance

def image : List (Fin 7) := (List.finRange 7).filter (fun s => decide (attains s))

theorem inputSets : A.Nodup ∧ B.Nodup ∧ C.Nodup ∧ D.Nodup ∧
    A.length = 2 ∧ B.length = 4 ∧ C.length = 3 ∧ D.length = 5 := by decide

theorem imageExact : image = [0,1,3,4,5,6] := by decide

theorem noTwo : ¬ attains (2 : Fin 7) := by decide

theorem allOthers : ∀ s : Fin 7, s ≠ 2 → attains s := by decide

theorem failsSource :
    1 < A.length ∧ 1 < B.length ∧ 1 < C.length ∧ 1 < D.length ∧
    image.Nodup ∧
    image.length < min 7 (A.length+B.length+C.length+D.length-2*4+1) := by decide

#print axioms inputSets
#print axioms imageExact
#print axioms noTwo
#print axioms allOthers
#print axioms failsSource

end CircularReview39
