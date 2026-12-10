import Std

namespace BinaryPivot15

/-- Actual GF(2)^d vectors; addition is coordinatewise exclusive-or. -/
abbrev Vec (d : Nat) := Fin d → Bool

def zero : Vec d := fun _ => false

def add (u v : Vec d) : Vec d := fun i => Bool.xor (u i) (v i)

theorem add_comm (u v : Vec d) : add u v = add v u := by
  funext i; simp [add, Bool.xor_comm]

theorem add_assoc (u v w : Vec d) : add (add u v) w = add u (add v w) := by
  funext i; simp [add]

theorem add_zero (u : Vec d) : add u zero = u := by
  funext i; simp [add,zero]

theorem zero_add (u : Vec d) : add zero u = u := by
  rw [add_comm, add_zero]

theorem add_self (u : Vec d) : add u u = zero := by
  funext i; simp [add,zero]

theorem add_right_cancel (u v w : Vec d) (h : add u w = add v w) : u=v := by
  have h' := congrArg (fun x => add x w) h
  simpa [add_assoc,add_self,add_zero] using h'

/-- All GF(2)-linear combinations of the indexed column list. -/
def Span : List (Vec d) → Vec d → Prop
  | [], v => v = zero
  | a::B, v => Span B v ∨ ∃ u, Span B u ∧ v = add u a

theorem span_zero (B : List (Vec d)) : Span B zero := by
  induction B with
  | nil => rfl
  | cons a B ih => exact Or.inl ih

theorem span_add (B : List (Vec d)) (u v : Vec d)
    (hu : Span B u) (hv : Span B v) : Span B (add u v) := by
  induction B generalizing u v with
  | nil =>
    change u = zero at hu
    change v = zero at hv
    subst u; subst v
    simp [Span,add_self]
  | cons a B ih =>
    change Span B u ∨ ∃ x, Span B x ∧ u = add x a at hu
    change Span B v ∨ ∃ y, Span B y ∧ v = add y a at hv
    change Span B (add u v) ∨ ∃ z, Span B z ∧ add u v = add z a
    rcases hu with hu | ⟨x,hx,rfl⟩ <;> rcases hv with hv | ⟨y,hy,rfl⟩
    · exact Or.inl (ih u v hu hv)
    · exact Or.inr ⟨add u y, ih u y hu hy, (add_assoc u y a).symm⟩
    · exact Or.inr ⟨add x v, ih x v hx hv, by
        rw [add_assoc x a v, add_comm a v, ← add_assoc]⟩
    · apply Or.inl
      have he : add (add x a) (add y a) = add x y := by
        funext i
        simp [add]
        cases x i <;> cases y i <;> cases a i <;> rfl
      rw [he]
      exact ih x y hx hy

/-- Equality of the coordinates selected by pivot mask I. -/
def On (I : Vec d) (u v : Vec d) : Prop := ∀ i, I i = true → u i = v i

def Pivot (B : List (Vec d)) (I : Vec d) : Prop :=
  (∀ u v, Span B u → Span B v → On I u v → u=v) ∧
  (∀ x, ∃ u, Span B u ∧ On I u x)

theorem pivot_empty : Pivot ([] : List (Vec d)) zero := by
  constructor
  · intro u v hu hv _
    change u = zero at hu
    change v = zero at hv
    exact hu.trans hv.symm
  · intro x
    exact ⟨zero, rfl, by intro i hi; contradiction⟩

theorem On.symm {I u v : Vec d} (h : On I u v) : On I v u :=
  fun i hi => (h i hi).symm

theorem On.trans {I u v w : Vec d} (h : On I u v) (k : On I v w) : On I u w :=
  fun i hi => (h i hi).trans (k i hi)

theorem on_add_zero {I u v : Vec d} (h : On I u v) : On I (add u v) zero := by
  intro i hi
  simp [add,zero,h i hi]

theorem on_zero_add {I u v : Vec d} (h : On I (add u v) zero) : On I u v := by
  intro i hi
  have hh := h i hi
  simp [add,zero] at hh
  cases hu : u i <;> cases hv : v i <;> simp_all

theorem pivot_from_kernel (B : List (Vec d)) (I : Vec d)
    (hk : ∀ u, Span B u → On I u zero → u=zero)
    (hs : ∀ x, ∃ u, Span B u ∧ On I u x) : Pivot B I := by
  refine ⟨?_,hs⟩
  intro u v hu hv hon
  have hz := hk (add u v) (span_add B u v hu hv) (on_add_zero hon)
  exact on_zero_add (I := fun _ => true) (fun i _ => congrFun hz i) |> fun h => funext (fun i => h i rfl)

def insertRow (I : Vec d) (i : Fin d) : Vec d := fun j => I j || decide (j=i)

theorem on_old {I u v : Vec d} {i : Fin d} (h : On (insertRow I i) u v) : On I u v := by
  intro j hj
  exact h j (by simp [insertRow,hj])

theorem on_new {I u v : Vec d} {i : Fin d} (h : On (insertRow I i) u v) : u i=v i :=
  h i (by simp [insertRow])

theorem on_insert {I u v : Vec d} {i : Fin d} (h : On I u v) (hi : u i=v i) :
    On (insertRow I i) u v := by
  intro j hj
  simp [insertRow] at hj
  rcases hj with hj | rfl
  · exact h j hj
  · exact hi

/-- Pivot extension for the real binary vector semantics, arbitrary d and columns.
    b matches the new f on all old pivot coordinates, and their differing
    coordinate i is fresh. This is the row chosen by elimination. -/
theorem pivot_extend (B : List (Vec d)) (I : Vec d) (f : Vec d)
    (hp : Pivot B I) (hf : ¬ Span B f) :
    ∃ b i, Span B b ∧ On I b f ∧ I i = false ∧ b i ≠ f i ∧ Pivot (f::B) (insertRow I i) := by
  obtain ⟨b,hb,hon⟩ := hp.2 f
  have hne : b ≠ f := fun he => hf (he ▸ hb)
  have hex : ∃ i, b i ≠ f i := by
    classical
    by_cases hn : ∃ i, b i ≠ f i
    · exact hn
    · exfalso
      apply hne
      funext i
      by_cases he : b i = f i
      · exact he
      · exact False.elim (hn ⟨i,he⟩)
  obtain ⟨i,hi⟩ := hex
  have hiold : I i = false := by
    cases h : I i
    · rfl
    · exact False.elim (hi (hon i h))
  refine ⟨b,i,hb,hon,hiold,hi, pivot_from_kernel _ _ ?_ ?_⟩
  · intro u hu hzero
    change Span B u ∨ ∃ v, Span B v ∧ u=add v f at hu
    rcases hu with hu | ⟨v,hv,rfl⟩
    · exact hp.1 u zero hu (span_zero B) (on_old hzero)
    · have hmatch : On I v f := on_zero_add (on_old hzero)
      have hvb := hp.1 v b hv hb (hmatch.trans hon.symm)
      subst v
      exact False.elim (hi (on_zero_add (I := insertRow I i) hzero i (by simp [insertRow])))
  · intro x
    obtain ⟨v,hv,hvx⟩ := hp.2 x
    by_cases hvi : v i = x i
    · exact ⟨v, Or.inl hv, on_insert hvx hvi⟩
    · let u := add (add v b) f
      have hu : Span (f::B) u := Or.inr ⟨add v b,span_add B v b hv hb,rfl⟩
      have huold : On I u x := by
        intro j hj
        simp [u,add, hvx j hj, hon j hj]
      have hunew : u i = x i := by
        simp [u,add]
        cases hv' : v i <;> cases hb' : b i <;> cases hf' : f i <;> cases hx' : x i <;> simp_all
      exact ⟨u,hu,on_insert huold hunew⟩

/-- If a column was already dependent, adjoining it does not change the span. -/
theorem dependent_span (B : List (Vec d)) (f : Vec d) (hf : Span B f) (u : Vec d) :
    Span (f::B) u ↔ Span B u := by
  constructor
  · intro hu
    rcases hu with hu | ⟨v,hv,rfl⟩
    · exact hu
    · exact span_add B v f hv hf
  · exact Or.inl

theorem span_zero_on (T : List (Vec d)) (I : Vec d)
    (hz : ∀ a ∈ T, On I a zero) (u : Vec d) (hu : Span T u) : On I u zero := by
  induction T generalizing u with
  | nil =>
    change u=zero at hu
    subst u
    exact fun _ _ => rfl
  | cons a T ih =>
    have ht : ∀ b ∈ T, On I b zero := fun b hb => hz b (List.mem_cons_of_mem _ hb)
    have ha := hz a (List.mem_cons_self)
    rcases hu with hu | ⟨v,hv,rfl⟩
    · exact ih ht u hu
    · intro i hi
      have hv' := ih ht v hv i hi
      simp [add,zero] at hv' ⊢
      have ha' := ha i hi
      simp [zero] at ha'
      simp [hv',ha']

/-- Stop criterion: if all unseen columns vanish on the processed pivot rows,
    their span intersects the discovered span only in zero. -/
theorem exploration_stop (S T : List (Vec d)) (I : Vec d)
    (hp : Pivot S I) (hz : ∀ a ∈ T, On I a zero) (u : Vec d)
    (hs : Span S u) (ht : Span T u) : u = zero :=
  hp.1 u zero hs (span_zero S) (span_zero_on T I hz u ht)

/-- An actual XOR sum of any finite sublist of columns. -/
def xorSum : List (Vec d) → Vec d
  | [] => zero
  | a::T => add (xorSum T) a

theorem xorSum_append (S T : List (Vec d)) : xorSum (S++T) = add (xorSum S) (xorSum T) := by
  induction S with
  | nil => simp [xorSum,zero_add]
  | cons a S ih =>
    simp [xorSum,ih]
    rw [add_assoc, add_comm (xorSum T) a, ← add_assoc]

theorem xorSum_span (S : List (Vec d)) : Span S (xorSum S) := by
  induction S with
  | nil => rfl
  | cons a S ih => exact Or.inr ⟨xorSum S,ih,rfl⟩

/-- Any dependence split across the stopped exploration's two sides splits
    into separate dependences. In particular no minimal nonempty binary
    circuit can meet both nontrivially. -/
theorem no_crossing_dependence (S T : List (Vec d)) (I : Vec d)
    (hp : Pivot S I) (hz : ∀ a ∈ T, On I a zero)
    (u v : Vec d) (hu : Span S u) (hv : Span T v) (hdep : add u v = zero) :
    u=zero ∧ v=zero := by
  have h : u=v := by
    apply add_right_cancel u v v
    rw [hdep,add_self]
  have hu0 := exploration_stop S T I hp hz u hu (h.symm ▸ hv)
  exact ⟨hu0,h.symm.trans hu0⟩

/-- A pivot-coordinate mask exists for every binary column span. -/
theorem pivot_exists (B : List (Vec d)) : ∃ I, Pivot B I := by
  induction B with
  | nil => exact ⟨zero,pivot_empty⟩
  | cons f B ih =>
    obtain ⟨I,hp⟩ := ih
    by_cases hf : Span B f
    · refine ⟨I,?_,?_⟩
      · intro u v hu hv hon
        exact hp.1 u v ((dependent_span B f hf u).mp hu) ((dependent_span B f hf v).mp hv) hon
      · intro x
        obtain ⟨u,hu,hon⟩ := hp.2 x
        exact ⟨u,(dependent_span B f hf u).mpr hu,hon⟩
    · obtain ⟨b,i,_,_,_,_,hp'⟩ := pivot_extend B I f hp hf
      exact ⟨insertRow I i,hp'⟩

/-- The unique representative in the test span with matching pivot entries. -/
noncomputable def matchPivot (B : List (Vec d)) (I : Vec d) (hp : Pivot B I) (v : Vec d) : Vec d :=
  Classical.choose (hp.2 v)

theorem matchPivot_span (B : List (Vec d)) (I : Vec d) (hp : Pivot B I) (v : Vec d) :
    Span B (matchPivot B I hp v) := (Classical.choose_spec (hp.2 v)).1

theorem matchPivot_on (B : List (Vec d)) (I : Vec d) (hp : Pivot B I) (v : Vec d) :
    On I (matchPivot B I hp v) v := (Classical.choose_spec (hp.2 v)).2

theorem matchPivot_eq (B : List (Vec d)) (I : Vec d) (hp : Pivot B I) (v w : Vec d)
    (hw : Span B w) (hon : On I w v) : matchPivot B I hp v = w :=
  hp.1 _ _ (matchPivot_span B I hp v) hw ((matchPivot_on B I hp v).trans hon.symm)

/-- Quotient projection along the test span onto vectors zero on pivot rows. -/
noncomputable def quotientProjection (B : List (Vec d)) (I : Vec d) (hp : Pivot B I) (v : Vec d) : Vec d :=
  add v (matchPivot B I hp v)

theorem projection_zero_on (B : List (Vec d)) (I : Vec d) (hp : Pivot B I) (v : Vec d) :
    On I (quotientProjection B I hp v) zero :=
  on_add_zero (matchPivot_on B I hp v).symm

theorem projection_identity (B : List (Vec d)) (I : Vec d) (hp : Pivot B I) (v : Vec d)
    (h : On I v zero) : quotientProjection B I hp v = v := by
  unfold quotientProjection
  rw [matchPivot_eq B I hp v zero (span_zero B) h.symm,add_zero]

theorem projection_kernel (B : List (Vec d)) (I : Vec d) (hp : Pivot B I) (v : Vec d) :
    quotientProjection B I hp v = zero ↔ Span B v := by
  constructor
  · intro h
    unfold quotientProjection at h
    have hv : v=matchPivot B I hp v := by
      apply add_right_cancel v (matchPivot B I hp v) (matchPivot B I hp v)
      rw [h,add_self]
    rw [hv]
    exact matchPivot_span B I hp v
  · intro h
    unfold quotientProjection
    rw [matchPivot_eq B I hp v v h (fun _ _ => rfl),add_self]

theorem matchPivot_add (B : List (Vec d)) (I : Vec d) (hp : Pivot B I) (u v : Vec d) :
    matchPivot B I hp (add u v) = add (matchPivot B I hp u) (matchPivot B I hp v) := by
  apply matchPivot_eq
  · exact span_add B _ _ (matchPivot_span B I hp u) (matchPivot_span B I hp v)
  · intro i hi
    simp [add, matchPivot_on B I hp u i hi, matchPivot_on B I hp v i hi]

theorem projection_add (B : List (Vec d)) (I : Vec d) (hp : Pivot B I) (u v : Vec d) :
    quotientProjection B I hp (add u v) = add (quotientProjection B I hp u) (quotientProjection B I hp v) := by
  unfold quotientProjection
  rw [matchPivot_add]
  funext i
  simp [add]
  cases u i <;> cases v i <;> cases matchPivot B I hp u i <;> cases matchPivot B I hp v i <;> rfl

/-- Span monotonicity for actual sublists of indexed columns. -/
theorem span_sublist {U V : List (Vec d)} (h : U.Sublist V) (x : Vec d) (hx : Span U x) : Span V x := by
  induction h generalizing x with
  | slnil => exact hx
  | cons a h ih => exact Or.inl (ih x hx)
  | cons_cons a h ih =>
    rcases hx with hx | ⟨y,hy,rfl⟩
    · exact Or.inl (ih x hx)
    · exact Or.inr ⟨y,ih y hy,rfl⟩

/-- No mixed binary circuit at the stop: any nonempty selected sublist on
    each side with total XOR zero already has zero XOR on each side. -/
theorem no_crossing_sublist_circuit (S T U V : List (Vec d)) (I : Vec d)
    (hp : Pivot S I) (hz : ∀ a ∈ T, On I a zero)
    (hU : U.Sublist S) (hV : V.Sublist T) (hdep : xorSum (U++V) = zero) :
    xorSum U = zero ∧ xorSum V = zero := by
  apply no_crossing_dependence S T I hp hz
  · exact span_sublist hU _ (xorSum_span U)
  · exact span_sublist hV _ (xorSum_span V)
  · rw [← xorSum_append]; exact hdep

#print axioms span_add
#print axioms pivot_empty
#print axioms pivot_from_kernel
#print axioms pivot_extend
#print axioms dependent_span
#print axioms exploration_stop
#print axioms xorSum_append
#print axioms xorSum_span
#print axioms no_crossing_dependence

#print axioms pivot_exists
#print axioms projection_zero_on
#print axioms projection_identity
#print axioms projection_kernel
#print axioms projection_add
#print axioms no_crossing_sublist_circuit

end BinaryPivot15
