import Std

set_option warningAsError true
namespace FullereneReview115

/-- The tube has two pentagonal end cycles and k+1 decagonal layers.
    Boolean false/true marks the even/odd vertex in each pair. -/
inductive Vertex (k : Nat) where
  | south : Fin 5 → Vertex k
  | ring : Fin (k+1) → Fin 5 → Bool → Vertex k
  | north : Fin 5 → Vertex k
  deriving DecidableEq, Repr

open Vertex

def next5 (i : Fin 5) : Fin 5 := ⟨(i.val+1)%5, by omega⟩
def prev5 (i : Fin 5) : Fin 5 := ⟨(i.val+4)%5, by omega⟩

@[simp] theorem prev_next (i : Fin 5) : prev5 (next5 i) = i := by
  apply Fin.ext
  simp [prev5, next5]
  omega
@[simp] theorem next_prev (i : Fin 5) : next5 (prev5 i) = i := by
  apply Fin.ext
  simp [prev5, next5]
  omega

def next {k : Nat} : Vertex k → Vertex k
  | south i => south (next5 i)
  | north i => north (next5 i)
  | ring l i false => ring l i true
  | ring l i true => ring l (next5 i) false

def prev {k : Nat} : Vertex k → Vertex k
  | south i => south (prev5 i)
  | north i => north (prev5 i)
  | ring l i false => ring l (prev5 i) true
  | ring l i true => ring l i false

/-- The third edge at a vertex. Adjacent rings are linked by five edges. -/
def spoke {k : Nat} : Vertex k → Vertex k
  | south i => ring ⟨0, by omega⟩ i false
  | north i => ring ⟨k, by omega⟩ i true
  | ring l i false =>
      if h : l.val = 0 then south i
      else ring ⟨l.val-1, by omega⟩ i true
  | ring l i true =>
      if h : l.val = k then north i
      else ring ⟨l.val+1, by omega⟩ i false

@[simp] theorem prev_nextV {k} (v : Vertex k) : prev (next v) = v := by
  cases v with
  | south i => simp [next, prev]
  | north i => simp [next, prev]
  | ring l i b => cases b <;> simp [next, prev]
@[simp] theorem next_prevV {k} (v : Vertex k) : next (prev v) = v := by
  cases v with
  | south i => simp [next, prev]
  | north i => simp [next, prev]
  | ring l i b => cases b <;> simp [next, prev]

@[simp] theorem spoke_involution {k} (v : Vertex k) : spoke (spoke v) = v := by
  cases v with
  | south i => simp [spoke]
  | north i => simp [spoke]
  | ring l i b =>
    cases b
    · by_cases h : l.val = 0
      · simp [spoke, h]; apply Fin.ext; simp [h]
      · have hk : l.val - 1 ≠ k := by omega
        simp [spoke, h, hk]; apply Fin.ext; simp; omega
    · by_cases h : l.val = k
      · simp [spoke, h]; apply Fin.ext; simp [h]
      · have h0 : l.val + 1 ≠ 0 := by omega
        simp [spoke, h]

/-- Ordered layer index: end cycles have indices 0 and k+2. -/
def layer {k : Nat} : Vertex k → Nat
  | south _ => 0
  | ring l _ _ => l.val + 1
  | north _ => k + 2

@[simp] theorem layer_next {k} (v : Vertex k) : layer (next v) = layer v := by
  cases v with
  | south i => rfl
  | north i => rfl
  | ring l i b => cases b <;> rfl
@[simp] theorem layer_prev {k} (v : Vertex k) : layer (prev v) = layer v := by
  cases v with
  | south i => rfl
  | north i => rfl
  | ring l i b => cases b <;> rfl

theorem layer_spoke {k} (v : Vertex k) : layer (spoke v) + 1 = layer v ∨ layer v + 1 = layer (spoke v) := by
  cases v with
  | south i => simp [spoke, layer]
  | north i => simp [spoke, layer]
  | ring l i b =>
    cases b <;> simp only [spoke] <;> split <;> simp [layer] at * <;> try omega
    rename_i hn
    have hp : l.val ≠ 0 := by
      intro hz
      apply hn
      apply Fin.ext
      exact hz
    omega

theorem next_ne_self {k} (v : Vertex k) : next v ≠ v := by
  cases v with
  | south i => simp [next]; intro h; have hh := congrArg Fin.val h; simp [next5] at hh; omega
  | north i => simp [next]; intro h; have hh := congrArg Fin.val h; simp [next5] at hh; omega
  | ring l i b => cases b <;> simp [next]

theorem prev_ne_self {k} (v : Vertex k) : prev v ≠ v := by
  intro h
  have hh := congrArg next h
  rw [next_prevV] at hh
  exact next_ne_self v hh.symm

theorem next_ne_prev {k} (v : Vertex k) : next v ≠ prev v := by
  cases v with
  | south i => simp [next, prev]; intro h; have hh := congrArg Fin.val h; simp [next5, prev5] at hh; omega
  | north i => simp [next, prev]; intro h; have hh := congrArg Fin.val h; simp [next5, prev5] at hh; omega
  | ring l i b =>
    cases b <;> simp [next, prev] <;> intro h <;> have hh := congrArg Fin.val h <;> simp [next5, prev5] at hh <;> omega

theorem spoke_ne_self {k} (v : Vertex k) : spoke v ≠ v := by
  intro h
  have hh := congrArg layer h
  have hs := layer_spoke v
  omega

theorem spoke_ne_next {k} (v : Vertex k) : spoke v ≠ next v := by
  intro h
  have hh := congrArg layer h
  rw [layer_next] at hh
  have hs := layer_spoke v
  omega

theorem spoke_ne_prev {k} (v : Vertex k) : spoke v ≠ prev v := by
  intro h
  have hh := congrArg layer h
  rw [layer_prev] at hh
  have hs := layer_spoke v
  omega

def Adj {k} (v w : Vertex k) : Prop := w = next v ∨ w = prev v ∨ w = spoke v

theorem adj_symm {k} {v w : Vertex k} (h : Adj v w) : Adj w v := by
  rcases h with h | h | h <;> subst w
  · exact Or.inr (Or.inl (prev_nextV v).symm)
  · exact Or.inl (next_prevV v).symm
  · exact Or.inr (Or.inr (spoke_involution v).symm)

theorem adj_irrefl {k} (v : Vertex k) : ¬ Adj v v := by
  intro h
  rcases h with h | h | h
  · exact next_ne_self v h.symm
  · exact prev_ne_self v h.symm
  · exact spoke_ne_self v h.symm

/-- All vertices have exactly three distinct neighbors, for every k. -/
theorem cubic {k} (v : Vertex k) : ∃ a b c : Vertex k,
    a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ ∀ w, Adj v w ↔ w = a ∨ w = b ∨ w = c := by
  exact ⟨next v, prev v, spoke v, next_ne_prev v,
    (spoke_ne_next v).symm, (spoke_ne_prev v).symm, fun _ => Iff.rfl⟩

/-- Size arithmetic independent of any enumeration formula. -/
theorem order_residue (k : Nat) : 5 + 2 * 5 * (k+1) + 5 = 10*(k+2) := by omega

/-- Each layer interface has an explicit five-edge matching. -/
theorem lower_spokes {k} (i : Fin 5) : Adj (south i : Vertex k) (ring ⟨0, by omega⟩ i false) := by
  exact Or.inr (Or.inr rfl)
theorem upper_spokes {k} (i : Fin 5) : Adj (north i : Vertex k) (ring ⟨k, by omega⟩ i true) := by
  exact Or.inr (Or.inr rfl)
theorem middle_spokes {k} (l : Fin (k+1)) (h : l.val < k) (i : Fin 5) :
    Adj (ring l i true : Vertex k) (ring ⟨l.val+1, by omega⟩ i false) := by
  apply Or.inr; apply Or.inr
  simp [spoke, show l.val ≠ k by omega]

/-- A cycle enumerated without repeating the initial vertex. -/
def hexFace {k} (l : Fin (k+1)) (h : l.val < k) (i : Fin 5) : List (Vertex k) :=
  let u : Fin (k+1) := ⟨l.val+1, by omega⟩
  [ring l i true, ring l (next5 i) false, ring l (next5 i) true,
   ring u (next5 i) false, ring u i true, ring u i false]

def path {k} : List (Vertex k) → Prop
  | [] => True
  | [_] => True
  | v :: w :: rest => Adj v w ∧ path (w :: rest)

def cycle {k} (xs : List (Vertex k)) : Prop := xs.Nodup ∧
  match xs with
  | [] => False
  | a :: _ => path (xs ++ [a])

theorem next5_ne_self (i : Fin 5) : next5 i ≠ i := by
  intro h
  have hh := congrArg Fin.val h
  simp [next5] at hh
  omega

theorem hexFace_cycle {k} (l : Fin (k+1)) (h : l.val < k) (i : Fin 5) :
    cycle (hexFace l h i) := by
  have hi := next5_ne_self i
  have hl : l ≠ (⟨l.val+1, by omega⟩ : Fin (k+1)) := by
    intro eq
    have e := congrArg Fin.val eq
    simp at e
  constructor
  · simp [hexFace, List.nodup_cons, hi, Ne.symm hi, hl]
  · simp only [hexFace, List.cons_append, List.nil_append, path, and_true]
    refine ⟨Or.inl rfl, Or.inl rfl, ?_, ?_, Or.inr (Or.inl rfl), ?_⟩
    · exact middle_spokes l h (next5 i)
    · apply Or.inr; apply Or.inl
      simp [prev]
    · exact adj_symm (middle_spokes l h i)

/-- The five facial petals at the southern end. -/
def southFace {k} (i : Fin 5) : List (Vertex k) :=
  [south i, south (next5 i), ring ⟨0, by omega⟩ (next5 i) false,
   ring ⟨0, by omega⟩ i true, ring ⟨0, by omega⟩ i false]

theorem southFace_cycle {k} (i : Fin 5) : cycle (southFace (k:=k) i) := by
  have hi := next5_ne_self i
  constructor
  · simp [southFace, List.nodup_cons, hi, Ne.symm hi]
  · simp only [southFace, List.cons_append, List.nil_append, path, and_true]
    refine ⟨Or.inl rfl, lower_spokes (next5 i), ?_, Or.inr (Or.inl rfl), ?_⟩
    · apply Or.inr; apply Or.inl
      simp [prev]
    · exact adj_symm (lower_spokes i)

def northFace {k} (i : Fin 5) : List (Vertex k) :=
  [north i, north (next5 i), ring ⟨k, by omega⟩ (next5 i) true,
   ring ⟨k, by omega⟩ (next5 i) false, ring ⟨k, by omega⟩ i true]

theorem northFace_cycle {k} (i : Fin 5) : cycle (northFace (k:=k) i) := by
  have hi := next5_ne_self i
  constructor
  · simp [northFace, List.nodup_cons, hi, Ne.symm hi]
  · simp only [northFace, List.cons_append, List.nil_append, path, and_true]
    refine ⟨Or.inl rfl, upper_spokes (next5 i), Or.inr (Or.inl rfl), ?_, ?_⟩
    · apply Or.inr; apply Or.inl
      simp [prev]
    · exact adj_symm (upper_spokes i)

/-- At every internal decagonal layer the matching edge alternates sides. -/
theorem interior_even_down {k} (l : Fin (k+1)) (h : 0 < l.val) (i : Fin 5) :
    layer (spoke (ring l i false : Vertex k)) + 1 = layer (ring l i false : Vertex k) := by
  simp [spoke, show l.val ≠ 0 by omega, layer]
  omega

theorem interior_odd_up {k} (l : Fin (k+1)) (h : l.val < k) (i : Fin 5) :
    layer (ring l i true : Vertex k) + 1 = layer (spoke (ring l i true : Vertex k)) := by
  simp [spoke, show l.val ≠ k by omega, layer]

#print axioms hexFace_cycle
#print axioms southFace_cycle
#print axioms northFace_cycle
#print axioms interior_even_down
#print axioms interior_odd_up

#print axioms spoke_involution
#print axioms cubic
#print axioms adj_symm
#print axioms adj_irrefl
#print axioms order_residue
#print axioms lower_spokes
#print axioms upper_spokes
#print axioms middle_spokes

end FullereneReview115
