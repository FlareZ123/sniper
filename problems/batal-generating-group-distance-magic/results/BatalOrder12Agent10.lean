import Std

namespace BatalOrder12
abbrev V := Fin 12
abbrev Gamma := Fin 2 × Fin 6

def nbrs (v : V) : List V :=
  match v.val with
  | 0 => [1,2,4,5,8]
  | 1 => [0,3,8,10]
  | 2 => [0,4,7,10]
  | 3 => [1,4,7,9]
  | 4 => [0,2,3,5,10]
  | 5 => [0,4,6,11]
  | 6 => [5,7,10]
  | 7 => [2,3,6,10]
  | 8 => [0,1,9,11]
  | 9 => [3,8,11]
  | 10 => [1,2,4,6,7]
  | _ => [5,8,9]

def Adj (v w : V) : Prop := w ∈ nbrs v
instance (v w : V) : Decidable (Adj v w) := inferInstanceAs (Decidable (w ∈ nbrs v))

theorem simple_graph : (∀ v : V, ¬ Adj v v) ∧ (∀ v w : V, Adj v w ↔ Adj w v) ∧ (∀ v : V, (nbrs v).Nodup) := by decide

def label (v : V) : Nat := v.val + 1

theorem ordinary_distance_magic :
  (∀ v : V, 1 ≤ label v ∧ label v ≤ 12) ∧
  (∀ v w : V, label v = label w → v = w) ∧
  (∀ t : Fin 12, ∃ v : V, label v = t.val + 1) ∧
  (∀ v : V, ((nbrs v).map label).sum = 25) := by decide

def bsum (x : V → Bool) (v : V) : Bool := (nbrs v).foldr (fun w a => Bool.xor (x w) a) false

def BMagic (x : V → Bool) : Prop := ∀ v : V, bsum x v = bsum x 0

def oddLabel (v : V) : Bool := v.val % 2 == 0

-- A propositional consequence of the 11 exact binary equations.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 5000000 in
set_option synthInstance.maxHeartbeats 5000000 in
set_option synthInstance.maxSize 100000 in
set_option maxSynthPendingDepth 100 in
theorem scalar_equations : ∀ (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool),
  (Bool.xor x0 (Bool.xor x3 (Bool.xor x8 (Bool.xor x10 (false)))) = Bool.xor x1 (Bool.xor x2 (Bool.xor x4 (Bool.xor x5 (Bool.xor x8 (false)))))) →
  (Bool.xor x0 (Bool.xor x4 (Bool.xor x7 (Bool.xor x10 (false)))) = Bool.xor x1 (Bool.xor x2 (Bool.xor x4 (Bool.xor x5 (Bool.xor x8 (false)))))) →
  (Bool.xor x1 (Bool.xor x4 (Bool.xor x7 (Bool.xor x9 (false)))) = Bool.xor x1 (Bool.xor x2 (Bool.xor x4 (Bool.xor x5 (Bool.xor x8 (false)))))) →
  (Bool.xor x0 (Bool.xor x2 (Bool.xor x3 (Bool.xor x5 (Bool.xor x10 (false))))) = Bool.xor x1 (Bool.xor x2 (Bool.xor x4 (Bool.xor x5 (Bool.xor x8 (false)))))) →
  (Bool.xor x0 (Bool.xor x4 (Bool.xor x6 (Bool.xor x11 (false)))) = Bool.xor x1 (Bool.xor x2 (Bool.xor x4 (Bool.xor x5 (Bool.xor x8 (false)))))) →
  (Bool.xor x5 (Bool.xor x7 (Bool.xor x10 (false))) = Bool.xor x1 (Bool.xor x2 (Bool.xor x4 (Bool.xor x5 (Bool.xor x8 (false)))))) →
  (Bool.xor x2 (Bool.xor x3 (Bool.xor x6 (Bool.xor x10 (false)))) = Bool.xor x1 (Bool.xor x2 (Bool.xor x4 (Bool.xor x5 (Bool.xor x8 (false)))))) →
  (Bool.xor x0 (Bool.xor x1 (Bool.xor x9 (Bool.xor x11 (false)))) = Bool.xor x1 (Bool.xor x2 (Bool.xor x4 (Bool.xor x5 (Bool.xor x8 (false)))))) →
  (Bool.xor x3 (Bool.xor x8 (Bool.xor x11 (false))) = Bool.xor x1 (Bool.xor x2 (Bool.xor x4 (Bool.xor x5 (Bool.xor x8 (false)))))) →
  (Bool.xor x1 (Bool.xor x2 (Bool.xor x4 (Bool.xor x6 (Bool.xor x7 (false))))) = Bool.xor x1 (Bool.xor x2 (Bool.xor x4 (Bool.xor x5 (Bool.xor x8 (false)))))) →
  (Bool.xor x5 (Bool.xor x8 (Bool.xor x9 (false))) = Bool.xor x1 (Bool.xor x2 (Bool.xor x4 (Bool.xor x5 (Bool.xor x8 (false)))))) →
  x1 = false ∧ x2 = x0 ∧ x3 = false ∧ x4 = x0 ∧ x5 = false ∧ x6 = x0 ∧ x7 = false ∧ x8 = x0 ∧ x9 = false ∧ x10 = x0 ∧ x11 = false := by decide

theorem binary_unique (x : V → Bool) (h : BMagic x) :
    ∀ v, x v = (x 0 && oddLabel v) := by
  have all := scalar_equations (x 0) (x 1) (x 2) (x 3) (x 4) (x 5) (x 6) (x 7) (x 8) (x 9) (x 10) (x 11)
    (h 1) (h 2) (h 3) (h 4) (h 5) (h 6) (h 7) (h 8) (h 9) (h 10) (h 11)
  intro v
  have hv : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 ∨ v = 11 := by
    have H : ∀ v : V, v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 ∨ v = 11 := by decide
    exact H v
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change x 0 = (x 0 && true)
    simp
  · change x 1 = (x 0 && false)
    simp [all]
  · change x 2 = (x 0 && true)
    simp [all]
  · change x 3 = (x 0 && false)
    simp [all]
  · change x 4 = (x 0 && true)
    simp [all]
  · change x 5 = (x 0 && false)
    simp [all]
  · change x 6 = (x 0 && true)
    simp [all]
  · change x 7 = (x 0 && false)
    simp [all]
  · change x 8 = (x 0 && true)
    simp [all]
  · change x 9 = (x 0 && false)
    simp [all]
  · change x 10 = (x 0 && true)
    simp [all]
  · change x 11 = (x 0 && false)
    simp [all]

def zero : Gamma := (0,0)
def add (a b : Gamma) : Gamma := (a.1+b.1, a.2+b.2)
def neg (a : Gamma) : Gamma := (0-a.1,0-a.2)
def p1 (a : Gamma) : Bool := a.1.val == 1
def p2 (a : Gamma) : Bool := a.2.val % 2 == 1

private theorem p1_add_aux : ∀ (a c : Fin 2) (b d : Fin 6), p1 (add (a,b) (c,d)) = Bool.xor (p1 (a,b)) (p1 (c,d)) := by decide
theorem p1_add (a b : Gamma) : p1 (add a b) = Bool.xor (p1 a) (p1 b) := p1_add_aux a.1 b.1 a.2 b.2
private theorem p2_add_aux : ∀ (a c : Fin 2) (b d : Fin 6), p2 (add (a,b) (c,d)) = Bool.xor (p2 (a,b)) (p2 (c,d)) := by decide
theorem p2_add (a b : Gamma) : p2 (add a b) = Bool.xor (p2 a) (p2 b) := p2_add_aux a.1 b.1 a.2 b.2

def gsum (f : V → Gamma) (l : List V) : Gamma := l.foldr (fun w a => add (f w) a) zero

def Magic (f : V → Gamma) : Prop := ∀ v, gsum f (nbrs v) = gsum f (nbrs 0)

theorem gsum_p1 (f : V → Gamma) (l : List V) :
  p1 (gsum f l) = l.foldr (fun w a => Bool.xor (p1 (f w)) a) false := by
  induction l with
  | nil => rfl
  | cons w l ih =>
    change p1 (add (f w) (gsum f l)) = Bool.xor (p1 (f w)) (l.foldr (fun w a => Bool.xor (p1 (f w)) a) false)
    rw [p1_add, ih]

theorem gsum_p2 (f : V → Gamma) (l : List V) :
  p2 (gsum f l) = l.foldr (fun w a => Bool.xor (p2 (f w)) a) false := by
  induction l with
  | nil => rfl
  | cons w l ih =>
    change p2 (add (f w) (gsum f l)) = Bool.xor (p2 (f w)) (l.foldr (fun w a => Bool.xor (p2 (f w)) a) false)
    rw [p2_add, ih]

theorem magic_proj1 (f : V → Gamma) (h : Magic f) : BMagic (p1 ∘ f) := by
  intro v
  have hv := congrArg p1 (h v)
  simpa [gsum_p1, bsum, Function.comp_def] using hv

theorem magic_proj2 (f : V → Gamma) (h : Magic f) : BMagic (p2 ∘ f) := by
  intro v
  have hv := congrArg p2 (h v)
  simpa [gsum_p2, bsum, Function.comp_def] using hv

-- A proper subgroup: the preimage of a line (possibly zero) in F2^2.
def InLine (a b : Bool) (g : Gamma) : Prop := ∃ c : Bool, p1 g = (a && c) ∧ p2 g = (b && c)
instance (a b : Bool) (g : Gamma) : Decidable (InLine a b g) := inferInstanceAs (Decidable (∃ c : Bool, p1 g = (a && c) ∧ p2 g = (b && c)))
theorem line_zero : ∀ a b : Bool, InLine a b zero := by decide
private theorem line_add_aux : ∀ (a b : Bool) (g1 h1 : Fin 2) (g2 h2 : Fin 6), InLine a b (g1,g2) → InLine a b (h1,h2) → InLine a b (add (g1,g2) (h1,h2)) := by decide
theorem line_add (a b : Bool) (g h : Gamma) : InLine a b g → InLine a b h → InLine a b (add g h) := line_add_aux a b g.1 h.1 g.2 h.2
private theorem line_neg_aux : ∀ (a b : Bool) (g1 : Fin 2) (g2 : Fin 6), InLine a b (g1,g2) → InLine a b (neg (g1,g2)) := by decide
theorem line_neg (a b : Bool) (g : Gamma) : InLine a b g → InLine a b (neg g) := line_neg_aux a b g.1 g.2
theorem line_proper (a b : Bool) : ∃ g : Gamma, ¬ InLine a b g := by
  cases a <;> cases b
  · exact ⟨(1,0), by decide⟩
  · exact ⟨(1,0), by decide⟩
  · exact ⟨(0,1), by decide⟩
  · exact ⟨(1,0), by decide⟩

-- Explicit inductive closure under the two group operations and zero.
inductive Generated (f : V → Gamma) : Gamma → Prop
  | label (v : V) : Generated f (f v)
  | zero : Generated f zero
  | add {g h : Gamma} : Generated f g → Generated f h → Generated f (add g h)
  | neg {g : Gamma} : Generated f g → Generated f (neg g)

theorem generated_in_line (f : V → Gamma) (a b : Bool)
    (hf : ∀ v, InLine a b (f v)) (g : Gamma) (h : Generated f g) : InLine a b g := by
  induction h with
  | label v => exact hf v
  | zero => exact line_zero a b
  | add _ _ h1 h2 => exact line_add a b _ _ h1 h2
  | neg _ ih => exact line_neg a b _ ih

theorem no_generating_magic_map (f : V → Gamma) (h : Magic f) : ¬ ∀ g, Generated f g := by
  let a := p1 (f 0)
  let b := p2 (f 0)
  have h1 := binary_unique (p1 ∘ f) (magic_proj1 f h)
  have h2 := binary_unique (p2 ∘ f) (magic_proj2 f h)
  have hf : ∀ v, InLine a b (f v) := by
    intro v
    exact ⟨oddLabel v, h1 v, h2 v⟩
  obtain ⟨g, hg⟩ := line_proper a b
  intro hall
  exact hg (generated_in_line f a b hf g (hall g))

-- The exact universal-negation witness, with the original definition of generation.
theorem counterexample :
    (∀ v : V, ((nbrs v).map label).sum = 25) ∧
    ¬ ∃ f : V → Gamma, Magic f ∧ (∀ g, Generated f g) := by
  refine ⟨ordinary_distance_magic.2.2.2, ?_⟩
  rintro ⟨f, hm, hg⟩
  exact no_generating_magic_map f hm hg

#print axioms simple_graph
#print axioms ordinary_distance_magic
#print axioms binary_unique
#print axioms no_generating_magic_map
#print axioms counterexample
end BatalOrder12
