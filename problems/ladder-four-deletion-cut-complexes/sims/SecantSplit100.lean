import Std

namespace SecantSplit
abbrev Set (A : Type) := A → Prop
abbrev Faces (A : Type) := Set A → Prop

def empty {A : Type} : Set A := fun _ => False
def singleton {A : Type} (a : A) : Set A := fun x => x = a
def union {A : Type} (s t : Set A) : Set A := fun x => s x ∨ t x
def join {A B : Type} (s : Set A) (t : Set B) : Set (A ⊕ B) := Sum.elim s t

def left {A B : Type} (s : Set (A ⊕ B)) : Set A := fun a => s (.inl a)
def right {A B : Type} (s : Set (A ⊕ B)) : Set B := fun b => s (.inr b)

-- A face of the disjoint union lies entirely in one summand.
def sumFaces {A B : Type} (F : Faces A) (G : Faces B) : Faces (A ⊕ B) :=
  fun s => (∃ f, F f ∧ s = join f empty) ∨ (∃ g, G g ∧ s = join empty g)

-- Exactly q faces, including the empty face when needed.
inductive Secant {A : Type} (F : Faces A) : Nat → Set A → Prop where
  | zero : Secant F 0 empty
  | step {n s f} : Secant F n s → F f → Secant F (n + 1) (union s f)

@[simp] theorem union_empty {A : Type} (s : Set A) : union s empty = s := by
  funext x; apply propext; simp [union, empty]
@[simp] theorem empty_union {A : Type} (s : Set A) : union empty s = s := by
  funext x; apply propext; simp [union, empty]
@[simp] theorem join_empty {A B : Type} : join (empty : Set A) (empty : Set B) = empty := by
  funext x; cases x <;> rfl
@[simp] theorem join_union {A B : Type} (s f : Set A) (t g : Set B) :
    union (join s t) (join f g) = join (union s f) (union t g) := by
  funext x; cases x <;> rfl
@[simp] theorem left_join {A B : Type} (s : Set A) (t : Set B) : left (join s t) = s := rfl
@[simp] theorem right_join {A B : Type} (s : Set A) (t : Set B) : right (join s t) = t := rfl
@[simp] theorem join_restrict {A B : Type} (s : Set (A ⊕ B)) : join (left s) (right s) = s := by
  funext x; cases x <;> rfl

-- The q-face partition of a disjoint union allocates its budget to the summands.
theorem splitForward {A B : Type} {F : Faces A} {G : Faces B} {q : Nat} {s : Set (A ⊕ B)}
    (h : Secant (sumFaces F G) q s) :
    ∃ i j, i + j = q ∧ Secant F i (left s) ∧ Secant G j (right s) := by
  induction h with
  | zero =>
    exact ⟨0, 0, rfl, .zero, .zero⟩
  | @step n s f hs hf ih =>
    obtain ⟨i, j, hij, hi, hj⟩ := ih
    rcases hf with ⟨u, hu, rfl⟩ | ⟨v, hv, rfl⟩
    · refine ⟨i+1, j, by omega, ?_, ?_⟩
      · exact Secant.step hi hu
      · have he : right (union s (join u empty)) = right s := by
          funext x; apply propext; simp [right, union, join, empty]
        simpa [he] using hj
    · refine ⟨i, j+1, by omega, ?_, ?_⟩
      · have he : left (union s (join empty v)) = left s := by
          funext x; apply propext; simp [left, union, join, empty]
        simpa [he] using hi
      · exact Secant.step hj hv

theorem splitBackward {A B : Type} {F : Faces A} {G : Faces B} {i j : Nat}
    {s : Set A} {t : Set B} (hs : Secant F i s) (ht : Secant G j t) :
    Secant (sumFaces F G) (i+j) (join s t) := by
  induction ht with
  | zero =>
    induction hs with
    | zero => simpa using (Secant.zero (F := sumFaces F G))
    | @step n s f hs hf ih =>
      have h := Secant.step ih (Or.inl ⟨f, hf, rfl⟩ : sumFaces F G (join f empty))
      simpa using h
  | @step n t g ht hg ih =>
    have h := Secant.step ih (Or.inr ⟨g, hg, rfl⟩ : sumFaces F G (join empty g))
    simpa [Nat.add_assoc] using h

theorem secant_split {A B : Type} {F : Faces A} {G : Faces B} (q : Nat) (s : Set (A ⊕ B)) :
    Secant (sumFaces F G) q s ↔
    ∃ i j, i+j=q ∧ Secant F i (left s) ∧ Secant G j (right s) := by
  constructor
  · exact splitForward
  · rintro ⟨i,j,h,hi,hj⟩
    rw [← h, ← join_restrict s]
    exact splitBackward hi hj

theorem secant_mono {A : Type} {F : Faces A} (h0 : F empty) {i j : Nat} {s : Set A}
    (hij : i ≤ j) (h : Secant F i s) : Secant F j s := by
  induction j with
  | zero =>
    have he : i = 0 := by omega
    subst i
    exact h
  | succ j ih =>
    by_cases h1 : i ≤ j
    · simpa using Secant.step (ih h1) h0
    · have : i = j+1 := by omega
      rwa [← this]

-- The j-th join piece in a fixed budget q, with the right budget expressed as q-j.
def Piece {A B : Type} (F : Faces A) (G : Faces B) (q j : Nat) (s : Set (A ⊕ B)) : Prop :=
  Secant F j (left s) ∧ Secant G (q-j) (right s)

theorem union_pieces {A B : Type} {F : Faces A} {G : Faces B} (q : Nat) (s : Set (A ⊕ B)) :
    Secant (sumFaces F G) q s ↔ ∃ j, j ≤ q ∧ Piece F G q j s := by
  rw [secant_split]
  constructor
  · rintro ⟨i,j,h,hi,hj⟩
    have he : q-i=j := by omega
    exact ⟨i, by omega, hi, he.symm ▸ hj⟩
  · rintro ⟨j,hj,h1,h2⟩
    exact ⟨j,q-j,by omega,h1,h2⟩

-- The new join intersects the union of all earlier joins in precisely one smaller join.
theorem intersection_previous {A B : Type} {F : Faces A} {G : Faces B}
    (hF : F empty) (hG : G empty) {q j : Nat} (hj : 0 < j) (hjq : j ≤ q) (s : Set (A ⊕ B)) :
    ((∃ i, i < j ∧ Piece F G q i s) ∧ Piece F G q j s) ↔
    Secant F (j-1) (left s) ∧ Secant G (q-j) (right s) := by
  constructor
  · rintro ⟨⟨i,hi,hFi,hGi⟩,hFj,hGj⟩
    exact ⟨secant_mono hF (by omega) hFi,hGj⟩
  · rintro ⟨hFprev,hGj⟩
    refine ⟨⟨j-1,by omega,hFprev,secant_mono hG (by omega) hGj⟩,?_,hGj⟩
    exact secant_mono hF (by omega) hFprev

-- These are the two cone extensions used in the homotopy pushout argument.
theorem cone_extension {A : Type} {F : Faces A} {q : Nat} {s : Set A} {a : A}
    (h : Secant F q s) (ha : F (singleton a)) : Secant F (q+1) (union s (singleton a)) :=
  Secant.step h ha

-- The actual intersection cones lie inside the respective larger complexes.
theorem cone_into_new_piece {A B : Type} {F : Faces A} {G : Faces B}
    {q j : Nat} (hj : 0 < j) {s : Set (A ⊕ B)} {a : A}
    (ha : F (singleton a))
    (h : Secant F (j-1) (left s) ∧ Secant G (q-j) (right s)) :
    Piece F G q j (union s (singleton (.inl a))) := by
  have he : right (union s (singleton (.inl a))) = right s := by
    funext x; apply propext; simp [right,union,singleton]
  have he2 : left (union s (singleton (.inl a))) = union (left s) (singleton a) := by
    funext x; apply propext; simp [left,union,singleton]
  have hj' : j-1+1=j := by omega
  unfold Piece
  rw [he,he2]
  refine ⟨?_,h.2⟩
  exact hj' ▸ Secant.step h.1 ha

theorem cone_into_previous_piece {A B : Type} {F : Faces A} {G : Faces B}
    {q j : Nat} (hj : 0 < j) (hjq : j ≤ q) {s : Set (A ⊕ B)} {b : B}
    (hb : G (singleton b))
    (h : Secant F (j-1) (left s) ∧ Secant G (q-j) (right s)) :
    Piece F G q (j-1) (union s (singleton (.inr b))) := by
  have he : left (union s (singleton (.inr b))) = left s := by
    funext x; apply propext; simp [left,union,singleton]
  have he2 : right (union s (singleton (.inr b))) = union (right s) (singleton b) := by
    funext x; apply propext; simp [right,union,singleton]
  have hq : q-(j-1)=q-j+1 := by omega
  unfold Piece
  rw [he,he2,hq]
  exact ⟨h.1,Secant.step h.2 hb⟩

-- Check that the formal budget/partition model equals the literal union-of-faces model.
def listUnion {A : Type} (l : List (Set A)) : Set A := fun x => ∃ f ∈ l, f x

theorem secant_iff_list {A : Type} {F : Faces A} (q : Nat) (s : Set A) :
    Secant F q s ↔ ∃ l : List (Set A), l.length = q ∧ (∀ f ∈ l, F f) ∧ s = listUnion l := by
  constructor
  · intro h
    induction h with
    | zero =>
      refine ⟨[],rfl,?_,?_⟩
      · simp
      · funext x; apply propext; simp [listUnion,empty]
    | @step n s f hs hf ih =>
      obtain ⟨l,hl,hfaces,he⟩ := ih
      refine ⟨f::l,by simp [hl],?_,?_⟩
      · intro t ht; simp only [List.mem_cons] at ht; rcases ht with rfl | ht
        · exact hf
        · exact hfaces _ ht
      · rw [he]; funext x; apply propext; simp [listUnion,union,or_comm]
  · rintro ⟨l,hl,hfaces,rfl⟩
    subst q
    induction l with
    | nil =>
      have h : listUnion ([] : List (Set A)) = empty := by
        funext x; apply propext; simp [listUnion,empty]
      rw [h]; exact Secant.zero
    | cons f l ih =>
      have hf : F f := hfaces f (by simp)
      have ht : ∀ t ∈ l, F t := by intro t ht; exact hfaces t (by simp [ht])
      have he : listUnion (f::l) = union (listUnion l) f := by
        funext x; apply propext; simp [listUnion,union,or_comm]
      rw [he]; exact Secant.step (ih ht) hf

#print axioms secant_split
#print axioms union_pieces
#print axioms intersection_previous
#print axioms cone_extension
#print axioms secant_iff_list
#print axioms cone_into_new_piece
#print axioms cone_into_previous_piece
end SecantSplit
