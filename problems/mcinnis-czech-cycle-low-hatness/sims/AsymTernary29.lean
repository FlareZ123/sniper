import Std

/-! Ternary penultimate-vertex extension of AsymBudget29.
Two literal six-cycle wins, with exact central guess budgets. -/
namespace AsymTernary29

-- Active right bit of C and binary endpoint X when Y=2.
def cGuess {b : Nat} (i : Fin b) (x : Fin 3) : Fin 4 :=
  ⟨2*(i.val%2)+x.val%2, by omega⟩
def xGuess (c : Fin 4) (y : Fin 3) : Fin 3 :=
  ⟨if y.val < 2 then 2 else 1-c.val%2, by split <;> omega⟩
def yGuess (bit : Fin 3 → Fin 2) (x z : Fin 3) : Fin 3 :=
  ⟨if x.val = 2 then 2 else (bit z).val, by split <;> omega⟩

-- k=2, b=7, p=7, g=4. Four exceptional and three rectangular profiles.
def low2 (a : Fin 7) : Fin 3 := if a.val < 2 then 1 else 2
def mid2 (a : Fin 7) : Fin 3 := if a.val < 2 then 2 else 1
def bit2 (z : Fin 3) : Fin 2 := if z.val = 2 then 1 else 0

def omit2 (a b : Fin 7) (z : Fin 3) : Bool :=
  if a.val < 4 then decide (z = low2 a ∨ (z = mid2 a ∧ b.val/2 = a.val%2))
  else decide (b = a ∨ z.val = 0)

def bGuess2 (a : Fin 7) (c : Fin 4) : Fin 7 :=
  ⟨if a.val < 4 then 2*(a.val%2)+(1-c.val/2) else a.val, by split <;> omega⟩
def zGuess2 (y : Fin 3) (a : Fin 7) : Fin 3 :=
  if a.val < 4 then if y.val = (bit2 (low2 a)).val then mid2 a else low2 a else 0

theorem exact_budget2 : ∀ (b : Fin 7) (z : Fin 3),
    ((List.finRange 7).filter (fun a => !(omit2 a b z))).length = 4 := by decide

theorem literal_cycle2 : ∀ (a b : Fin 7) (c : Fin 4) (x y z : Fin 3),
    omit2 a b z = false ∨ bGuess2 a c = b ∨ cGuess b x = c ∨
    xGuess c y = x ∨ yGuess bit2 x z = y ∨ zGuess2 y a = z := by decide

-- k=3, b=6, p=9, g=5. Seven exceptional and two rectangular profiles.
def low3 (a : Fin 9) : Fin 3 := if a.val < 3 then 2 else if a.val < 5 then 0 else 1
def mid3 (a : Fin 9) : Fin 3 := if a.val < 5 then 1 else 2
def pair3 (a : Fin 9) : Nat := if a.val < 5 then a.val/2 else a.val-5
def bit3 (z : Fin 3) : Fin 2 := if z.val = 1 then 0 else 1

def omit3 (a : Fin 9) (b : Fin 6) (z : Fin 3) : Bool :=
  if a.val < 7 then decide (z = low3 a ∨ (z = mid3 a ∧ b.val/2 = pair3 a))
  else decide (b.val = a.val-3 ∨ z.val = 0)

def bGuess3 (a : Fin 9) (c : Fin 4) : Fin 6 :=
  ⟨if a.val < 7 then 2*(pair3 a)+(1-c.val/2) else a.val-3, by
    unfold pair3; split
    · split <;> omega
    · omega⟩
def zGuess3 (y : Fin 3) (a : Fin 9) : Fin 3 :=
  if a.val < 7 then if y.val = (bit3 (low3 a)).val then mid3 a else low3 a else 0

theorem exact_budget3 : ∀ (b : Fin 6) (z : Fin 3),
    ((List.finRange 9).filter (fun a => !(omit3 a b z))).length = 5 := by decide

theorem literal_cycle3 : ∀ (a : Fin 9) (b : Fin 6) (c : Fin 4) (x y z : Fin 3),
    omit3 a b z = false ∨ bGuess3 a c = b ∨ cGuess b x = c ∨
    xGuess c y = x ∨ yGuess bit3 x z = y ∨ zGuess3 y a = z := by decide

#print axioms exact_budget2
#print axioms literal_cycle2
#print axioms exact_budget3
#print axioms literal_cycle3
end AsymTernary29
