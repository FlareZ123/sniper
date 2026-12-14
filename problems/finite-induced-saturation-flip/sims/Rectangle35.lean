import Std

namespace Rectangle35

def add (a b : Bool) : Bool := a != b
def mul (a b : Bool) : Bool := a && b

theorem rectangleSplit (a b d e norm : Bool) :
  add (mul norm (add (add (add (add a d) d) e) (add b e)))
      (add (add (mul (add a d) e) (mul (add a d) (add b e)))
           (mul d (add b e))) =
  add (add (mul norm (add a b)) (mul a b)) (mul d e) := by
  cases a <;> cases b <;> cases d <;> cases e <;> cases norm <;> decide

theorem exteriorUniform (a d x : Bool) :
  add (mul (add a d) x) (mul d x) = mul a x := by
  cases a <;> cases d <;> cases x <;> decide

theorem largePortToggle (core a d e x : Bool) :
  add (add core (mul d e)) (mul (add a d) x) =
    add (add core (mul a x)) (mul d (add e x)) := by
  cases core <;> cases a <;> cases d <;> cases e <;> cases x <;> decide

theorem otherLargePortToggle (core b d e x : Bool) :
  add (add core (mul d e)) (mul (add b e) x) =
    add (add core (mul b x)) (mul (add d x) e) := by
  cases core <;> cases b <;> cases d <;> cases e <;> cases x <;> decide

theorem paritySplit (a b d e : Bool) :
  add (add (add (add a d) d) e) (add b e) = add a b := by
  cases a <;> cases b <;> cases d <;> cases e <;> decide

theorem forcedRectangle (uy uz vy vz : Bool)
    (hu : uy = true) (hv : vy = false)
    (hs : uy = uz) (hd : vy ≠ vz) :
    uy = true ∧ uz = true ∧ vy = false ∧ vz = true := by
  have hz : uz = true := hs.symm.trans hu
  have hVz : vz = true := by
    cases vz
    · exact False.elim (hd hv)
    · rfl
  exact ⟨hu,hz,hv,hVz⟩

#print axioms rectangleSplit
#print axioms exteriorUniform
#print axioms largePortToggle
#print axioms otherLargePortToggle
#print axioms paritySplit
#print axioms forcedRectangle
end Rectangle35
