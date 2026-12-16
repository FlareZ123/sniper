import Std

/- The universal support/counting core of the restricted-alphabet radical-path
   lower bound. No Mathlib assumptions or native computation. -/
namespace RestrictedActionCritic

def maskedProduct {A X : Type} (mul : A → A → A) (one zero : A)
    (xs : List (A × (X → Bool))) (x : X) : A :=
  xs.foldr (fun q acc => mul (if q.2 x then q.1 else zero) acc) one

def witness {A X : Type} (mul : A → A → A) (one : A)
    (xs : List (A × (X → Bool))) : A :=
  xs.foldr (fun q acc => mul q.1 acc) one

theorem maskedProduct_eq {A X : Type} (mul : A → A → A) (one zero : A)
    (leftZero : ∀ a, mul zero a = zero) (rightZero : ∀ a, mul a zero = zero)
    (xs : List (A × (X → Bool))) (x : X) :
    maskedProduct mul one zero xs x =
      if xs.all (fun q => q.2 x) then witness mul one xs else zero := by
  induction xs with
  | nil => rfl
  | cons q qs ih =>
    simp only [maskedProduct, witness, List.foldr_cons, List.all_cons] at *
    rw [ih]
    by_cases hq : q.2 x = true <;> by_cases ht : qs.all (fun q => q.2 x) = true <;>
      simp only [Bool.and_eq_true, hq, ht, Bool.false_eq_true, true_and, false_and, and_false, ite_true, ite_false, leftZero, rightZero]

-- Match predicates may be correlated. The index set is the actual joint image;
-- no Cartesian-product hypothesis is used.
theorem exactSingleton {A X : Type} [DecidableEq X]
    (mul : A → A → A) (one zero : A)
    (leftZero : ∀ a, mul zero a = zero) (rightZero : ∀ a, mul a zero = zero)
    (xs : List (A × (X → Bool))) (target x : X)
    (hmatch : xs.all (fun q => q.2 x) = true ↔ x = target) :
    maskedProduct mul one zero xs x = if x = target then witness mul one xs else zero := by
  rw [maskedProduct_eq mul one zero leftZero rightZero]
  by_cases h : x = target
  · rw [ite_eq_left (hmatch.mpr h), ite_eq_left h]
  · have hh : xs.all (fun q => q.2 x) = false := by
      cases h' : xs.all (fun q => q.2 x)
      · rfl
      · exact False.elim (h (hmatch.mp h'))
    rw [ite_eq_right (by simp [hh]), ite_eq_right h]

-- A binary combination of distinct singleton functions has its selected value
-- at each listed coordinate. This is valid for an arbitrary additive group,
-- not merely a vector space or a field of one characteristic.
def atomSum {A X : Type} [DecidableEq X] (add : A → A → A) (zero w : A)
    (xs : List X) (c : X → Bool) (x : X) : A :=
  xs.foldr (fun y acc => add (if y = x ∧ c y = true then w else zero) acc) zero

theorem atomSum_notMem {A X : Type} [DecidableEq X]
    (add : A → A → A) (zero w : A) (zeroAdd : ∀ a, add zero a = a)
    (xs : List X) (c : X → Bool) (x : X) (h : x ∉ xs) :
    atomSum add zero w xs c x = zero := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    have hxy : y ≠ x := by intro e; exact h (by simp [e])
    have hn : x ∉ ys := by intro m; exact h (by simp [m])
    simp only [atomSum, List.foldr_cons] at *
    simp [hxy, zeroAdd, ih hn]

theorem atomSum_at {A X : Type} [DecidableEq X]
    (add : A → A → A) (zero w : A)
    (zeroAdd : ∀ a, add zero a = a) (addZero : ∀ a, add a zero = a)
    (xs : List X) (c : X → Bool) (x : X) (hn : xs.Nodup) (hm : x ∈ xs) :
    atomSum add zero w xs c x = if c x then w else zero := by
  induction xs with
  | nil => simp at hm
  | cons y ys ih =>
    have hd := List.nodup_cons.mp hn
    rcases List.mem_cons.mp hm with e | e
    · subst y
      have z := atomSum_notMem add zero w zeroAdd ys c x hd.1
      simp only [atomSum, List.foldr_cons] at z ⊢
      simp [z, addZero]
    · have hxy : y ≠ x := by intro h; exact hd.1 (h ▸ e)
      have z := ih hd.2 e
      simp only [atomSum, List.foldr_cons] at z ⊢
      simp [hxy, zeroAdd, z]

theorem atomSum_injective {A X : Type} [DecidableEq X]
    (add : A → A → A) (zero w : A) (hw : w ≠ zero)
    (zeroAdd : ∀ a, add zero a = a) (addZero : ∀ a, add a zero = a)
    (xs : List X) (hn : xs.Nodup) (c d : X → Bool)
    (he : ∀ x, atomSum add zero w xs c x = atomSum add zero w xs d x) :
    ∀ x, x ∈ xs → c x = d x := by
  intro x hm
  have h := he x
  rw [atomSum_at add zero w zeroAdd addZero xs c x hn hm,
      atomSum_at add zero w zeroAdd addZero xs d x hn hm] at h
  cases hc : c x <;> cases hd : d x <;> simp_all

-- The actual correlated alphabet of invertible upper triangular matrices over
-- F3, with diagonal (a,b,ab), has four joint labels, not eight.
structure Tri where
  a : Fin 3
  b : Fin 3
  c : Fin 3
  x : Fin 3
  y : Fin 3
  z : Fin 3
  deriving DecidableEq, Repr

def plus (u v : Tri) : Tri := ⟨u.a+v.a,u.b+v.b,u.c+v.c,u.x+v.x,u.y+v.y,u.z+v.z⟩
def smul (k : Fin 3) (u : Tri) : Tri := ⟨k*u.a,k*u.b,k*u.c,k*u.x,k*u.y,k*u.z⟩
def times (u v : Tri) : Tri :=
  ⟨u.a*v.a,u.b*v.b,u.c*v.c,u.a*v.x+u.x*v.b,u.b*v.y+u.y*v.c,
    u.a*v.z+u.x*v.y+u.z*v.c⟩
def ident : Tri := ⟨1,1,1,0,0,0⟩
def zeroT : Tri := ⟨0,0,0,0,0,0⟩
def e1 : Tri := ⟨1,0,0,0,0,0⟩
def e2 : Tri := ⟨0,1,0,0,0,0⟩
def e3 : Tri := ⟨0,0,1,0,0,0⟩
def ex : Tri := ⟨0,0,0,1,0,0⟩
def ey : Tri := ⟨0,0,0,0,1,0⟩
def ez : Tri := ⟨0,0,0,0,0,1⟩
def diag (a b : Fin 3) : Tri := ⟨a,b,a*b,0,0,0⟩
def inH (u : Tri) : Prop := u.a ≠ 0 ∧ u.b ≠ 0 ∧ u.c = u.a*u.b

def ds : List (Fin 3 × Fin 3) := [(1,1),(1,2),(2,1),(2,2)]
def weightedDiag (f : Fin 3 × Fin 3 → Fin 3) : Tri :=
  ds.foldr (fun p acc => plus (smul (f p) (diag p.1 p.2)) acc) zeroT

theorem diagSelectors :
    weightedDiag Prod.fst = e1 ∧ weightedDiag Prod.snd = e2 ∧
    weightedDiag (fun p => p.1*p.2) = e3 := by decide

theorem diagMembers : ∀ a b : Fin 3, a ≠ 0 → b ≠ 0 → inH (diag a b) := by
  intro a b ha hb
  exact ⟨ha,hb,rfl⟩

theorem offDiagMembers : inH (plus ident ex) ∧ inH (plus ident ey) ∧
    inH (plus ident ez) ∧ inH ident := by unfold inH; decide

theorem offDiagSpan :
    plus (plus ident ex) (smul 2 ident) = ex ∧
    plus (plus ident ey) (smul 2 ident) = ey ∧
    plus (plus ident ez) (smul 2 ident) = ez := by decide

theorem fullPath : times (times (times (times e1 ex) e2) ey) e3 = ez ∧ ez ≠ zeroT := by decide

def labels : List (Fin 3 × Fin 3 × Fin 3) := [(1,1,1),(1,2,2),(2,1,2),(2,2,1)]
theorem jointLabels : labels.Nodup ∧ labels.length = 4 ∧
    (∀ a b c : Fin 3, (a,b,c) ∈ labels ↔ a ≠ 0 ∧ b ≠ 0 ∧ c = a*b) := by decide

theorem basisExpansion (u : Tri) :
    plus (plus (plus (plus (plus (smul u.a e1) (smul u.b e2)) (smul u.c e3))
      (smul u.x ex)) (smul u.y ey)) (smul u.z ez) = u := by
  rcases u with ⟨a,b,c,x,y,z⟩
  simp [plus,smul,e1,e2,e3,ex,ey,ez,Fin.mul_one,Fin.mul_zero,Fin.add_zero,Fin.zero_add]

#print axioms maskedProduct_eq
#print axioms exactSingleton
#print axioms atomSum_injective
#print axioms diagSelectors
#print axioms diagMembers
#print axioms offDiagMembers
#print axioms offDiagSpan
#print axioms fullPath
#print axioms jointLabels
#print axioms basisExpansion
end RestrictedActionCritic
