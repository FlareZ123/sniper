import Lean

namespace DominationGraph

/-- Weighted enumeration of all order-preserving sublists, one per subset if the
    ambient vertex list has no repetitions. -/
def ws {α : Type} (x : Rat) (l : List α) (f : List α → Rat) : Rat :=
  match l with
  | [] => f []
  | a::l => ws x l f + x * ws x l (fun s => f (a::s))

theorem ws_congr {α : Type} (x : Rat) (l : List α) (f g : List α → Rat)
    (h : ∀ s, s.Sublist l → f s = g s) : ws x l f = ws x l g := by
  induction l generalizing f g with
  | nil => exact h [] (.slnil)
  | cons a l ih =>
    rw [ws, ws]
    rw [ih f g (fun s hs => h s (.cons a hs))]
    rw [ih (fun s => f (a::s)) (fun s => g (a::s)) (fun s hs => h (a::s) (.cons_cons a hs))]

theorem ws_append {α : Type} (x : Rat) (l r : List α) (f : List α → Rat) :
    ws x (l++r) f = ws x l (fun s => ws x r (fun t => f (s++t))) := by
  induction l generalizing f with
  | nil => rfl
  | cons a l ih =>
    simp only [List.cons_append, ws, ih]

theorem ws_map {α β : Type} (x : Rat) (l : List α) (g : α → β) (f : List β → Rat) :
    ws x (l.map g) f = ws x l (fun s => f (s.map g)) := by
  induction l generalizing f with
  | nil => rfl
  | cons a l ih => simp only [List.map_cons, ws, ih]

theorem ws_mul {α : Type} (x c : Rat) (l : List α) (f : List α → Rat) :
    ws x l (fun s => c * f s) = c * ws x l f := by
  induction l generalizing f with
  | nil => rfl
  | cons a l ih =>
    simp only [ws, ih]
    grind

theorem ws_mul_right {α : Type} (x c : Rat) (l : List α) (f : List α → Rat) :
    ws x l (fun s => f s * c) = ws x l f * c := by
  have h := ws_mul x c l f
  simpa only [Rat.mul_comm] using h

theorem ws_add {α : Type} (x : Rat) (l : List α) (f g : List α → Rat) :
    ws x l (fun s => f s + g s) = ws x l f + ws x l g := by
  induction l generalizing f g with
  | nil => rfl
  | cons a l ih =>
    simp only [ws, ih]
    grind

theorem ws_zero {α : Type} (x : Rat) (l : List α) : ws x l (fun _ => 0) = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [ws, ih]; grind

theorem ws_const {α : Type} (x c : Rat) (l : List α) :
    ws x l (fun _ => c) = c * (1+x)^l.length := by
  induction l with
  | nil => simp only [ws, List.length_nil, Rat.pow_zero, Rat.mul_one]
  | cons a l ih =>
    simp only [ws, ih, List.length_cons, Rat.pow_succ]
    grind

noncomputable def ind (P : Prop) : Rat := by classical exact if P then 1 else 0

theorem ind_true : ind True = 1 := by simp [ind]
theorem ind_false : ind False = 0 := by simp [ind]
theorem ind_and (P Q : Prop) : ind (P ∧ Q) = ind P * ind Q := by
  classical
  by_cases hp : P <;> by_cases hq : Q <;> simp [ind,hp,hq] <;> grind

theorem ind_congr {P Q : Prop} (h : P ↔ Q) : ind P = ind Q := by rw [propext h]

theorem ws_prod {α β : Type} (x : Rat) (l : List α) (r : List β)
    (f : List α → Rat) (g : List β → Rat) :
    ws x l (fun s => ws x r (fun t => f s * g t)) = ws x l f * ws x r g := by
  simp only [ws_mul]
  exact ws_mul_right x _ l f

structure FG where
  V : Type
  verts : List V
  complete : ∀ v : V, v ∈ verts
  nodup : verts.Nodup
  adj : V → V → Prop
  symm : ∀ {u v}, adj u v → adj v u
  loopless : ∀ v, ¬ adj v v

def domBy (G : FG) (S : List G.V) (v : G.V) : Prop :=
  v ∈ S ∨ ∃ u, u ∈ S ∧ G.adj u v

def good (G : FG) (R : G.V → Prop) (S : List G.V) : Prop :=
  ∀ v, R v ∨ domBy G S v

noncomputable def eval (G : FG) (R : G.V → Prop) (x : Rat) : Rat :=
  ws x G.verts (fun S => ind (good G R S))

noncomputable def D (G : FG) (x : Rat) : Rat := eval G (fun _ => False) x

inductive Reach (G : FG) : G.V → G.V → Prop
  | refl (v : G.V) : Reach G v v
  | step {a b c : G.V} : G.adj a b → Reach G b c → Reach G a c

theorem Reach.trans {G : FG} {a b c : G.V} (h : Reach G a b) (k : Reach G b c) : Reach G a c := by
  induction h with
  | refl => exact k
  | step h r ih => exact .step h (ih k)

theorem Reach.symm {G : FG} {a b : G.V} (h : Reach G a b) : Reach G b a := by
  induction h with
  | refl => exact .refl _
  | step e _ ih => exact ih.trans (.step (G.symm e) (.refl _))

def Connected (G : FG) : Prop := Nonempty G.V ∧ ∀ a b, Reach G a b

def MarkAccessible (G : FG) (R : G.V → Prop) : Prop := ∀ v, ∃ u, R u ∧ Reach G v u

end DominationGraph
