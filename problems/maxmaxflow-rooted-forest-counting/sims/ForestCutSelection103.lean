import Std

namespace ForestCutSelection103

/-- Vectors over GF(2), with no external library required. -/
abbrev Vec (d : Nat) := Fin d → Bool

def zero (d : Nat) : Vec d := fun _ => false

def add {d : Nat} (u v : Vec d) : Vec d := fun j => xor (u j) (v j)

def sum {d : Nat} : List (Vec d) → Vec d
  | [] => zero d
  | x :: xs => add x (sum xs)

/-- GF(2)-linear functional. This abstract interface is satisfied by every
    row of an inverse matrix; the graph/basis bridge is given in the proof. -/
structure LinearForm (d : Nat) where
  eval : Vec d → Bool
  map_zero : eval (zero d) = false
  map_add : ∀ u v, eval (add u v) = xor (eval u) (eval v)

private theorem xor_shuffle (a b c d : Bool) :
    xor (xor a b) (xor c d) = xor (xor a c) (xor b d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

def LinearForm.plus {d : Nat} (f g : LinearForm d) : LinearForm d where
  eval v := xor (f.eval v) (g.eval v)
  map_zero := by simp [f.map_zero, g.map_zero]
  map_add u v := by rw [f.map_add, g.map_add, xor_shuffle]

def Dual {d : Nat} {I : Type} [DecidableEq I]
    (rows : I → Vec d) (forms : I → LinearForm d) : Prop :=
  ∀ i j, (forms i).eval (rows j) = decide (i = j)

/-- A nonzero sum of evaluations has a nonzero summand. -/
theorem witness {d : Nat} (f : LinearForm d) (xs : List (Vec d))
    (h : f.eval (sum xs) = true) : ∃ v ∈ xs, f.eval v = true := by
  induction xs with
  | nil => simp [sum, f.map_zero] at h
  | cons x xs ih =>
    rw [sum, f.map_add] at h
    cases hx : f.eval x with
    | true => exact ⟨x, by simp, hx⟩
    | false =>
      have ht : f.eval (sum xs) = true := by simpa [hx] using h
      obtain ⟨v,hv,he⟩ := ih ht
      exact ⟨v, by simp [hv], he⟩

def replace {I : Type} [DecidableEq I] {d : Nat}
    (rows : I → Vec d) (i : I) (v : Vec d) : I → Vec d :=
  fun j => if j = i then v else rows j

def pivot {I : Type} [DecidableEq I] {d : Nat}
    (forms : I → LinearForm d) (i : I) (v : Vec d) : I → LinearForm d :=
  fun j => if j = i then forms j
           else if (forms j).eval v then (forms j).plus (forms i) else forms j

/-- One basis-row replacement maintains a dual certificate. -/
theorem dualPivot {I : Type} [DecidableEq I] {d : Nat}
    {rows : I → Vec d} {forms : I → LinearForm d}
    (h : Dual rows forms) (i : I) (v : Vec d) (hv : (forms i).eval v = true) :
    Dual (replace rows i v) (pivot forms i v) := by
  intro j k
  by_cases hj : j = i
  · subst j
    by_cases hk : k = i
    · subst k
      simp [replace, pivot, hv]
    · have hki : i ≠ k := Ne.symm hk
      simpa [replace, pivot, hk, hki] using h i k
  · by_cases hk : k = i
    · subst k
      cases hjv : (forms j).eval v <;>
        simp [replace, pivot, hj, hjv, LinearForm.plus, hv]
    · have hik : i ≠ k := Ne.symm hk
      have hjk := h j k
      have hik' : (forms i).eval (rows k) = false := by simpa [hik] using h i k
      cases hjv : (forms j).eval v <;>
        simp [replace, pivot, hj, hk, hjv, LinearForm.plus, hjk, hik']

/-- The selected representatives remain independent, expressed by a dual
    family, and rows not in the work list are untouched. This proves the
    key independent-representative lemma used in the cut injection. -/
theorem selectDual {I : Type} [DecidableEq I] {d : Nat}
    (todo : List I) (hn : todo.Nodup) (candidates : I → List (Vec d))
    (rows : I → Vec d) (forms : I → LinearForm d)
    (hdual : Dual rows forms)
    (hsum : ∀ i ∈ todo, rows i = sum (candidates i)) :
    ∃ (out : I → Vec d) (cert : I → LinearForm d),
      Dual out cert ∧ (∀ i ∈ todo, out i ∈ candidates i) ∧
      (∀ i, i ∉ todo → out i = rows i) := by
  induction todo generalizing rows forms with
  | nil => exact ⟨rows, forms, hdual, by simp, by simp⟩
  | cons i todo ih =>
    have hni : i ∉ todo := (List.nodup_cons.mp hn).1
    have hnt : todo.Nodup := (List.nodup_cons.mp hn).2
    have hrow : rows i = sum (candidates i) := hsum i (by simp)
    have he : (forms i).eval (sum (candidates i)) = true := by
      rw [← hrow]
      simpa using hdual i i
    obtain ⟨v,hv,hfv⟩ := witness (forms i) (candidates i) he
    let rows' := replace rows i v
    let forms' := pivot forms i v
    have hd' : Dual rows' forms' := dualPivot hdual i v hfv
    have hs' : ∀ j ∈ todo, rows' j = sum (candidates j) := by
      intro j hj
      have hji : j ≠ i := fun e => hni (e ▸ hj)
      simpa [rows', replace, hji] using hsum j (by simp [hj])
    obtain ⟨out,cert,hdo,ho,hu⟩ := ih hnt rows' forms' hd' hs'
    refine ⟨out,cert,hdo,?_,?_⟩
    · intro j hj
      simp only [List.mem_cons] at hj
      rcases hj with hj | hj
      · subst j
        have hh := hu i hni
        rw [hh]
        simpa [rows', replace] using hv
      · exact ho j hj
    · intro j hj
      have hj' : j ∉ todo := fun hmem => hj (by simp [hmem])
      have hji : j ≠ i := fun e => hj (by simp [e])
      rw [hu j hj']
      simp [rows', replace, hji]

/-- Distinct cut rows choose distinct vectors, hence distinct edge IDs. -/
theorem dualDistinct {I : Type} [DecidableEq I] {d : Nat}
    {rows : I → Vec d} {forms : I → LinearForm d}
    (h : Dual rows forms) {i j : I} (hne : i ≠ j) : rows i ≠ rows j := by
  intro he
  have hi := h i i
  have hj := h i j
  simp [hne] at hi hj
  rw [he, hj] at hi
  contradiction

#print axioms witness
#print axioms dualPivot
#print axioms selectDual
#print axioms dualDistinct
end ForestCutSelection103
