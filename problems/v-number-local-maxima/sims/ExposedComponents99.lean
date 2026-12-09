import Std

namespace ExposedComponents99

variable {V : Type}

-- A list of vertex types represents distinguishable occurrences, including repeats.
def endpoints (es : List (V × V)) : List V :=
  es.flatMap (fun p => [p.1, p.2])

def Perfect (adj : V → V → Prop) (xs : List V) : Prop :=
  ∃ es : List (V × V), (endpoints es).Perm xs ∧ ∀ e ∈ es, adj e.1 e.2

def Exposes (adj : V → V → Prop) (xs : List V) (x : V) : Prop :=
  ∃ ys : List V, xs.Perm (x :: ys) ∧ Perfect adj ys

theorem perfect_nil (adj : V → V → Prop) : Perfect adj [] := by
  refine ⟨[], List.Perm.nil, ?_⟩
  simp

theorem perfect_perm {adj : V → V → Prop} {xs ys : List V}
    (h : Perfect adj xs) (p : xs.Perm ys) : Perfect adj ys := by
  obtain ⟨es, hp, he⟩ := h
  exact ⟨es, hp.trans p, he⟩

theorem perfect_append {adj : V → V → Prop} {xs ys : List V}
    (h₁ : Perfect adj xs) (h₂ : Perfect adj ys) : Perfect adj (xs ++ ys) := by
  obtain ⟨es, ep, eh⟩ := h₁
  obtain ⟨fs, fp, fh⟩ := h₂
  refine ⟨es ++ fs, ?_, ?_⟩
  · simpa [endpoints, List.flatMap_append] using ep.append fp
  · intro e he
    rcases List.mem_append.mp he with h | h
    · exact eh e h
    · exact fh e h

theorem perfect_edge {adj : V → V → Prop} {x y : V} (h : adj x y) :
    Perfect adj [x,y] := by
  refine ⟨[(x,y)], ?_, ?_⟩
  · simp [endpoints]
  · intro e he
    simp only [List.mem_singleton] at he
    subst e
    exact h

theorem attach_connector {adj : V → V → Prop} {xs : List V} {c x : V}
    (h : Exposes adj xs x) (hc : adj c x) : Perfect adj (c :: xs) := by
  obtain ⟨ys, hp, hm⟩ := h
  apply perfect_perm (perfect_append (perfect_edge hc) hm)
  exact (hp.cons c).symm

-- A rooted component-tree certificate lists one connector occurrence for each
-- non-root component. Each connector can meet an exposable occurrence there.
structure Piece (V : Type) where
  connector : V
  neighbor : V
  component : List V

def Piece.vertices (p : Piece V) : List V := p.connector :: p.component

theorem perfect_pieces {adj : V → V → Prop} (ps : List (Piece V))
    (h : ∀ p ∈ ps, Exposes adj p.component p.neighbor ∧ adj p.connector p.neighbor) :
    Perfect adj (ps.flatMap Piece.vertices) := by
  induction ps with
  | nil => exact perfect_nil adj
  | cons p ps ih =>
    have hp := h p (by simp)
    have htail : ∀ q ∈ ps, Exposes adj q.component q.neighbor ∧ adj q.connector q.neighbor := by
      intro q hq
      exact h q (by simp [hq])
    exact perfect_append (attach_connector hp.1 hp.2) (ih htail)

theorem expose_assembly {adj : V → V → Prop} {root : List V} {x : V}
    (hr : Exposes adj root x) (ps : List (Piece V))
    (h : ∀ p ∈ ps, Exposes adj p.component p.neighbor ∧ adj p.connector p.neighbor) :
    Exposes adj (root ++ ps.flatMap Piece.vertices) x := by
  obtain ⟨ys, hp, hm⟩ := hr
  exact ⟨ys ++ ps.flatMap Piece.vertices, hp.append (List.Perm.refl _),
    perfect_append hm (perfect_pieces ps h)⟩

theorem expose_add_pair {adj : V → V → Prop} {xs : List V} {x y z : V}
    (hx : Exposes adj xs x) (hp : adj y z) : Exposes adj (xs ++ [y,z]) x := by
  obtain ⟨ys, hperm, hmatch⟩ := hx
  exact ⟨ys ++ [y,z], hperm.append (List.Perm.refl _), perfect_append hmatch (perfect_edge hp)⟩

theorem endpoints_length (es : List (V × V)) : (endpoints es).length = 2 * es.length := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    rw [show endpoints (e::es) = [e.1,e.2] ++ endpoints es from rfl, List.length_append, ih]
    simp
    omega

theorem exposed_odd {adj : V → V → Prop} {xs : List V} {x : V}
    (h : Exposes adj xs x) : ∃ t : Nat, xs.length = 2*t+1 := by
  obtain ⟨ys, hp, es, he, _⟩ := h
  refine ⟨es.length, ?_⟩
  have h₁ := hp.length_eq
  have h₂ := he.length_eq
  have h₃ := endpoints_length es
  simp at h₁
  omega

def componentCost (ns : List Nat) : Nat := (ns.map (fun n => n/2+1)).sum

theorem componentCost_bound (ns : List Nat) (hne : ns ≠ []) :
    ns.sum / 2 + 1 ≤ componentCost ns := by
  induction ns with
  | nil => contradiction
  | cons n ns ih =>
    cases ns with
    | nil => simp [componentCost]
    | cons m ms =>
      have hi := ih (by simp)
      simp only [componentCost, List.map_cons, List.sum_cons] at hi ⊢
      omega

theorem budget_balance (c a b : Nat) (hc : c = a+1) :
    2*b+c+a = 2*(b+a)+1 := by omega

#print axioms perfect_append
#print axioms attach_connector
#print axioms perfect_pieces
#print axioms expose_assembly
#print axioms expose_add_pair
#print axioms exposed_odd
#print axioms componentCost_bound
#print axioms budget_balance
end ExposedComponents99
