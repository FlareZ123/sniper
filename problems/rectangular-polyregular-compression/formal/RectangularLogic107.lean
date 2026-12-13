import Std
set_option autoImplicit false
namespace RectangularLogic107

universe u v w z
variable {A : Type u} {B : Type v} {C : Type w} {D : Type z}

-- A finite union of coordinate rectangles, with arbitrary coordinate predicates.
abbrev Box (A : Type u) (B : Type v) := (A → Prop) × (B → Prop)
def holds (r : Box A B) (a : A) (b : B) : Prop := r.1 a ∧ r.2 b
def den (rs : List (Box A B)) (a : A) (b : B) : Prop := ∃ r ∈ rs, holds r a b

def meet (r s : Box A B) : Box A B :=
  (fun a => r.1 a ∧ s.1 a, fun b => r.2 b ∧ s.2 b)
def cross (rs ss : List (Box A B)) : List (Box A B) := rs.flatMap fun r => ss.map (meet r)
def invBox (r : Box A B) : List (Box A B) :=
  [(fun a => ¬r.1 a, fun _ => True), (fun _ => True, fun b => ¬r.2 b)]
def complement : List (Box A B) → List (Box A B)
  | [] => [(fun _ => True, fun _ => True)]
  | r :: rs => cross (invBox r) (complement rs)

theorem den_append (rs ss : List (Box A B)) (a : A) (b : B) :
    den (rs ++ ss) a b ↔ den rs a b ∨ den ss a b := by
  simp only [den, List.mem_append]
  constructor
  · rintro ⟨r,h,hp⟩
    exact h.elim (fun h => Or.inl ⟨r,h,hp⟩) (fun h => Or.inr ⟨r,h,hp⟩)
  · rintro (⟨r,h,hp⟩ | ⟨r,h,hp⟩)
    · exact ⟨r,Or.inl h,hp⟩
    · exact ⟨r,Or.inr h,hp⟩

theorem den_cross (rs ss : List (Box A B)) (a : A) (b : B) :
    den (cross rs ss) a b ↔ den rs a b ∧ den ss a b := by
  constructor
  · rintro ⟨t,ht,hab⟩
    simp only [cross, List.mem_flatMap, List.mem_map] at ht
    obtain ⟨r,hr,s,hs,rfl⟩ := ht
    exact ⟨⟨r,hr,hab.1.1,hab.2.1⟩,⟨s,hs,hab.1.2,hab.2.2⟩⟩
  · rintro ⟨⟨r,hr,ha,hb⟩,⟨s,hs,hc,hd⟩⟩
    refine ⟨meet r s, ?_, ⟨ha,hc⟩,⟨hb,hd⟩⟩
    simp only [cross, List.mem_flatMap, List.mem_map]
    exact ⟨r,hr,s,hs,rfl⟩

theorem den_invBox (r : Box A B) (a : A) (b : B) :
    den (invBox r) a b ↔ ¬holds r a b := by
  classical
  simp [invBox, den, holds]
  constructor
  · intro h hp
    exact h.elim (fun h => False.elim (h hp)) id
  · intro h
    by_cases hp : r.1 a
    · exact Or.inr (h hp)
    · exact Or.inl hp

theorem den_complement (rs : List (Box A B)) (a : A) (b : B) :
    den (complement rs) a b ↔ ¬den rs a b := by
  induction rs with
  | nil => simp [complement, den, holds]
  | cons r rs ih =>
    rw [complement, den_cross, den_invBox, ih]
    change (¬holds r a b ∧ ¬den rs a b) ↔ ¬den ([r] ++ rs) a b
    rw [den_append]
    simp [den, holds]

-- Existential quantification of independent coordinate values commutes with
-- the finite union of boxes. This applies both to point and unary-set variables.
def project (rs : List (Box (A × C) (B × D))) : List (Box A B) :=
  rs.map fun r => (fun a => ∃ c, r.1 (a,c), fun b => ∃ d, r.2 (b,d))

theorem den_project (rs : List (Box (A × C) (B × D))) (a : A) (b : B) :
    den (project rs) a b ↔ ∃ c d, den rs (a,c) (b,d) := by
  constructor
  · rintro ⟨r,hr,hc,hd⟩
    simp only [project, List.mem_map] at hr
    obtain ⟨s,hs,rfl⟩ := hr
    obtain ⟨c,hc⟩ := hc
    obtain ⟨d,hd⟩ := hd
    exact ⟨c,d,s,hs,hc,hd⟩
  · rintro ⟨c,d,s,hs,hc,hd⟩
    refine ⟨(fun a => ∃ c, s.1 (a,c), fun b => ∃ d, s.2 (b,d)), ?_, ⟨c,hc⟩,⟨d,hd⟩⟩
    simp only [project, List.mem_map]
    exact ⟨s,hs,rfl⟩

-- A finite box representation is preserved by all Boolean operations and
-- by independent product quantification; this is the semantic induction
-- underlying the syntactic bounded-box translation.
def Separated (P : A → B → Prop) : Prop := ∃ rs : List (Box A B), ∀ a b, P a b ↔ den rs a b

theorem separated_atom (p : A → Prop) (q : B → Prop) : Separated (fun a b => p a ∧ q b) := by
  refine ⟨[(p,q)], ?_⟩
  intro a b
  simp [den, holds]

theorem separated_or {P Q : A → B → Prop} (hp : Separated P) (hq : Separated Q) :
    Separated (fun a b => P a b ∨ Q a b) := by
  obtain ⟨rs,hr⟩ := hp
  obtain ⟨ss,hs⟩ := hq
  exact ⟨rs ++ ss, fun a b => by simp only [den_append, hr, hs]⟩

theorem separated_and {P Q : A → B → Prop} (hp : Separated P) (hq : Separated Q) :
    Separated (fun a b => P a b ∧ Q a b) := by
  obtain ⟨rs,hr⟩ := hp
  obtain ⟨ss,hs⟩ := hq
  exact ⟨cross rs ss, fun a b => by simp only [den_cross, hr, hs]⟩

theorem separated_not {P : A → B → Prop} (hp : Separated P) : Separated (fun a b => ¬P a b) := by
  obtain ⟨rs,hr⟩ := hp
  exact ⟨complement rs, fun a b => by simp only [den_complement, hr]⟩

theorem separated_exists {P : (A × C) → (B × D) → Prop} (hp : Separated P) :
    Separated (fun a b => ∃ c d, P (a,c) (b,d)) := by
  obtain ⟨rs,hr⟩ := hp
  exact ⟨project rs, fun a b => by simp only [den_project, hr]⟩

-- Literal source rectangle: every A letter followed by the entire B word.
def rectangle (as : List A) (bs : List B) : List (Sum A B) :=
  as.flatMap fun a => Sum.inl a :: bs.map Sum.inr

def pairScan (current : Option A) : List (Sum A B) → List (A × B)
  | [] => []
  | Sum.inl a :: tail => pairScan (some a) tail
  | Sum.inr b :: tail => match current with
      | none => pairScan none tail
      | some a => (a,b) :: pairScan current tail

def cartesian (as : List A) (bs : List B) : List (A × B) :=
  as.flatMap fun a => bs.map fun b => (a,b)

theorem pairScan_payload (a : A) (bs : List B) (tail : List (Sum A B)) :
    pairScan (some a) (bs.map Sum.inr ++ tail) =
      bs.map (fun b => (a,b)) ++ pairScan (some a) tail := by
  induction bs with
  | nil => rfl
  | cons b bs ih => simp [pairScan, ih]

theorem rectangle_scanner_exact (as : List A) (bs : List B) (current : Option A) :
    pairScan current (rectangle as bs) = cartesian as bs := by
  induction as generalizing current with
  | nil => rfl
  | cons a as ih =>
    simp only [rectangle, cartesian, List.flatMap_cons, List.cons_append, pairScan]
    rw [pairScan_payload]
    simpa only [rectangle, cartesian] using congrArg (fun t => bs.map (fun b => (a,b)) ++ t) (ih (some a))

-- The second factor has one distinguished first dummy. The exact ordered
-- emitted sequence is the original source rectangle, even for empty factors.
def dummyProduct (as : List A) (bs : List B) : List (A × Option B) :=
  cartesian as (none :: bs.map some)
def emitDummy (p : A × Option B) : Sum A B :=
  match p.2 with | none => Sum.inl p.1 | some b => Sum.inr b

theorem dummy_product_exact (as : List A) (bs : List B) :
    (dummyProduct as bs).map emitDummy = rectangle as bs := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    simp only [dummyProduct, cartesian, rectangle, List.flatMap_cons, List.map_append,
      List.map_cons, emitDummy, List.map_map] at *
    rw [ih]
    rfl

#print axioms den_append
#print axioms den_cross
#print axioms den_complement
#print axioms den_project
#print axioms separated_atom
#print axioms separated_or
#print axioms separated_and
#print axioms separated_not
#print axioms separated_exists
#print axioms rectangle_scanner_exact
#print axioms dummy_product_exact
end RectangularLogic107
