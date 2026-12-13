import Std
import Std.Tactic
set_option maxHeartbeats 5000000
set_option maxRecDepth 20000
namespace OrbitFiber8

structure Lat (A : Type) where
  le : A → A → Prop
  refl : ∀ a, le a a
  trans : ∀ {a b c}, le a b → le b c → le a c
  antisymm : ∀ {a b}, le a b → le b a → a=b
  meet : A → A → A
  join : A → A → A
  ml : ∀ a b, le (meet a b) a
  mr : ∀ a b, le (meet a b) b
  mg : ∀ {a b c}, le c a → le c b → le c (meet a b)
  jl : ∀ a b, le a (join a b)
  jr : ∀ a b, le b (join a b)
  jltr : ∀ {a b c}, le a c → le b c → le (join a b) c

def Modular {A : Type} (L : Lat A) : Prop :=
  ∀ x y z, L.le x z → L.join x (L.meet y z)=L.meet (L.join x y) z

def Distributive {A : Type} (L : Lat A) : Prop :=
  ∀ x y z, L.meet x (L.join y z)=L.join (L.meet x y) (L.meet x z)

namespace Lat
variable {A : Type} (L : Lat A)
theorem meet_eq_left {a b : A} (h : L.le a b) : L.meet a b=a := L.antisymm (L.ml _ _) (L.mg (L.refl _) h)
theorem meet_eq_right {a b : A} (h : L.le b a) : L.meet a b=b := L.antisymm (L.mr _ _) (L.mg h (L.refl _))
theorem join_eq_left {a b : A} (h : L.le b a) : L.join a b=a := L.antisymm (L.jltr (L.refl _) h) (L.jl _ _)
theorem join_eq_right {a b : A} (h : L.le a b) : L.join a b=b := L.antisymm (L.jltr h (L.refl _)) (L.jr _ _)
theorem meet_comm (a b : A) : L.meet a b=L.meet b a := L.antisymm (L.mg (L.mr _ _) (L.ml _ _)) (L.mg (L.mr _ _) (L.ml _ _))
theorem join_comm (a b : A) : L.join a b=L.join b a := L.antisymm (L.jltr (L.jr _ _) (L.jl _ _)) (L.jltr (L.jr _ _) (L.jl _ _))
theorem meet_idem (a : A) : L.meet a a=a := L.meet_eq_left (L.refl _)
theorem join_idem (a : A) : L.join a a=a := L.join_eq_left (L.refl _)
theorem absorption (a b : A) : L.join a (L.meet b a)=a := L.join_eq_left (L.mr _ _)
theorem dist_mod (d : Distributive L) : Modular L := by
  intro x y z E
  rw [L.meet_comm (L.join x y) z,d,L.meet_eq_right E,L.meet_comm z y]
end Lat

section Fiber
variable {H C : Type} (A : Lat H) (B : Lat C) (b : H→C)
variable (mono : ∀ {h k}, A.le h k → B.le (b h) (b k))

structure FPair where
  h : H
  c : C
  good : B.le (b h) c

variable {A B b}
theorem pair_ext {x y : FPair B b} (hh : x.h=y.h) (hc : x.c=y.c) : x=y := by
  cases x; cases y; simp_all

variable (A B b)
def fle (x y : FPair B b) : Prop := A.le x.h y.h ∧ B.le x.c y.c

def fm (x y : FPair B b) : FPair B b :=
  ⟨A.meet x.h y.h,B.meet x.c y.c,B.mg (B.trans (mono (A.ml _ _)) x.good) (B.trans (mono (A.mr _ _)) y.good)⟩

def fj (x y : FPair B b) : FPair B b :=
  ⟨A.join x.h y.h,B.join (B.join x.c y.c) (b (A.join x.h y.h)),B.jr _ _⟩

def fiber : Lat (FPair B b) where
  le := fle A B b
  refl := fun x=>⟨A.refl _,B.refl _⟩
  trans := fun X Y=>⟨A.trans X.1 Y.1,B.trans X.2 Y.2⟩
  antisymm := fun X Y=>pair_ext (A.antisymm X.1 Y.1) (B.antisymm X.2 Y.2)
  meet := fm A B b mono
  join := fj A B b
  ml := fun x y=>⟨A.ml _ _,B.ml _ _⟩
  mr := fun x y=>⟨A.mr _ _,B.mr _ _⟩
  mg := fun X Y=>⟨A.mg X.1 Y.1,B.mg X.2 Y.2⟩
  jl := fun x y=>⟨A.jl _ _,B.trans (B.jl _ _) (B.jl _ _)⟩
  jr := fun x y=>⟨A.jr _ _,B.trans (B.jr _ _) (B.jl _ _)⟩
  jltr := by
    intro x y z X Y
    have H := A.jltr X.1 Y.1
    exact ⟨H,B.jltr (B.jltr X.2 Y.2) (B.trans (mono H) z.good)⟩

def minPair (h : H) : FPair B b := ⟨h,b h,B.refl _⟩
def preservesJoin : Prop := ∀ h k, b (A.join h k)=B.join (b h) (b k)

-- Modularity forces the commutator-span map to preserve joins. No rank theorem needed.
theorem modular_forces_join (mod : Modular (fiber A B b mono)) : preservesJoin A B b := by
  intro h k
  let x := minPair B b h
  let y := minPair B b k
  let z : FPair B b := ⟨h,b (A.join h k),mono (A.jl _ _)⟩
  have E := mod x y z ⟨A.refl _,mono (A.jl _ _)⟩
  have L := congrArg FPair.c E
  change B.join (B.join (b h) (B.meet (b k) (b (A.join h k)))) (b (A.join h (A.meet k h))) =
    B.meet (B.join (B.join (b h) (b k)) (b (A.join h k))) (b (A.join h k)) at L
  rw [B.meet_eq_left (mono (A.jr h k)),A.absorption h k,B.join_eq_left (B.jl (b h) (b k)),
    B.join_eq_right (B.jltr (mono (A.jl h k)) (mono (A.jr h k))),B.meet_idem] at L
  exact L.symm

theorem join_c (pres : preservesJoin A B b) (x y : FPair B b) : (fj A B b x y).c=B.join x.c y.c := by
  change B.join (B.join x.c y.c) (b (A.join x.h y.h))=B.join x.c y.c
  rw [pres x.h y.h]
  exact B.join_eq_left (B.jltr (B.trans x.good (B.jl _ _)) (B.trans y.good (B.jr _ _)))

theorem modular_suffices (hmod : Modular A) (cmod : Modular B) (pres : preservesJoin A B b) : Modular (fiber A B b mono) := by
  intro x y z E
  apply pair_ext
  · exact hmod x.h y.h z.h E.1
  · change (fj A B b x (fm A B b mono y z)).c=(fm A B b mono (fj A B b x y) z).c
    rw [join_c A B b pres]
    change B.join x.c (B.meet y.c z.c)=B.meet (fj A B b x y).c z.c
    rw [join_c A B b pres]
    exact cmod x.c y.c z.c E.2

theorem distributive_suffices (hdist : Distributive A) (cdist : Distributive B) (pres : preservesJoin A B b) : Distributive (fiber A B b mono) := by
  intro x y z
  apply pair_ext
  · exact hdist x.h y.h z.h
  · change B.meet x.c (fj A B b y z).c=(fj A B b (fm A B b mono x y) (fm A B b mono x z)).c
    rw [join_c A B b pres,join_c A B b pres]
    exact cdist x.c y.c z.c

theorem distributive_forces_join (d : Distributive (fiber A B b mono)) : preservesJoin A B b :=
  modular_forces_join A B b mono ((fiber A B b mono).dist_mod d)

#print axioms fiber
#print axioms modular_forces_join
#print axioms modular_suffices
#print axioms distributive_suffices
#print axioms distributive_forces_join
end Fiber
end OrbitFiber8

namespace OrbitFiber8.Free3
def label (a : Fin 14) : Nat × Nat × Nat := (#[(0,0,0), (0,1,0), (0,2,0), (0,3,0), (1,0,0), (1,1,0), (1,1,1), (1,2,0), (1,2,1), (1,3,1), (2,0,0), (2,1,1), (2,2,2), (3,0,0)]).getD a.val (0,0,0)
def valid (a : Nat × Nat × Nat) : Prop := let (u,w,i) := a; u≤3 ∧ w≤3 ∧ i≤u ∧ i≤w ∧ u+w≤3+i ∧ (u=2 → i=w) ∧ (u=3 → w=0)
instance (a : Nat × Nat × Nat) : Decidable (valid a) := by unfold valid; infer_instance
def le (a b : Fin 14) : Prop :=
  let (u,w,i) := label a
  let (v,x,j) := label b
  u≤v ∧ w≥x ∧ u-i≤v-j ∧ w-i≥x-j
instance (a b : Fin 14) : Decidable (le a b) := by unfold le; infer_instance
def IsJoin (a b j : Fin 14) : Prop := le a j ∧ le b j ∧ ∀ k, le a k → le b k → le j k
instance (a b j : Fin 14) : Decidable (IsJoin a b j) := by unfold IsJoin; infer_instance
theorem labels_valid : ∀ a, valid (label a) := by decide +kernel
theorem labels_injective : ∀ a b, label a=label b → a=b := by decide +kernel
theorem labels_complete : ∀ (u w i : Fin 4), valid (u.val,w.val,i.val) → ∃ a : Fin 14, label a=(u.val,w.val,i.val) := by decide +kernel
theorem order : (∀ a, le a a) ∧ (∀ a b c, le a b → le b c → le a c) ∧ (∀ a b, le a b → le b a → a=b) := by decide +kernel
theorem no_join : ¬ ∃ j, IsJoin 9 2 j := by decide +kernel
#print axioms labels_valid
#print axioms labels_injective
#print axioms labels_complete
#print axioms order
#print axioms no_join
end OrbitFiber8.Free3

namespace OrbitFiber8.Rank2
def label (a : Fin 16) : Nat × Nat × Nat × Nat := (#[(0,0,0,0), (0,0,1,0), (0,0,2,0), (0,1,0,0), (0,1,1,0), (0,1,1,1), (0,1,2,1), (0,2,0,0), (0,2,1,1), (0,2,2,2), (1,0,0,0), (1,0,1,0), (1,0,2,0), (1,1,1,1), (1,1,2,1), (1,2,2,2)]).getD a.val (0,0,0,0)
def valid (a : Nat × Nat × Nat × Nat) : Prop := let (e,u,t,j) := a; e≤1 ∧ u≤2 ∧ t≤2 ∧ j≤u ∧ j≤t ∧ u+t≤2+j ∧ (e=1 → j=u)
instance (a : Nat × Nat × Nat × Nat) : Decidable (valid a) := by unfold valid; infer_instance
def le (a b : Fin 16) : Prop :=
  let (e,u,t,j) := label a
  let (f,v,s,k) := label b
  e≤f ∧ u≤v ∧ t≤s ∧ j≤k ∧ u+t-j≤v+s-k
instance (a b : Fin 16) : Decidable (le a b) := by unfold le; infer_instance
def IsJoin (a b j : Fin 16) : Prop := le a j ∧ le b j ∧ ∀ k, le a k → le b k → le j k
instance (a b j : Fin 16) : Decidable (IsJoin a b j) := by unfold IsJoin; infer_instance
theorem labels_valid : ∀ a, valid (label a) := by decide +kernel
theorem labels_injective : ∀ a b, label a=label b → a=b := by decide +kernel
theorem labels_complete : ∀ (e : Fin 2) (u t j : Fin 3), valid (e.val,u.val,t.val,j.val) → ∃ a : Fin 16, label a=(e.val,u.val,t.val,j.val) := by decide +kernel
theorem order : (∀ a, le a a) ∧ (∀ a b c, le a b → le b c → le a c) ∧ (∀ a b, le a b → le b a → a=b) := by decide +kernel
theorem no_join : ¬ ∃ j, IsJoin 3 1 j := by decide +kernel
#print axioms labels_valid
#print axioms labels_injective
#print axioms labels_complete
#print axioms order
#print axioms no_join
end OrbitFiber8.Rank2
