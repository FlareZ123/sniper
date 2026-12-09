import Std

namespace Critical17

abbrev V := Fin 17

def cw (a b : V) : Nat := (b.val + 17 - a.val) % 17

def near (a b : V) : Bool := decide (cw a b ≤ 5 ∨ 12 ≤ cw a b)
def adj (a b : V) : Bool := (a != b) && near a b

def touch (a : V → V → Bool) (b c : List V) : Bool :=
  b.any (fun x => c.any (a x))

-- A reverse spanning-tree ordering: each vertex except the last has a
-- neighbor later in its branch. Thus these are connected nonempty branches.
def connected (a : V → V → Bool) : List V → Bool
  | [] => false
  | [_] => true
  | x :: y :: xs => (y :: xs).any (a x) && connected a (y :: xs)

def Model (a : V → V → Bool) (L : List (List V)) : Prop :=
  L.flatten.Nodup ∧ (∀ b ∈ L, connected a b = true) ∧
  L.Pairwise (fun b c => touch a b c = true)

instance (a : V → V → Bool) (L : List (List V)) : Decidable (Model a L) := by
  unfold Model
  infer_instance

-- Only these consequences of connectedness are used for the upper bound.
def WeakModel (a : V → V → Bool) (L : List (List V)) : Prop :=
  L.flatten.Nodup ∧ (∀ b ∈ L, b ≠ []) ∧
  (∀ x y, [x,y] ∈ L → a x y = true) ∧
  L.Pairwise (fun b c => touch a b c = true)

theorem model_weak (a : V → V → Bool) (L : List (List V)) (h : Model a L) :
    WeakModel a L := by
  refine ⟨h.1, ?_, ?_, h.2.2⟩
  · intro b hb he
    subst b
    have := h.2.1 [] hb
    simp [connected] at this
  · intro x y hb
    have := h.2.1 [x,y] hb
    simpa [connected] using this

theorem adj_symm : ∀ a b : V, adj a b = adj b a := by decide

theorem near_symm : ∀ a b : V, near a b = near b a := by decide

theorem near_self : ∀ a : V, near a a = true := by decide

theorem independent_triple : ∀ a b c : V,
    a ≠ b → b ≠ c → a ≠ c → adj a b = false → adj b c = false → adj a c = true := by
  decide

def baseModel : List (List V) :=
  [[0],[1],[2],[3],[4],[5],[6,7,12],[8,9,14],[10,11,16]]

theorem base_model : Model adj baseModel ∧ baseModel.length = 9 := by decide

def qAdj (u v : V) (x y : V) : Bool :=
  (x != y) && (adj x y || (x == u && adj v y) || (y == u && adj v x))

def canonical (d : Nat) : List (List V) :=
  if d = 6 then [[0],[7],[8],[9],[10],[11],[12],[2,1,13],[5,3,15],[4,16,14]]
  else if d = 7 then [[0],[1],[2],[3],[4],[5],[6],[8,11,14],[9,12,15],[10,13,16]]
  else [[0],[1],[2],[3],[4],[5],[6],[7,11,13],[9,12,15],[10,14,16]]

def dist (u v : V) := min (cw u v) (cw v u)

def orient (u v x : V) : V :=
  if cw u v ≤ 8 then ⟨(u.val + x.val) % 17, by omega⟩
  else ⟨(u.val + 17 - x.val) % 17, by omega⟩

def qModel (u v : V) : List (List V) :=
  (canonical (dist u v)).map (List.map (orient u v))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem quotient_models : ∀ u v : V, u ≠ v → adj u v = false →
    Model (qAdj u v) (qModel u v) ∧ (qModel u v).length = 10 ∧ v ∉ (qModel u v).flatten := by
  decide

-- Explicit color classes after deleting a vertex. The color class of the
-- deleted vertex is not used. All other equal-color distinct pairs are nonedges.
def colorDelete (u x : V) : Fin 8 := ⟨(cw u x + 7) % 8, by omega⟩

set_option maxHeartbeats 0 in
theorem color_delete_proper : ∀ u x y : V, x ≠ u → y ≠ u → x ≠ y →
    colorDelete u x = colorDelete u y → adj x y = false := by decide

end Critical17
