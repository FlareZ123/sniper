import Std

namespace SunCircular84

/- The representation of the additive cyclic group Z/pZ is Fin p. A list
   of duplicate-free lists represents the individual finite subsets, NOT
   a common set or a family of equally sized sets. -/

def Picks {p : Nat} : List (List (Fin p)) → List (Fin p) → Prop
  | [], [] => True
  | A :: As, a :: as => a ∈ A ∧ Picks As as
  | _, _ => False

def choices {p : Nat} : List (List (Fin p)) → List (List (Fin p))
  | [] => [[]]
  | A :: As => A.flatMap (fun a => (choices As).map (fun as => a :: as))

theorem mem_choices_iff {p : Nat} (As : List (List (Fin p))) (xs : List (Fin p)) :
    xs ∈ choices As ↔ Picks As xs := by
  induction As generalizing xs with
  | nil => cases xs <;> simp [choices, Picks]
  | cons A As ih =>
    cases xs with
    | nil => simp [choices, Picks, List.mem_flatMap, List.mem_map]
    | cons x xs =>
      simp only [choices, List.mem_flatMap, List.mem_map, Picks]
      constructor
      · rintro ⟨a, ha, ys, hy, eq⟩
        obtain ⟨rfl, rfl⟩ := List.cons.inj eq
        exact ⟨ha, (ih _).mp hy⟩
      · rintro ⟨hx, hxs⟩
        exact ⟨x, hx, xs, (ih _).mpr hxs, rfl⟩

def PathOK {p : Nat} : List (Fin p) → Prop
  | a :: b :: xs => a ≠ b ∧ PathOK (b :: xs)
  | _ => True

def pathOK {p : Nat} : List (Fin p) → Bool
  | a :: b :: xs => (a != b) && pathOK (b :: xs)
  | _ => true

theorem pathOK_iff {p : Nat} (xs : List (Fin p)) : pathOK xs = true ↔ PathOK xs := by
  match xs with
  | [] => simp [pathOK, PathOK]
  | [a] => simp [pathOK, PathOK]
  | a :: b :: xs => simp [pathOK, PathOK, pathOK_iff (b :: xs)]

def CycleOK {p : Nat} (xs : List (Fin p)) : Prop :=
  PathOK xs ∧ xs.head? ≠ xs.getLast?

def cycleOK {p : Nat} (xs : List (Fin p)) : Bool :=
  pathOK xs && (xs.head? != xs.getLast?)

theorem cycleOK_iff {p : Nat} (xs : List (Fin p)) : cycleOK xs = true ↔ CycleOK xs := by
  simp [cycleOK, CycleOK, pathOK_iff]

def circularImage {p : Nat} [NeZero p] (As : List (List (Fin p))) : List (Fin p) :=
  (List.finRange p).filter (fun s => (choices As).any (fun xs => cycleOK xs && (xs.sum == s)))

theorem mem_circularImage_iff {p : Nat} [NeZero p] (As : List (List (Fin p))) (s : Fin p) :
    s ∈ circularImage As ↔ ∃ xs : List (Fin p), Picks As xs ∧ CycleOK xs ∧ xs.sum = s := by
  simp [circularImage, List.mem_filter, List.mem_finRange, List.any_eq_true,
    mem_choices_iff, cycleOK_iff]

theorem image_nodup {p : Nat} [NeZero p] (As : List (List (Fin p))) :
    (circularImage As).Nodup :=
  List.Nodup.sublist (List.filter_sublist ..) (List.nodup_finRange p)

theorem picks_length {p : Nat} (As : List (List (Fin p))) (xs : List (Fin p))
    (h : Picks As xs) : xs.length = As.length := by
  induction As generalizing xs with
  | nil => cases xs <;> simp_all [Picks]
  | cons A As ih =>
    cases xs with
    | nil => simp [Picks] at h
    | cons x xs =>
      simp only [Picks] at h
      simp [ih xs h.2]

def admissible {p : Nat} (As : List (List (Fin p))) : Prop :=
  1 < As.length ∧ ∀ A ∈ As, A.Nodup ∧ 1 < A.length

/- a(n)=2n+3(n mod 2)-1 for n>1. Int keeps the source bound
   meaningful when all lists have size two and n is odd. -/
def sourceRhs (p : Nat) (As : List (List (Fin p))) : Int :=
  min (p : Int) ((As.map (fun A => (A.length : Int))).sum - 2 * (As.length : Int)
    + (if As.length % 2 = 0 then 1 else -2))

def conjectureAt (p : Nat) [NeZero p] : Prop :=
  ∀ As : List (List (Fin p)), admissible As → sourceRhs p As ≤ (circularImage As).length

def witness : List (List (Fin 7)) := [[0,1],[0,1,3,4],[3,4,6],[0,1,3,4,6]]

theorem witness_admissible : admissible witness := by
  unfold admissible witness
  simp [List.nodup_cons]

theorem witness_exact : circularImage witness = [0,1,3,4,5,6] := by decide

theorem witness_rhs : sourceRhs 7 witness = 7 := by decide

theorem witness_literal (s : Fin 7) :
    (∃ xs : List (Fin 7), Picks witness xs ∧ CycleOK xs ∧ xs.sum = s) ↔ s ≠ 2 := by
  rw [← mem_circularImage_iff, witness_exact]
  revert s
  decide

theorem disproof : ¬ conjectureAt 7 := by
  intro h
  have hw := h witness witness_admissible
  rw [witness_rhs, witness_exact] at hw
  contradiction

/- Two extra copies of the binary list force a,b,a and add one to
   the sum. The following is an exact all-length statement, not a finite
   replay over selected lengths. -/
def binary : List (Fin 7) := [0,1]

theorem binary_alternating : ∀ a b c : Fin 7,
    a ∈ binary → b ∈ binary → c ∈ binary → a ≠ b → b ≠ c →
    a = c ∧ a + b = 1 := by
  intro a b c ha hb hc hab hbc
  simp [binary] at ha hb hc
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> rcases hc with rfl | rfl <;> simp_all <;> decide

theorem binary_complement : ∀ a : Fin 7, a ∈ binary →
    (if a = 0 then 1 else 0 : Fin 7) ∈ binary ∧
    a ≠ (if a = 0 then 1 else 0 : Fin 7) := by decide

theorem sum_shift : ∀ a b t : Fin 7, a + b = 1 →
    a + (b + t) = t + 1 := by decide

theorem cycle_prepend (a b : Fin 7) (xs : List (Fin 7)) (h : a ≠ b) :
    CycleOK (a :: b :: a :: xs) ↔ CycleOK (a :: xs) := by
  simp [CycleOK, PathOK, h, Ne.symm h, List.getLast?_cons_cons]

theorem grow_semantic (As : List (List (Fin 7))) (s : Fin 7) :
    (∃ ys, Picks (binary :: binary :: binary :: As) ys ∧ CycleOK ys ∧ ys.sum = s) ↔
    (∃ xs, Picks (binary :: As) xs ∧ CycleOK xs ∧ xs.sum + 1 = s) := by
  constructor
  · rintro ⟨ys, hp, hc, hs⟩
    cases ys with
    | nil => simp [Picks] at hp
    | cons a ys =>
      cases ys with
      | nil => simp [Picks] at hp
      | cons b ys =>
        cases ys with
        | nil => simp [Picks] at hp
        | cons c xs =>
          simp only [Picks] at hp
          have hab : a ≠ b := by
            have := hc.1
            simp only [PathOK] at this
            exact this.1
          have hbc : b ≠ c := by
            have := hc.1
            simp only [PathOK] at this
            exact this.2.1
          obtain ⟨rfl, habsum⟩ := binary_alternating a b c hp.1 hp.2.1 hp.2.2.1 hab hbc
          refine ⟨a :: xs, ⟨hp.1, hp.2.2.2⟩, (cycle_prepend a b xs hab).mp hc, ?_⟩
          rw [List.sum_cons, List.sum_cons, sum_shift a b _ habsum] at hs
          exact hs
  · rintro ⟨xs, hp, hc, hs⟩
    cases xs with
    | nil => simp [Picks] at hp
    | cons a xs =>
      simp only [Picks] at hp
      let b : Fin 7 := if a = 0 then 1 else 0
      obtain ⟨hb, hab⟩ := binary_complement a hp.1
      obtain ⟨_, habsum⟩ := binary_alternating a b a hp.1 hb hp.1 hab (Ne.symm hab)
      refine ⟨a :: b :: a :: xs, ⟨hp.1, hb, hp.1, hp.2⟩, (cycle_prepend a b xs hab).mpr hc, ?_⟩
      rw [List.sum_cons, List.sum_cons, sum_shift a b _ habsum]
      exact hs

def tailLists : List (List (Fin 7)) := [[0,1,3,4],[3,4,6],[0,1,3,4,6]]

def expandedTail : Nat → List (List (Fin 7))
  | 0 => tailLists
  | k+1 => binary :: binary :: expandedTail k

def expanded (k : Nat) : List (List (Fin 7)) := binary :: expandedTail k

def missing : Nat → Fin 7
  | 0 => 2
  | k+1 => missing k + 1

theorem shift_missing : ∀ m s : Fin 7,
    (∃ t : Fin 7, t ≠ m ∧ t+1=s) ↔ s ≠ m+1 := by decide

theorem expanded_literal (k : Nat) (s : Fin 7) :
    (∃ xs, Picks (expanded k) xs ∧ CycleOK xs ∧ xs.sum = s) ↔ s ≠ missing k := by
  induction k generalizing s with
  | zero => exact witness_literal s
  | succ k ih =>
    change (∃ xs, Picks (binary :: binary :: binary :: expandedTail k) xs ∧ CycleOK xs ∧ xs.sum = s) ↔ s ≠ missing k + 1
    rw [grow_semantic]
    rw [← shift_missing]
    constructor
    · rintro ⟨xs, hp, hc, hs⟩
      exact ⟨xs.sum, (ih xs.sum).mp ⟨xs, hp, hc, rfl⟩, hs⟩
    · rintro ⟨t, ht, hs⟩
      obtain ⟨xs, hp, hc, hsum⟩ := (ih t).mpr ht
      exact ⟨xs, hp, hc, hsum ▸ hs⟩

theorem missing_count : ∀ m : Fin 7, ((List.finRange 7).filter (· != m)).length = 6 := by decide

theorem expanded_count (k : Nat) : (circularImage (expanded k)).length = 6 := by
  have he : circularImage (expanded k) = (List.finRange 7).filter (· != missing k) := by
    unfold circularImage
    apply List.filter_congr
    intro s _
    apply Bool.eq_iff_iff.mpr
    change _ = true ↔ _ = true
    simp only [List.any_eq_true, Bool.and_eq_true, mem_choices_iff, cycleOK_iff, beq_iff_eq, bne_iff_ne]
    exact expanded_literal k s
  rw [he, missing_count]

theorem expanded_lengths (k : Nat) : (expanded k).length = 4+2*k ∧
    ((expanded k).map (fun A => (A.length : Int))).sum = 14+4*(k : Int) := by
  induction k with
  | zero => decide
  | succ k ih =>
    change (binary :: binary :: expanded k).length = 4+2*(k+1) ∧
      (((binary :: binary :: expanded k).map (fun A => (A.length : Int))).sum) = 14+4*((k+1 : Nat) : Int)
    simp only [List.length_cons, List.map_cons, List.sum_cons, binary, List.length_nil] at *
    constructor <;> omega

theorem expanded_admissible (k : Nat) : admissible (expanded k) := by
  induction k with
  | zero => exact witness_admissible
  | succ k ih =>
    change admissible (binary :: binary :: expanded k)
    unfold admissible at *
    constructor
    · simp only [List.length_cons]
      omega
    · intro A hA
      simp only [List.mem_cons] at hA
      rcases hA with rfl | rfl | hA
      · decide
      · decide
      · exact ih.2 A hA

theorem expanded_rhs (k : Nat) : sourceRhs 7 (expanded k) = 7 := by
  unfold sourceRhs
  obtain ⟨hlen, hsum⟩ := expanded_lengths k
  rw [hlen, hsum]
  have he : (4 + 2*k) % 2 = 0 := by omega
  simp only [he, ite_true]
  have h : (14 + 4*(k : Int) - 2*((4+2*k : Nat) : Int) + 1) = 7 := by omega
  rw [h]
  decide

theorem all_even_counterexamples (k : Nat) :
    admissible (expanded k) ∧ (expanded k).length = 4+2*k ∧
    (circularImage (expanded k)).length < sourceRhs 7 (expanded k) := by
  refine ⟨expanded_admissible k, (expanded_lengths k).1, ?_⟩
  rw [expanded_count, expanded_rhs]
  decide

#print axioms mem_choices_iff
#print axioms pathOK_iff
#print axioms cycleOK_iff
#print axioms mem_circularImage_iff
#print axioms witness_admissible
#print axioms witness_exact
#print axioms witness_rhs
#print axioms witness_literal
#print axioms disproof
#print axioms image_nodup
#print axioms picks_length
#print axioms grow_semantic
#print axioms expanded_literal
#print axioms expanded_count
#print axioms expanded_lengths
#print axioms expanded_admissible
#print axioms expanded_rhs
#print axioms all_even_counterexamples

end SunCircular84
