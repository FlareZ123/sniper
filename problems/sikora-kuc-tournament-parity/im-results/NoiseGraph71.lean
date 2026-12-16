import Std

namespace NoiseGraph71

abbrev Edge := Nat × Nat

def incident (v : Nat) (e : Edge) : Bool := (v == e.1) ^^ (v == e.2)

def parity (v : Nat) : List Edge → Bool
  | [] => false
  | e :: es => incident v e ^^ parity v es

def walk (a : Nat) (xs : List Nat) : List Edge :=
  match xs with
  | [] => []
  | b :: bs => (a,b) :: walk b bs

def finish (a : Nat) (xs : List Nat) : Nat :=
  match xs with
  | [] => a
  | b :: bs => finish b bs

theorem parity_append (v : Nat) (es fs : List Edge) :
    parity v (es ++ fs) = (parity v es ^^ parity v fs) := by
  induction es with
  | nil => simp [parity]
  | cons e es ih =>
    simp only [List.cons_append, parity, ih]
    cases incident v e <;> cases parity v es <;> cases parity v fs <;> decide

theorem path_toggle (v a : Nat) (xs : List Nat) :
    parity v (walk a xs) = ((v == a) ^^ (v == finish a xs)) := by
  induction xs generalizing a with
  | nil => simp [walk, finish, parity]
  | cons b bs ih =>
    simp only [walk, finish, parity, incident, ih]
    cases (v == a) <;> cases (v == b) <;> cases (v == finish b bs) <;> decide

-- A list of chosen paths from a fixed hub. Internal vertices cancel;
-- every requested vertex gets its endpoint toggle, and the hub gets
-- the parity of the number of paths.
def endpointParity (v : Nat) : List Nat → Bool
  | [] => false
  | a :: as => (v == a) ^^ endpointParity v as

def oddLength : List α → Bool
  | [] => false
  | _ :: xs => !(oddLength xs)

theorem hub_paths (v hub : Nat) (paths : List (List Nat)) :
    parity v (paths.flatMap (walk hub)) =
      (endpointParity v (paths.map (finish hub)) ^^
        ((v == hub) && oddLength paths)) := by
  induction paths with
  | nil => simp [parity, endpointParity, oddLength]
  | cons p ps ih =>
    simp only [List.flatMap_cons, parity_append, path_toggle, ih,
      List.map_cons, endpointParity, oddLength]
    cases (v == hub) <;> cases (v == finish hub p) <;>
      cases endpointParity v (List.map (finish hub) ps) <;>
      cases oddLength ps <;> decide

theorem even_hub_paths (v hub : Nat) (paths : List (List Nat))
    (h : oddLength paths = false) :
    parity v (paths.flatMap (walk hub)) =
      endpointParity v (paths.map (finish hub)) := by
  rw [hub_paths, h]
  simp

-- A bit-mask translation toggles the incidence parity by a fixed
-- edge word; this identity is the algebra used for equal-size fibres.
def selected : List (Edge × Bool) → List Edge
  | [] => []
  | (e,b) :: es => if b then e :: selected es else selected es

def translate : List (Edge × Bool × Bool) → List (Edge × Bool) :=
  List.map (fun x => (x.1, x.2.1 ^^ x.2.2))

def firstMask : List (Edge × Bool × Bool) → List (Edge × Bool) :=
  List.map (fun x => (x.1, x.2.1))

def secondMask : List (Edge × Bool × Bool) → List (Edge × Bool) :=
  List.map (fun x => (x.1, x.2.2))

theorem translation_parity (v : Nat) (es : List (Edge × Bool × Bool)) :
    parity v (selected (translate es)) =
      (parity v (selected (firstMask es)) ^^ parity v (selected (secondMask es))) := by
  induction es with
  | nil => simp [translate, firstMask, secondMask, selected, parity]
  | cons e es ih =>
    rcases e with ⟨e,b,c⟩
    cases b <;> cases c <;>
      simp only [translate, firstMask, secondMask, List.map_cons, selected,
        Bool.xor_false, Bool.xor_true,
        Bool.not_true, Bool.not_false, Bool.false_eq_true, ite_false, ite_true, parity] at ih ⊢ <;>
      try rw [ih] <;>
      try cases incident v e <;>
      try cases parity v (selected (List.map (fun x => (x.1, x.2.1)) es)) <;>
      try cases parity v (selected (List.map (fun x => (x.1, x.2.2)) es)) <;> decide

#print axioms parity_append
#print axioms path_toggle
#print axioms hub_paths
#print axioms even_hub_paths
#print axioms translation_parity
end NoiseGraph71
