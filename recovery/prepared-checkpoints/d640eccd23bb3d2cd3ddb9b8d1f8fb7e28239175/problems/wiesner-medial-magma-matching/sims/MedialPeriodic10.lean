import Std

namespace MedialPeriodic10
universe u v w

def Comm {A : Type u} (op : A → A → A) : Prop := ∀ a b, op a b = op b a
def Medial {A : Type u} (op : A → A → A) : Prop :=
  ∀ a b c d, op (op a b) (op c d) = op (op a c) (op b d)
def Assoc {A : Type u} (op : A → A → A) : Prop :=
  ∀ a b c, op (op a b) c = op a (op b c)
def Identity {A : Type u} (op : A → A → A) (e : A) : Prop :=
  (∀ a, op e a = a) ∧ (∀ a, op a e = a)

def sq {A : Type u} (op : A → A → A) (a : A) := op a a

def diag {A : Type u} (op : A → A → A) : Nat → A → A
  | 0, a => a
  | k+1, a => sq op (diag op k a)

def pad {A : Type u} (op : A → A → A) (a : A) : Nat → A → A
  | 0, x => x
  | k+1, x => op (diag op k a) (pad op a k x)

theorem diag_succ_shift {A : Type u} (op : A → A → A) (k : Nat) (a : A) :
    diag op k (sq op a) = diag op (k+1) a := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [diag]; rw [ih]; rfl

theorem diag_add {A : Type u} (op : A → A → A) (m k : Nat) (a : A) :
    diag op k (diag op m a) = diag op (m+k) a := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [diag]; rw [ih]; rfl

theorem pad_self {A : Type u} (op : A → A → A) (a : A) (k : Nat) :
    pad op a k a = diag op k a := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [pad, diag, sq]; rw [ih]

theorem pad_comp {A : Type u} (op : A → A → A) (a x : A) (m k : Nat) :
    pad op (diag op m a) k (pad op a m x) = pad op a (m+k) x := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [pad]; rw [diag_add, ih]; rfl

theorem pad_medial {A : Type u} (op : A → A → A) (med : Medial op)
    (a x y : A) (k : Nat) :
    pad op (sq op a) k (op x y) = op (pad op a k x) (pad op a k y) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [pad]
    rw [diag_succ_shift, ih]
    change op (op (diag op k a) (diag op k a)) (op (pad op a k x) (pad op a k y)) = _
    exact med _ _ _ _

theorem periodic_intertwine {A : Type u} (op : A → A → A) (med : Medial op)
    (a x : A) (k : Nat) (h : diag op k a = a) :
    pad op (sq op a) k (op a x) = op a (pad op a k x) := by
  rw [pad_medial op med, pad_self, h]

theorem pad_equality_persists {A : Type u} (op : A → A → A) (a x y : A)
    (m k : Nat) (h : pad op a m x = pad op a m y) :
    pad op a (m+k) x = pad op a (m+k) y := by
  rw [←pad_comp, ←pad_comp, h]

-- Local bijections between the stable sets at two consecutive periodic
-- diagonal points transport their two-level multiplication to a monoid.
theorem medial_isotope {B : Type u} {C : Type v} {D : Type w}
    (mul : B → B → C) (next : C → C → D)
    (L : B → C) (invL : C → B) (M : C → D)
    (left : Function.LeftInverse invL L) (right : Function.RightInverse invL L)
    (injM : Function.Injective M)
    (hshift : ∀ x y, M (mul x y) = next (L x) (L y))
    (hmed : ∀ x y z w, next (mul x y) (mul z w) = next (mul x z) (mul y w)) :
    Medial (fun x y => invL (mul x y)) := by
  intro x y z w
  apply left.injective
  apply injM
  change M (L (invL (mul (invL (mul x y)) (invL (mul z w))))) =
    M (L (invL (mul (invL (mul x z)) (invL (mul y w)))))
  rw [right, right, hshift, hshift]
  rw [right (mul x y), right (mul z w), right (mul x z), right (mul y w)]
  exact hmed x y z w

theorem medial_identity_assoc {B : Type u} (op : B → B → B) (e : B)
    (med : Medial op) (id : Identity op e) : Assoc op := by
  intro a b c
  have h := med a b e c
  rw [id.1 c, id.2 a] at h
  exact h

theorem local_monoid {B : Type u} {C : Type v} {D : Type w}
    (mul : B → B → C) (next : C → C → D)
    (L : B → C) (invL : C → B) (M : C → D) (e : B)
    (left : Function.LeftInverse invL L) (right : Function.RightInverse invL L)
    (injM : Function.Injective M)
    (hshift : ∀ x y, M (mul x y) = next (L x) (L y))
    (hmed : ∀ x y z w, next (mul x y) (mul z w) = next (mul x z) (mul y w))
    (hcomm : ∀ x y, mul x y = mul y x) (hunit : ∀ x, mul e x = L x) :
    let op := fun x y => invL (mul x y)
    Comm op ∧ Identity op e ∧ Assoc op := by
  dsimp
  have hc : Comm (fun x y => invL (mul x y)) := by
    intro x y; change invL (mul x y) = invL (mul y x); rw [hcomm]
  have he : Identity (fun x y => invL (mul x y)) e := by
    constructor
    · intro x; change invL (mul e x) = x; rw [hunit, left]
    · intro x; change invL (mul x e) = x; rw [hcomm, hunit, left]
  exact ⟨hc, he, medial_identity_assoc _ e (medial_isotope mul next L invL M left right injM hshift hmed) he⟩

theorem local_shift_hom {B : Type u} {C : Type v} {D : Type w}
    (mul : B → B → C) (next : C → C → D)
    (L : B → C) (invL : C → B) (M : C → D) (invM : D → C)
    (rightL : Function.RightInverse invL L)
    (rightM : Function.RightInverse invM M) (injM : Function.Injective M)
    (hshift : ∀ x y, M (mul x y) = next (L x) (L y)) (x y : B) :
    L (invL (mul x y)) = invM (next (L x) (L y)) := by
  apply injM
  rw [rightL, rightM, hshift]

-- The idempotent support cover and local coset inverses in the
-- periodic-power cardinality lemma.
theorem fixed_intersection {A : Type u} (op : A → A → A)
    (assoc : Assoc op) (comm : Comm op) (e f x : A)
    (he : op e e = e) (hf : op f f = f) :
    (op e x = x ∧ op f x = x) ↔ op (op e f) x = x := by
  constructor
  · rintro ⟨hx, hy⟩; rw [assoc, hy, hx]
  · intro h
    constructor
    · calc
        op e x = op e (op (op e f) x) := by rw [h]
        _ = op (op e (op e f)) x := (assoc _ _ _).symm
        _ = op (op (op e e) f) x := by rw [assoc e e f]
        _ = op (op e f) x := by rw [he]
        _ = x := h
    · calc
        op f x = op f (op (op e f) x) := by rw [h]
        _ = op (op f (op e f)) x := (assoc _ _ _).symm
        _ = op (op f (op f e)) x := by rw [comm e f]
        _ = op (op (op f f) e) x := by rw [assoc f f e]
        _ = op (op f e) x := by rw [hf]
        _ = op (op e f) x := by rw [comm f e]
        _ = x := h

theorem coset_inverse {A : Type u} (op : A → A → A)
    (assoc : Assoc op) (comm : Comm op) (e u v x : A)
    (huv : op u v = e) (hx : op e x = x) :
    op u (op v x) = x ∧ op v (op u x) = x := by
  constructor
  · rw [←assoc, huv, hx]
  · rw [←assoc, comm v u, huv, hx]

-- A terminal disagreement set is multiplicative in both directions.
theorem terminal_filter {A : Type u} (op : A → A → A)
    (assoc : Assoc op) (u v : A)
    (terminal : ∀ t, op u t ≠ op v t → ∀ s,
      (op (op u t) s ≠ op (op v t) s) ↔ op u s ≠ op v s)
    (a b : A) : (op u (op a b) ≠ op v (op a b)) ↔
      (op u a ≠ op v a ∧ op u b ≠ op v b) := by
  constructor
  · intro h
    have ha : op u a ≠ op v a := by
      intro he; apply h; rw [←assoc, ←assoc, he]
    have hb := (terminal a ha b).mp (by rw [assoc u a b, assoc v a b]; exact h)
    exact ⟨ha,hb⟩
  · rintro ⟨ha,hb⟩
    rw [←assoc u a b, ←assoc v a b]
    exact (terminal a ha b).mpr hb

#print axioms diag_succ_shift
#print axioms diag_add
#print axioms pad_self
#print axioms pad_comp
#print axioms pad_medial
#print axioms periodic_intertwine
#print axioms pad_equality_persists
#print axioms medial_isotope
#print axioms medial_identity_assoc
#print axioms local_monoid
#print axioms local_shift_hom
#print axioms fixed_intersection
#print axioms coset_inverse
#print axioms terminal_filter
end MedialPeriodic10
