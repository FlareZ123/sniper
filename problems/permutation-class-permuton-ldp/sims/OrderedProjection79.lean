import Std

namespace OrderedProjection79

def ordered {A : Type} (fs : List (A → Int)) (xs : List A) : Int :=
  match fs, xs with
  | [], _ => 1
  | _ :: _, [] => 0
  | f :: gs, x :: ys => ordered (f :: gs) ys + f x * ordered gs ys
termination_by xs.length

@[simp] theorem ordered_nil {A : Type} (xs : List A) : ordered [] xs = 1 := by
  cases xs <;> simp [ordered]

@[simp] theorem ordered_cons_nil {A : Type} (f : A → Int) (fs : List (A → Int)) :
    ordered (f :: fs) [] = 0 := by simp [ordered]

theorem append_last {A : Type} (xs : List A) (fs : List (A → Int))
    (f : A → Int) (x : A) :
    ordered (fs ++ [f]) (xs ++ [x]) =
      ordered (fs ++ [f]) xs + ordered fs xs * f x := by
  induction xs generalizing fs with
  | nil =>
    cases fs with
    | nil => simp [ordered]
    | cons g gs =>
      cases gs <;> simp [ordered]
  | cons y ys ih =>
    cases fs with
    | nil =>
      have h := ih []
      simp at h
      simp [ordered, h]
      omega
    | cons g gs =>
      simp only [List.cons_append, ordered.eq_3]
      have h := ih (g :: gs)
      simp only [List.cons_append] at h
      rw [h, ih gs]
      grind

/-- Exact multilinearity in any one slot of the ordered distinct-index statistic. -/
theorem add_slot {A : Type} (xs : List A) (pre post : List (A → Int))
    (f g : A → Int) :
    ordered (pre ++ [fun x => f x + g x] ++ post) xs =
      ordered (pre ++ [f] ++ post) xs + ordered (pre ++ [g] ++ post) xs := by
  induction xs generalizing pre with
  | nil =>
    cases pre <;> simp [ordered]
  | cons x ys ih =>
    cases pre with
    | nil =>
      simp only [List.nil_append, List.cons_append, List.nil_append, ordered.eq_3]
      have h := ih []
      simp only [List.nil_append, List.cons_append] at h
      rw [h]
      grind
    | cons h hs =>
      simp only [List.cons_append, ordered.eq_3]
      have H := ih (h :: hs)
      simp only [List.cons_append] at H
      rw [H, ih hs]
      grind

def combined {A : Type} (p : List ((A → Int) × (A → Int))) : List (A → Int) :=
  p.map fun (f,g) x => f x + g x

def expansion {A : Type} (pre : List (A → Int))
    (p : List ((A → Int) × (A → Int))) (xs : List A) : Int :=
  match p with
  | [] => ordered pre xs
  | (f,g) :: ps => expansion (pre ++ [f]) ps xs + expansion (pre ++ [g]) ps xs

/-- The full ordered Hoeffding-style algebraic expansion, for any order and path.
    `expansion` branches once per slot, so exactly enumerates each choice of centered slots. -/
theorem expansion_exact {A : Type} (xs : List A) (pre : List (A → Int))
    (p : List ((A → Int) × (A → Int))) :
    ordered (pre ++ combined p) xs = expansion pre p xs := by
  induction p generalizing pre with
  | nil => simp [combined, expansion]
  | cons pair ps ih =>
    rcases pair with ⟨f,g⟩
    simp only [combined, List.map_cons, expansion]
    rw [← ih (pre ++ [f]), ← ih (pre ++ [g])]
    simpa [List.append_assoc, combined] using
      add_slot xs pre (combined ps) f g

/-- A pair stores a predictable coefficient and a potential at a given time. -/
def oldWeight (u h : Int) (xs : List (Int × Int)) : Int :=
  match xs with
  | [] => 0
  | (v,k) :: rest => u * (h-k) + oldWeight v k rest

def increments (u : Int) (xs : List (Int × Int)) : Int :=
  match xs with
  | [] => 0
  | (v,k) :: rest => (v-u)*k + increments v rest

def endProduct (u h : Int) (xs : List (Int × Int)) : Int :=
  match xs with
  | [] => u*h
  | (v,k) :: rest => endProduct v k rest

/-- Exact summation by parts used to move the Markov coboundary off a centered slot. -/
theorem summation_by_parts (xs : List (Int × Int)) (u h : Int) :
    oldWeight u h xs = u*h - endProduct u h xs + increments u xs := by
  induction xs generalizing u h with
  | nil => simp [oldWeight, endProduct, increments]
  | cons pair rest ih =>
    rcases pair with ⟨v,k⟩
    simp only [oldWeight, endProduct, increments]
    rw [ih v k]
    grind

#print axioms append_last
#print axioms add_slot
#print axioms expansion_exact
#print axioms summation_by_parts

end OrderedProjection79
