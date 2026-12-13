import Std

/-- Four consecutive active roots, indexed 0 through 3. -/
abbrev Priv := Fin 4 -> Nat

/-- One forward neutral insertion at interior type `h`.
The center private gains one marker gap; its two neighbours lose the
chosen endpoint drops. -/
def neutral (p : Priv) (h : Fin 4) (leftDrop rightDrop : Nat) : Priv :=
  fun i =>
    if i = h then p i + 1
    else if i.val + 1 = h.val then p i - leftDrop
    else if h.val + 1 = i.val then p i - rightDrop
    else p i

def p0 : Priv := fun i =>
  if i.val = 0 then 1 else if i.val = 1 then 10 else if i.val = 2 then 10 else 1

/-- First insert at root 2 and transfer eight gaps from root 3 to its overlap. -/
def afterType2 : Priv := neutral p0 1 0 8

/-- Then insert at root 3 with zero additional endpoint drops. -/
def afterType3 : Priv := neutral afterType2 2 0 0

/-- The first endpoint choice is legal: root 3 retains two private gaps. -/
theorem first_right_drop_legal : 8 < p0 2 := by decide

theorem first_left_drop_legal : 0 < p0 0 := by decide

theorem after_first_private3 : afterType2 2 = 2 := by decide

/-- Both zero drops in the second event are legal. -/
theorem second_left_drop_legal : 0 < afterType2 1 := by decide

theorem second_right_drop_legal : 0 < afterType2 3 := by decide

theorem after_second_private_positive : forall i, 0 < afterType3 i := by decide

/-- The second event's marker multiplicity is two. -/
theorem second_marker_count : afterType2 2 = 2 := by decide

/-- The order-independent bound claimed in the seeded-realization argument
would give P_3+1=11 for this one type-3 event, which is false. -/
theorem claimed_marker_product_bound_fails :
    afterType2 2 < p0 2 + 1 := by decide
