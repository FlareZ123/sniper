import Std

/-! Logical core of directional top deletion and maximal label invariance.
The geometric premises square_convex/upper_square/cross_down/convex_full
are supplied by MedicoTop7.lean (see accompanying manuscript). -/
namespace MedicoDirectional7
abbrev Bits (n : Nat) := Fin n → Bool
abbrev Family (n : Nat) := Bits n → Prop
variable {n : Nat}
def incl (x y : Bits n) : Prop := ∀ i, x i = true → y i = true
def flip (x : Bits n) (i : Fin n) : Bits n := fun j => if j = i then !x j else x j
def Layer (F : Family n) (i : Fin n) (b : Bool) : Family n := fun x => F x ∧ x i = b
def Boundary (F : Family n) (i : Fin n) (b : Bool) : Family n := fun x => F x ∧ x i = b ∧ F (flip x i)
def FirstStep (F : Family n) : Prop := ∀ x y, F x → F y → x ≠ y → ∃ i, x i ≠ y i ∧ F (flip x i)
def Between (x y z : Bits n) : Prop := ∀ i, x i = y i → z i = x i
def Convex (P Q : Family n) : Prop := ∀ x y z, Q x → Q y → P z → Between x y z → Q z

theorem up_bits {x y : Bits n} (h : incl x y) {i : Fin n} (hi : x i ≠ y i) : x i = false ∧ y i = true := by
  have t := h i; cases e : x i <;> cases f : y i <;> simp_all

theorem local_delete (F : Family n) (v : Bits n) (i : Fin n)
    (hv : F v) (top : ∀ x, F x → incl x v) (vi : v i = true) (hvi : F (flip v i))
    (cross : ∀ j (y t : Bits n), Layer F j false y → Layer F j false t →
        y i = true → t i = false → ∃ z, Boundary (Layer F j false) i true z)
    (fill : (∀ y, Layer F i true y → ∀ j, ∃ z, Boundary F i true z ∧ z j = y j) →
        ∀ x, Layer F i true x → Boundary F i true x)
    (pv : ∀ j, ∃ t, F t ∧ t i = false ∧ t j = false) :
    ∀ x, F x → x i = true → F (flip x i) := by
  have cov : ∀ y, Layer F i true y → ∀ j, ∃ z, Boundary F i true z ∧ z j = y j := by
    intro y hy j
    by_cases e : v j = y j
    · exact ⟨v,⟨hv,vi,hvi⟩,e⟩
    · have yj : y j = false := (up_bits (top y hy.1) (Ne.symm e)).1
      obtain ⟨t,ht,ti,tj⟩ := pv j
      obtain ⟨z,hz⟩ := cross j y t ⟨hy.1,yj⟩ ⟨ht,tj⟩ hy.2 ti
      exact ⟨z,⟨hz.1.1,hz.2.1,hz.2.2.1⟩,hz.1.2.trans yj.symm⟩
  intro x hx xi
  exact (fill cov x ⟨hx,xi⟩).2.2

def Minimal (F : Family n) (x : Bits n) : Prop := F x ∧ ∀ y, F y → incl y x → y = x

def Below (F : Family n) (u : Bits n) : Family n := fun x => F x ∧ incl x u

def NoCommon (F : Family n) (v : Bits n) : Prop := ∀ j, ∃ m, Minimal F m ∧ incl m v ∧ m j = false

def wt (x : Bits n) := (List.finRange n).countP fun i => x i

theorem incl_refl (x : Bits n) : incl x x := fun _ h => h

theorem incl_trans {x y z : Bits n} (h : incl x y) (k : incl y z) : incl x z := fun i hi => k i (h i hi)

theorem incl_false {x y : Bits n} (h : incl x y) {i : Fin n} (hi : y i = false) : x i = false := by
  cases e : x i <;> simp_all [incl]

theorem down_step {x : Bits n} {i : Fin n} (hi : x i = true) : incl (flip x i) x := by
  intro j hj; by_cases q : j=i
  · subst j; exact hi
  · simpa [flip,q] using hj

theorem step_preserves_lower {u v : Bits n} {i : Fin n} (hvu : incl v u) (hi : u i ≠ v i) : incl v (flip u i) := by
  have e := up_bits hvu (Ne.symm hi)
  intro j hj; by_cases q : j=i
  · subst j; simp_all
  · simpa [flip,q] using hvu j hj

theorem min_cannot_delete (F : Family n) (m : Bits n) (hm : Minimal F m) (i : Fin n)
    (mi : m i = true) : ¬ F (flip m i) := by
  intro hf
  have he := hm.2 (flip m i) hf (down_step mi)
  have ei := congrFun he i
  simp [flip,mi] at ei

-- The only geometric assumption here is the new directional deletion theorem
-- applied to the down-face below an actual u (not to the whole family).
def Directional (F : Family n) : Prop := ∀ u i, F u → u i = true → F (flip u i) →
  (∀ j, ∃ t, F t ∧ incl t u ∧ t i = false ∧ t j = false) →
  ∀ x, F x → incl x u → x i = true → F (flip x i)

theorem one_step_preserves_minima (F : Family n) (dir : Directional F)
    (u v : Bits n) (hu : F u) (hvu : incl v u) (nc : NoCommon F v)
    (i : Fin n) (hi : u i ≠ v i) (hstep : F (flip u i)) :
    ∀ m, Minimal F m → incl m u → incl m (flip u i) := by
  obtain ⟨vi,ui⟩ := up_bits hvu (Ne.symm hi)
  have pv : ∀ j, ∃ t, F t ∧ incl t u ∧ t i = false ∧ t j = false := by
    intro j; obtain ⟨m,hm,hmv,mj⟩ := nc j
    exact ⟨m,hm.1,incl_trans hmv hvu,incl_false hmv vi,mj⟩
  intro m hm hmu k hk
  by_cases e : k=i
  · subst k
    exact False.elim (min_cannot_delete F m hm i hk (dir u i hu ui hstep pv m hm.1 hmu hk))
  · simpa [flip,e] using hmu k hk

-- Arbitrary finite descending path represented by a list with consecutive
-- one-bit deletions; propagate the entire contained-minimum set, no graph
-- topology or dimension bound in this combinatorial induction.
inductive DownPath (F : Family n) : Bits n → Bits n → Prop where
  | refl (u : Bits n) : F u → DownPath F u u
  | cons (u v w : Bits n) (i : Fin n) : F u → u i = true → v = flip u i → DownPath F v w → DownPath F u w

theorem path_start_actual {F : Family n} {u v : Bits n} (p : DownPath F u v) : F u := by
  cases p with
  | refl _ h => exact h
  | cons _ _ _ _ h _ _ _ => exact h

theorem path_incl {F : Family n} {u v : Bits n} (p : DownPath F u v) : incl v u := by
  induction p with
  | refl u _ => exact incl_refl u
  | cons u v w i _ hi e p ih =>
    subst v; exact incl_trans ih (down_step hi)

theorem path_preserves_minima {F : Family n} (dir : Directional F) {u v : Bits n}
    (p : DownPath F u v) (nc : NoCommon F v) :
    ∀ m, Minimal F m → incl m u → incl m v := by
  induction p with
  | refl u _ => intro m _ h; exact h
  | cons u w v i hu hi e p ih =>
    subst w
    have hvw := path_incl p
    have vi : v i = false := incl_false hvw (by simp [flip,hi])
    have hvu := incl_trans hvw (down_step hi)
    have hn : u i ≠ v i := by simp [hi,vi]
    intro m hm hmu
    exact ih nc m hm (one_step_preserves_minima F dir u v hu hvu nc i hn (path_start_actual p) m hm hmu)

-- A clean disjoint pair A,B with actual union v gives NoCommon.
theorem disjoint_pair_no_common (F : Family n) (a b v : Bits n)
    (ha : Minimal F a) (hb : Minimal F b) (hav : incl a v) (hbv : incl b v)
    (disj : ∀ i, a i = true → b i = false) : NoCommon F v := by
  intro i; cases e : a i with
  | false => exact ⟨a,ha,hav,e⟩
  | true => exact ⟨b,hb,hbv,disj i e⟩

#print axioms local_delete
#print axioms one_step_preserves_minima
#print axioms path_preserves_minima
#print axioms disjoint_pair_no_common
end MedicoDirectional7
