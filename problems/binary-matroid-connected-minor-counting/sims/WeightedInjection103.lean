import Std

namespace WeightedInjection103

-- Finite nonnegative weighted counting in Nat. The injection and
-- product identities use only addition, multiplication and order.
def mass {A : Type} (w : A → Nat) : List A → Nat
  | [] => 0
  | x :: xs => w x + mass w xs

theorem mass_append {A : Type} (w : A → Nat) (xs ys : List A) :
    mass w (xs ++ ys) = mass w xs + mass w ys := by
  induction xs with
  | nil => simp [mass]
  | cons x xs ih => simp [mass, ih, Nat.add_assoc]

theorem mass_map {A B : Type} (w : B → Nat) (f : A → B) (xs : List A) :
    mass w (xs.map f) = mass (fun x => w (f x)) xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [mass, ih]

theorem mass_scale {A : Type} (w : A → Nat) (a : Nat) (xs : List A) :
    mass (fun x => a * w x) xs = a * mass w xs := by
  induction xs with
  | nil => simp [mass]
  | cons x xs ih => simp [mass, ih, Nat.mul_add]

theorem mass_flatMap {A B : Type} (w : B → Nat) (f : A → List B) (xs : List A) :
    mass w (xs.flatMap f) = mass (fun x => mass w (f x)) xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [mass, mass_append, ih]

-- Removing one specified occurrence splits off its weight.
theorem mass_erase {A : Type} [DecidableEq A] (w : A → Nat) (xs : List A)
    (a : A) (ha : a ∈ xs) : w a + mass w (xs.erase a) = mass w xs := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    by_cases h : x = a
    · subst x
      simp [mass]
    · have hax : a ∈ xs := by
        simpa [Ne.symm h] using ha
      have he : ¬(x == a) = true := by simpa using h
      rw [List.erase_cons_tail he]
      simp only [mass]
      have hh := ih hax
      omega

-- A finite injection into a possibly redundant target enumeration
-- yields the desired weighted inequality, with no counting factors.
theorem mass_injection {A B : Type} [DecidableEq B]
    (f : A → B) (w : B → Nat) (xs : List A) (ys : List B)
    (hnd : xs.Nodup) (hinj : ∀ a b, f a = f b → a = b)
    (hmem : ∀ a ∈ xs, f a ∈ ys) :
    mass (fun a => w (f a)) xs ≤ mass w ys := by
  induction xs generalizing ys with
  | nil => simp [mass]
  | cons x xs ih =>
    have hx : x ∉ xs := (List.nodup_cons.mp hnd).1
    have ht : xs.Nodup := (List.nodup_cons.mp hnd).2
    have hy : f x ∈ ys := hmem x (by simp)
    have hrem : ∀ a ∈ xs, f a ∈ ys.erase (f x) := by
      intro a ha
      have hn : f a ≠ f x := fun he => hx ((hinj a x he) ▸ ha)
      exact (List.mem_erase_of_ne hn).mpr (hmem a (by simp [ha]))
    have h1 := ih (ys.erase (f x)) ht hrem
    have h2 := mass_erase w ys (f x) hy
    simp only [mass]
    omega

def prodWeight {A : Type} (w : A → Nat) (xs : List A) : Nat :=
  (xs.map w).prod

-- All subsets of a list of distinct edge IDs, enumerated by positions.
def subsets {A : Type} : List A → List (List A)
  | [] => [[]]
  | x :: xs => subsets xs ++ (subsets xs).map (fun s => x :: s)

theorem subset_mass {A : Type} (w : A → Nat) (xs : List A) :
    mass (prodWeight w) (subsets xs) = (xs.map (fun x => 1+w x)).prod := by
  induction xs with
  | nil => simp [subsets, mass, prodWeight]
  | cons x xs ih =>
    simp only [subsets, mass_append, mass_map, List.map_cons, List.prod_cons]
    have he : (fun s : List A => prodWeight w (x :: s)) =
        (fun s : List A => w x * prodWeight w s) := by
      funext s
      simp [prodWeight]
    rw [he, mass_scale, ih, Nat.add_mul, Nat.one_mul]

-- An independent Cartesian product of row-bundle choices.
def choices {A : Type} : List (List A) → List (List A)
  | [] => [[]]
  | xs :: xss => xs.flatMap (fun x => (choices xss).map (fun s => x :: s))

theorem choice_mass {A : Type} (w : A → Nat) (xss : List (List A)) :
    mass (prodWeight w) (choices xss) = (xss.map (mass w)).prod := by
  induction xss with
  | nil => simp [choices, mass, prodWeight]
  | cons xs xss ih =>
    simp only [choices, mass_flatMap, mass_map, List.map_cons, List.prod_cons]
    have h : ∀ x : A, mass (fun s => prodWeight w (x :: s)) (choices xss) =
        w x * mass (prodWeight w) (choices xss) := by
      intro x
      have he : (fun s : List A => prodWeight w (x :: s)) =
          (fun s : List A => w x * prodWeight w s) := by
        funext s
        simp [prodWeight]
      rw [he, mass_scale]
    simp only [h, ih]
    have he : (fun x => w x * (List.map (mass w) xss).prod) =
        (fun x => (List.map (mass w) xss).prod * w x) := by
      funext x
      exact Nat.mul_comm _ _
    rw [he, mass_scale, Nat.mul_comm]

#print axioms mass_injection
#print axioms subset_mass
#print axioms choice_mass

end WeightedInjection103
