import Std

namespace ProjectedMargin67

/-- The state predicate reachable after consuming one arbitrary path mask. -/
def stepPred {S M E : Type} (allowed : M → E → Prop)
    (step : S → E → S → Prop) (P : S → Prop) (m : M) : S → Prop :=
  fun y => ∃ x e, P x ∧ allowed m e ∧ step x e y

/-- A word of path masks is consumed from left to right. -/
def reach {S M E : Type} (allowed : M → E → Prop)
    (step : S → E → S → Prop) (P : S → Prop) : List M → S → Prop
  | [] => P
  | m :: ms => reach allowed step (stepPred allowed step P m) ms

def covers {S : Type} (A B : List S) : Prop := ∀ x, x ∈ A → x ∈ B

/-- A finite lower antichain catalog needs only a covering successor, not a
    unique successor and not equality of tables. The same proof also applies
    to nonminimal catalogs. -/
theorem coverWord {S M E H : Type} (allowed : M → E → Prop)
    (step : S → E → S → Prop) (advance : H → H)
    (family : List M) (catalog : H → List (List S))
    (closed : ∀ h A, A ∈ catalog h → ∀ m, m ∈ family →
      ∃ B, B ∈ catalog (advance h) ∧
        ∀ y, y ∈ B → stepPred allowed step (fun x => x ∈ A) m y)
    (word : List M) (hw : ∀ m, m ∈ word → m ∈ family)
    (h : H) (A : List S) (ha : A ∈ catalog h)
    (P : S → Prop) (hp : ∀ x, x ∈ A → P x) :
    ∃ B, B ∈ catalog (word.foldl (fun k _ => advance k) h) ∧
      ∀ y, y ∈ B → reach allowed step P word y := by
  induction word generalizing h A P with
  | nil => exact ⟨A, ha, hp⟩
  | cons m ms ih =>
    obtain ⟨B,hb,hsub⟩ := closed h A ha m (hw m (by simp))
    have hb' : ∀ y, y ∈ B → stepPred allowed step P m y := by
      intro y hy
      obtain ⟨x,e,hx,he,hs⟩ := hsub y hy
      exact ⟨x,e,hp x hx,he,hs⟩
    have hms : ∀ n, n ∈ ms → n ∈ family := by
      intro n hn
      exact hw n (by simp [hn])
    exact ih hms (advance h) B hb (stepPred allowed step P m) hb'

/-- Intersection of all retained lower tables gives a witness for every
    arbitrarily long mask word with the specified type. -/
theorem universalIntersection {S M E H : Type} (allowed : M → E → Prop)
    (step : S → E → S → Prop) (advance : H → H)
    (family : List M) (catalog : H → List (List S)) (h0 : H) (s0 : S)
    (initial : ∃ A, A ∈ catalog h0 ∧ ∀ x, x ∈ A → x = s0)
    (closed : ∀ h A, A ∈ catalog h → ∀ m, m ∈ family →
      ∃ B, B ∈ catalog (advance h) ∧
        ∀ y, y ∈ B → stepPred allowed step (fun x => x ∈ A) m y)
    (word : List M) (hw : ∀ m, m ∈ word → m ∈ family) (y : S)
    (hy : ∀ A, A ∈ catalog (word.foldl (fun k _ => advance k) h0) → y ∈ A) :
    reach allowed step (fun x => x = s0) word y := by
  obtain ⟨A,ha,hA⟩ := initial
  obtain ⟨B,hb,hB⟩ := coverWord allowed step advance family catalog closed
    word hw h0 A ha (fun x => x = s0) hA
  exact hB y (hy B hb)

/-- The witness may choose its opposite terminal target AFTER seeing the
    whole word. The catalog states can include that target as a coordinate.
    Acceptance need only hit each retained lower table, not their intersection. -/
theorem universalAdaptive {S M E H : Type} (allowed : M → E → Prop)
    (step : S → E → S → Prop) (advance : H → H)
    (family : List M) (catalog : H → List (List S)) (h0 : H)
    (P accept : S → Prop)
    (initial : ∃ A, A ∈ catalog h0 ∧ ∀ x, x ∈ A → P x)
    (closed : ∀ h A, A ∈ catalog h → ∀ m, m ∈ family →
      ∃ B, B ∈ catalog (advance h) ∧
        ∀ y, y ∈ B → stepPred allowed step (fun x => x ∈ A) m y)
    (word : List M) (hw : ∀ m, m ∈ word → m ∈ family)
    (ha : ∀ A, A ∈ catalog (word.foldl (fun k _ => advance k) h0) →
      ∃ y, y ∈ A ∧ accept y) :
    ∃ y, reach allowed step P word y ∧ accept y := by
  obtain ⟨A,hA,hP⟩ := initial
  obtain ⟨B,hB,hreach⟩ := coverWord allowed step advance family catalog closed
    word hw h0 A hA P hP
  obtain ⟨y,hy,haccept⟩ := ha B hB
  exact ⟨y,hreach y hy,haccept⟩

/-- Simulation of clipped projected steps by literal count steps. This allows
    arbitrary deletions of projected states, but not a spurious transition. -/
theorem reachSimulation {S X M E : Type} (allowed : M → E → Prop)
    (abstract : S → E → S → Prop) (literal : X → E → X → Prop)
    (project : X → S)
    (sim : ∀ x e y, abstract (project x) e y →
      ∃ z, literal x e z ∧ project z = y)
    (word : List M) (P : S → Prop) (Q : X → Prop)
    (hP : ∀ s, P s → ∃ x, Q x ∧ project x = s)
    (y : S) (hy : reach allowed abstract P word y) :
    ∃ x, reach allowed literal Q word x ∧ project x = y := by
  induction word generalizing P Q with
  | nil => exact hP y hy
  | cons m ms ih =>
    have hp' : ∀ s, stepPred allowed abstract P m s →
        ∃ x, stepPred allowed literal Q m x ∧ project x = s := by
      intro s hs
      obtain ⟨v,e,hv,he,ha⟩ := hs
      obtain ⟨x,hx,hproj⟩ := hP v hv
      have hs' : abstract (project x) e s := by rw [hproj]; exact ha
      obtain ⟨z,hz,hzproj⟩ := sim x e s hs'
      exact ⟨z,⟨x,e,hx,he,hz⟩,hzproj⟩
    exact ih (stepPred allowed abstract P m) (stepPred allowed literal Q m) hp' hy

inductive Aligned {M : Type} (rel : M → M → Prop) : List M → List M → Prop where
  | nil : Aligned rel [] []
  | cons : ∀ {a b xs ys}, rel a b → Aligned rel xs ys → Aligned rel (a::xs) (b::ys)

/-- A path-mask replacement by a subset is sound even when the choices vary
    with the complete input word. -/
theorem reachMonoMask {S M E : Type} (allowed : M → E → Prop)
    (step : S → E → S → Prop) (P Q : S → Prop)
    (xs ys : List M)
    (hs : Aligned (fun a b => ∀ e, allowed a e → allowed b e) xs ys)
    (hp : ∀ x, P x → Q x) (z : S)
    (hz : reach allowed step P xs z) : reach allowed step Q ys z := by
  induction hs generalizing P Q with
  | nil => exact hp z hz
  | @cons a b xs ys hab htail ih =>
    apply ih (stepPred allowed step P a) (stepPred allowed step Q b)
    · intro v hv
      obtain ⟨u,e,hu,he,ht⟩ := hv
      exact ⟨u,e,hp u hu,hab e he,ht⟩
    · exact hz

abbrev Triple := Int × Int × Int

def add3 (x y : Triple) : Triple := (x.1+y.1,x.2.1+y.2.1,x.2.2+y.2.2)
def mark (x : Triple) : Triple := (x.1,x.2.1-x.2.2,x.2.1%2)
def balanced (x : Triple) : Triple := (x.1-x.2.2,x.2.1-x.2.2,x.2.2%2)
def projAdd (x y : Triple) : Triple := (x.1+y.1,x.2.1+y.2.1,(x.2.2+y.2.2)%2)

theorem marker_add (x y : Triple) : mark (add3 x y) = projAdd (mark x) (mark y) := by
  rcases x with ⟨a,b,c⟩; rcases y with ⟨d,e,f⟩
  simp [mark,add3,projAdd,Prod.mk.injEq]
  omega

theorem balanced_add (x y : Triple) : balanced (add3 x y) = projAdd (balanced x) (balanced y) := by
  rcases x with ⟨a,b,c⟩; rcases y with ⟨d,e,f⟩
  simp [balanced,add3,projAdd,Prod.mk.injEq]
  omega

def markerRep (u : Triple) : Triple := (u.1,u.2.2,u.2.2-u.2.1)
def balancedRep (u : Triple) : Triple := (u.1+u.2.2,u.2.1+u.2.2,u.2.2)

theorem marker_rep_fiber (x : Triple) :
    ∃ k : Int, x = add3 (markerRep (mark x)) (0,2*k,2*k) := by
  rcases x with ⟨a,b,c⟩
  refine ⟨b/2, ?_⟩
  simp [mark,markerRep,add3,Prod.mk.injEq]
  omega

theorem balanced_rep_fiber (x : Triple) :
    ∃ k : Int, x = add3 (balancedRep (balanced x)) (2*k,2*k,2*k) := by
  rcases x with ⟨a,b,c⟩
  refine ⟨c/2, ?_⟩
  simp [balanced,balancedRep,add3,Prod.mk.injEq]
  omega

/-- Degree type used in the high projected automata. -/
def tag (n : Nat) : Nat := if n < 4 then n else 12+n%12

theorem tag_mod12 (n : Nat) : tag n % 12 = n % 12 := by
  unfold tag
  split <;> omega

theorem tag_small (n : Nat) : tag n < 4 ↔ n < 4 := by
  unfold tag
  split <;> omega

theorem tag_add (a b : Nat) : tag (tag a+tag b) = tag (a+b) := by
  by_cases h : a+b<4
  · have ha : a<4 := by omega
    have hb : b<4 := by omega
    simp [tag,ha,hb,h]
  · have hh : ¬ tag a+tag b<4 := by
      intro hs
      have ha : a<4 := (tag_small a).mp (by omega)
      have hb : b<4 := (tag_small b).mp (by omega)
      have ea : tag a = a := by simp [tag,ha]
      have eb : tag b = b := by simp [tag,hb]
      omega
    have hm : (tag a+tag b)%12=(a+b)%12 := by
      rw [Nat.add_mod (tag a) (tag b),tag_mod12,tag_mod12,← Nat.add_mod]
    change (if tag a+tag b<4 then tag a+tag b else 12+(tag a+tag b)%12) =
      (if a+b<4 then a+b else 12+(a+b)%12)
    rw [ite_eq_right hh,ite_eq_right h,hm]

theorem tag_mod4 (n : Nat) : tag n % 4 = n % 4 := by
  unfold tag
  split <;> omega

theorem tag_mod6 (n : Nat) : tag n % 6 = n % 6 := by
  unfold tag
  split <;> omega

theorem fold_tag (xs : List M) (h : Nat) :
    xs.foldl (fun k _ => tag (k+1)) (tag h) = tag (h+xs.length) := by
  induction xs generalizing h with
  | nil => simp
  | cons m ms ih =>
    simp only [List.foldl_cons,List.length_cons]
    have ht : tag (tag h + 1) = tag (h+1) := by
      have e := tag_add h 1
      change tag (tag h + 1) = tag (h+1) at e
      exact e
    rw [ht, ih]
    congr 1
    omega

#print axioms coverWord
#print axioms universalIntersection
#print axioms universalAdaptive
#print axioms reachSimulation
#print axioms reachMonoMask
#print axioms marker_add
#print axioms balanced_add
#print axioms marker_rep_fiber
#print axioms balanced_rep_fiber
#print axioms tag_add
#print axioms tag_mod4
#print axioms tag_mod6
#print axioms fold_tag

end ProjectedMargin67
