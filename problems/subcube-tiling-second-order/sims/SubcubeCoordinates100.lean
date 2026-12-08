import Std

namespace SubcubeCoordinates100

-- Literal full-coordinate cubes, over arbitrary finite alphabet.
abbrev Vertex (q d : Nat) := Fin d → Fin q
abbrev Face (q d : Nat) := Fin d → Option (Fin q)

def Mem {q d : Nat} (v : Vertex q d) (F : Face q d) : Prop :=
  ∀ i, F i = none ∨ F i = some (v i)

def Mask {q d : Nat} (F : Face q d) : Fin d → Bool :=
  fun i => (F i).isNone

def Through {q d : Nat} (v : Vertex q d) (b : Fin d → Bool) : Face q d :=
  fun i => if b i then none else some (v i)

theorem through_mem {q d : Nat} (v : Vertex q d) (b : Fin d → Bool) :
    Mem v (Through v b) := by
  intro i
  unfold Through
  split <;> simp

theorem through_mask {q d : Nat} (v : Vertex q d) (b : Fin d → Bool) :
    Mask (Through v b) = b := by
  funext i
  unfold Mask Through
  cases b i <;> simp

theorem face_recover {q d : Nat} (v : Vertex q d) (F : Face q d)
    (h : Mem v F) : Through v (Mask F) = F := by
  funext i
  have hi := h i
  unfold Through Mask
  rcases hi with hi | hi <;> simp [hi]

-- The masks are exactly the coordinate-choice data of faces incident
-- to a prescribed vertex.  Thus their counts by dimension are binomial.
theorem mask_bijection {q d : Nat} (v : Vertex q d) :
    ∀ b : Fin d → Bool, ∃ F : Face q d,
      (Mem v F ∧ Mask F = b) ∧ ∀ G : Face q d, (Mem v G ∧ Mask G = b) → G = F := by
  intro b
  refine ⟨Through v b, ⟨through_mem v b, through_mask v b⟩, ?_⟩
  intro F h
  rw [← h.2]
  exact (face_recover v F h.1).symm

-- Intersect two compatible cubes by taking the fixed coordinate if
-- either face fixes it.  A common point certifies compatibility.
def Inter {q d : Nat} (F G : Face q d) : Face q d :=
  fun i => match F i with | none => G i | some a => some a

theorem inter_mask {q d : Nat} (F G : Face q d) :
    Mask (Inter F G) = fun i => Mask F i && Mask G i := by
  funext i
  unfold Mask Inter
  cases F i <;> simp

theorem inter_mem {q d : Nat} (F G : Face q d) (u : Vertex q d)
    (hf : Mem u F) (hg : Mem u G) (v : Vertex q d) :
    Mem v (Inter F G) ↔ Mem v F ∧ Mem v G := by
  constructor
  · intro h
    constructor
    · intro i
      have hi := h i
      unfold Inter at hi
      cases e : F i with
      | none => simp
      | some a => simpa [e] using hi
    · intro i
      have hi := h i
      have hfi := hf i
      have hgi := hg i
      unfold Inter at hi
      cases e : F i with
      | none => simpa [e] using hi
      | some a =>
        cases eg : G i with
        | none => simp
        | some b =>
          simp [e] at hi hfi
          simp [eg] at hgi
          simp
          exact hgi.trans (hfi.symm.trans hi)
  · intro h i
    unfold Inter
    have hfi := h.1 i
    have hgi := h.2 i
    cases e : F i with
    | none => simpa [e] using hgi
    | some a => simpa [e] using hfi

-- Factorization of finite weighted products over identical slices.
def WSum {A : Type} (w : A → Rat) : List A → Rat
  | [] => 0
  | a::as => w a + WSum w as

def WProd {A : Type} (w : A → Rat) : List A → Rat
  | [] => 1
  | a::as => w a * WProd w as

def tuples {A : Type} (xs : List A) : Nat → List (List A)
  | 0 => [[]]
  | n+1 => xs.flatMap (fun a => (tuples xs n).map (List.cons a))

theorem wsum_append {A : Type} (w : A → Rat) (xs ys : List A) :
    WSum w (xs++ys) = WSum w xs + WSum w ys := by
  induction xs with
  | nil => simp [WSum]; grind
  | cons a as ih => simp [WSum, ih]; grind

theorem wsum_map {A B : Type} (w : B → Rat) (f : A → B) (xs : List A) :
    WSum w (xs.map f) = WSum (fun a => w (f a)) xs := by
  induction xs with
  | nil => rfl
  | cons a as ih => simp [WSum, ih]

theorem wsum_flatMap {A B : Type} (w : B → Rat) (f : A → List B) (xs : List A) :
    WSum w (xs.flatMap f) = WSum (fun a => WSum w (f a)) xs := by
  induction xs with
  | nil => rfl
  | cons a as ih => simp [WSum, wsum_append, ih]

theorem wsum_scale {A : Type} (w : A → Rat) (c : Rat) (xs : List A) :
    WSum (fun a => w a*c) xs = WSum w xs*c := by
  induction xs with
  | nil => simp [WSum]
  | cons a as ih => simp [WSum, ih]; grind

theorem wsum_scale_left {A : Type} (w : A → Rat) (c : Rat) (xs : List A) :
    WSum (fun a => c*w a) xs = c*WSum w xs := by
  induction xs with
  | nil => simp [WSum]
  | cons a as ih => simp [WSum, ih]; grind

-- This is the actual q-fold partition-function product over slice
-- tilings once the crossing family is fixed; restricting xs to an
-- event gives its q-fold all-slice probability numerator as well.
theorem tuple_partition_function {A : Type} (w : A → Rat) (xs : List A)
    (q : Nat) : WSum (WProd w) (tuples xs q) = (WSum w xs)^q := by
  induction q with
  | zero => simp [tuples, WSum, WProd]; grind
  | succ n ih =>
    rw [tuples, wsum_flatMap]
    have he : (fun a => WSum (WProd w) ((tuples xs n).map (List.cons a))) =
        (fun a => w a*WSum (WProd w) (tuples xs n)) := by
      funext a
      rw [wsum_map]
      change WSum (fun l => w a * WProd w l) (tuples xs n) = _
      exact wsum_scale_left (WProd w) (w a) (tuples xs n)
    rw [he, wsum_scale, ih, Rat.pow_succ]
    grind

end SubcubeCoordinates100
#print axioms SubcubeCoordinates100.mask_bijection
#print axioms SubcubeCoordinates100.inter_mask
#print axioms SubcubeCoordinates100.inter_mem
#print axioms SubcubeCoordinates100.tuple_partition_function
