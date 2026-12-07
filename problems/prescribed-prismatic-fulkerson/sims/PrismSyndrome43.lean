import Std
namespace PrismSyndrome43
def f0 (phase t x : Bool) : Bool := t ^^ ((!phase) && x)
def f1 (phase t x : Bool) : Bool := t ^^ (phase && x)
def lap (pi pj ti tj x : Bool) : Bool := (ti ^^ tj) ^^ ((pi ^^ pj) && x)

theorem field_xor (p t x : Bool) : (f0 p t x ^^ f1 p t x) = x := by
  cases p <;> cases t <;> cases x <;> decide

theorem chord_equations (pi pj ti tj x : Bool) :
    lap pi pj ti tj x = false ↔
      f0 pi ti x = f0 pj tj x ∧ f1 pi ti x = f1 pj tj x := by
  cases pi <;> cases pj <;> cases ti <;> cases tj <;> cases x <;> decide

theorem consecutive_equations (p ti xi xj : Bool) :
    (if p then f1 p ti xi = f1 (!p) (ti ^^ xi) xj
     else f0 p ti xi = f0 (!p) (ti ^^ xi) xj) := by
  cases p <;> cases ti <;> cases xi <;> cases xj <;> decide

def prefixOf (p a b : Bool) : Bool := if p then a else b

theorem recover_fields (p a b : Bool) :
    f0 p (prefixOf p a b) (a ^^ b) = a ∧
    f1 p (prefixOf p a b) (a ^^ b) = b := by
  cases p <;> cases a <;> cases b <;> decide

theorem recover_step (p a b c d : Bool)
    (h : if p then b = d else a = c) :
    prefixOf (!p) c d = (prefixOf p a b ^^ (a ^^ b)) := by
  cases p <;> cases a <;> cases b <;> cases c <;> cases d <;> simp_all [prefixOf]

theorem kernel_iff {E : Type} (mate : E → E) (p t x : E → Bool)
    (hx : ∀ i, x (mate i) = x i) :
    (∀ i, lap (p i) (p (mate i)) (t i) (t (mate i)) (x i) = false) ↔
    (∀ i, f0 (p i) (t i) (x i) = f0 (p (mate i)) (t (mate i)) (x (mate i)) ∧
          f1 (p i) (t i) (x i) = f1 (p (mate i)) (t (mate i)) (x (mate i))) := by
  constructor
  · intro h i
    rw [hx i]
    exact (chord_equations _ _ _ _ _).mp (h i)
  · intro h i
    have hi := h i
    rw [hx i] at hi
    exact (chord_equations _ _ _ _ _).mpr hi

theorem reconstruct {E : Type} (mate next : E → E) (p a b : E → Bool)
    (hp : ∀ i, p (next i) = !(p i))
    (ha : ∀ i, a (mate i) = a i)
    (hb : ∀ i, b (mate i) = b i)
    (hs : ∀ i, if p i then b i = b (next i) else a i = a (next i)) :
    let x := fun i => a i ^^ b i
    let t := fun i => prefixOf (p i) (a i) (b i)
    (∀ i, x (mate i) = x i) ∧
    (∀ i, t (next i) = (t i ^^ x i)) ∧
    (∀ i, lap (p i) (p (mate i)) (t i) (t (mate i)) (x i) = false) := by
  dsimp
  refine ⟨?_, ?_, ?_⟩
  · intro i; rw [ha i, hb i]
  · intro i; rw [hp i]; exact recover_step _ _ _ _ _ (hs i)
  · intro i
    apply (chord_equations _ _ _ _ _).mpr
    have e0 := (recover_fields (p i) (a i) (b i)).1
    have e1 := (recover_fields (p i) (a i) (b i)).2
    have h0 := (recover_fields (p (mate i)) (a (mate i)) (b (mate i))).1
    have h1 := (recover_fields (p (mate i)) (a (mate i)) (b (mate i))).2
    rw [ha i, hb i] at h0 h1 ⊢
    exact ⟨e0.trans h0.symm, e1.trans h1.symm⟩

#print axioms field_xor
#print axioms chord_equations
#print axioms consecutive_equations
#print axioms recover_fields
#print axioms recover_step
#print axioms kernel_iff
#print axioms reconstruct
end PrismSyndrome43
