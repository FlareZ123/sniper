import Std

namespace Q31Growth

/-- The diagonal-normalized two- and three-cycle tests imply a potential. -/
theorem cycle_potential {α : Type} (base : α) (d : α → Int)
    (w : α → α → Int)
    (pair : ∀ a b, w a b + w b a = d a + d b)
    (triangle : ∀ a b, w base a + w a b + w b base = d base + d a + d b) :
    ∀ a b, w a b = d a + (w base b - d base) - (w base a - d base) := by
  intro a b
  have p := pair b base
  have t := triangle a b
  omega

def pathSum {α : Type} (w : α → α → Int) (a : α) : List α → Int
  | [] => 0
  | b :: bs => w a b + pathSum w b bs

def vertexSum {α : Type} (d : α → Int) : List α → Int
  | [] => 0
  | a :: as => d a + vertexSum d as

def endVertex {α : Type} (a : α) : List α → α
  | [] => a
  | b :: bs => endVertex b bs

/-- Empty tail (one vertex) and arbitrary nonempty intervals are included. -/
theorem path_telescopes {α : Type} (d q : α → Int) (w : α → α → Int)
    (h : ∀ a b, w a b = d a + q b - q a)
    (a : α) (xs : List α) :
    pathSum w a xs - vertexSum d (a :: xs) =
      q (endVertex a xs) - q a - d (endVertex a xs) := by
  induction xs generalizing a with
  | nil => simp [pathSum, vertexSum, endVertex]
  | cons b bs ih =>
    simp only [pathSum, vertexSum, endVertex]
    have hb := ih b
    simp only [vertexSum] at hb
    have hw := h a b
    omega

#print axioms cycle_potential
#print axioms path_telescopes
end Q31Growth
