import Std

namespace IncidenceReduction41
variable {X Y Z : Type}

-- X is the fixed branch side. Every right-side vertex represents its
-- open neighborhood in X; repeated neighborhoods are permitted.
def ID (E : X → Y → Bool) (A : X → Bool) (B : Y → Bool) : Prop :=
    (∀ x y, A x = true → B y = true → E x y = false) ∧
    (∀ x, A x = false → ∃ y, B y = true ∧ E x y = true) ∧
    (∀ y, B y = false → ∃ x, A x = true ∧ E x y = true)

def port (xs : List X) (E : X → Y → Bool) (A : X → Bool) (y : Y) : Bool :=
  xs.all fun x => !(A x && E x y)

theorem port_iff (xs : List X) (complete : ∀ x, x ∈ xs) (E : X → Y → Bool)
    (A : X → Bool) (y : Y) : port xs E A y = true ↔ ∀ x, A x = true → E x y = false := by
  rw [port,List.all_eq_true]
  constructor
  · intro h x ha
    have he := h x (complete x)
    simpa [ha] using he
  · intro h x _
    cases ha : A x
    · simp
    · simp [h x ha]

theorem port_omitted (xs : List X) (complete : ∀ x, x ∈ xs) (E : X → Y → Bool)
    (A : X → Bool) (y : Y) (h : port xs E A y = false) : ∃ x, A x = true ∧ E x y = true := by
  classical
  by_cases hn : ∃ x, A x = true ∧ E x y = true
  · exact hn
  · have hp := (port_iff xs complete E A y).mpr (by
      intro x ha
      cases he : E x y
      · rfl
      · exact False.elim (hn ⟨x,ha,he⟩))
    simp_all

theorem port_forced (xs : List X) (complete : ∀ x, x ∈ xs) (E : X → Y → Bool)
    (A : X → Bool) (B : Y → Bool) (h : ID E A B) (y : Y) :
    B y = port xs E A y := by
  cases hb : B y
  · obtain ⟨x,ha,he⟩ := h.2.2 y hb
    cases hp : port xs E A y
    · rfl
    · have hfalse := (port_iff xs complete E A y).mp hp x ha
      simp_all
  · exact ((port_iff xs complete E A y).mpr (fun x ha => h.1 x y ha hb)).symm

-- Old neighborhood vertices are represented in the expanded incidence graph.
variable (E : X → Y → Bool) (F : X → Z → Bool) (i : Y → Z)

def Preserves : Prop := ∀ x y, E x y = F x (i y)

def ContainsOld : Prop := ∀ z, ∃ y, ∀ x, E x y = true → F x z = true

def UnionOld : Prop := ∀ z x, F x z = true → ∃ y, E x y = true ∧
    (∀ u, E u y = true → F u z = true)

theorem lift_ID (xs : List X) (complete : ∀ x, x ∈ xs)
    (pres : Preserves E F i) (A : X → Bool) (B : Y → Bool) (h : ID E A B) :
    ID F A (port xs F A) := by
  refine ⟨?_,?_,?_⟩
  · intro x z ha hb
    exact (port_iff xs complete F A z).mp hb x ha
  · intro x ha
    obtain ⟨y,hb,he⟩ := h.2.1 x ha
    refine ⟨i y, (port_iff xs complete F A (i y)).mpr ?_, (pres x y) ▸ he⟩
    intro u hu
    rw [← pres u y]
    exact h.1 u y hu hb
  · intro z hz
    exact port_omitted xs complete F A z hz

-- If the new neighborhood contains an old one, its selected status is
-- bounded pointwise by the old representative's status.
theorem lift_dominates_port (xs : List X) (complete : ∀ x, x ∈ xs)
    (A : X → Bool) (B : Y → Bool) (h : ID E A B)
    (z : Z) (y : Y) (sub : ∀ x, E x y = true → F x z = true) :
    port xs F A z = true → B y = true := by
  intro hz
  rw [port_forced xs complete E A B h y]
  apply (port_iff xs complete E A y).mpr
  intro x ha
  cases he : E x y
  · rfl
  · have hf := (port_iff xs complete F A z).mp hz x ha
    have ht := sub x he
    simp_all

-- If each new neighborhood is a union of old ones, restricting an IDS to
-- the old incidence graph remains an IDS, not merely an independent set.
theorem restrict_ID (pres : Preserves E F i) (cover : UnionOld E F)
    (A : X → Bool) (B : Z → Bool) (h : ID F A B) : ID E A (fun y => B (i y)) := by
  refine ⟨?_,?_,?_⟩
  · intro x y ha hb
    rw [pres x y]
    exact h.1 x (i y) ha hb
  · intro x ha
    obtain ⟨z,hbz,hfz⟩ := h.2.1 x ha
    obtain ⟨y,hey,sub⟩ := cover z x hfz
    refine ⟨y, ?_,hey⟩
    cases hb : B (i y)
    · obtain ⟨u,hu,hfu⟩ := h.2.2 (i y) hb
      have he : E u y = true := (pres u y).symm ▸ hfu
      have hf := sub u he
      have hn := h.1 u z hu hbz
      simp_all
    · exact hb
  · intro y hb
    obtain ⟨x,ha,hf⟩ := h.2.2 (i y) hb
    exact ⟨x,ha,(pres x y).symm ▸ hf⟩

def count (l : List α) (P : α → Bool) : Nat := (l.filter P).length

private theorem count_mono (l : List α) (P Q : α → Bool)
    (h : ∀ x ∈ l, P x = true → Q x = true) : count l P ≤ count l Q := by
  induction l with
  | nil => simp [count]
  | cons a l ih =>
    have he := ih (fun x hx => h x (by simp [hx]))
    have ha := h a (by simp)
    cases hp : P a <;> cases hq : Q a <;> simp [count,hp,hq] at * <;> omega

private theorem count_map (l : List α) (f : α → β) (P : β → Bool) :
    count (l.map f) P = count l (fun x => P (f x)) := by
  simp [count,List.filter_map,Function.comp_def]

abbrev Family (X Y : Type) := List ((X → Bool) × (Y → Bool))

def ValidFamily (E : X → Y → Bool) (l : Family X Y) : Prop :=
    ∀ p ∈ l, ID E p.1 p.2

def Cap (l : Family X Y) (k : Nat) : Prop :=
    (∀ x, count l (fun p => p.1 x) ≤ k) ∧
    (∀ y, count l (fun p => p.2 y) ≤ k)

-- Strong multiset-level monotonicity: no rationality or LP assumptions are
-- hidden here. Every old packing lifts with identical list length and cap.
theorem family_lift (xs : List X) (complete : ∀ x, x ∈ xs)
    (pres : Preserves E F i) (sub : ContainsOld E F)
    (l : Family X Y) (k : Nat) (valid : ValidFamily E l) (cap : Cap l k) :
    ∃ l' : Family X Z, l'.length = l.length ∧ ValidFamily F l' ∧ Cap l' k := by
  let f : ((X → Bool) × (Y → Bool)) → ((X → Bool) × (Z → Bool)) :=
    fun p => (p.1,port xs F p.1)
  refine ⟨l.map f,by simp,?_,?_,?_⟩
  · intro p hp
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
    exact lift_ID E F i xs complete pres q.1 q.2 (valid q hq)
  · intro x
    rw [count_map]
    exact cap.1 x
  · intro z
    rw [count_map]
    obtain ⟨y,hy⟩ := sub z
    apply Nat.le_trans _ (cap.2 y)
    apply count_mono
    intro p hp hb
    exact lift_dominates_port E F xs complete p.1 p.2 (valid p hp) z y hy hb

-- Conversely, union-generated neighborhoods give exact invariance.
theorem family_restrict (pres : Preserves E F i) (cover : UnionOld E F)
    (l : Family X Z) (k : Nat) (valid : ValidFamily F l) (cap : Cap l k) :
    ∃ l' : Family X Y, l'.length = l.length ∧ ValidFamily E l' ∧ Cap l' k := by
  let f : ((X → Bool) × (Z → Bool)) → ((X → Bool) × (Y → Bool)) :=
    fun p => (p.1,fun y => p.2 (i y))
  refine ⟨l.map f,by simp,?_,?_,?_⟩
  · intro p hp
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
    exact restrict_ID E F i pres cover q.1 q.2 (valid q hq)
  · intro x
    rw [count_map]
    exact cap.1 x
  · intro y
    rw [count_map]
    exact cap.2 (i y)

#print axioms port_iff
#print axioms port_omitted
#print axioms port_forced
#print axioms lift_ID
#print axioms lift_dominates_port
#print axioms restrict_ID
#print axioms family_lift
#print axioms family_restrict
end IncidenceReduction41
