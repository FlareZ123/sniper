import Std

def parity (l : List Bool) : Bool := l.foldr Bool.xor false

theorem supportParity (l : List (Bool × Bool))
    (h : ∀ p ∈ l, p.2 = true → p.1 = true) :
    parity (l.map (fun p => p.1 && p.2)) = parity (l.map Prod.snd) := by
  induction l with
  | nil => rfl
  | cons p l ih =>
    have hp : p.2 = true → p.1 = true := h p (List.mem_cons_self ..)
    have ht : ∀ q ∈ l, q.2 = true → q.1 = true := fun q hq => h q (List.mem_cons_of_mem _ hq)
    have he : (p.1 && p.2) = p.2 := by
      cases ha : p.1 <;> cases hb : p.2 <;> simp_all
    simp only [parity, List.map_cons, List.foldr_cons, he]
    rw [show (l.map (fun p => p.1 && p.2)).foldr Bool.xor false =
      (l.map Prod.snd).foldr Bool.xor false from ih ht]

theorem splitParity (l : List (Bool × Bool)) :
    parity (l.map Prod.snd) = Bool.xor
      (parity (l.map (fun p => p.1 && p.2)))
      (parity (l.map (fun p => !p.1 && p.2))) := by
  induction l with
  | nil => rfl
  | cons p l ih =>
    simp only [parity, List.map_cons, List.foldr_cons] at *
    rw [ih]
    cases p with
    | mk a b =>
      cases a <;> cases b <;>
        cases (l.map fun p => p.1 && p.2).foldr Bool.xor false <;>
        cases (l.map fun p => !p.1 && p.2).foldr Bool.xor false <;> rfl

theorem bothKinds (l : List (Bool × Bool))
    (h0 : parity (l.map Prod.snd) = false)
    (h1 : parity (l.map (fun p => p.1 && p.2)) = true) :
    parity (l.map (fun p => !p.1 && p.2)) = true := by
  have h := splitParity l
  rw [h0, h1] at h
  cases ht : parity (l.map (fun p => !p.1 && p.2)) with
  | false => rw [ht] at h; contradiction
  | true => rfl

def six : List Nat := [3, 7, 11, 12, 13, 14]
def dot4 (x y : Nat) : Bool := parity ((List.range 4).map (fun i => x.testBit i && y.testBit i))
def wt6 (x : Nat) : Nat := (six.filter (dot4 x)).length

theorem sixWeights : ∀ x : Fin 16, x.val = 0 ∨ wt6 x.val = 2 ∨ wt6 x.val = 4 := by decide
theorem sixXor : six.foldr Nat.xor 0 = 0 := by decide
theorem sixTriple : (3 ^^^ 13 : Nat) = 14 := by decide
theorem sixSpans : (12 ^^^ 13 : Nat) = 1 ∧ (12 ^^^ 14 : Nat) = 2 ∧
    (3 ^^^ 7 : Nat) = 4 ∧ (3 ^^^ 11 : Nat) = 8 := by decide

#print axioms supportParity
#print axioms splitParity
#print axioms bothKinds
#print axioms sixWeights
#print axioms sixXor
#print axioms sixTriple
#print axioms sixSpans
