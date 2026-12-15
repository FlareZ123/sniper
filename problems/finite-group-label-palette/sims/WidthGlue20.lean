import Std
import Std.Tactic

namespace WidthGlue20

abbrev Boundary := Fin 2 × Fin 4

def addB (a b : Boundary) : Boundary :=
  (⟨(a.1.val+b.1.val)%2, by omega⟩,
   ⟨(a.2.val+b.2.val+a.1.val*b.1.val)%4, by omega⟩)

def value (a : Boundary) : Nat := a.1.val + 2*a.2.val

private theorem exact_add_aux : ∀ p q : Fin 2, ∀ a b : Fin 4,
    value (addB (p,a) (q,b)) = (value (p,a) + value (q,b))%8 := by decide

theorem exact_add (a b : Boundary) :
    value (addB a b) = (value a + value b)%8 := by
  obtain ⟨p,x⟩ := a; obtain ⟨q,y⟩ := b
  exact exact_add_aux p q x y

private theorem assoc_aux : ∀ p q r : Fin 2, ∀ a b c : Fin 4,
    addB (addB (p,a) (q,b)) (r,c) = addB (p,a) (addB (q,b) (r,c)) := by decide

theorem addB_assoc (a b c : Boundary) :
    addB (addB a b) c = addB a (addB b c) := by
  obtain ⟨p,x⟩ := a; obtain ⟨q,y⟩ := b; obtain ⟨r,z⟩ := c
  exact assoc_aux p q r x y z

private theorem comm_aux : ∀ p q : Fin 2, ∀ a b : Fin 4,
    addB (p,a) (q,b) = addB (q,b) (p,a) := by decide

theorem addB_comm (a b : Boundary) : addB a b = addB b a := by
  obtain ⟨p,x⟩ := a; obtain ⟨q,y⟩ := b
  exact comm_aux p q x y

def zeroB : Boundary := (0,0)
private theorem zero_aux : ∀ p : Fin 2, ∀ a : Fin 4, addB (p,a) zeroB = (p,a) := by decide

theorem addB_zero (a : Boundary) : addB a zeroB = a := by
  obtain ⟨p,x⟩ := a; exact zero_aux p x

private theorem cancel_aux : ∀ p q r : Fin 2, ∀ a b c : Fin 4,
    (addB (p,a) (q,b) = addB (p,a) (r,c)) → (q,b)=(r,c) := by decide

theorem addB_cancel (a b c : Boundary) : (addB a b = addB a c) → b=c := by
  obtain ⟨p,x⟩ := a; obtain ⟨q,y⟩ := b; obtain ⟨r,z⟩ := c
  exact cancel_aux p q r x y z

def bx (a b : Bool) : Bool := Bool.xor a b
-- Forgetting the sign charge is sound once a flexible interior vertex exists.
def forget (a f : Bool) : Bool := if f then false else a

theorem forget_join : ∀ a b f g : Bool,
    forget (bx (forget a f) (forget b g)) (f || g) =
      forget (bx a b) (f || g) := by decide

theorem forget_shift : ∀ a f s : Bool,
    forget (bx (forget a f) s) f = forget (bx a s) f := by decide

-- All joins use a single common final target. This is the exact witness
-- relation (not a join of partially accumulated target values).
def Rel := Fin 4 → Boundary → Prop

def join (A B : Rel) : Rel := fun t x =>
  ∃ a b, A t a ∧ B t b ∧ addB a b = x

theorem join_mono {A A' B B' : Rel}
    (ha : ∀ t a, A t a → A' t a) (hb : ∀ t b, B t b → B' t b) :
    ∀ t x, join A B t x → join A' B' t x := by
  intro t x h
  obtain ⟨a,b,ha0,hb0,hx⟩ := h
  exact ⟨a,b,ha t a ha0,hb t b hb0,hx⟩

theorem join_assoc (A B C : Rel) (t : Fin 4) (x : Boundary) :
    join (join A B) C t x ↔ join A (join B C) t x := by
  constructor
  · intro h
    obtain ⟨ab,c,⟨a,b,ha,hb,hab⟩,hc,hx⟩ := h
    exact ⟨a,addB b c,ha,⟨b,c,hb,hc,rfl⟩,by rw [← addB_assoc,hab,hx]⟩
  · intro h
    obtain ⟨a,bc,ha,⟨b,c,hb,hc,hbc⟩,hx⟩ := h
    exact ⟨addB a b,c,⟨a,b,ha,hb,rfl⟩,hc,by rw [addB_assoc,hbc,hx]⟩

def R2 := Fin 4 → Fin 4 → Boundary → Boundary → Prop

def attachRight (A : R2) (B : Rel) : R2 := fun s t x y =>
  ∃ b c, A s t x b ∧ B t c ∧ addB b c = y

theorem attach_mono {A A' : R2} {B B' : Rel}
    (ha : ∀ s t x y, A s t x y → A' s t x y)
    (hb : ∀ t y, B t y → B' t y) :
    ∀ s t x y, attachRight A B s t x y → attachRight A' B' s t x y := by
  intro s t x y h
  obtain ⟨b,c,hab,hbc,hy⟩ := h
  exact ⟨b,c,ha s t x b hab,hb t c hbc,hy⟩

theorem attach_join (A : R2) (B C : Rel) (s t : Fin 4) (x y : Boundary) :
    attachRight (attachRight A B) C s t x y ↔ attachRight A (join B C) s t x y := by
  constructor
  · intro h
    obtain ⟨ab,c,⟨a,b,ha,hb,hab⟩,hc,hy⟩ := h
    exact ⟨a,addB b c,ha,⟨b,c,hb,hc,rfl⟩,by rw [← addB_assoc,hab,hy]⟩
  · intro h
    obtain ⟨a,bc,ha,⟨b,c,hb,hc,hbc⟩,hy⟩ := h
    exact ⟨addB a b,c,⟨a,b,ha,hb,rfl⟩,hc,by rw [addB_assoc,hbc,hy]⟩

#print axioms exact_add
#print axioms addB_assoc
#print axioms addB_comm
#print axioms addB_zero
#print axioms addB_cancel
#print axioms forget_join
#print axioms forget_shift
#print axioms join_mono
#print axioms join_assoc
#print axioms attach_mono
#print axioms attach_join
end WidthGlue20
