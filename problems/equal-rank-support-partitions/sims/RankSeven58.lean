import Std
namespace RankSeven58
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Literal integer witness and seven-column factorization.
def entries : List (List Int) := [[0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0], [1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0, 0], [0, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1, 0, 0], [1, 1, 0, 0, 0, 0, 1, 0, 1, 0, 1, 1, 0, 0], [0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0], [1, 0, 1, 0, 0, 0, 0, 1, 1, 0, 1, 0, 1, 0], [1, 1, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0], [1, 0, 0, 0, 1, 0, 0, 1, 0, 1, 1, 0, 0, 0], [1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0], [1, 1, 1, 1, 1, 1, 0, 1, 0, 1, 0, 0, 0, 0], [1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1], [0, 1, 0, 1, 0, 0, 0, 0, 1, 1, 0, 1, 0, 1], [0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 1, 1, 1], [0, 0, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 1, 1], [0, 0, 0, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 1], [0, 0, 0, 0, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1], [0, 0, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1]]
def coeffs : List (List Int) := [[1, 0, 0, 0, 0, -1, 0, 0, 1, 0, 1, 0, 0, 0], [0, 1, 0, 0, 0, 1, 0, 0, -1, 0, -1, 0, -1, -1], [0, 0, 1, 0, 0, 1, 0, 0, -1, -1, -1, -1, 0, -1], [0, 0, 0, 1, 0, -1, 0, 0, 2, 1, 1, 1, 1, 2], [0, 0, 0, 0, 1, 1, 0, 0, -2, 0, -1, -1, -1, -1], [0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 1, 1, 1], [0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1]]
def basisRows : List Nat := [0, 1, 2, 4, 6, 7, 11]
def basisCols : List Nat := [0, 1, 2, 3, 4, 6, 7]
def inverseEntries : List (List Int) := [[-1, 1, 0, 0, 0, 0, 0], [1, 0, 0, 0, 0, 0, -1], [0, 0, 0, 1, 0, 0, -1], [0, -1, 0, -1, 1, 0, 2], [1, -1, 0, 0, 0, 1, -1], [-1, 0, 1, 0, 0, 0, 1], [0, 0, 0, 0, 0, 0, 1]]
def M (i : Fin 18) (j : Fin 14) : Int := entries[i.val]![j.val]!
def X (i : Fin 18) (k : Fin 7) : Int := entries[i.val]![basisCols[k.val]!]!
def Y (k : Fin 7) (j : Fin 14) : Int := coeffs[k.val]![j.val]!
def B (i j : Fin 7) : Int := entries[basisRows[i.val]!]![basisCols[j.val]!]!
def invB (i j : Fin 7) : Int := inverseEntries[i.val]![j.val]!
def dot7 (f g : Fin 7 → Int) : Int := ((List.finRange 7).map (fun i => f i * g i)).sum

theorem binaryWitness : ∀ i j, M i j = 0 ∨ M i j = 1 := by decide

theorem factorization : ∀ i j, M i j = dot7 (X i) (fun k => Y k j) := by decide

theorem basisIndices : basisRows.Nodup ∧ basisCols.Nodup ∧
  (∀ i ∈ basisRows, i < 18) ∧ (∀ j ∈ basisCols, j < 14) := by decide

theorem inverseRight : ∀ i j, dot7 (B i) (fun k => invB k j) = if i = j then 1 else 0 := by decide

theorem inverseLeft : ∀ i j, dot7 (invB i) (fun k => B k j) = if i = j then 1 else 0 := by decide

-- An explicit whole-row split at cap six. Both groups lie in a
-- specified nonzero coordinate hyperplane, so each rank is at most six.
def normalA : List Int := [0,-1,-1,2,-1,1,1]
def normalB : List Int := [1,0,0,0,0,0,0]
theorem firstHyperplane : ∀ i : Fin 11,
    dot7 (X ⟨i.val, by omega⟩) (fun k => normalA[k.val]!) = 0 := by decide
theorem secondHyperplane : ∀ i : Fin 7,
    dot7 (X ⟨i.val + 11, by omega⟩) (fun k => normalB[k.val]!) = 0 := by decide
theorem normalsNonzero : normalA[1]! = -1 ∧ normalB[0]! = 1 := by decide

-- The numerical consequence of Sylvester's rank inequality, in both
-- orientations. The matrix-theoretic hypotheses are explicit.
theorem smallJointSpace (u v a b : Nat) (ha : a ≤ 5) (hb : b ≤ 5)
    (h : u+v ≤ 7+a+b) : u ≤ 8 ∨ v ≤ 8 := by omega

-- A generic complete branch verifier: cap is any hereditary predicate on
-- partial column sequences. Its failure excludes every cap-valid selection.
def chooseSearch {α : Type} (cap : List α → List α → Bool) :
  List (List (α × α)) → List α → List α → Bool
  | [], a, b => cap a b
  | opts::rest, a, b => cap a b && opts.any (fun (x,y) => chooseSearch cap rest (x::a) (y::b))

inductive selectionValid {α : Type} : List (List (α × α)) → List (α × α) → Prop
  | nil : selectionValid [] []
  | cons {xs : List (α × α)} {p : α × α} {rest : List (List (α × α))} {chosen : List (α × α)} :
      p ∈ xs → selectionValid rest chosen → selectionValid (xs::rest) (p::chosen)

-- For a fixed actual assignment the search never prunes a valid prefix.
theorem chooseSearchComplete {α : Type} (cap : List α → List α → Bool)
    (opts : List (List (α × α))) (cs : List (α × α)) (a b : List α)
    (h : selectionValid opts cs)
    (hered : ∀ x y as bs, cap (x::as) (y::bs) = true → cap as bs = true)
    (hcap : cap ((cs.map Prod.fst).reverse ++ a) ((cs.map Prod.snd).reverse ++ b) = true) :
    chooseSearch cap opts a b = true := by
  induction h generalizing a b with
  | nil => simpa [chooseSearch] using hcap
  | @cons xs p rest chosen hx hs ih =>
    rcases p with ⟨x,y⟩
    simp only [List.map_cons, List.reverse_cons, List.append_assoc, List.singleton_append] at hcap
    have hc := ih (x::a) (y::b) hcap
    have hf : cap a b = true := by
      have aux : ∀ (ps : List (α × α)) (aa bb : List α),
          cap ((ps.map Prod.fst).reverse ++ aa) ((ps.map Prod.snd).reverse ++ bb) = true → cap aa bb = true := by
        intro ps
        induction ps with
        | nil => simp
        | cons p ps ip =>
          intro aa bb hp
          rcases p with ⟨xx,yy⟩
          simp only [List.map_cons, List.reverse_cons, List.append_assoc, List.singleton_append] at hp
          exact hered xx yy aa bb (ip (xx::aa) (yy::bb) hp)
      exact hered x y a b (aux chosen (x::a) (y::b) hcap)
    simp only [chooseSearch, hf, Bool.true_and, List.any_eq_true]
    exact ⟨(x,y), hx, hc⟩

#print axioms binaryWitness
#print axioms factorization
#print axioms basisIndices
#print axioms inverseRight
#print axioms inverseLeft
#print axioms firstHyperplane
#print axioms secondHyperplane
#print axioms normalsNonzero
#print axioms smallJointSpace
#print axioms chooseSearchComplete
end RankSeven58
