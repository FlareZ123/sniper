import Std
/- Abstract projection lemma for the Cartesian guard envelope.
   R and O are the two sources' neighborhoods in the target A. -/
namespace Pivot101
variable {A B C : Type}

def Two {α : Type} (P : α → Prop) := ∃ i j, i ≠ j ∧ P i ∧ P j

def Extend (R : B → A → Prop) (Y : A → B → Prop) (x : A) (s : B) : Prop :=
  ¬R s x ∧ ∃ r, Y x r ∧ ∀ a, R r a → R s a

def Good (R : B → A → Prop) (O : C → A → Prop)
    (Y : A → B → Prop) (Z : A → C → Prop) (w : B) (a : A) : Prop :=
  ¬R w a ∧ ∀ x, R w x →
    Two (fun i => R i a ∧ Y x i) ∧ ∃ j, O j a ∧ Z x j

theorem contains (R : B → A → Prop) (Y : A → B → Prop)
    (safe : ∀ x r, Y x r → ¬R r x) (x : A) (r : B) (h : Y x r) :
    Extend R Y x r := ⟨safe x r h,r,h,fun _ e => e⟩

theorem upward (R : B → A → Prop) (Y : A → B → Prop)
    (x : A) (r s : B) (h : Extend R Y x r)
    (sub : ∀ a, R r a → R s a) (avoid : ¬R s x) :
    Extend R Y x s := by
  obtain ⟨_,i,u,e⟩ := h
  exact ⟨avoid,i,u,fun a f => sub a (e a f)⟩

theorem monotone_good (R : B → A → Prop) (O : C → A → Prop)
    (Y : A → B → Prop) (Z : A → C → Prop)
    (sy : ∀ x r, Y x r → ¬R r x) (sz : ∀ x r, Z x r → ¬O r x)
    (w : B) (a : A) (g : Good R O Y Z w a) :
    Good R O (Extend R Y) (Extend O Z) w a := by
  refine ⟨g.1,?_⟩
  intro x h
  obtain ⟨⟨i,j,ne,⟨e,u⟩,⟨f,v⟩⟩,k,m,n⟩ := g.2 x h
  exact ⟨⟨i,j,ne,⟨e,contains R Y sy x i u⟩,f,contains R Y sy x j v⟩,
         k,m,contains O Z sz x k n⟩

theorem product_transfer (R : B → A → Prop) (O : C → A → Prop)
    (Y : A → B → Prop) (Z : A → C → Prop) (X : B → C → A → Prop)
    (sy : ∀ x r, Y x r → ¬R r x) (sz : ∀ x r, Z x r → ¬O r x)
    (start : ∀ w v a, X w v a → Good R O Y Z w a ∧ Good O R Z Y v a)
    (ordinary : ∀ x r w v, Y x r → R w x → ∃ a, R r a ∧ X w v a)
    (x : A) (s w : B) (v : C) (h : Extend R Y x s) (g : R w x) :
    ∃ a, R s a ∧ Good R O (Extend R Y) (Extend O Z) w a ∧
                  Good O R (Extend O Z) (Extend R Y) v a := by
  obtain ⟨_,r,u,e⟩ := h
  obtain ⟨a,d,t⟩ := ordinary x r w v u g
  obtain ⟨a1,a2⟩ := start w v a t
  exact ⟨a,e a d,monotone_good R O Y Z sy sz w a a1,
                   monotone_good O R Z Y sz sy v a a2⟩

theorem two_left [Nonempty C] (P : A → Prop) (O : C → A → Prop)
    (cover : ∀ a, ∃ v, O v a) (reply : ∀ v, ∃ a, P a ∧ ¬O v a) :
    Two P := by
  obtain ⟨v⟩ := ‹Nonempty C›
  obtain ⟨a,h,_⟩ := reply v
  obtain ⟨w,e⟩ := cover a
  obtain ⟨b,t,f⟩ := reply w
  exact ⟨a,b,fun g => f (g ▸ e),h,t⟩

theorem footprint (t d : Nat) (low : 1 ≤ t) (high : t < d)
    (h : d=3 ∨ d=4) (noOne : t ≠ 1) (noThree : d=4 → t ≠ 3) : t=2 := by omega
#print axioms contains
#print axioms upward
#print axioms monotone_good
#print axioms product_transfer
#print axioms two_left
#print axioms footprint
end Pivot101
