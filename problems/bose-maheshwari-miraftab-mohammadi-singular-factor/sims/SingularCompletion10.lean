import Std

/-! Independent finite-matrix bridge for Bose et al. OP8.
`rowProduct` is the ordinary integer adjacency-product entry of a row
whose three distinct neighbours are enumerated by `nbr`.  No Boolean
matrix multiplication or external graph-coloring theorem is used here. -/
namespace SingularCompletion10

abbrev Color := Fin 3

theorem fin3_cases (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by omega

def hit (a b : Color) : Nat := if a = b then 1 else 0

def sum3 (f : Color → Nat) : Nat := f 0 + f 1 + f 2

def chooseColor (f : Color → Nat) : Color :=
  if f 0 = 1 then 0 else if f 1 = 1 then 1 else 2

theorem oneHot (f : Color → Nat) (h : sum3 f = 1) (c : Color) :
    f c = hit (chooseColor f) c := by
  unfold sum3 at h
  have hc := fin3_cases c
  by_cases h0 : f 0 = 1
  · have h1 : f 1 = 0 := by omega
    have h2 : f 2 = 0 := by omega
    rcases hc with rfl | rfl | rfl <;> simp [chooseColor, hit, h0, h1, h2]
  · have hz : f 0 = 0 := by omega
    by_cases h1 : f 1 = 1
    · have h2 : f 2 = 0 := by omega
      rcases hc with rfl | rfl | rfl <;> simp [chooseColor, hit, hz, h1, h2]
    · have hz1 : f 1 = 0 := by omega
      have h2 : f 2 = 1 := by omega
      rcases hc with rfl | rfl | rfl <;> simp [chooseColor, hit, hz, hz1, h2]

theorem hitSum (c : Color) : sum3 (hit c) = 1 := by
  have h := fin3_cases c
  rcases h with rfl | rfl | rfl <;> decide

theorem sum3Zero (f : Color → Nat) (h : sum3 f = 0) (c : Color) : f c = 0 := by
  unfold sum3 at h
  have hc := fin3_cases c
  rcases hc with rfl | rfl | rfl <;> omega

inductive Vertex (U V : Type) where
  | u (x : U)
  | v (x : V)
  | l (c : Color)
  | r (c : Color)

variable {U V : Type}

-- The two H-side neighbour enumerations, and the six K3,3 vertices.
def nbr (un : U → Color → V) (vn : V → Color → U) :
    Vertex U V → Color → Vertex U V
  | .u x, i => .v (un x i)
  | .v x, i => .u (vn x i)
  | .l _, i => .r i
  | .r _, i => .l i

def target : Vertex U V → Vertex U V → Nat
  | .u _, .r _ => 1
  | .r _, .u _ => 1
  | .v _, .l _ => 1
  | .l _, .v _ => 1
  | _, _ => 0

def rowProduct (un : U → Color → V) (vn : V → Color → U)
    (C : Vertex U V → Vertex U V → Nat) (x y : Vertex U V) : Nat :=
  sum3 (fun i => C (nbr un vn x i) y)

def Adj (C : Vertex U V → Vertex U V → Nat) : Prop :=
  (∀ x y, C x y ≤ 1) ∧ (∀ x y, C x y = C y x) ∧ (∀ x, C x x = 0)

def Completion (un : U → Color → V) (vn : V → Color → U) : Prop :=
  ∃ C : Vertex U V → Vertex U V → Nat,
    Adj C ∧ ∀ x y, rowProduct un vn C x y = target x y

def Rainbow (un : U → Color → V) (vn : V → Color → U)
    (f : U → Color) (g : V → Color) : Prop :=
  (∀ x c, sum3 (fun i => hit (g (un x i)) c) = 1) ∧
  (∀ x c, sum3 (fun i => hit (f (vn x i)) c) = 1)

def starMatrix (f : U → Color) (g : V → Color) : Vertex U V → Vertex U V → Nat
  | .u x, .l c => hit (f x) c
  | .l c, .u x => hit (f x) c
  | .v x, .r c => hit (g x) c
  | .r c, .v x => hit (g x) c
  | _, _ => 0

theorem starAdj (f : U → Color) (g : V → Color) : Adj (starMatrix f g) := by
  constructor
  · intro x y; cases x <;> cases y <;> simp [starMatrix, hit] <;> split <;> omega
  constructor
  · intro x y; cases x <;> cases y <;> rfl
  · intro x; cases x <;> rfl

-- This equivalence is universal in the cubic bipartite neighbour lists.
-- The graph interpretation additionally requires injectivity and reciprocity,
-- not needed for this stronger algebraic identity.
theorem completion_iff_rainbow (un : U → Color → V) (vn : V → Color → U) :
    Completion un vn ↔ ∃ f g, Rainbow un vn f g := by
  constructor
  · rintro ⟨C, hAdj, hProd⟩
    let f : U → Color := fun x => chooseColor (fun c => C (.l c) (.u x))
    let g : V → Color := fun x => chooseColor (fun c => C (.r c) (.v x))
    have hf (x : U) (c : Color) : C (.l c) (.u x) = hit (f x) c :=
      oneHot _ (hProd (.r 0) (.u x)) c
    have hg (x : V) (c : Color) : C (.r c) (.v x) = hit (g x) c :=
      oneHot _ (hProd (.l 0) (.v x)) c
    refine ⟨f, g, ?_, ?_⟩
    · intro x c
      have h := hProd (.u x) (.r c)
      simp only [rowProduct, sum3, nbr, target] at h
      simp only [sum3]
      rw [hAdj.2.1 (.v (un x 0)) (.r c), hAdj.2.1 (.v (un x 1)) (.r c),
          hAdj.2.1 (.v (un x 2)) (.r c), hg, hg, hg] at h
      exact h
    · intro x c
      have h := hProd (.v x) (.l c)
      simp only [rowProduct, sum3, nbr, target] at h
      simp only [sum3]
      rw [hAdj.2.1 (.u (vn x 0)) (.l c), hAdj.2.1 (.u (vn x 1)) (.l c),
          hAdj.2.1 (.u (vn x 2)) (.l c), hf, hf, hf] at h
      exact h
  · rintro ⟨f, g, hrU, hrV⟩
    refine ⟨starMatrix f g, starAdj f g, ?_⟩
    intro x y
    cases x <;> cases y <;> simp [rowProduct, nbr, target, starMatrix, sum3]
    · exact hrU _ _
    · exact hrV _ _
    · exact hitSum _
    · exact hitSum _

-- Every completion vanishes within both diagonal blocks, if the H lists
-- have no missing neighbour (true for the reciprocal cubic graph).
theorem forced_HH_zero (un : U → Color → V) (vn : V → Color → U)
    (surjU : ∀ x, ∃ y i, vn y i = x) (surjV : ∀ x, ∃ y i, un y i = x)
    (C : Vertex U V → Vertex U V → Nat)
    (hProd : ∀ x y, rowProduct un vn C x y = target x y)
    (y : Vertex U V) (hy : (∃ v, y = .u v) ∨ ∃ v, y = .v v) :
    (∀ x, C (.u x) y = 0) ∧ (∀ x, C (.v x) y = 0) := by
  constructor
  · intro x
    obtain ⟨z, i, hi⟩ := surjU x
    have h := hProd (.v z) y
    have ht : target (.v z) y = 0 := by
      rcases hy with ⟨w, rfl⟩ | ⟨w, rfl⟩ <;> rfl
    rw [ht] at h
    have hz := sum3Zero (fun j => C (.u (vn z j)) y) h i
    rw [hi] at hz
    exact hz
  · intro x
    obtain ⟨z, i, hi⟩ := surjV x
    have h := hProd (.u z) y
    have ht : target (.u z) y = 0 := by
      rcases hy with ⟨w, rfl⟩ | ⟨w, rfl⟩ <;> rfl
    rw [ht] at h
    have hz := sum3Zero (fun j => C (.v (un z j)) y) h i
    rw [hi] at hz
    exact hz

theorem forced_QQ_zero (un : U → Color → V) (vn : V → Color → U)
    (C : Vertex U V → Vertex U V → Nat)
    (hProd : ∀ x y, rowProduct un vn C x y = target x y)
    (y : Vertex U V) (hy : (∃ c, y = .l c) ∨ ∃ c, y = .r c) :
    (∀ c, C (.l c) y = 0) ∧ (∀ c, C (.r c) y = 0) := by
  constructor
  · intro c
    have h := hProd (.r 0) y
    have ht : target (.r 0) y = 0 := by
      rcases hy with ⟨w, rfl⟩ | ⟨w, rfl⟩ <;> rfl
    rw [ht] at h
    exact sum3Zero (fun i => C (.l i) y) h c
  · intro c
    have h := hProd (.l 0) y
    have ht : target (.l 0) y = 0 := by
      rcases hy with ⟨w, rfl⟩ | ⟨w, rfl⟩ <;> rfl
    rw [ht] at h
    exact sum3Zero (fun i => C (.r i) y) h c


-- The three-copy incidence construction from a cubic graph X.
abbrev Left (X E : Type) := (X × Color) ⊕ E
abbrev Right (E : Type) := E × Color

def leftNbr {X E : Type} (inc : X → Color → E) :
    Left X E → Color → Right E
  | .inl (v,j), i => (inc v i,j)
  | .inr e, i => (e,i)

def rightNbr {X E : Type} (a b : E → X) :
    Right E → Color → Left X E
  | (e,j), i => if i = 0 then .inl (a e,j)
      else if i = 1 then .inl (b e,j) else .inr e

def EdgeRainbow {X E : Type} (inc : X → Color → E) (c : E → Color) : Prop :=
  ∀ x z, sum3 (fun i => hit (c (inc x i)) z) = 1

def third (a b : Color) : Color :=
  if a ≠ 0 ∧ b ≠ 0 then 0 else if a ≠ 1 ∧ b ≠ 1 then 1 else 2

theorem third_spec : ∀ a b z : Fin 3, a ≠ b →
    hit a z + hit b z + hit (third a b) z = 1 := by decide

theorem shift_hit : ∀ a j z : Fin 3, hit (a+j) z = hit a (z-j) := by decide

theorem shift_all : ∀ a z : Fin 3, sum3 (fun i => hit (a+i) z) = 1 := by decide

theorem vertex_color_gives_left_rainbow {X E : Type} (a b : E → X)
    (gamma : X → Color) (proper : ∀ e, gamma (a e) ≠ gamma (b e)) :
    ∃ f : Left X E → Color, ∀ x z, sum3 (fun i => hit (f (rightNbr a b x i)) z) = 1 := by
  let f : Left X E → Color := fun x => match x with
    | .inl (v,_) => gamma v
    | .inr e => third (gamma (a e)) (gamma (b e))
  refine ⟨f, ?_⟩
  rintro ⟨e,j⟩ z
  simpa [sum3, rightNbr, f] using third_spec (gamma (a e)) (gamma (b e)) z (proper e)

theorem right_rainbow_iff_edge_color {X E : Type} (inc : X → Color → E) :
    (∃ g : Right E → Color, ∀ x z, sum3 (fun i => hit (g (leftNbr inc x i)) z) = 1)
    ↔ ∃ c : E → Color, EdgeRainbow inc c := by
  constructor
  · rintro ⟨g, hg⟩
    refine ⟨fun e => g (e,0), ?_⟩
    intro x z
    exact hg (.inl (x,0)) z
  · rintro ⟨c, hc⟩
    let g : Right E → Color := fun p => c p.1 + p.2
    refine ⟨g, ?_⟩
    intro x z
    cases x with
    | inl p =>
      obtain ⟨v,j⟩ := p
      have h := hc v (z-j)
      simpa only [sum3, g, leftNbr, shift_hit] using h
    | inr e => exact shift_all (c e) z

theorem incidence_reduction_iff {X E : Type} (a b : E → X)
    (inc : X → Color → E) (gamma : X → Color)
    (proper : ∀ e, gamma (a e) ≠ gamma (b e)) :
    Completion (leftNbr inc) (rightNbr a b) ↔ ∃ c : E → Color, EdgeRainbow inc c := by
  rw [completion_iff_rainbow]
  constructor
  · rintro ⟨f,g,hg,_⟩
    exact (right_rainbow_iff_edge_color inc).1 ⟨g,hg⟩
  · intro h
    obtain ⟨g,hg⟩ := (right_rainbow_iff_edge_color inc).2 h
    obtain ⟨f,hf⟩ := vertex_color_gives_left_rainbow a b gamma proper
    exact ⟨f,g,hg,hf⟩

-- The actual graph assumptions imply left/right list injectivity and
-- reciprocal incidence.  These are the conditions under which the three-term
-- row product is exactly the product of simple-graph adjacency matrices.
theorem left_injective {X E : Type} (inc : X → Color → E)
    (hi : ∀ x i j, inc x i = inc x j → i = j) (u : Left X E) (i j : Color)
    (h : leftNbr inc u i = leftNbr inc u j) : i = j := by
  cases u with
  | inl p => obtain ⟨v,k⟩ := p; exact hi v i j (congrArg Prod.fst h)
  | inr e => exact congrArg Prod.snd h

theorem right_injective {X E : Type} (a b : E → X)
    (hne : ∀ e, a e ≠ b e) (v : Right E) (i j : Color)
    (h : rightNbr a b v i = rightNbr a b v j) : i = j := by
  obtain ⟨e,k⟩ := v
  rcases fin3_cases i with rfl | rfl | rfl <;>
    rcases fin3_cases j with rfl | rfl | rfl <;>
    simp [rightNbr] at h ⊢ <;> (first | exact hne e h | exact hne e h.symm)

-- An incidence list is exact if it lists all and only edges with the vertex
-- as an endpoint. This proves reciprocal bipartite adjacency, not just degree.
theorem reciprocal_incidence {X E : Type} (a b : E → X) (inc : X → Color → E)
    (hi : ∀ x e, (∃ i, inc x i = e) ↔ x = a e ∨ x = b e)
    (u : Left X E) (v : Right E) :
    (∃ i, leftNbr inc u i = v) ↔ ∃ j, rightNbr a b v j = u := by
  obtain ⟨e,k⟩ := v
  cases u with
  | inl p =>
    obtain ⟨x,l⟩ := p
    constructor
    · rintro ⟨i,h⟩
      have he : inc x i = e := congrArg Prod.fst h
      have hl : l = k := congrArg Prod.snd h
      rcases (hi x e).1 ⟨i,he⟩ with rfl | rfl
      · exact ⟨0, by simp [rightNbr, hl]⟩
      · exact ⟨1, by simp [rightNbr, hl]⟩
    · rintro ⟨j,h⟩
      rcases fin3_cases j with rfl | rfl | rfl
      · simp [rightNbr] at h
        obtain ⟨i,he⟩ := (hi x e).2 (Or.inl h.1.symm)
        exact ⟨i, by simp [leftNbr, he, h.2]⟩
      · simp [rightNbr] at h
        obtain ⟨i,he⟩ := (hi x e).2 (Or.inr h.1.symm)
        exact ⟨i, by simp [leftNbr, he, h.2]⟩
      · simp [rightNbr] at h
  | inr d =>
    constructor
    · rintro ⟨i,h⟩
      have he : d = e := congrArg Prod.fst h
      exact ⟨2, by simp [rightNbr, he]⟩
    · rintro ⟨j,h⟩
      rcases fin3_cases j with rfl | rfl | rfl
      · simp [rightNbr] at h
      · simp [rightNbr] at h
      · simp [rightNbr] at h
        exact ⟨k, by simp [leftNbr, h]⟩

-- Exact degree-two compilation: these are all possible nonempty rows.
theorem degreeTwoZero (a b : Nat) : a+b=0 ↔ a=0 ∧ b=0 := by omega

theorem degreeTwoOne (a b : Nat) : a+b=1 ↔
    (a=1 ∧ b=0) ∨ (a=0 ∧ b=1) := by omega

#print axioms oneHot
#print axioms hitSum
#print axioms completion_iff_rainbow
#print axioms forced_HH_zero
#print axioms forced_QQ_zero
#print axioms incidence_reduction_iff
#print axioms left_injective
#print axioms right_injective
#print axioms reciprocal_incidence
#print axioms degreeTwoZero
#print axioms degreeTwoOne
end SingularCompletion10
