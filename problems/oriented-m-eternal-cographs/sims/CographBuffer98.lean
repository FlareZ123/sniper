import Std

namespace CographBuffer98

-- A labelled placement is injective; a response moves each label along
-- one arc or leaves it stationary. Thus labels encode a legal matching.
def Winning (R V : Type) (arc : V → V → Prop) : Prop :=
  ∃ W : (R → V) → Prop, (∃ c, W c) ∧
    ∀ c, W c → Function.Injective c ∧
      ∀ a, (∀ r, c r ≠ a) → ∃ d, W d ∧
        (∃ r, d r = a) ∧ ∀ r, d r = c r ∨ arc (c r) (d r)

inductive Vertex {k : Nat} (P Q : Fin k → Type) where
  | root : Vertex P Q
  | p (i : Fin k) (x : P i) : Vertex P Q
  | q (i : Fin k) (x : Q i) : Vertex P Q

inductive Role (k : Nat) where
  | root : Role k
  | buffer : Role k
  | base (i : Fin k) : Role k
  deriving DecidableEq

structure State {k : Nat} (P Q : Fin k → Type) where
  p : ∀ i, P i
  j : Fin k
  q : Q j

def canonical {k : Nat} {P Q : Fin k → Type} (s : State P Q) :
    Role k → Vertex P Q
  | .root => .root
  | .buffer => .q s.j s.q
  | .base i => .p i (s.p i)

theorem canonical_injective {k : Nat} {P Q : Fin k → Type} (s : State P Q) :
    Function.Injective (canonical s) := by
  intro a b h
  cases a <;> cases b <;> simp [canonical] at h ⊢
  exact h.1

-- The three simultaneous moves form a permutation of the roles.
def rotate {k : Nat} (i : Fin k) : Role k → Role k
  | .root => .base i
  | .buffer => .root
  | .base j => if j = i then .buffer else .base j

def unrotate {k : Nat} (i : Fin k) : Role k → Role k
  | .root => .buffer
  | .buffer => .base i
  | .base j => if j = i then .root else .base j

theorem unrotate_rotate {k : Nat} (i : Fin k) (r : Role k) :
    unrotate i (rotate i r) = r := by
  cases r with
  | root => simp [rotate, unrotate]
  | buffer => rfl
  | base j => by_cases h : j = i <;> simp [rotate, unrotate, h]

theorem rotate_unrotate {k : Nat} (i : Fin k) (r : Role k) :
    rotate i (unrotate i r) = r := by
  cases r with
  | root => rfl
  | buffer => simp [rotate, unrotate]
  | base j => by_cases h : j = i <;> simp [rotate, unrotate, h]

theorem rotate_injective {k : Nat} (i : Fin k) : Function.Injective (rotate i) := by
  intro a b h
  have h' := congrArg (unrotate i) h
  simpa only [unrotate_rotate] using h'

theorem rotate_surjective {k : Nat} (i : Fin k) : Function.Surjective (rotate i) := by
  intro r
  exact ⟨unrotate i r, rotate_unrotate i r⟩

-- Change one P choice and the active Q choice; the other P guards stay.
def changeP {k : Nat} {P : Fin k → Type} (p : ∀ j, P j) (i : Fin k) (x : P i) :
    ∀ j, P j := fun j => if h : j = i then h ▸ x else p j

theorem changeP_here {k : Nat} {P : Fin k → Type} (p : ∀ j, P j) (i : Fin k) (x : P i) :
    changeP p i x i = x := by simp [changeP]

theorem changeP_else {k : Nat} {P : Fin k → Type} (p : ∀ j, P j) (i j : Fin k) (x : P i)
    (h : j ≠ i) : changeP p i x j = p j := by simp [changeP, h]

variable {k : Nat} {P Q : Fin k → Type}

-- Required arcs root -> P_i -> Q_i -> root; additional arcs are irrelevant.
def CyclicArcs (arc : Vertex P Q → Vertex P Q → Prop) : Prop :=
  (∀ i x, arc .root (.p i x)) ∧
  (∀ i x y, arc (.p i x) (.q i y)) ∧
  (∀ i y, arc (.q i y) .root)

theorem transition (arc : Vertex P Q → Vertex P Q → Prop) (h : CyclicArcs arc)
    (s t : State P Q) (i : Fin k) (hi : t.j = i)
    (hp : ∀ j, j ≠ i → t.p j = s.p j) (r : Role k) :
    canonical t (rotate i r) = canonical s r ∨
      arc (canonical s r) (canonical t (rotate i r)) := by
  rcases h with ⟨hroot, hpq, hq⟩
  cases r with
  | root => exact Or.inr (hroot i (t.p i))
  | buffer => exact Or.inr (hq s.j s.q)
  | base j =>
    by_cases hj : j = i
    · subst j
      subst i
      simp only [rotate, canonical]
      exact Or.inr (hpq t.j (s.p t.j) t.q)
    · apply Or.inl
      simp [rotate, hj, canonical, hp j hj]

-- Convert each canonical placement to actual Fin(k+2) labelled guards.
def roleOfFin (k : Nat) : Fin (k+2) → Role k :=
  Fin.cases .root (Fin.cases .buffer .base)

def finOfRole (k : Nat) : Role k → Fin (k+2)
  | .root => 0
  | .buffer => (0 : Fin (k+1)).succ
  | .base i => i.succ.succ

theorem finOfRole_roleOfFin (k : Nat) (a : Fin (k+2)) :
    finOfRole k (roleOfFin k a) = a := by
  refine Fin.cases ?_ (fun a' => ?_) a
  · rfl
  · refine Fin.cases ?_ (fun a'' => ?_) a'
    · rfl
    · simp [roleOfFin, finOfRole]

theorem roleOfFin_injective (k : Nat) : Function.Injective (roleOfFin k) := by
  intro a b h
  have h' := congrArg (finOfRole k) h
  simpa only [finOfRole_roleOfFin] using h'

theorem roleOfFin_surjective (k : Nat) : Function.Surjective (roleOfFin k) := by
  intro r
  cases r with
  | root => exact ⟨0, rfl⟩
  | buffer => exact ⟨(0 : Fin (k+1)).succ, rfl⟩
  | base i => exact ⟨i.succ.succ, by simp [roleOfFin]⟩

-- The invariant may relabel the roles after any simultaneous move.
theorem shared_buffer (arc : Vertex P Q → Vertex P Q → Prop)
    (h : CyclicArcs arc) (p0 : ∀ i, P i) (q0 : ∀ i, Q i) (j0 : Fin k) :
    Winning (Fin (k+2)) (Vertex P Q) arc := by
  let W : (Fin (k+2) → Vertex P Q) → Prop := fun c =>
    ∃ (s : State P Q) (f : Fin (k+2) → Role k),
      Function.Injective f ∧ Function.Surjective f ∧ c = canonical s ∘ f
  refine ⟨W, ?_, ?_⟩
  · exact ⟨canonical ⟨p0,j0,q0 j0⟩ ∘ roleOfFin k,
      ⟨⟨p0,j0,q0 j0⟩,roleOfFin k,roleOfFin_injective k,roleOfFin_surjective k,rfl⟩⟩
  · intro c hc
    rcases hc with ⟨s,f,hfi,hfs,rfl⟩
    refine ⟨fun a b hab => hfi (canonical_injective s hab), ?_⟩
    intro a ha
    cases a with
    | root =>
      rcases hfs .root with ⟨r,hr⟩
      exact False.elim (ha r (by simp [hr,canonical]))
    | p i x =>
      let t : State P Q := ⟨changeP s.p i x,i,q0 i⟩
      let g := rotate i ∘ f
      have gi : Function.Injective g := fun a b hab => hfi (rotate_injective i hab)
      have gs : Function.Surjective g := by
        intro r
        rcases rotate_surjective i r with ⟨r',hr'⟩
        rcases hfs r' with ⟨u,hu⟩
        exact ⟨u,by simp [g,Function.comp_def,hu,hr']⟩
      refine ⟨canonical t ∘ g,⟨t,g,gi,gs,rfl⟩,?_,?_⟩
      · rcases gs (.base i) with ⟨r,hr⟩
        exact ⟨r,by simp [hr,canonical,t,changeP_here]⟩
      · intro r
        exact transition arc h s t i rfl (fun j hj => changeP_else s.p i j x hj) (f r)
    | q i y =>
      let t : State P Q := ⟨s.p,i,y⟩
      let g := rotate i ∘ f
      have gi : Function.Injective g := fun a b hab => hfi (rotate_injective i hab)
      have gs : Function.Surjective g := by
        intro r
        rcases rotate_surjective i r with ⟨r',hr'⟩
        rcases hfs r' with ⟨u,hu⟩
        exact ⟨u,by simp [g,Function.comp_def,hu,hr']⟩
      refine ⟨canonical t ∘ g,⟨t,g,gi,gs,rfl⟩,?_,?_⟩
      · rcases gs .buffer with ⟨r,hr⟩
        exact ⟨r,by simp [hr,canonical,t]⟩
      · intro r
        exact transition arc h s t i rfl (fun _ _ => rfl) (f r)

#print axioms shared_buffer
end CographBuffer98
