import Std

/-! Independent semantic certificate for the common-leftover product
completion in the Director's Open Problem 8.1 proof. Faces are predicates
on vertices, so equality is extensional and no labelling of a face list
is assumed. The proof applies to arbitrary horizontal and vertical
hypergraphs whose faces have at least two vertices. -/
namespace SubcubeProduct74

abbrev Face (α : Type) := α → Prop
abbrev Family (α : Type) := Face α → Prop

def Two {α : Type} (A : Face α) : Prop :=
  ∃ x y, x ≠ y ∧ A x ∧ A y

def horizontal {α β : Type} (A : Face α) (b : β) : Face (α × β) :=
  fun z => A z.1 ∧ z.2 = b

def vertical {α β : Type} (a : α) (B : Face β) : Face (α × β) :=
  fun z => z.1 = a ∧ B z.2

def assemble {α β : Type} (H : β → Family α) (V : α → Family β) : Family (α × β) :=
  fun F => (∃ b A, H b A ∧ F = horizontal A b) ∨
    (∃ a B, V a B ∧ F = vertical a B)

-- A horizontal face with two vertices cannot be a vertical face.
theorem horizontal_ne_vertical {α β : Type} {A : Face α} {B : Face β}
    {a : α} {b : β} (hA : Two A) : horizontal A b ≠ vertical a B := by
  obtain ⟨x,y,hxy,hx,hy⟩ := hA
  intro h
  have hx' : vertical a B (x,b) := by
    rw [← h]
    exact ⟨hx,rfl⟩
  have hy' : vertical a B (y,b) := by
    rw [← h]
    exact ⟨hy,rfl⟩
  exact hxy (hx'.1.trans hy'.1.symm)

-- A vertical face with two vertices cannot be a horizontal face.
theorem vertical_ne_horizontal {α β : Type} {A : Face α} {B : Face β}
    {a : α} {b : β} (hB : Two B) : vertical a B ≠ horizontal A b := by
  obtain ⟨x,y,hxy,hx,hy⟩ := hB
  intro h
  have hx' : horizontal A b (a,x) := by
    rw [← h]
    exact ⟨rfl,hx⟩
  have hy' : horizontal A b (a,y) := by
    rw [← h]
    exact ⟨rfl,hy⟩
  exact hxy (hx'.2.trans hy'.2.symm)

-- Nonempty lifts identify both the layer and its original face.
theorem horizontal_injective {α β : Type} {A A' : Face α} {b b' : β}
    (hA : Two A) (he : horizontal A b = horizontal A' b') :
    b = b' ∧ A = A' := by
  obtain ⟨x,y,hxy,hx,hy⟩ := hA
  have hx' : horizontal A' b' (x,b) := by
    rw [← he]
    exact ⟨hx,rfl⟩
  have hb : b=b' := hx'.2
  subst b'
  refine ⟨rfl, ?_⟩
  funext z
  apply propext
  constructor
  · intro hz
    have hz' : horizontal A' b (z,b) := by
      rw [← he]
      exact ⟨hz,rfl⟩
    exact hz'.1
  · intro hz
    have hz' : horizontal A b (z,b) := by
      rw [he]
      exact ⟨hz,rfl⟩
    exact hz'.1

theorem vertical_injective {α β : Type} {B B' : Face β} {a a' : α}
    (hB : Two B) (he : vertical a B = vertical a' B') :
    a = a' ∧ B = B' := by
  obtain ⟨x,y,hxy,hx,hy⟩ := hB
  have hx' : vertical a' B' (a,x) := by
    rw [← he]
    exact ⟨rfl,hx⟩
  have ha : a=a' := hx'.1
  subst a'
  refine ⟨rfl, ?_⟩
  funext z
  apply propext
  constructor
  · intro hz
    have hz' : vertical a B' (a,z) := by
      rw [← he]
      exact ⟨rfl,hz⟩
    exact hz'.2
  · intro hz
    have hz' : vertical a B (a,z) := by
      rw [he]
      exact ⟨rfl,hz⟩
    exact hz'.2

-- A given nondegenerate face can be recovered without examining any
-- ordering of the assembled family.
theorem recover_horizontal {α β : Type} (H : β → Family α) (V : α → Family β)
    (b : β) (A : Face α) (hA : Two A) :
    assemble H V (horizontal A b) ↔ H b A := by
  constructor
  · intro h
    rcases h with ⟨b',A',hH,he⟩ | ⟨a,B,hV,he⟩
    · obtain ⟨hb,hf⟩ := horizontal_injective hA he
      subst b'; subst A'
      exact hH
    · exact False.elim (horizontal_ne_vertical hA he)
  · intro h
    exact Or.inl ⟨b,A,h,rfl⟩

theorem recover_vertical {α β : Type} (H : β → Family α) (V : α → Family β)
    (a : α) (B : Face β) (hB : Two B) :
    assemble H V (vertical a B) ↔ V a B := by
  constructor
  · intro h
    rcases h with ⟨b,A,hH,he⟩ | ⟨a',B',hV,he⟩
    · exact False.elim (vertical_ne_horizontal hB he)
    · obtain ⟨ha,hf⟩ := vertical_injective hB he
      subst a'; subst B'
      exact hV
  · intro h
    exact Or.inr ⟨a,B,h,rfl⟩

-- Entire unordered layer and fibre families are uniquely recovered.
theorem assemble_injective {α β : Type}
    {H H' : β → Family α} {V V' : α → Family β}
    (hH : ∀ b A, H b A → Two A) (hH' : ∀ b A, H' b A → Two A)
    (hV : ∀ a B, V a B → Two B) (hV' : ∀ a B, V' a B → Two B)
    (he : assemble H V = assemble H' V') : H=H' ∧ V=V' := by
  constructor
  · funext b A
    apply propext
    constructor
    · intro h
      have hA := hH b A h
      have hh := (recover_horizontal H V b A hA).mpr h
      rw [he] at hh
      exact (recover_horizontal H' V' b A hA).mp hh
    · intro h
      have hA := hH' b A h
      have hh := (recover_horizontal H' V' b A hA).mpr h
      rw [← he] at hh
      exact (recover_horizontal H V b A hA).mp hh
  · funext a B
    apply propext
    constructor
    · intro h
      have hB := hV a B h
      have hh := (recover_vertical H V a B hB).mpr h
      rw [he] at hh
      exact (recover_vertical H' V' a B hB).mp hh
    · intro h
      have hB := hV' a B h
      have hh := (recover_vertical H' V' a B hB).mpr h
      rw [← he] at hh
      exact (recover_vertical H V a B hB).mp hh

-- Exact set covered by a family, with uniqueness of the incident face.
def Covers {α : Type} (F : Family α) (S : Face α) : Prop :=
  ∀ x, (∃ A, F A ∧ A x) ↔ S x

def Disjoint {α : Type} (F : Family α) : Prop :=
  ∀ A B, F A → F B → (∃ x, A x ∧ B x) → A=B

def PartitionOn {α : Type} (F : Family α) (S : Face α) : Prop :=
  Covers F S ∧ Disjoint F

-- Each layer covers exactly the complement of the common hole set.
-- Fibres are present precisely over holes and each is fully partitioned.
theorem assemble_partition {α β : Type}
    (U : Face α) (H : β → Family α) (V : α → Family β)
    (hH : ∀ b, PartitionOn (H b) (fun a => ¬ U a))
    (hV : ∀ a, U a → PartitionOn (V a) (fun _ => True))
    (hOnly : ∀ a B, V a B → U a) :
    PartitionOn (assemble H V) (fun _ => True) := by
  classical
  constructor
  · intro z
    constructor
    · intro _; trivial
    · intro _
      obtain ⟨a,b⟩ := z
      by_cases hu : U a
      · obtain ⟨B,hVB,hBb⟩ := ((hV a hu).1 b).mpr True.intro
        exact ⟨vertical a B,Or.inr ⟨a,B,hVB,rfl⟩,rfl,hBb⟩
      · obtain ⟨A,hHA,hAa⟩ := ((hH b).1 a).mpr hu
        exact ⟨horizontal A b,Or.inl ⟨b,A,hHA,rfl⟩,hAa,rfl⟩
  · intro F G hF hG hmeet
    obtain ⟨⟨a,b⟩,hFa,hGa⟩ := hmeet
    rcases hF with ⟨b',A,hA,rfl⟩ | ⟨a',B,hB,rfl⟩ <;>
      rcases hG with ⟨b'',A',hA',rfl⟩ | ⟨a'',B',hB',rfl⟩
    · change A a ∧ b=b' at hFa
      change A' a ∧ b=b'' at hGa
      obtain ⟨ha,hb⟩ := hFa
      obtain ⟨ha',hb'⟩ := hGa
      subst b'; subst b''
      have he := (hH b).2 A A' hA hA' ⟨a,ha,ha'⟩
      rw [he]
    · change A a ∧ b=b' at hFa
      change a=a'' ∧ B' b at hGa
      obtain ⟨ha,hb⟩ := hFa
      obtain ⟨haa,hbb⟩ := hGa
      subst b'; subst a''
      have hnu := ((hH b).1 a).mp ⟨A,hA,ha⟩
      exact False.elim (hnu (hOnly a B' hB'))
    · change a=a' ∧ B b at hFa
      change A' a ∧ b=b'' at hGa
      obtain ⟨ha,hb⟩ := hFa
      obtain ⟨haa,hbb⟩ := hGa
      subst a'; subst b''
      have hnu := ((hH b).1 a).mp ⟨A',hA',haa⟩
      exact False.elim (hnu (hOnly a B hB))
    · change a=a' ∧ B b at hFa
      change a=a'' ∧ B' b at hGa
      obtain ⟨ha,hb⟩ := hFa
      obtain ⟨ha',hb'⟩ := hGa
      subst a'; subst a''
      have he := (hV a (hOnly a B hB)).2 B B' hB hB' ⟨b,hb,hb'⟩
      rw [he]

#print axioms horizontal_ne_vertical
#print axioms vertical_ne_horizontal
#print axioms horizontal_injective
#print axioms vertical_injective
#print axioms recover_horizontal
#print axioms recover_vertical
#print axioms assemble_injective
#print axioms assemble_partition
end SubcubeProduct74
